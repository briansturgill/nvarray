# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-21 23:26 Mountain Standard Time on **fred**

Transcendental math: **scalar default**

**5813 benchmark measurements** · **2905 NumPy comparisons**

nvarray faster than NumPy: **2862/2905**
Output reuse at or above 2.0× NumPy: **646/854**
Median nvarray vs NumPy: **3.13× faster** · Average nvarray vs NumPy: **4.69× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| mean: empty rows **NumPy wins** | 10,000 elements | 7,348.3 | 48,255.5 | 6.57× slower |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,205.2 | 3,176.0 | 2.64× slower |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,232.8 | 3,216.0 | 2.61× slower |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,223.5 | 3,190.8 | 2.61× slower |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,239.5 | 3,216.0 | 2.59× slower |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,240.5 | 3,207.5 | 2.59× slower |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,239.8 | 3,194.2 | 2.58× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,086.2 | 25,313.8 | 1.93× slower |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,573.5 | 9,271.8 | 1.41× slower |
| logical and: int64 / float scalar first **NumPy wins** | 10,000 elements | 6,603.7 | 9,254.3 | 1.40× slower |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,631.5 | 9,274.2 | 1.40× slower |
| logical and: int64 / float scalar **NumPy wins** | 10,000 elements | 6,655.0 | 9,253.5 | 1.39× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 26,240.0 | 35,717.0 | 1.36× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,462.0 | 1,957.0 | 1.34× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,810.5 | 11,509.0 | 1.31× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 655.5 | 848.0 | 1.29× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 656.6 | 824.6 | 1.26× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 2,260.3 | 2,776.0 | 1.23× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,280.0 | 8,883.0 | 1.22× slower |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,220.0 | 9,839.6 | 1.20× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,625.0 | 3,030.5 | 1.15× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,823.8 | 10,114.5 | 1.15× slower |
| asarray **NumPy wins** | 3 elements | 77.0 | 82.3 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 77.0 | 82.0 | 1.06× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,728.4 | 3,955.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 81.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 77.0 | 81.5 | 1.06× slower |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,479.0 | 4,713.3 | 1.05× slower |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,461.7 | 5,738.8 | 1.05× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,796.2 | 7,073.0 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,021.5 | 9,371.9 | 1.04× slower |
| log **NumPy wins** | 1,024 elements | 3,164.0 | 3,270.0 | 1.03× slower |
| Slice assignment **NumPy wins** | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,502.8 | 14,918.6 | 1.03× slower |
| log10 **NumPy wins** | 1,024 elements | 4,725.5 | 4,851.0 | 1.03× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,600.0 | 11,900.0 | 1.03× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,784.5 | 10,037.5 | 1.03× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,719.5 | 6,851.5 | 1.02× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 9,294.0 | 9,430.2 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,855.5 | 6,946.2 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,866.8 | 6,951.4 | 1.01× slower |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,120.2 | 7,134.2 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.5 | 51.6 | 1.00× slower |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 51.4 | 51.3 | 1.00× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,097.5 | 10,053.5 | 1.00× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 409.2 | 406.0 | 1.01× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 513,284.3 | 508,663.0 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 200.2 | 198.3 | 1.01× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,450.5 | 4,406.3 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,037.5 | 6,964.5 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,139.3 | 6,070.5 | 1.01× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,160.8 | 5,099.5 | 1.01× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 6,400.0 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,336.8 | 4,266.8 | 1.02× faster |
| log1p | 1,024 elements | 4,858.5 | 4,764.5 | 1.02× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 408.5 | 400.2 | 1.02× faster |
| arctan2 | 1,024 elements | 8,686.2 | 8,497.5 | 1.02× faster |
| arcsin | 1,024 elements | 4,249.0 | 4,151.3 | 1.02× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,206.7 | 3,131.0 | 1.02× faster |
| arctan | 1,024 elements | 3,614.5 | 3,525.5 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,100.1 | 7,900.1 | 1.03× faster |
| log2 | 1,024 elements | 3,141.5 | 3,059.0 | 1.03× faster |
| sinh | 1,024 elements | 5,040.5 | 4,901.3 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,326.5 | 11,001.2 | 1.03× faster |
| expm1 | 1,024 elements | 2,985.3 | 2,897.2 | 1.03× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 10,933.5 | 10,610.5 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 10,950.0 | 1.03× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 411.2 | 398.2 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,200.1 | 8,900.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,000.1 | 8,700.1 | 1.03× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,534.2 | 4,374.3 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,143.2 | 3,991.5 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,495.0 | 4,326.3 | 1.04× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,800.1 | 6,500.0 | 1.05× faster |
| exp | 1,024 elements | 2,335.0 | 2,220.0 | 1.05× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 457.5 | 433.5 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,300.1 | 8,800.1 | 1.06× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,423.7 | 3,239.5 | 1.06× faster |
| sin | 1,024 elements | 4,133.1 | 3,901.4 | 1.06× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,559.0 | 7,129.5 | 1.06× faster |
| arccos | 1,024 elements | 4,320.1 | 4,071.1 | 1.06× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,204.0 | 8,666.5 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,400.1 | 7,900.1 | 1.06× faster |
| tan | 1,024 elements | 3,720.9 | 3,499.2 | 1.06× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,420.5 | 6,972.5 | 1.06× faster |
| Array method: tolist | 3 elements | 104.3 | 97.6 | 1.07× faster |
| sin out **Below 2.0×** | 512 elements | 2,735.0 | 2,560.0 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,101.5 | 5,707.0 | 1.07× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,477.7 | 6,981.8 | 1.07× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 247,377.3 | 230,919.0 | 1.07× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,483.3 | 6,983.5 | 1.07× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,279.0 | 2,123.2 | 1.07× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 405.5 | 377.7 | 1.07× faster |
| cos | 1,024 elements | 2,856.2 | 2,653.5 | 1.08× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,000.0 | 1.08× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 523,122.5 | 485,062.0 | 1.08× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 424.0 | 392.8 | 1.08× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 438,799.7 | 406,390.5 | 1.08× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 526,980.5 | 487,581.2 | 1.08× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 410.5 | 378.0 | 1.09× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 714.5 | 656.3 | 1.09× faster |
| arange: integer step | 10,000 elements | 1,989.0 | 1,824.7 | 1.09× faster |
| Array method: transpose | 3 elements | 180.5 | 165.5 | 1.09× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 533,762.7 | 488,405.5 | 1.09× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,340.2 | 3,055.2 | 1.09× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 253,486.3 | 230,701.3 | 1.10× faster |
| Array method: tobytes | 3 elements | 84.5 | 76.6 | 1.10× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,422.5 | 5,815.5 | 1.10× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,376.8 | 3,051.5 | 1.11× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 457,572.2 | 412,903.0 | 1.11× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,983.0 | 92,735.7 | 1.11× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,108.7 | 92,772.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,409.0 | 44,918.2 | 1.12× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 249,277.2 | 221,782.5 | 1.12× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 289,599.0 | 257,497.5 | 1.12× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,079.4 | 15,183.3 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,229.5 | 48,999.7 | 1.13× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,669.8 | 3,251.0 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 94.5 | 83.5 | 1.13× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 255,272.0 | 225,436.5 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 94.0 | 82.0 | 1.15× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 300,948.0 | 262,463.8 | 1.15× faster |
| Array method: tolist | 1,024 elements | 11,574.0 | 10,044.0 | 1.15× faster |
| Array method: reshape | 1,024 elements | 151.2 | 130.7 | 1.16× faster |
| Arguments: array copy | 512 × 3, float64 | 110.0 | 95.0 | 1.16× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,299.9 | 7,100.1 | 1.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,450.0 | 7,199.9 | 1.17× faster |
| Array method: transpose | 1,024 elements | 175.2 | 148.5 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 161.5 | 136.5 | 1.18× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,230.1 | 6,886.8 | 1.20× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,491.5 | 4,589.3 | 1.20× faster |
| Array protocol: reversed | 3 int64 elements | 216.0 | 180.4 | 1.20× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,923.5 | 2,441.0 | 1.20× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,945.8 | 1,623.0 | 1.20× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 120.0 | 100.0 | 1.20× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,946.2 | 1,615.3 | 1.20× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 284,818.7 | 234,820.7 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,009.5 | 1,639.5 | 1.23× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 475,812.5 | 383,604.7 | 1.24× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 466,154.3 | 375,173.2 | 1.24× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,338.2 | 5,880.7 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 311,215.3 | 247,547.5 | 1.26× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,311.7 | 6,611.1 | 1.26× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,246.5 | 5,743.7 | 1.26× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 362.0 | 286.8 | 1.26× faster |
| mean: empty rows | 576 elements | 4,169.3 | 3,292.5 | 1.27× faster |
| Array method: ravel | 1,024 elements | 99.9 | 78.9 | 1.27× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,258.5 | 2,572.5 | 1.27× faster |
| Array method: ravel | 3 elements | 100.0 | 78.8 | 1.27× faster |
| isclose | 128 × 128, strided float64, broadcast column | 50,705.5 | 39,705.7 | 1.28× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,586.5 | 2,794.3 | 1.28× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,405.8 | 5,744.7 | 1.29× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 869.5 | 667.2 | 1.30× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 314.3 | 241.0 | 1.30× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,680.3 | 2,054.2 | 1.30× faster |
| allclose | 128 × 128, strided float64, broadcast column | 51,964.3 | 39,795.0 | 1.31× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,087.7 | 39,056.7 | 1.31× faster |
| Array method: reshape | 3 elements | 151.4 | 115.6 | 1.31× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 316.3 | 241.3 | 1.31× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 872.0 | 664.0 | 1.31× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,800.1 | 6,700.0 | 1.31× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,184.9 | 19,166.8 | 1.31× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,314.5 | 1,758.5 | 1.32× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 288.0 | 218.7 | 1.32× faster |
| minimum | 512 × 1, float64 | 462.5 | 351.2 | 1.32× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,210.5 | 6,235.3 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 104.2 | 79.0 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,927.7 | 35,466.7 | 1.32× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 6,700.1 | 1.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.0 | 6,850.0 | 1.33× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,228.0 | 6,177.3 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 600.0 | 450.0 | 1.33× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,384.5 | 1,037.0 | 1.34× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,361.0 | 19,733.2 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,490.3 | 3,356.5 | 1.34× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,053.0 | 4,520.3 | 1.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,506.2 | 3,363.2 | 1.34× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,930.0 | 1,436.5 | 1.34× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,920.2 | 1,428.0 | 1.34× faster |
| arange: integer step float dtype | 10,000 elements | 3,428.2 | 2,548.5 | 1.35× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 267,680.8 | 198,975.5 | 1.35× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 733.0 | 542.0 | 1.35× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 309.8 | 229.0 | 1.35× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 50,015.0 | 36,860.5 | 1.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,100.1 | 6,700.1 | 1.36× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 4,570.7 | 3,359.2 | 1.36× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 296.5 | 216.3 | 1.37× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 320.2 | 233.3 | 1.37× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,823.0 | 4,237.1 | 1.37× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 549.9 | 400.0 | 1.37× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,564.5 | 2,591.2 | 1.38× faster |
| negative | 1,024 elements | 422.2 | 306.4 | 1.38× faster |
| float64 | scalar 1,024 | 108.7 | 78.8 | 1.38× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,024.8 | 148,433.5 | 1.38× faster |
| arange: descending float | 10,000 elements | 3,468.5 | 2,508.0 | 1.38× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,549.8 | 4,006.3 | 1.39× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 266.8 | 192.5 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,405.4 | 1,013.0 | 1.39× faster |
| float64 | scalar 3 | 109.0 | 78.5 | 1.39× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 240,209.3 | 172,129.5 | 1.40× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,588.3 | 3,275.3 | 1.40× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,109.8 | 1,505.3 | 1.40× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 454.2 | 323.8 | 1.40× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 266.7 | 190.0 | 1.40× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,040.8 | 92,597.7 | 1.40× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,618.0 | 3,287.3 | 1.40× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 321.5 | 227.5 | 1.41× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 285.3 | 201.7 | 1.41× faster |
| arange: fractional step | 10,000 elements | 3,540.5 | 2,501.0 | 1.42× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 999.9 | 700.0 | 1.43× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 466.5 | 326.0 | 1.43× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 248,803.0 | 173,727.0 | 1.43× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 322.3 | 225.0 | 1.43× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,822.4 | 4,035.2 | 1.44× faster |
| iterable | 1,024 elements | 108.7 | 75.0 | 1.45× faster |
| iterable | 3 elements | 108.8 | 75.0 | 1.45× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,200.0 | 7,700.1 | 1.45× faster |
| zeros | 1,024 elements | 244.1 | 167.1 | 1.46× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 251.5 | 171.7 | 1.46× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,324.3 | 5,597.7 | 1.49× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,470.7 | 3,664.6 | 1.49× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,623.8 | 69,408.2 | 1.49× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 7,700.1 | 1.49× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,525.0 | 93,349.5 | 1.49× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,577.7 | 93,308.2 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 599.9 | 400.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 302.0 | 200.5 | 1.51× faster |
| arange: integer step float dtype | 576 elements | 497.3 | 329.5 | 1.51× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,527.6 | 5,640.2 | 1.51× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 458.8 | 301.7 | 1.52× faster |
| nvarray | 1,024 elements | 244.2 | 160.6 | 1.52× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 266,760.7 | 174,429.5 | 1.53× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,591.0 | 1,039.4 | 1.53× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 354.8 | 231.0 | 1.54× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 354.8 | 230.5 | 1.54× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,507.5 | 1,627.0 | 1.54× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 266,113.5 | 172,664.8 | 1.54× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,050.0 | 7,800.1 | 1.54× faster |
| integer add | 1,024 elements, int64 | 495.1 | 319.6 | 1.55× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 14,501.2 | 9,333.8 | 1.55× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 1,990.8 | 1,281.0 | 1.55× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 7,850.1 | 1.57× faster |
| interp.periodic | 1,024 elements | 25,738.7 | 16,359.3 | 1.57× faster |
| nvarray | 3 elements | 134.8 | 85.5 | 1.58× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,626.0 | 68,876.8 | 1.58× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 15,933.2 | 10,074.7 | 1.58× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,131.7 | 1,347.0 | 1.58× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,507.5 | 5,362.8 | 1.59× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 324.3 | 204.0 | 1.59× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,531.3 | 5,348.6 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,937.1 | 1,200.0 | 1.61× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,944.5 | 1,200.4 | 1.62× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 278.8 | 172.0 | 1.62× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,948.0 | 1,201.6 | 1.62× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,948.0 | 1,200.4 | 1.62× faster |
| absolute | 1,024 elements | 431.0 | 265.4 | 1.62× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,527.0 | 5,246.7 | 1.63× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 112,215.0 | 69,029.5 | 1.63× faster |
| sqrt | 1,024 elements | 633.0 | 388.9 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 8,599.9 | 1.63× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,591.7 | 1,589.0 | 1.63× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,481.0 | 1,520.0 | 1.63× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,954.7 | 1,196.1 | 1.63× faster |
| abs | 1,024 elements | 434.0 | 265.4 | 1.64× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,204.0 | 1,341.0 | 1.64× faster |
| empty | 3 elements | 134.7 | 82.0 | 1.64× faster |
| integer operator.add | 1,024 elements, int64 | 502.2 | 305.5 | 1.64× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,337.5 | 1,419.5 | 1.65× faster |
| frombuffer.writable | 3 elements | 171.5 | 104.0 | 1.65× faster |
| zeros | 3 elements | 134.8 | 81.7 | 1.65× faster |
| arange: bool | 1 elements | 217.0 | 131.5 | 1.65× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,116.0 | 1,281.5 | 1.65× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 287.7 | 174.3 | 1.65× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,295.8 | 1,389.7 | 1.65× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 402.8 | 243.5 | 1.65× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,984.0 | 1,199.2 | 1.65× faster |
| frombuffer.writable | 1,024 elements | 173.0 | 104.5 | 1.66× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,554.4 | 3,354.2 | 1.66× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 322,239.0 | 194,445.5 | 1.66× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 312.0 | 188.0 | 1.66× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 325.0 | 195.0 | 1.67× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,343.8 | 1,395.3 | 1.68× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,339.8 | 1,393.0 | 1.68× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,342.6 | 1,394.1 | 1.68× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,566.0 | 1,518.7 | 1.69× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,354.3 | 1,393.4 | 1.69× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,354.7 | 1,388.3 | 1.70× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,018.8 | 1,189.5 | 1.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 676.2 | 398.0 | 1.70× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 348.5 | 204.5 | 1.70× faster |
| sin out **Below 2.0×** | 8 elements | 290.0 | 170.0 | 1.71× faster |
| arange: integer step | 576 elements | 463.8 | 271.7 | 1.71× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 8,599.9 | 1.71× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 331,044.5 | 193,407.5 | 1.71× faster |
| arange: bool | 2 elements | 224.0 | 130.5 | 1.72× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,920.7 | 2,862.7 | 1.72× faster |
| logical and: int64 / float scalar first | 576 elements | 1,119.0 | 651.0 | 1.72× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 576 elements | 1,133.8 | 659.0 | 1.72× faster |
| integer floor divide | 3 elements, int64 | 266.3 | 154.7 | 1.72× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 8,700.0 | 1.72× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 295.2 | 171.0 | 1.73× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,807.5 | 2,204.2 | 1.73× faster |
| arcsinh | 3 elements | 293.3 | 169.8 | 1.73× faster |
| arctan | 3 elements | 286.3 | 165.5 | 1.73× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,566.0 | 1,481.3 | 1.73× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 576 elements | 1,131.5 | 652.5 | 1.73× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 256.3 | 147.7 | 1.73× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 296.2 | 170.7 | 1.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,250.0 | 8,199.9 | 1.74× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,161.0 | 2,968.2 | 1.74× faster |
| sqrt out **Below 2.0×** | 512 elements | 470.0 | 270.0 | 1.74× faster |
| frombuffer | 3 elements | 174.7 | 100.3 | 1.74× faster |
| frombuffer | 1,024 elements | 175.5 | 100.5 | 1.75× faster |
| sinh | 3 elements | 285.8 | 163.3 | 1.75× faster |
| logical and: int64 / float scalar | 576 elements | 1,139.7 | 649.0 | 1.76× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,456.5 | 4,805.8 | 1.76× faster |
| Output reuse: amax **Below 2.0×** | 512 × 3, float64 | 9,301.2 | 5,272.2 | 1.76× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,034.2 | 1,716.5 | 1.77× faster |
| integer maximum | 1,024 elements, int64 | 528.0 | 298.6 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 542.2 | 1.77× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 524.5 | 296.5 | 1.77× faster |
| integer minimum | 1,024 elements, int64 | 530.2 | 299.6 | 1.77× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 714.1 | 403.1 | 1.77× faster |
| ones | 1,024 elements | 768.5 | 433.7 | 1.77× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 402.0 | 226.0 | 1.78× faster |
| expm1 | 3 elements | 285.5 | 160.5 | 1.78× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 875.2 | 490.5 | 1.78× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,073.5 | 1,160.5 | 1.79× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 304.7 | 170.3 | 1.79× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 326.7 | 182.0 | 1.80× faster |
| arcsin | 3 elements | 287.8 | 160.2 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 899.9 | 500.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 716.0 | 396.9 | 1.80× faster |
| empty | 1,024 elements | 158.6 | 87.7 | 1.81× faster |
| add | 1,024 elements | 501.5 | 277.1 | 1.81× faster |
| size | 1,024 elements | 185.5 | 102.5 | 1.81× faster |
| subtract | 1,024 elements | 499.0 | 275.7 | 1.81× faster |
| log1p | 3 elements | 290.5 | 160.5 | 1.81× faster |
| multiply | 1,024 elements | 502.4 | 277.1 | 1.81× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,600.0 | 7,499.9 | 1.81× faster |
| size | 3 elements | 185.0 | 102.0 | 1.81× faster |
| integer mod | 3 elements, int64 | 266.1 | 146.6 | 1.82× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 404.0 | 222.5 | 1.82× faster |
| Arguments: searchsorted right | 512 elements | 690.0 | 380.0 | 1.82× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,580.0 | 870.0 | 1.82× faster |
| Column-major output: square | 16 × 8, float64, transposed | 345.2 | 189.5 | 1.82× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 1,928.5 | 1,054.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 707.8 | 385.9 | 1.83× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 651.0 | 354.5 | 1.84× faster |
| arctan2 | 3 elements | 287.6 | 156.5 | 1.84× faster |
| integer remainder | 3 elements, int64 | 269.6 | 146.6 | 1.84× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,690.8 | 2,007.5 | 1.84× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 302,538.2 | 164,525.0 | 1.84× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 7,500.1 | 1.84× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 398.3 | 216.0 | 1.84× faster |
| exp | 3 elements | 279.5 | 151.5 | 1.84× faster |
| log | 3 elements | 279.3 | 151.0 | 1.85× faster |
| log2 | 3 elements | 277.5 | 150.0 | 1.85× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 401.5 | 216.2 | 1.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 680.5 | 365.6 | 1.86× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 295.5 | 158.5 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,863.6 | 2,067.6 | 1.87× faster |
| copysign | 1,024 elements | 739.0 | 395.3 | 1.87× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 3, float64/float64 | 2,182.5 | 1,165.7 | 1.87× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 212.5 | 113.5 | 1.87× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,172.3 | 1,159.4 | 1.87× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 749.9 | 400.0 | 1.87× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 749.9 | 400.0 | 1.87× faster |
| Array method: prod | 1,024 elements | 1,717.0 | 915.5 | 1.88× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 379.7 | 202.3 | 1.88× faster |
| square | 3 elements | 282.7 | 150.5 | 1.88× faster |
| Column-major output: add | 16 × 8, float64, transposed | 377.2 | 200.8 | 1.88× faster |
| Output reuse: amin **Below 2.0×** | 512 × 3, float64 | 9,292.8 | 4,944.3 | 1.88× faster |
| isinf | 1,024 elements | 445.5 | 236.5 | 1.88× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 409.5 | 217.0 | 1.89× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 324.3 | 171.8 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 321.8 | 170.3 | 1.89× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,421.2 | 751.5 | 1.89× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,307.5 | 7,565.0 | 1.89× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 857.7 | 453.5 | 1.89× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 538.8 | 284.8 | 1.89× faster |
| 2D vector component-wise division | pre-existing rows | 279.8 | 147.8 | 1.89× faster |
| isnan | 1,024 elements | 445.3 | 235.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 961.3 | 507.0 | 1.90× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 28,082,866.7 | 14,802,100.0 | 1.90× faster |
| Output reuse: 2D add with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 249,847.2 | 131,669.7 | 1.90× faster |
| arange: descending float | 576 elements | 557.5 | 293.7 | 1.90× faster |
| arange: fractional step | 576 elements | 556.7 | 293.2 | 1.90× faster |
| log10 | 3 elements | 295.7 | 155.8 | 1.90× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,174.2 | 1,144.5 | 1.90× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,162.5 | 1,138.3 | 1.90× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,176.2 | 1,143.8 | 1.90× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 766.4 | 402.3 | 1.90× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 2,027.0 | 1,064.0 | 1.91× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,422.2 | 1,271.3 | 1.91× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,151.0 | 1,127.8 | 1.91× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,098.7 | 2,667.0 | 1.91× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 374.0 | 195.5 | 1.91× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 386.0 | 201.3 | 1.92× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 328.0 | 171.0 | 1.92× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,262.1 | 4,307.1 | 1.92× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,174.6 | 1,133.2 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 754.3 | 393.0 | 1.92× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 403.2 | 209.7 | 1.92× faster |
| sqrt out **Below 2.0×** | 8 elements | 250.0 | 130.0 | 1.92× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 123,591.5 | 64,189.3 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,179.7 | 1,131.3 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,340.0 | 1,213.3 | 1.93× faster |
| integer operator.power | 3 elements, int64 | 281.2 | 145.8 | 1.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 696.9 | 360.9 | 1.93× faster |
| where(condition): 1d | 8 elements | 290.0 | 150.0 | 1.93× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,232.8 | 1,154.7 | 1.93× faster |
| Array method: flatten | 3 elements | 174.0 | 89.8 | 1.94× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 768.8 | 396.9 | 1.94× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,227.3 | 1,146.1 | 1.94× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 737.3 | 379.2 | 1.94× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,228.1 | 1,146.1 | 1.94× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 739.3 | 380.0 | 1.95× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 341.0 | 175.2 | 1.95× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,520.4 | 4,376.6 | 1.95× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 741.3 | 380.5 | 1.95× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 741.5 | 380.2 | 1.95× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 740.7 | 379.2 | 1.95× faster |
| Array method: astype | 3 elements | 215.3 | 110.1 | 1.96× faster |
| squared length | 128 values, packed bool | 207.2 | 106.0 | 1.96× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 240,641.5 | 123,050.0 | 1.96× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,434.7 | 733.0 | 1.96× faster |
| isscalar | 1,024 elements | 444.7 | 227.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,450.0 | 1,250.0 | 1.96× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 730.5 | 372.7 | 1.96× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 730.5 | 372.7 | 1.96× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,234.4 | 1,139.8 | 1.96× faster |
| Array method: flatten | 1,024 elements | 352.8 | 179.8 | 1.96× faster |
| Array method: copy | 1,024 elements | 349.9 | 178.2 | 1.96× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 381.0 | 194.0 | 1.96× faster |
| Output reuse: 2D multiply with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 252,966.5 | 128,799.7 | 1.96× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,241.8 | 1,141.4 | 1.96× faster |
| divmod | 1,024 elements | 7,885.0 | 4,014.1 | 1.96× faster |
| Arguments: empty like shape | 8 × 3, float64 | 278.5 | 141.8 | 1.96× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,999.9 | 10,150.0 | 1.97× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,500.0 | 1,774.2 | 1.97× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 255,409.0 | 129,441.3 | 1.97× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 746.5 | 378.2 | 1.97× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,392.2 | 1,210.5 | 1.98× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 385.0 | 194.8 | 1.98× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,396.1 | 1,211.7 | 1.98× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,395.3 | 1,210.9 | 1.98× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 124,781.0 | 63,041.7 | 1.98× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 972.5 | 490.7 | 1.98× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,005.1 | 1,010.9 | 1.98× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,250.0 | 10,200.0 | 1.99× faster |
| Array method: copy | 3 elements | 171.6 | 86.4 | 1.99× faster |
| isscalar | 3 elements | 459.8 | 231.3 | 1.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 727.3 | 365.6 | 1.99× faster |
| Column-major output: add | 16 × 8, int64, transposed | 366.5 | 184.0 | 1.99× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,201.5 | 4,115.1 | 1.99× faster |
| true divide | 1,024 elements | 507.8 | 254.8 | 1.99× faster |
| ndim | 1,024 elements | 158.0 | 79.3 | 1.99× faster |
| arange: float stop | 10,000 elements | 3,404.2 | 1,707.0 | 1.99× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 388.5 | 194.5 | 2.00× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,395.3 | 1,197.7 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| empty like | 3 elements | 228.0 | 114.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,394.1 | 1,196.9 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,396.9 | 1,197.7 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 708.6 | 353.9 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 543.4 | 271.1 | 2.00× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,550.0 | 4,262.5 | 2.01× faster |
| full | 1,024 elements | 728.3 | 363.0 | 2.01× faster |
| ndim | 3 elements | 158.5 | 79.0 | 2.01× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 733.6 | 365.6 | 2.01× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,745.7 | 1,368.4 | 2.01× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 762.5 | 379.7 | 2.01× faster |
| divide | 1,024 elements | 511.6 | 254.6 | 2.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 731.3 | 363.3 | 2.01× faster |
| minimum | 1,024 elements | 500.1 | 248.2 | 2.01× faster |
| square | 1,024 elements | 471.5 | 234.0 | 2.01× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,758.6 | 1,368.0 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 729.7 | 361.7 | 2.02× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,283.2 | 1,130.5 | 2.02× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 735.9 | 364.1 | 2.02× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 543.8 | 268.4 | 2.03× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 704.7 | 347.7 | 2.03× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 695.3 | 343.0 | 2.03× faster |
| right shift | 1,024 elements | 538.0 | 264.8 | 2.03× faster |
| logical and | 3 elements | 270.2 | 132.9 | 2.03× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,091.2 | 2,504.0 | 2.03× faster |
| arccos | 3 elements | 250.8 | 123.2 | 2.04× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,934.8 | 5,367.6 | 2.04× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 374.7 | 183.8 | 2.04× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 705.1 | 345.7 | 2.04× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,626.0 | 796.0 | 2.04× faster |
| sort | 16 × 64, bool, strided axis 0 | 15,031.5 | 7,357.7 | 2.04× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 343.2 | 168.0 | 2.04× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 347.0 | 169.8 | 2.04× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,042.7 | 999.3 | 2.04× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,100.0 | 2.05× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 354.0 | 173.0 | 2.05× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 143,878.5 | 70,273.3 | 2.05× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 742.6 | 362.5 | 2.05× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 557.2 | 272.0 | 2.05× faster |
| signbit | 3 elements | 274.0 | 133.5 | 2.05× faster |
| squeeze | 1 × 16 × 64 | 258.2 | 125.7 | 2.05× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 552.7 | 268.8 | 2.06× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 733.2 | 356.2 | 2.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 705.1 | 342.2 | 2.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,063.3 | 1,000.8 | 2.06× faster |
| Arguments: empty like shape | 512 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 729.3 | 353.1 | 2.07× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 683.6 | 330.5 | 2.07× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 357.8 | 172.7 | 2.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 723.4 | 348.8 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 700.0 | 337.5 | 2.07× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 363,841.0 | 175,236.2 | 2.08× faster |
| isfinite | 3 elements | 284.0 | 136.7 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.0 | 5,200.0 | 2.08× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 343.2 | 165.3 | 2.08× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 339.7 | 163.5 | 2.08× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 701.6 | 337.5 | 2.08× faster |
| fmin | 1,024 elements | 547.3 | 263.2 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.1 | 5,000.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,250.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.1 | 4,900.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,273.8 | 1,091.4 | 2.08× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 259,567.8 | 124,548.2 | 2.08× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,050.0 | 5,299.9 | 2.08× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,682.8 | 1,286.7 | 2.09× faster |
| sin | 3 elements | 251.2 | 120.4 | 2.09× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 567.2 | 271.9 | 2.09× faster |
| Output reuse: copysign | 512 × 3, float64 | 934.7 | 448.0 | 2.09× faster |
| degrees | 3 elements | 242.3 | 116.1 | 2.09× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 450.0 | 2.09× faster |
| tan | 3 elements | 252.6 | 120.8 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| where(condition): 2d | 8 × 2 | 460.0 | 220.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 360.7 | 172.5 | 2.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,004.7 | 958.2 | 2.09× faster |
| isnan | 3 elements | 282.0 | 134.8 | 2.09× faster |
| isinf | 3 elements | 286.2 | 136.7 | 2.09× faster |
| nanmax | 1,024 elements, finite/NaN | 1,899.8 | 906.2 | 2.10× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,602.7 | 763.5 | 2.10× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 274.3 | 130.5 | 2.10× faster |
| cos | 3 elements | 246.5 | 117.3 | 2.10× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 57,112.3 | 27,157.5 | 2.10× faster |
| Output reuse: signbit | 512 × 3, float64 | 351.3 | 167.0 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 776.6 | 368.8 | 2.11× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 264,525.5 | 125,525.5 | 2.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 753.5 | 357.0 | 2.11× faster |
| rad2deg | 3 elements | 242.6 | 114.9 | 2.11× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 195,880.2 | 92,688.8 | 2.11× faster |
| fmax | 1,024 elements | 557.8 | 263.8 | 2.11× faster |
| arange: float dtype | 10,000 elements | 3,395.3 | 1,604.0 | 2.12× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,041.2 | 963.8 | 2.12× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 557.8 | 263.3 | 2.12× faster |
| nanmin | 1,024 elements, finite/NaN | 1,926.3 | 908.7 | 2.12× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 366.8 | 173.0 | 2.12× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,701.0 | 7,405.2 | 2.12× faster |
| Output reuse: floor divide | 8 × 3, float64 | 581.5 | 274.0 | 2.12× faster |
| operator.divmod | 3 elements | 600.1 | 282.5 | 2.12× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,743.0 | 7,409.7 | 2.12× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,255.0 | 1,060.0 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,974.6 | 928.1 | 2.13× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,819.0 | 7,434.2 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 362.5 | 170.3 | 2.13× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 367.8 | 172.8 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 714.1 | 335.2 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 362.9 | 170.3 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 715.2 | 335.2 | 2.13× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 349.5 | 163.8 | 2.13× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 375.3 | 175.7 | 2.14× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,605.5 | 3,093.5 | 2.14× faster |
| hypot | 3 elements | 268.9 | 125.9 | 2.14× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 604.0 | 282.8 | 2.14× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 368.0 | 172.2 | 2.14× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 348.5 | 163.0 | 2.14× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 742.6 | 346.9 | 2.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,903.5 | 889.1 | 2.14× faster |
| left shift | 1,024 elements | 525.3 | 245.3 | 2.14× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 16,752.4 | 7,823.2 | 2.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,505.5 | 5,831.5 | 2.14× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 350.8 | 163.5 | 2.15× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,956.8 | 911.3 | 2.15× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 203,297.0 | 94,635.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,443.4 | 1,136.7 | 2.15× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,653.3 | 3,090.5 | 2.15× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 16,028.0 | 7,438.5 | 2.15× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 388.0 | 180.0 | 2.16× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,227.4 | 3,816.8 | 2.16× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 494,595.0 | 229,334.5 | 2.16× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,951.2 | 6,003.8 | 2.16× faster |
| operator.floordiv | 3 elements | 281.8 | 130.6 | 2.16× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,267.3 | 3,829.2 | 2.16× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 351.0 | 162.5 | 2.16× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,547.4 | 2,566.7 | 2.16× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 580.3 | 268.3 | 2.16× faster |
| linspace: dtype=float64 | 512 samples | 3,440.0 | 1,590.0 | 2.16× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 267.8 | 123.8 | 2.16× faster |
| Output reuse: invert | 512 × 3, int64 | 429.5 | 198.5 | 2.16× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 359.2 | 166.0 | 2.16× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,647.7 | 3,071.3 | 2.16× faster |
| Column-major output: less | 16 × 8, float64, transposed | 371.2 | 171.5 | 2.16× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,675.0 | 3,082.3 | 2.17× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 325.0 | 150.0 | 2.17× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 276.3 | 127.5 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,199.9 | 2.17× faster |
| deg2rad | 3 elements | 242.2 | 111.7 | 2.17× faster |
| radians | 3 elements | 241.8 | 111.4 | 2.17× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,925.5 | 886.3 | 2.17× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,386.7 | 1,098.4 | 2.17× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 370.5 | 170.5 | 2.17× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,465.8 | 3,895.7 | 2.17× faster |
| Output reuse: sign | 512 × 3, float64 | 950.8 | 437.2 | 2.17× faster |
| Output reuse: degrees | 8 × 3, float64 | 225.2 | 103.5 | 2.18× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 398.5 | 183.0 | 2.18× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 122,235,333.4 | 56,119,716.7 | 2.18× faster |
| array | 3 elements | 234.1 | 107.4 | 2.18× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 390.0 | 2.18× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 390.0 | 2.18× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 374.0 | 171.5 | 2.18× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,265.0 | 580.0 | 2.18× faster |
| pow | 3 elements | 283.7 | 130.1 | 2.18× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 309.8 | 142.0 | 2.18× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 559.0 | 256.3 | 2.18× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 381.2 | 174.8 | 2.18× faster |
| power | 3 elements | 283.6 | 129.9 | 2.18× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 276.8 | 126.8 | 2.18× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 371.0 | 169.7 | 2.19× faster |
| Output reuse: fmax | 512 × 3, float64 | 778.8 | 356.2 | 2.19× faster |
| Arguments: interp period | 512 elements | 11,045.0 | 5,050.0 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 721.1 | 329.3 | 2.19× faster |
| full like | 1,024 elements | 884.0 | 403.5 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,529.3 | 1,154.3 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,167.6 | 989.1 | 2.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 753.5 | 343.7 | 2.19× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 263,340.0 | 120,050.7 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 745.7 | 339.8 | 2.19× faster |
| maximum | 1,024 elements | 544.5 | 248.1 | 2.19× faster |
| operator.right shift | 1,024 elements | 559.5 | 254.8 | 2.20× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 339.0 | 154.3 | 2.20× faster |
| Output reuse: fmin | 512 × 3, float64 | 778.3 | 354.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,735.8 | 1,697.0 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,540.6 | 1,153.5 | 2.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 709.4 | 321.9 | 2.20× faster |
| fmin.different | 1,024 elements | 530.7 | 240.8 | 2.20× faster |
| fromiter | 3 elements | 415.2 | 188.2 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 546.0 | 247.5 | 2.21× faster |
| rint | 3 elements | 275.5 | 124.8 | 2.21× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 727.0 | 328.9 | 2.21× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 346.5 | 156.8 | 2.21× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,562.0 | 6,127.5 | 2.21× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 396.8 | 179.3 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,530.9 | 1,141.4 | 2.22× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,564.1 | 1,155.5 | 2.22× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,539.5 | 1,143.8 | 2.22× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,947.0 | 876.8 | 2.22× faster |
| shape | 3 elements | 175.2 | 78.8 | 2.23× faster |
| integer operator.remainder | 3 elements, int64 | 280.2 | 125.8 | 2.23× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 720.3 | 323.4 | 2.23× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 730.1 | 327.3 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,175.0 | 46,239.0 | 2.23× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 670.0 | 300.0 | 2.23× faster |
| integer negative | 1,024 elements, int64 | 427.3 | 191.1 | 2.24× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,962.5 | 876.5 | 2.24× faster |
| integer divmod | 3 elements, int64 | 593.1 | 264.9 | 2.24× faster |
| result type | 3 elements | 152.2 | 67.9 | 2.24× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 549.0 | 245.0 | 2.24× faster |
| copysign | 3 elements | 302.7 | 135.0 | 2.24× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 790.2 | 352.3 | 2.24× faster |
| rint | 1,024 elements | 463.3 | 206.5 | 2.24× faster |
| shape | 1,024 elements | 175.0 | 78.0 | 2.24× faster |
| result type | 1,024 elements | 152.5 | 67.9 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| bitwise and | 1,024 elements | 487.0 | 216.4 | 2.25× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 556.6 | 247.3 | 2.25× faster |
| minimum | 3 elements | 270.4 | 120.1 | 2.25× faster |
| Array method: min | 1,024 elements | 520.6 | 231.1 | 2.25× faster |
| trunc | 3 elements | 279.5 | 124.0 | 2.25× faster |
| around.decimals | 3 elements | 1,550.2 | 687.5 | 2.25× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,329.5 | 6,795.7 | 2.26× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 557.8 | 247.3 | 2.26× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,241.8 | 993.0 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 501.7 | 222.0 | 2.26× faster |
| bitwise invert | 3 elements | 244.6 | 108.2 | 2.26× faster |
| integer subtract | 1,024 elements, int64 | 491.8 | 217.4 | 2.26× faster |
| bitwise or | 1,024 elements | 489.8 | 216.4 | 2.26× faster |
| integer negative | 3 elements, int64 | 245.4 | 108.4 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 537.5 | 237.5 | 2.26× faster |
| bitwise not | 3 elements | 244.8 | 108.0 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,993.4 | 878.9 | 2.27× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 746.1 | 328.9 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 507.2 | 223.5 | 2.27× faster |
| invert | 3 elements | 245.4 | 108.1 | 2.27× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 886.8 | 390.5 | 2.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 799.2 | 352.0 | 2.27× faster |
| concatenate | 3 elements | 461.8 | 203.0 | 2.27× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 517.5 | 227.5 | 2.27× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,313.0 | 7,171.0 | 2.27× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,022.7 | 888.7 | 2.28× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 810.9 | 356.2 | 2.28× faster |
| isfinite | 1,024 elements | 439.5 | 193.0 | 2.28× faster |
| ones like | 1,024 elements | 1,041.0 | 457.0 | 2.28× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,121.1 | 1,369.5 | 2.28× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,520.1 | 1,105.2 | 2.28× faster |
| integer absolute | 1,024 elements, int64 | 435.6 | 191.0 | 2.28× faster |
| Output reuse: radians | 8 × 3, float64 | 225.5 | 98.7 | 2.28× faster |
| maximum | 3 elements | 269.9 | 118.2 | 2.28× faster |
| operator.left shift | 1,024 elements | 541.3 | 237.0 | 2.28× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,406.1 | 4,117.6 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 705.1 | 308.6 | 2.28× faster |
| Arguments: astype dtype | 8 × 3, float64 | 236.5 | 103.5 | 2.29× faster |
| trunc | 1,024 elements | 468.5 | 205.0 | 2.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 564.8 | 246.9 | 2.29× faster |
| Arguments: transpose axes | 8 × 3, float64 | 350.2 | 153.0 | 2.29× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 560.2 | 244.5 | 2.29× faster |
| bitwise invert | 1,024 elements | 429.0 | 187.3 | 2.29× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,133.3 | 44,983.5 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 550.2 | 240.0 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,400.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,400.0 | 2.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 707.0 | 307.8 | 2.30× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,791.0 | 6,004.0 | 2.30× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 556.6 | 242.2 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 844.5 | 367.2 | 2.30× faster |
| Arguments: fromiter count | 8 Python integers | 503.0 | 218.5 | 2.30× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,060.0 | 460.0 | 2.30× faster |
| Output reuse: logical not | 8 × 3, float64 | 219.5 | 95.3 | 2.30× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 110,893.0 | 48,117.2 | 2.30× faster |
| reshape | 1,024 elements | 468.2 | 203.0 | 2.31× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.0 | 238.3 | 2.31× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,567.6 | 3,711.6 | 2.31× faster |
| invert | 1,024 elements | 431.4 | 186.9 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 793.4 | 343.4 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,167.2 | 1,370.7 | 2.31× faster |
| round.decimals | 3 elements | 1,585.7 | 686.2 | 2.31× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 413.8 | 179.0 | 2.31× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 787.9 | 340.6 | 2.31× faster |
| integer minimum | 3 elements, int64 | 265.7 | 114.8 | 2.31× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 789.8 | 341.4 | 2.31× faster |
| Array protocol: unpickle | 3 int64 elements | 2,036.9 | 880.4 | 2.31× faster |
| floor | 1,024 elements | 431.9 | 186.7 | 2.31× faster |
| integer abs | 1,024 elements, int64 | 442.6 | 191.2 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,720.7 | 1,174.2 | 2.32× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 817.5 | 352.7 | 2.32× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 260,108.7 | 112,199.8 | 2.32× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.8 | 237.5 | 2.32× faster |
| Arguments: bincount weights | 512 elements | 1,090.0 | 470.0 | 2.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,899.9 | 1,250.0 | 2.32× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 843.8 | 363.3 | 2.32× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 724.2 | 311.7 | 2.32× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 606.3 | 260.9 | 2.32× faster |
| transpose | 16 × 64 | 292.7 | 126.0 | 2.32× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,032.5 | 444.2 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 852.7 | 366.8 | 2.32× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 303.0 | 130.2 | 2.33× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,744.8 | 1,609.2 | 2.33× faster |
| signbit | 1,024 elements | 422.5 | 181.5 | 2.33× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,889.7 | 2,529.6 | 2.33× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,064.5 | 1,315.8 | 2.33× faster |
| transpose | 1 × 3 | 291.8 | 125.2 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,725.0 | 1,169.5 | 2.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 733.6 | 314.8 | 2.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.6 | 236.7 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 600.8 | 257.8 | 2.33× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,863.5 | 2,514.9 | 2.33× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 115,727.7 | 49,633.5 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 730.9 | 313.3 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 848.0 | 363.3 | 2.33× faster |
| ceil | 1,024 elements | 427.3 | 182.9 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,739.5 | 1,172.3 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,150.0 | 2.34× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 850.4 | 363.7 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,743.4 | 1,171.9 | 2.34× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 552.3 | 235.9 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,100.0 | 2.34× faster |
| logical xor | 3 elements | 266.4 | 113.8 | 2.34× faster |
| empty like | 1,024 elements | 255.3 | 109.0 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 855.1 | 364.8 | 2.34× faster |
| arange: float stop | 576 elements | 511.0 | 218.0 | 2.34× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 610.2 | 260.2 | 2.35× faster |
| Array method: max | 1,024 elements | 541.2 | 230.7 | 2.35× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 555.5 | 236.7 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 940.0 | 400.3 | 2.35× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 552.3 | 235.2 | 2.35× faster |
| integer multiply | 1,024 elements, int64 | 783.0 | 333.1 | 2.35× faster |
| bitwise not | 1,024 elements | 440.0 | 187.2 | 2.35× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 538.5 | 229.0 | 2.35× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 584.7 | 248.5 | 2.35× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,406.7 | 6,120.8 | 2.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,703.1 | 723.4 | 2.35× faster |
| Output reuse: sqrt | 8 × 3, float64 | 208.2 | 88.3 | 2.36× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 371,222.7 | 157,272.3 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 537.8 | 227.8 | 2.36× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 113,073.7 | 47,868.8 | 2.36× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 544.5 | 230.5 | 2.36× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 334.5 | 141.5 | 2.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,625.0 | 686.7 | 2.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,997.3 | 843.8 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,373.8 | 1,002.3 | 2.37× faster |
| integer maximum | 3 elements, int64 | 266.2 | 112.4 | 2.37× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 537,520.0 | 226,918.2 | 2.37× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,090.0 | 460.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,850.0 | 1,200.0 | 2.37× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,918.5 | 807.3 | 2.38× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 410,965.0 | 172,745.5 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,786.3 | 1,170.7 | 2.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 548.8 | 230.5 | 2.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 543.4 | 228.1 | 2.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 677.7 | 284.5 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,427.3 | 1,438.7 | 2.38× faster |
| integer absolute | 3 elements, int64 | 246.3 | 103.4 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,099.9 | 1,300.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 605.5 | 253.9 | 2.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 662.5 | 277.7 | 2.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,462.3 | 5,211.2 | 2.39× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 342.0 | 143.0 | 2.39× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,362.5 | 1,405.5 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,699.9 | 2,800.0 | 2.39× faster |
| integer abs | 3 elements, int64 | 247.3 | 103.3 | 2.39× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 747.7 | 311.7 | 2.40× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 318.0 | 132.5 | 2.40× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 555.1 | 231.2 | 2.40× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,374.8 | 1,404.0 | 2.40× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,553.0 | 1,475.3 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 752.7 | 312.5 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,395.7 | 994.5 | 2.41× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 557.4 | 231.2 | 2.41× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 584.2 | 242.3 | 2.41× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 558.2 | 231.2 | 2.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,720.0 | 6,510.0 | 2.41× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 560.5 | 232.0 | 2.42× faster |
| prod | 1,024 elements | 2,161.7 | 893.7 | 2.42× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 559.4 | 231.2 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 522.5 | 216.0 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.5 | 274.6 | 2.42× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,569.0 | 6,845.3 | 2.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 972.0 | 401.5 | 2.42× faster |
| unravel index | 3 elements | 536.8 | 221.5 | 2.42× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 625.4 | 257.8 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.0 | 277.3 | 2.43× faster |
| Output reuse: vecdot | 8 × 3, float64 | 545.8 | 224.7 | 2.43× faster |
| fmin | 3 elements | 315.3 | 129.7 | 2.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,795.0 | 6,500.0 | 2.43× faster |
| integer equal | 1,024 elements, int64 | 450.6 | 185.3 | 2.43× faster |
| fmax | 3 elements | 313.8 | 129.0 | 2.43× faster |
| sqrt | 3 elements | 239.9 | 98.6 | 2.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 561.7 | 230.9 | 2.43× faster |
| integer greater | 1,024 elements, int64 | 450.9 | 185.3 | 2.43× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 25,552.2 | 10,496.3 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,150.0 | 2.43× faster |
| Output reuse: floor | 8 × 3, float64 | 213.8 | 87.7 | 2.44× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,931.7 | 2,435.0 | 2.44× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,539.5 | 1,862.2 | 2.44× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,820.5 | 2,387.2 | 2.44× faster |
| linspace: retstep=True | 512 samples | 3,220.0 | 1,320.0 | 2.44× faster |
| operator.xor | 1,024 elements | 500.3 | 205.0 | 2.44× faster |
| bincount | 3 elements | 292.2 | 119.8 | 2.44× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 554.0 | 227.0 | 2.44× faster |
| bitwise xor | 1,024 elements | 526.9 | 215.9 | 2.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,030.0 | 6,560.0 | 2.44× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,100.0 | 450.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 924.6 | 378.1 | 2.45× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,068.5 | 3,298.5 | 2.45× faster |
| Output reuse: add | 512 × 3, float64 | 603.7 | 246.8 | 2.45× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 546.9 | 223.4 | 2.45× faster |
| Output reuse: sum | 512 × 3, float64 | 4,035.0 | 1,644.0 | 2.45× faster |
| integer less equal | 1,024 elements, int64 | 452.5 | 184.4 | 2.45× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 657.8 | 268.0 | 2.45× faster |
| fabs | 3 elements | 280.0 | 114.0 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 718.4 | 292.2 | 2.46× faster |
| Output reuse: sign | 8 × 3, float64 | 222.8 | 90.5 | 2.46× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 559.8 | 227.3 | 2.46× faster |
| operator.divmod | 1,024 elements | 1,956.5 | 793.9 | 2.46× faster |
| around.decimals | 1,024 elements | 2,220.5 | 900.5 | 2.47× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 553.1 | 224.2 | 2.47× faster |
| sign | 3 elements | 249.4 | 101.1 | 2.47× faster |
| where | 1,024 elements | 1,141.3 | 462.2 | 2.47× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,943.7 | 787.0 | 2.47× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 509.9 | 206.4 | 2.47× faster |
| Output reuse: ceil | 8 × 3, float64 | 212.8 | 86.0 | 2.47× faster |
| Array protocol: pickle | 3 int64 elements | 3,179.4 | 1,285.2 | 2.47× faster |
| integer operator.subtract | 1,024 elements, int64 | 507.9 | 205.3 | 2.47× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,962.2 | 44,034.7 | 2.47× faster |
| Output reuse: Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 103,029.0 | 41,620.5 | 2.48× faster |
| frombuffer.offset | 1,024 elements | 345.7 | 139.5 | 2.48× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,524.8 | 1,422.0 | 2.48× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 658.6 | 265.6 | 2.48× faster |
| count nonzero | 3 elements | 230.0 | 92.8 | 2.48× faster |
| positive | 3 elements | 245.6 | 99.0 | 2.48× faster |
| round.decimals | 1,024 elements | 2,207.0 | 889.7 | 2.48× faster |
| integer less | 1,024 elements, int64 | 458.8 | 184.9 | 2.48× faster |
| negative | 3 elements | 250.3 | 100.8 | 2.48× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 543.7 | 218.7 | 2.49× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,840.0 | 740.0 | 2.49× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,624.8 | 1,457.5 | 2.49× faster |
| frombuffer.offset | 3 elements | 345.8 | 139.0 | 2.49× faster |
| integer greater equal | 1,024 elements, int64 | 459.5 | 184.6 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 541.8 | 217.5 | 2.49× faster |
| Output reuse: rint | 8 × 3, float64 | 208.0 | 83.5 | 2.49× faster |
| integer positive | 1,024 elements, int64 | 465.5 | 186.8 | 2.49× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,238.8 | 3,304.1 | 2.49× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,192.5 | 2,482.7 | 2.49× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,320.0 | 930.0 | 2.49× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 515.4 | 206.4 | 2.50× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,050.0 | 420.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 200.0 | 2.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,250.0 | 500.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 675.4 | 269.9 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,860.9 | 1,143.4 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 549.5 | 219.5 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,857.4 | 1,141.4 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 543.8 | 217.2 | 2.50× faster |
| 3D vector absolute value | pre-existing rows | 248.5 | 99.3 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,854.3 | 1,139.8 | 2.50× faster |
| Output reuse: multiply | 512 × 3, float64 | 603.0 | 240.8 | 2.50× faster |
| integer positive | 3 elements, int64 | 246.7 | 98.5 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 714.8 | 285.2 | 2.51× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,860.5 | 1,141.0 | 2.51× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 726.5 | 289.3 | 2.51× faster |
| integer operator.multiply | 1,024 elements, int64 | 806.9 | 321.2 | 2.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 458.8 | 182.6 | 2.51× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,671.3 | 1,858.5 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 728.5 | 289.8 | 2.51× faster |
| mod | 1,024 elements | 7,494.8 | 2,979.7 | 2.52× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,566.8 | 1,417.8 | 2.52× faster |
| absolute | 3 elements | 250.1 | 99.2 | 2.52× faster |
| integer operator.positive | 1,024 elements, int64 | 451.0 | 178.9 | 2.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,150.0 | 2.52× faster |
| divide | 3 elements | 261.2 | 103.5 | 2.52× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 552.3 | 218.7 | 2.53× faster |
| true divide | 3 elements | 260.9 | 103.3 | 2.53× faster |
| abs | 3 elements | 251.3 | 99.4 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 550.5 | 217.8 | 2.53× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 16,982.7 | 6,716.8 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,969.1 | 1,173.8 | 2.53× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 549.6 | 217.2 | 2.53× faster |
| floor divide | 3 elements | 291.4 | 115.1 | 2.53× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 553.9 | 218.7 | 2.53× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,988.3 | 1,180.1 | 2.53× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 387.5 | 153.0 | 2.53× faster |
| remainder | 1,024 elements | 7,508.6 | 2,961.2 | 2.54× faster |
| integer divmod | 1,024 elements, int64 | 1,953.3 | 770.1 | 2.54× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,746.9 | 1,476.7 | 2.54× faster |
| 2D vector absolute value | pre-existing rows | 249.1 | 98.2 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,988.3 | 1,175.8 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 4,600.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 612.5 | 240.6 | 2.55× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 614.8 | 241.4 | 2.55× faster |
| isclose | 1,024 elements | 10,927.7 | 4,290.0 | 2.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.7 | 264.1 | 2.55× faster |
| Output reuse: concatenate | 8 × 3, float64 | 542.8 | 213.0 | 2.55× faster |
| linspace: dtype=bool | 512 samples | 3,950.0 | 1,550.0 | 2.55× faster |
| integer operator.invert | 1,024 elements, int64 | 450.0 | 176.5 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,982.4 | 1,169.5 | 2.55× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,553.5 | 6,096.5 | 2.55× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,259.0 | 42,407.3 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,534.0 | 992.6 | 2.55× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 616.4 | 241.4 | 2.55× faster |
| Output reuse: subtract | 512 × 3, float64 | 613.8 | 240.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,921.5 | 1,142.2 | 2.56× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,047.0 | 800.2 | 2.56× faster |
| integer operator.negative | 1,024 elements, int64 | 465.3 | 181.9 | 2.56× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 618.0 | 241.4 | 2.56× faster |
| Output reuse: negative | 8 × 3, float64 | 218.3 | 85.3 | 2.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,730.9 | 675.8 | 2.56× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 614.5 | 239.8 | 2.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 754.7 | 294.5 | 2.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 664.8 | 259.4 | 2.56× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 861.5 | 335.7 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 716.8 | 279.3 | 2.57× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,275.5 | 1,276.2 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 664.1 | 258.6 | 2.57× faster |
| logical or | 3 elements | 284.6 | 110.8 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,025.8 | 1,177.3 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 4,550.0 | 2.57× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,940.7 | 754.5 | 2.57× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,248.2 | 3,205.1 | 2.57× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,125.5 | 825.5 | 2.57× faster |
| logical not | 3 elements | 248.3 | 96.3 | 2.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,700.1 | 2,600.0 | 2.58× faster |
| bool | scalar 1,024 | 198.7 | 77.0 | 2.58× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,218.0 | 39,986.0 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 665.8 | 257.7 | 2.58× faster |
| bool | scalar 3 | 200.3 | 77.5 | 2.58× faster |
| Output reuse: isinf | 8 × 3, float64 | 217.8 | 84.3 | 2.58× faster |
| arange | 1,024 elements | 517.7 | 200.2 | 2.59× faster |
| atleast 1d | 1,024 elements | 233.0 | 90.0 | 2.59× faster |
| atleast 1d | 3 elements | 233.8 | 90.3 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,150.0 | 4,300.0 | 2.59× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 547.3 | 210.9 | 2.59× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,560.2 | 5,221.9 | 2.60× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,336.8 | 1,670.0 | 2.60× faster |
| Output reuse: isnan | 8 × 3, float64 | 217.5 | 83.8 | 2.60× faster |
| Output reuse: signbit | 8 × 3, float64 | 211.7 | 81.5 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.3 | 241.4 | 2.60× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,355.7 | 1,675.7 | 2.60× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 450.0 | 2.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 554.7 | 213.3 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 623.8 | 239.8 | 2.60× faster |
| Output reuse: positive | 8 × 3, float64 | 217.2 | 83.5 | 2.60× faster |
| Output reuse: isfinite | 8 × 3, float64 | 217.2 | 83.5 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 622.3 | 239.1 | 2.60× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,500.4 | 3,265.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 622.7 | 239.1 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 623.0 | 239.1 | 2.61× faster |
| subtract | 3 elements | 265.6 | 101.9 | 2.61× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 252.2 | 96.6 | 2.61× faster |
| Arguments: tobytes order | 8 × 3, float64 | 255.7 | 98.0 | 2.61× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 276,891.3 | 106,062.2 | 2.61× faster |
| integer operator.power | 1,024 elements, int64 | 1,333.2 | 510.3 | 2.61× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,360.3 | 1,668.7 | 2.61× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 559.4 | 214.1 | 2.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| integer operator.invert | 3 elements, int64 | 258.3 | 98.7 | 2.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,636.7 | 5,207.4 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,644.5 | 5,208.6 | 2.62× faster |
| normalize | 1,024 elements | 1,976.7 | 754.4 | 2.62× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,344.1 | 894.5 | 2.62× faster |
| add | 3 elements | 265.8 | 101.4 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.9 | 239.8 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 128,813.2 | 49,064.5 | 2.63× faster |
| integer operator.negative | 3 elements, int64 | 261.2 | 99.4 | 2.63× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.2 | 213.3 | 2.63× faster |
| floor | 3 elements | 247.4 | 94.2 | 2.63× faster |
| reshape | 3 elements | 486.7 | 185.2 | 2.63× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 629.7 | 239.5 | 2.63× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 671.9 | 255.5 | 2.63× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,630.0 | 1,000.0 | 2.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 728.5 | 276.6 | 2.63× faster |
| integer floor divide | 1,024 elements, int64 | 1,433.1 | 543.5 | 2.64× faster |
| integer not equal | 1,024 elements, int64 | 486.0 | 184.3 | 2.64× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 120,782.0 | 45,788.0 | 2.64× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 401.0 | 152.0 | 2.64× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,770.3 | 1,429.0 | 2.64× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 559.0 | 211.7 | 2.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 562.1 | 212.9 | 2.64× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 121,189.0 | 45,867.8 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,550.0 | 2,100.0 | 2.64× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,021.1 | 1,143.0 | 2.64× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 109,517.5 | 41,412.5 | 2.64× faster |
| Arguments: bincount weights | 8 elements | 377.0 | 142.5 | 2.65× faster |
| Output reuse: abs | 8 × 3, float64 | 223.0 | 84.3 | 2.65× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 559.4 | 211.3 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,650.0 | 4,400.0 | 2.65× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 547.0 | 206.5 | 2.65× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 562.5 | 212.1 | 2.65× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,309.5 | 870.7 | 2.65× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,621.8 | 1,365.2 | 2.65× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,270.3 | 10,277.8 | 2.65× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,246.0 | 1,977.0 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,037.1 | 1,143.7 | 2.66× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,348.0 | 1,637.3 | 2.66× faster |
| Output reuse: invert | 8 × 3, int64 | 212.5 | 80.0 | 2.66× faster |
| fliplr | 1,024 elements | 285.7 | 107.5 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,037.9 | 1,142.6 | 2.66× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,478.8 | 1,308.0 | 2.66× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 1,989.1 | 747.7 | 2.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,036.7 | 1,141.4 | 2.66× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 559.8 | 210.2 | 2.66× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 403.7 | 151.5 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 560.2 | 210.2 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,599.9 | 2,100.0 | 2.67× faster |
| fliplr | 3 elements | 286.0 | 107.3 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| integer remainder | 1,024 elements, int64 | 1,411.4 | 529.3 | 2.67× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,478.8 | 928.0 | 2.67× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 120,936.5 | 45,244.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 557.8 | 208.6 | 2.67× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,915.0 | 1,090.0 | 2.67× faster |
| integer operator.equal | 1,024 elements, int64 | 460.9 | 172.3 | 2.68× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 564.5 | 210.9 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,055.5 | 1,141.4 | 2.68× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 284,291.0 | 106,101.5 | 2.68× faster |
| sign | 1,024 elements | 960.0 | 358.2 | 2.68× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,608.7 | 1,719.3 | 2.68× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 473.4 | 176.6 | 2.68× faster |
| linspace: dtype=int64 | 512 samples | 4,265.0 | 1,590.0 | 2.68× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,284.5 | 851.3 | 2.68× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,543.0 | 1,319.3 | 2.69× faster |
| Array method: all | 1,024 elements | 1,167.3 | 434.4 | 2.69× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 559.4 | 207.8 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,299.9 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 360.0 | 2.69× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 604.3 | 224.2 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 562.5 | 208.6 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 918.8 | 340.6 | 2.70× faster |
| integer equal | 3 elements, int64 | 266.2 | 98.7 | 2.70× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 634.4 | 235.2 | 2.70× faster |
| integer less | 3 elements, int64 | 266.1 | 98.6 | 2.70× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,504.5 | 924.5 | 2.71× faster |
| integer greater | 3 elements, int64 | 268.0 | 98.9 | 2.71× faster |
| integer greater equal | 3 elements, int64 | 267.2 | 98.6 | 2.71× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 489.5 | 180.5 | 2.71× faster |
| integer less equal | 3 elements, int64 | 271.7 | 100.1 | 2.71× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,499.2 | 921.1 | 2.71× faster |
| concatenate | 1,024 elements | 1,025.0 | 377.7 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 479.7 | 176.6 | 2.72× faster |
| fmin.different | 3 elements | 290.7 | 107.0 | 2.72× faster |
| integer mod | 1,024 elements, int64 | 1,451.4 | 534.0 | 2.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 467.1 | 171.9 | 2.72× faster |
| less | 3 elements | 271.2 | 99.7 | 2.72× faster |
| integer not equal | 3 elements, int64 | 268.1 | 98.6 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,600.0 | 2.72× faster |
| ceil | 3 elements | 246.3 | 90.4 | 2.72× faster |
| greater | 3 elements | 273.2 | 100.3 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 619.5 | 227.3 | 2.73× faster |
| unravel index | 1,024 elements | 1,911.8 | 701.5 | 2.73× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 294,024.8 | 107,839.8 | 2.73× faster |
| bitwise and | 3 elements | 267.6 | 98.1 | 2.73× faster |
| bitwise xor | 3 elements | 267.5 | 98.0 | 2.73× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,010.0 | 370.0 | 2.73× faster |
| integer power | 3 elements, int64 | 265.0 | 97.1 | 2.73× faster |
| Output reuse: trunc | 8 × 3, float64 | 213.2 | 78.0 | 2.73× faster |
| integer operator.greater | 1,024 elements, int64 | 471.0 | 172.2 | 2.73× faster |
| equal | 3 elements | 273.8 | 100.0 | 2.74× faster |
| diagonal | 32 × 32 | 492.5 | 179.7 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,800.1 | 5,400.0 | 2.74× faster |
| diagonal | 1 × 3 | 492.0 | 179.5 | 2.74× faster |
| not equal | 3 elements | 273.6 | 99.8 | 2.74× faster |
| less equal | 3 elements | 274.7 | 100.1 | 2.74× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,532.5 | 1,652.0 | 2.74× faster |
| integer pow | 3 elements, int64 | 266.6 | 97.1 | 2.74× faster |
| left shift | 3 elements | 264.3 | 96.2 | 2.75× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,107.2 | 1,859.0 | 2.75× faster |
| arange | 3 elements | 308.6 | 112.3 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,850.0 | 5,400.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 601.7 | 218.7 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 5,450.0 | 2.75× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,331.5 | 1,935.3 | 2.75× faster |
| integer operator.absolute | 3 elements, int64 | 260.8 | 94.6 | 2.76× faster |
| integer multiply | 3 elements, int64 | 266.0 | 96.5 | 2.76× faster |
| integer subtract | 3 elements, int64 | 267.7 | 97.1 | 2.76× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 10,595.8 | 3,841.9 | 2.76× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 616.4 | 223.4 | 2.76× faster |
| bitwise or | 3 elements | 271.1 | 98.2 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,799.9 | 2,100.0 | 2.76× faster |
| multiply | 3 elements | 277.2 | 100.4 | 2.76× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,329.0 | 1,203.8 | 2.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,199.6 | 794.5 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,059.4 | 743.8 | 2.77× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,583.5 | 1,655.2 | 2.77× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,989.2 | 1,439.0 | 2.77× faster |
| integer operator.greater equal | 1,024 elements, int64 | 477.3 | 172.1 | 2.77× faster |
| operator.floordiv | 1,024 elements | 1,447.3 | 521.7 | 2.77× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 120,798.8 | 43,543.0 | 2.77× faster |
| right shift | 3 elements | 265.1 | 95.6 | 2.77× faster |
| greater equal | 3 elements | 277.0 | 99.8 | 2.78× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,191.2 | 1,870.5 | 2.78× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,585.7 | 1,652.0 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 5,399.9 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 5,650.0 | 2.78× faster |
| copy | 1,024 elements | 542.5 | 195.0 | 2.78× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,491.3 | 1,972.8 | 2.78× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 3,700.0 | 2.78× faster |
| integer add | 3 elements, int64 | 273.2 | 98.1 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,600.0 | 5,600.0 | 2.79× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,340.8 | 2,984.2 | 2.80× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 250.0 | 2.80× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 999.9 | 2.80× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 126,957.2 | 45,325.8 | 2.80× faster |
| atleast 2d | 1,024 elements | 414.7 | 148.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,700.0 | 5,600.0 | 2.80× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,061.5 | 3,943.7 | 2.80× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,350.5 | 1,194.2 | 2.81× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,925.0 | 686.0 | 2.81× faster |
| atleast 2d | 3 elements | 416.2 | 148.3 | 2.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,511.7 | 894.5 | 2.81× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 5,282.3 | 1,881.0 | 2.81× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,400.1 | 3,699.9 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 671.5 | 238.7 | 2.81× faster |
| sum method: out | 8 × 4 × 3, float64 | 985.0 | 350.0 | 2.81× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,424.8 | 506.2 | 2.81× faster |
| Array method: min | 3 elements | 411.0 | 145.9 | 2.82× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,522.2 | 1,605.2 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 5,600.0 | 2.82× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,338.7 | 46,546.3 | 2.82× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,260.5 | 46,494.8 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 849.9 | 2.82× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,262.5 | 5,403.3 | 2.82× faster |
| nonzero | 3 elements | 412.5 | 146.0 | 2.83× faster |
| Array method: max | 3 elements | 406.4 | 143.8 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 611.7 | 216.4 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.5 | 239.8 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 670.3 | 236.7 | 2.83× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,961.5 | 1,751.0 | 2.83× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,008.5 | 1,060.7 | 2.84× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 596.5 | 210.3 | 2.84× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,323.8 | 1,876.3 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 668.7 | 235.5 | 2.84× faster |
| flip | 1,024 elements | 358.0 | 125.8 | 2.85× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,236.7 | 1,839.3 | 2.85× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,127.5 | 45,982.3 | 2.85× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 668.7 | 234.4 | 2.85× faster |
| 2D vector unary plus | pre-existing rows | 257.7 | 90.3 | 2.85× faster |
| flip | 3 elements | 361.0 | 126.5 | 2.85× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 673.4 | 235.9 | 2.85× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 132,065.5 | 46,245.7 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| where(condition): 2d | 512 × 2 | 4,345.0 | 1,520.0 | 2.86× faster |
| Output reuse: fabs | 8 × 3, float64 | 238.8 | 83.5 | 2.86× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 556.9 | 194.8 | 2.86× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 261.0 | 91.2 | 2.86× faster |
| matmul | 1,024 elements | 933.1 | 326.2 | 2.86× faster |
| 3D vector unary plus | pre-existing rows | 259.2 | 90.5 | 2.86× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,615.8 | 1,610.5 | 2.87× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 674.6 | 235.2 | 2.87× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 638.0 | 222.2 | 2.87× faster |
| integer operator.not equal | 1,024 elements, int64 | 494.7 | 172.3 | 2.87× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.0 | 237.5 | 2.87× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 676.6 | 235.5 | 2.87× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.3 | 236.3 | 2.87× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.7 | 236.3 | 2.88× faster |
| integer operator.less | 1,024 elements, int64 | 496.8 | 172.6 | 2.88× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,469.0 | 35,591.0 | 2.88× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,563.5 | 1,584.2 | 2.88× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,125.5 | 1,779.2 | 2.88× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,486.3 | 863.0 | 2.88× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,577.0 | 1,588.5 | 2.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,400.0 | 2.88× faster |
| integer operator.positive | 3 elements, int64 | 260.4 | 90.3 | 2.88× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 648.7 | 225.0 | 2.88× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,662.2 | 1,616.5 | 2.88× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,260.0 | 1,130.0 | 2.88× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 132,985.0 | 46,080.8 | 2.89× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,022.5 | 700.8 | 2.89× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,036.5 | 705.2 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,476.0 | 856.8 | 2.89× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,122.7 | 1,080.3 | 2.89× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,965.2 | 1,717.0 | 2.89× faster |
| 3D vector negation | pre-existing rows | 263.8 | 91.2 | 2.89× faster |
| diag | 32 elements | 1,032.3 | 356.2 | 2.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 693.0 | 239.1 | 2.90× faster |
| allclose | 1,024 elements | 12,229.0 | 4,216.5 | 2.90× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,120.7 | 1,765.5 | 2.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 560.1 | 193.1 | 2.90× faster |
| Output reuse: right shift | 512 × 3, int64 | 645.5 | 222.2 | 2.90× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,114.3 | 1,760.5 | 2.90× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 175,018.8 | 60,185.5 | 2.91× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,036.3 | 700.0 | 2.91× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.0 | 217.2 | 2.91× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 687.1 | 235.9 | 2.91× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,043.8 | 700.0 | 2.92× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,100.2 | 1,746.5 | 2.92× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 705.5 | 241.4 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 649.9 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,312.5 | 1,133.0 | 2.92× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 576.1 | 196.9 | 2.93× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 275,621.5 | 94,139.5 | 2.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,427.5 | 487.5 | 2.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,071.9 | 707.0 | 2.93× faster |
| Output reuse: left shift | 512 × 3, int64 | 653.5 | 223.0 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 4,400.0 | 2.93× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 656.7 | 224.0 | 2.93× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,843.8 | 59,489.0 | 2.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,971.9 | 670.3 | 2.94× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,234.2 | 3,472.2 | 2.95× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,198.5 | 7,531.3 | 2.95× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 325,968.2 | 110,560.0 | 2.95× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,196.3 | 10,238.5 | 2.95× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,359.3 | 1,478.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 4,300.0 | 2.95× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,074.9 | 1,379.1 | 2.95× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,232.8 | 1,093.8 | 2.96× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 693.2 | 234.5 | 2.96× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,787.3 | 5,677.0 | 2.96× faster |
| squeeze | 1 × 3 | 285.5 | 96.5 | 2.96× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,354.2 | 1,471.3 | 2.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,145.7 | 725.0 | 2.96× faster |
| linspace: endpoint=False | 512 samples | 3,020.0 | 1,020.0 | 2.96× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 555.5 | 187.4 | 2.96× faster |
| integer pow | 1,024 elements, int64 | 1,381.7 | 465.9 | 2.97× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,841.3 | 3,655.8 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,050.0 | 4,399.9 | 2.97× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 711.7 | 239.8 | 2.97× faster |
| sort | 3 elements, non-monotonic | 616.5 | 207.5 | 2.97× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 669.7 | 225.0 | 2.98× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,958.3 | 993.5 | 2.98× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,164.0 | 1,734.2 | 2.98× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,433.5 | 817.0 | 2.98× faster |
| 2D vector addition | indexed row, tuple as right operand | 575.5 | 193.2 | 2.98× faster |
| mod | 3 elements | 287.6 | 96.5 | 2.98× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 274,347.2 | 92,086.5 | 2.98× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,008.5 | 1,680.2 | 2.98× faster |
| remainder | 3 elements | 287.4 | 96.3 | 2.98× faster |
| isclose | 128 × 128, strided int64, broadcast column | 51,054.5 | 17,106.8 | 2.98× faster |
| Output reuse: fmax | 8 × 3, float64 | 375.8 | 125.7 | 2.99× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 129,737.2 | 43,393.3 | 2.99× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 558.6 | 186.7 | 2.99× faster |
| 2D vector negation | pre-existing rows | 269.1 | 89.9 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 407.0 | 135.9 | 2.99× faster |
| integer power | 1,024 elements, int64 | 1,375.7 | 459.1 | 3.00× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 283,590.7 | 94,622.3 | 3.00× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,287.3 | 2,762.9 | 3.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 563.6 | 187.9 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 899.9 | 300.0 | 3.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 4,200.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.1 | 2,200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 200.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,332.5 | 7,442.5 | 3.00× faster |
| int64 | scalar 3 | 225.2 | 75.0 | 3.00× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,429.9 | 3,472.2 | 3.00× faster |
| 3D vector addition | indexed row, tuple as right operand | 580.5 | 193.1 | 3.01× faster |
| intp | scalar 3 | 225.5 | 75.0 | 3.01× faster |
| intp | scalar 1,024 | 225.5 | 75.0 | 3.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,428.7 | 475.0 | 3.01× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,044.5 | 1,676.5 | 3.01× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.6 | 1,094.1 | 3.01× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 552.8 | 183.5 | 3.01× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 586.2 | 194.5 | 3.01× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 558.6 | 185.2 | 3.02× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,415.3 | 1,463.0 | 3.02× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,285.7 | 4,401.5 | 3.02× faster |
| column stack | 3 elements | 1,351.7 | 447.5 | 3.02× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 278,837.3 | 92,224.0 | 3.02× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,310.3 | 4,399.8 | 3.03× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 28,192.3 | 9,316.3 | 3.03× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 279,844.2 | 92,322.0 | 3.03× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 688.7 | 227.0 | 3.03× faster |
| Array method: any | 3 elements | 777.0 | 256.0 | 3.04× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 403.1 | 132.8 | 3.04× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 334,475.5 | 110,172.5 | 3.04× faster |
| 3D vector addition | indexed row, tuple as left operand | 568.7 | 187.3 | 3.04× faster |
| int64 | scalar 1,024 | 227.7 | 75.0 | 3.04× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 688.7 | 226.6 | 3.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 576.0 | 189.5 | 3.04× faster |
| clip | 1,024 elements | 1,970.2 | 647.8 | 3.04× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 554.8 | 182.4 | 3.04× faster |
| 2D vector addition | indexed row, tuple as left operand | 565.5 | 185.8 | 3.04× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 577.6 | 189.8 | 3.04× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 404.3 | 132.8 | 3.04× faster |
| linalg.norm | 1,024 elements | 1,251.3 | 410.8 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,399.9 | 2,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,399.9 | 2,100.0 | 3.05× faster |
| Output reuse: remainder | 8 × 3, float64 | 587.5 | 192.8 | 3.05× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 1,000.0 | 3.05× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 274,429.0 | 89,896.5 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,099.2 | 687.5 | 3.05× faster |
| Output reuse: divide | 8 × 3, float64 | 365.0 | 119.5 | 3.05× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| Array method: sum | 1,024 elements | 612.1 | 200.3 | 3.06× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,159.3 | 8,554.0 | 3.06× faster |
| Array method: astype | 1,024 elements | 653.5 | 213.6 | 3.06× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 282,403.0 | 92,269.3 | 3.06× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,450.0 | 800.0 | 3.06× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,750.1 | 2,200.0 | 3.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,109.4 | 687.5 | 3.07× faster |
| eye | 32 × 32 | 1,078.8 | 351.5 | 3.07× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 4,997.5 | 1,625.2 | 3.07× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 13,653.5 | 4,439.5 | 3.08× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 286,756.0 | 93,236.5 | 3.08× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 283,919.2 | 92,302.5 | 3.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 13,641.4 | 4,434.8 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,850.0 | 1,900.0 | 3.08× faster |
| Output reuse: fmin | 8 × 3, float64 | 376.2 | 122.0 | 3.08× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,033.7 | 1,307.8 | 3.08× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,021.7 | 1,303.3 | 3.09× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 340,617.3 | 110,327.0 | 3.09× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 559.8 | 181.3 | 3.09× faster |
| count nonzero | 128 values, packed bool | 207.0 | 67.0 | 3.09× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,506.5 | 2,753.0 | 3.09× faster |
| random.rand | 1,024 elements | 3,823.0 | 1,237.3 | 3.09× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 333,699.3 | 107,906.0 | 3.09× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,110.0 | 682.2 | 3.09× faster |
| Arguments: index tuple | 512 × 3, float64 | 960.0 | 310.0 | 3.10× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 579.3 | 186.7 | 3.10× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 342,880.5 | 110,513.5 | 3.10× faster |
| Output reuse: add | 8 × 3, float64 | 374.8 | 120.8 | 3.10× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,645.0 | 530.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,900.0 | 3.11× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 575.0 | 185.1 | 3.11× faster |
| diag | 3 elements | 795.3 | 256.0 | 3.11× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,763.5 | 567.2 | 3.11× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 817.0 | 262.5 | 3.11× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,202.1 | 6,165.4 | 3.11× faster |
| eye | 2 × 2 | 757.7 | 243.0 | 3.12× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,059.5 | 659.8 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,250.0 | 2,000.0 | 3.12× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 14,864.5 | 4,749.5 | 3.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,950.0 | 1,900.0 | 3.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,407.0 | 1,087.5 | 3.13× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,503.2 | 2,713.2 | 3.13× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 337,787.5 | 107,754.0 | 3.13× faster |
| squared distance | 1,024 elements | 1,402.1 | 447.2 | 3.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,945.7 | 939.1 | 3.14× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,352.5 | 6,167.7 | 3.14× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 13,937.9 | 4,440.2 | 3.14× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,774.2 | 565.0 | 3.14× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,762.2 | 560.7 | 3.14× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 350.0 | 3.14× faster |
| Arguments: reshape copy | 8 × 3, float64 | 695.8 | 221.0 | 3.15× faster |
| arange: float dtype | 576 elements | 496.0 | 157.5 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,299.9 | 2,000.0 | 3.15× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 458.8 | 145.5 | 3.15× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,634.8 | 3,051.0 | 3.16× faster |
| Array method: prod | 3 elements | 481.8 | 152.5 | 3.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,950.0 | 2,200.0 | 3.16× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 113,607.5 | 35,939.5 | 3.16× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,264.7 | 2,614.5 | 3.16× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 340,279.0 | 107,589.5 | 3.16× faster |
| copy | 3 elements | 337.8 | 106.7 | 3.16× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,479.5 | 781.0 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,350.0 | 2,000.0 | 3.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,700.0 | 4,000.0 | 3.18× faster |
| logical and | 1,024 elements | 1,043.9 | 328.6 | 3.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 1,699.9 | 3.18× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,040.0 | 641.8 | 3.18× faster |
| floor divide | 1,024 elements | 7,506.7 | 2,360.4 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,499.9 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 557.0 | 175.0 | 3.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,025.8 | 636.3 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 4,900.0 | 3.18× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 836.7 | 262.7 | 3.18× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,487.7 | 2,664.2 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,699.9 | 2,100.0 | 3.19× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,125.4 | 1,606.4 | 3.19× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 624.7 | 195.8 | 3.19× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,543.3 | 795.7 | 3.20× faster |
| outer | 1,024 elements | 7,266.5 | 2,273.3 | 3.20× faster |
| matmul | 3 elements | 499.6 | 156.2 | 3.20× faster |
| 3D vector subtraction | pre-existing rows | 282.8 | 88.4 | 3.20× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 960.0 | 300.0 | 3.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,800.0 | 4,000.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 250.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 250.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 800.0 | 249.9 | 3.20× faster |
| repeat | 1,024 elements | 1,679.2 | 524.5 | 3.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 740.0 | 3.20× faster |
| greater | 1,024 elements | 598.8 | 186.8 | 3.21× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,546.5 | 1,417.8 | 3.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 720.0 | 3.21× faster |
| greater equal | 1,024 elements | 596.5 | 185.9 | 3.21× faster |
| 3D vector component-wise division | pre-existing rows | 279.5 | 87.0 | 3.21× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 9,506.5 | 2,958.5 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,750.0 | 4,900.0 | 3.21× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 104,812.3 | 32,574.5 | 3.22× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 456.2 | 141.7 | 3.22× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 112,634.7 | 34,987.8 | 3.22× faster |
| less equal | 1,024 elements | 602.2 | 186.8 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,150.0 | 4,700.0 | 3.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,000.0 | 3.22× faster |
| column stack | 1,024 elements | 2,409.8 | 745.8 | 3.23× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 463.8 | 143.5 | 3.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 4,950.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,200.0 | 4,700.0 | 3.23× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 462.5 | 143.0 | 3.23× faster |
| not equal | 1,024 elements | 600.2 | 185.5 | 3.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,499.9 | 1,700.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,499.9 | 1,700.0 | 3.24× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,292.3 | 1,017.5 | 3.24× faster |
| less | 1,024 elements | 598.7 | 185.0 | 3.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,950.0 | 4,000.0 | 3.24× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,140.0 | 2,205.0 | 3.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 741.4 | 228.9 | 3.24× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 838.2 | 258.5 | 3.24× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 1,850.0 | 3.24× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,308.2 | 31,853.5 | 3.24× faster |
| equal | 1,024 elements | 604.7 | 186.4 | 3.24× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,534.0 | 1,396.0 | 3.25× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,560.0 | 31,576.2 | 3.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 3,999.9 | 3.25× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,660.7 | 59,874.0 | 3.25× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 112,155.5 | 34,456.2 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 4,700.0 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 4,700.0 | 3.26× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,430.0 | 1,360.0 | 3.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,207.0 | 677.3 | 3.26× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 112,163.2 | 34,410.3 | 3.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,300.0 | 5,000.0 | 3.26× faster |
| 3D vector component-wise multiplication | pre-existing rows | 284.5 | 87.2 | 3.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 373.5 | 114.5 | 3.26× faster |
| 3D vector addition | pre-existing rows | 284.5 | 87.2 | 3.26× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 741.8 | 227.3 | 3.26× faster |
| operator.left shift | 3 elements | 282.8 | 86.6 | 3.26× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 332,068.2 | 101,710.5 | 3.26× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,303.2 | 60,117.2 | 3.27× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,008.0 | 60,295.0 | 3.27× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,354.5 | 1,025.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.1 | 2,200.0 | 3.27× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.1 | 3,300.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.1 | 2,200.0 | 3.27× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 560.2 | 171.1 | 3.27× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,020.2 | 3,366.0 | 3.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,100.0 | 4,000.0 | 3.27× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 255,937.2 | 78,119.0 | 3.28× faster |
| Arguments: index tuple | 8 × 3, float64 | 945.5 | 288.5 | 3.28× faster |
| 2D vector addition | existing row, tuple as right operand | 463.3 | 141.2 | 3.28× faster |
| integer operator.bitwise or | 3 elements, int64 | 284.1 | 86.6 | 3.28× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,763.5 | 34,053.7 | 3.28× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 463.2 | 141.0 | 3.29× faster |
| 2D vector component-wise multiplication | pre-existing rows | 281.8 | 85.8 | 3.29× faster |
| 2D vector subtraction | pre-existing rows | 284.9 | 86.6 | 3.29× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 336,392.0 | 102,170.5 | 3.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 558.2 | 169.5 | 3.29× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,287.5 | 693.5 | 3.30× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 700.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,526.0 | 6,216.0 | 3.30× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,015.0 | 610.0 | 3.30× faster |
| Output reuse: copysign | 8 × 3, float64 | 366.0 | 110.8 | 3.30× faster |
| linalg.det | 32 × 32 | 6,393.5 | 1,933.2 | 3.31× faster |
| 2D vector addition | pre-existing rows | 283.3 | 85.6 | 3.31× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,142.8 | 950.0 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,299.9 | 1,900.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,299.9 | 1,900.0 | 3.32× faster |
| integer operator.less equal | 3 elements, int64 | 284.5 | 85.6 | 3.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,328.5 | 700.4 | 3.32× faster |
| Output reuse: subtract | 8 × 3, float64 | 382.8 | 115.0 | 3.33× faster |
| integer operator.multiply | 3 elements, int64 | 281.1 | 84.4 | 3.33× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 260,165.5 | 78,123.8 | 3.33× faster |
| 2D vector subtraction | existing row, tuple as right operand | 474.0 | 142.2 | 3.33× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 199,257.3 | 59,787.8 | 3.33× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,300.8 | 690.3 | 3.33× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,999.9 | 1,500.0 | 3.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,000.0 | 3,900.0 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 113,217.0 | 33,930.2 | 3.34× faster |
| integer operator.not equal | 3 elements, int64 | 286.0 | 85.7 | 3.34× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,531.8 | 2,555.3 | 3.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,985.2 | 594.5 | 3.34× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 277,948.8 | 83,223.5 | 3.34× faster |
| integer operator.bitwise and | 3 elements, int64 | 285.6 | 85.5 | 3.34× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,001,796.0 | 299,725.7 | 3.34× faster |
| integer operator.equal | 3 elements, int64 | 286.5 | 85.6 | 3.35× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 349,419.7 | 104,382.0 | 3.35× faster |
| cumprod | 1,024 elements | 4,276.3 | 1,276.6 | 3.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 3,999.9 | 3.35× faster |
| logical or | 1,024 elements | 1,030.0 | 307.3 | 3.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,001.2 | 596.9 | 3.35× faster |
| operator.matmul | 1,024 elements | 964.0 | 287.5 | 3.35× faster |
| operator.right shift | 3 elements | 290.6 | 86.6 | 3.35× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,199.5 | 953.7 | 3.35× faster |
| integer operator.greater equal | 3 elements, int64 | 287.3 | 85.6 | 3.36× faster |
| operator.xor | 3 elements | 284.9 | 84.9 | 3.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,100.0 | 3,900.0 | 3.36× faster |
| integer operator.less | 3 elements, int64 | 287.0 | 85.4 | 3.36× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 338,203.5 | 100,636.2 | 3.36× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.1 | 3,300.0 | 3.36× faster |
| random.rand | 3 elements | 447.8 | 133.0 | 3.37× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,267.5 | 673.5 | 3.37× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 3,950.0 | 3.37× faster |
| Output reuse: logical not | 512 × 3, float64 | 791.5 | 235.0 | 3.37× faster |
| determinant | 32 × 32 | 6,496.8 | 1,928.9 | 3.37× faster |
| integer operator.add | 3 elements, int64 | 282.3 | 83.8 | 3.37× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,012.0 | 1,190.0 | 3.37× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 684.7 | 203.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 696.5 | 206.2 | 3.38× faster |
| array equiv | 3 elements | 1,117.0 | 330.7 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.1 | 2,100.0 | 3.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,339.5 | 691.4 | 3.38× faster |
| diff | 3 elements | 1,342.8 | 396.8 | 3.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,200.0 | 3,900.0 | 3.38× faster |
| 2D vector subtraction | existing row, tuple as left operand | 465.1 | 137.4 | 3.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,148.0 | 633.6 | 3.39× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,875.3 | 1,143.0 | 3.39× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 3,300.0 | 3.39× faster |
| integer operator.subtract | 3 elements, int64 | 285.2 | 84.0 | 3.40× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,099.9 | 1,500.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,800.1 | 2,000.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| trace | 32 × 32 | 760.7 | 223.7 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,486.0 | 1,613.3 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,939.5 | 570.3 | 3.40× faster |
| diff | 1,024 elements | 1,618.3 | 475.2 | 3.41× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,894.5 | 1,142.7 | 3.41× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,235.0 | 949.0 | 3.41× faster |
| 2D vector addition | existing row, tuple as left operand | 463.3 | 135.8 | 3.41× faster |
| integer operator.greater | 3 elements, int64 | 291.7 | 85.5 | 3.41× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,107.4 | 1,496.8 | 3.41× faster |
| count nonzero | 16,384 values, packed bool | 793.5 | 232.5 | 3.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,057.8 | 602.7 | 3.41× faster |
| rollaxis | 1 × 3 | 535.3 | 156.8 | 3.41× faster |
| random.uniform | 1,024 elements | 4,734.2 | 1,385.3 | 3.42× faster |
| count nonzero | 1,024 elements | 590.0 | 172.5 | 3.42× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 117,331.5 | 34,297.5 | 3.42× faster |
| integer divide | 3 elements, int64 | 581.5 | 169.8 | 3.42× faster |
| rollaxis | 16 × 64 | 536.0 | 156.5 | 3.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,850.0 | 2,000.0 | 3.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,396.1 | 698.4 | 3.43× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 750,792.8 | 218,820.5 | 3.43× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 117,598.5 | 34,268.5 | 3.43× faster |
| 3D vector subtraction | existing row, tuple as right operand | 495.8 | 144.4 | 3.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,400.0 | 3,900.0 | 3.44× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 3,900.0 | 3.44× faster |
| array equal | 3 elements | 957.2 | 278.5 | 3.44× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,932.3 | 561.3 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 450.0 | 3.44× faster |
| Arguments: unique equal nan | 512 elements | 7,795.0 | 2,260.0 | 3.45× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 474.4 | 137.5 | 3.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,950.0 | 1,145.0 | 3.45× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,100.0 | 3.45× faster |
| Output reuse: positive | 512 × 3, float64 | 748.7 | 216.7 | 3.45× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 494.9 | 143.0 | 3.46× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 690.0 | 3.46× faster |
| 3D vector addition | existing row, tuple as right operand | 494.9 | 142.8 | 3.47× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 723.4 | 208.6 | 3.47× faster |
| logical xor | 1,024 elements | 941.1 | 271.4 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,700.0 | 3.47× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 458.1 | 131.9 | 3.47× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,471.5 | 423.2 | 3.48× faster |
| integer true divide | 3 elements, int64 | 592.3 | 170.2 | 3.48× faster |
| all | 1,024 elements | 1,592.1 | 457.4 | 3.48× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 726.2 | 208.6 | 3.48× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.5 | 194.5 | 3.49× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,186.3 | 911.7 | 3.49× faster |
| squared length | 16,384 values, packed bool | 793.5 | 227.0 | 3.50× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 458.0 | 131.0 | 3.50× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,024.0 | 1,150.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,995.0 | 569.5 | 3.50× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.0 | 370.0 | 3.51× faster |
| inner | 1,024 elements | 977.8 | 277.5 | 3.52× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 633.6 | 179.7 | 3.53× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,023.4 | 573.8 | 3.53× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 472.1 | 133.9 | 3.53× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,905.0 | 540.0 | 3.53× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 688.7 | 194.9 | 3.53× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,168.8 | 330.5 | 3.54× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 111,570.8 | 31,544.8 | 3.54× faster |
| broadcast arrays | 1,024 elements | 857.8 | 242.5 | 3.54× faster |
| dot | 1,024 elements | 851.4 | 240.5 | 3.54× faster |
| broadcast arrays | 3 elements | 859.3 | 242.8 | 3.54× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,023.0 | 571.5 | 3.54× faster |
| Arguments: searchsorted right | 8 elements | 655.0 | 185.0 | 3.54× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 629.3 | 177.3 | 3.55× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 284,656.7 | 80,213.5 | 3.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,977.0 | 557.0 | 3.55× faster |
| logical not | 1,024 elements | 684.1 | 192.7 | 3.55× faster |
| 3D vector subtraction | existing row, tuple as left operand | 496.2 | 139.8 | 3.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,199.9 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 450.0 | 3.56× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,270.0 | 1,200.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,013.3 | 2,529.7 | 3.56× faster |
| Output reuse: mean | 512 × 3, float64 | 5,347.5 | 1,500.5 | 3.56× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 24,044.3 | 6,742.3 | 3.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,023.0 | 567.2 | 3.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 658.2 | 184.4 | 3.57× faster |
| positive | 1,024 elements | 667.7 | 187.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,900.0 | 1,650.0 | 3.58× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 388,355.3 | 108,561.7 | 3.58× faster |
| coplanar: integer points | 10,000 elements | 66,960.8 | 18,718.3 | 3.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,799.9 | 1,900.0 | 3.58× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,877.7 | 1,083.5 | 3.58× faster |
| vstack | 1,024 elements | 2,036.0 | 568.8 | 3.58× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,013.7 | 562.0 | 3.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 655.1 | 182.8 | 3.58× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,925.7 | 537.3 | 3.58× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 624.6 | 174.2 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 552.3 | 153.9 | 3.59× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 389,626.5 | 108,564.3 | 3.59× faster |
| where | 3 elements | 531.4 | 148.0 | 3.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,425.0 | 675.0 | 3.59× faster |
| 3D vector addition | existing row, tuple as left operand | 492.8 | 137.1 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 660.2 | 183.6 | 3.60× faster |
| trace | 1 × 3 | 750.7 | 208.2 | 3.61× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,130.1 | 2,532.4 | 3.61× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 185.9 | 51.6 | 3.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,503.5 | 693.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 666.4 | 184.4 | 3.61× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 641.0 | 177.3 | 3.61× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 289,875.8 | 80,148.0 | 3.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,064.1 | 569.5 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,104.7 | 580.5 | 3.63× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 674.2 | 185.9 | 3.63× faster |
| ravel multi index | 3 elements | 686.7 | 189.2 | 3.63× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 24,462.3 | 6,737.3 | 3.63× faster |
| Output reuse: maximum | 8 × 3, float64 | 377.7 | 104.0 | 3.63× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 291,438.2 | 80,154.7 | 3.64× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 507.2 | 139.5 | 3.64× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.6 | 151.6 | 3.64× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,992.8 | 547.5 | 3.64× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 556.6 | 152.7 | 3.64× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 487.9 | 133.7 | 3.65× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,098.4 | 575.0 | 3.65× faster |
| Output reuse: minimum | 8 × 3, float64 | 375.5 | 102.7 | 3.65× faster |
| Output reuse: prod | 512 × 3, float64 | 3,817.0 | 1,044.0 | 3.66× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 548.4 | 150.0 | 3.66× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 726.0 | 198.5 | 3.66× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,589.5 | 981.0 | 3.66× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,302.3 | 902.3 | 3.66× faster |
| Arguments: astype dtype | 512 × 3, float64 | 915.0 | 250.0 | 3.66× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,843.0 | 1,049.2 | 3.66× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 189.1 | 51.6 | 3.67× faster |
| identity | 32 × 32 | 1,397.2 | 380.7 | 3.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 556.3 | 151.6 | 3.67× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 397,143.3 | 108,189.5 | 3.67× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,294.2 | 3,347.7 | 3.67× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,007.8 | 1,362.0 | 3.68× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 501.2 | 136.0 | 3.68× faster |
| ix | 1,024 elements | 1,556.0 | 422.2 | 3.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 800.0 | 3.69× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,096.3 | 1,653.0 | 3.69× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,527.3 | 55,451.5 | 3.69× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 295,993.0 | 80,174.7 | 3.69× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,309.0 | 3,331.8 | 3.69× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,632.8 | 712.5 | 3.70× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,378.9 | 373.1 | 3.70× faster |
| Array protocol: iter | 3 int64 elements | 399.6 | 108.1 | 3.70× faster |
| array equiv | 1,024 elements | 1,547.7 | 418.5 | 3.70× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,030.2 | 1,359.2 | 3.70× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,904.7 | 1,055.1 | 3.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,285.9 | 887.1 | 3.70× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 555.9 | 150.0 | 3.71× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,571.1 | 693.7 | 3.71× faster |
| divmod | 3 elements | 618.3 | 166.8 | 3.71× faster |
| integer operator.matmul | 3 elements, int64 | 500.3 | 134.9 | 3.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.2 | 183.6 | 3.71× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 191.4 | 51.6 | 3.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 658.6 | 177.3 | 3.71× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,874.7 | 2,658.0 | 3.72× faster |
| distance | 1,024 elements | 1,857.9 | 499.7 | 3.72× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,863.2 | 1,037.3 | 3.72× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,085.2 | 559.8 | 3.73× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,991.3 | 534.5 | 3.73× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,874.7 | 3,453.0 | 3.73× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 384,980.5 | 103,234.0 | 3.73× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 638.7 | 171.1 | 3.73× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 624.6 | 167.2 | 3.74× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,925.0 | 1,050.0 | 3.74× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,071.9 | 553.9 | 3.74× faster |
| vstack | 3 elements | 1,401.5 | 374.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 399.9 | 3.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 390,236.0 | 103,915.2 | 3.76× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 636.7 | 169.5 | 3.76× faster |
| Arguments: take clip | 8 × 3, float64 | 719.2 | 191.5 | 3.76× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 193.7 | 51.6 | 3.76× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,200.0 | 1,650.0 | 3.76× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,259.0 | 334.0 | 3.77× faster |
| squared length | 128 values, stepped bool | 254.5 | 67.5 | 3.77× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 233,439.0 | 61,794.2 | 3.78× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,739.8 | 725.0 | 3.78× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,448.3 | 911.7 | 3.78× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,031.5 | 1,065.5 | 3.78× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 384,951.8 | 101,673.5 | 3.79× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.9 | 179.3 | 3.79× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 195.3 | 51.6 | 3.79× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 206,148.0 | 54,417.0 | 3.79× faster |
| Output reuse: round | 512 × 3, float64 | 833.7 | 220.0 | 3.79× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,846.0 | 55,045.0 | 3.79× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,706.7 | 976.2 | 3.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,237.1 | 852.3 | 3.80× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 682.8 | 179.7 | 3.80× faster |
| Arguments: index range | 512 × 3, float64 | 17,130.0 | 4,500.0 | 3.81× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,600.0 | 1,470.0 | 3.81× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,131.2 | 559.4 | 3.81× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 235,795.0 | 61,869.5 | 3.81× faster |
| squared length | 1,024 elements | 878.5 | 230.3 | 3.81× faster |
| flatnonzero | 3 elements | 774.0 | 202.7 | 3.82× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,348.0 | 29,124.7 | 3.82× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 648.8 | 169.5 | 3.83× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,421.1 | 893.8 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,750.8 | 717.2 | 3.84× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,428.9 | 893.0 | 3.84× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 400,157.5 | 104,086.3 | 3.84× faster |
| array equal | 1,024 elements | 1,395.5 | 362.5 | 3.85× faster |
| cross | 1,024 × 3 | 16,631.0 | 4,311.8 | 3.86× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,890.0 | 490.0 | 3.86× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,302.2 | 855.8 | 3.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 645.3 | 167.2 | 3.86× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,439.2 | 891.0 | 3.86× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,541.4 | 2,468.0 | 3.87× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 187.5 | 48.4 | 3.87× faster |
| ix | 3 elements | 1,554.6 | 401.4 | 3.87× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,264.5 | 842.5 | 3.87× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 799.9 | 3.88× faster |
| vecdot | 3 elements | 496.7 | 128.0 | 3.88× faster |
| Array protocol: iter | 1,024 int64 elements | 19,410.0 | 5,001.0 | 3.88× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,905.0 | 490.0 | 3.89× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,722.7 | 1,470.8 | 3.89× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,854.0 | 989.5 | 3.89× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 239,833.5 | 61,568.5 | 3.90× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,039.5 | 1,035.0 | 3.90× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 114,093.5 | 29,232.0 | 3.90× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,514.2 | 900.2 | 3.90× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,325.8 | 851.8 | 3.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,330.1 | 596.1 | 3.91× faster |
| interp.unordered | 3 elements | 688.5 | 176.0 | 3.91× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 900.0 | 230.0 | 3.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 600.0 | 3.92× faster |
| Output reuse: greater | 8 × 3, float64 | 383.3 | 97.8 | 3.92× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 877.0 | 223.5 | 3.92× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,943.0 | 750.0 | 3.92× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,363.0 | 856.8 | 3.93× faster |
| Output reuse: equal | 8 × 3, float64 | 382.8 | 97.5 | 3.93× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,131.4 | 3,086.3 | 3.93× faster |
| Output reuse: less equal | 8 × 3, float64 | 383.5 | 97.5 | 3.93× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,698.2 | 939.8 | 3.94× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,364.3 | 854.2 | 3.94× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,992.0 | 5,073.2 | 3.94× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,886.8 | 985.7 | 3.94× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,391.5 | 1,113.0 | 3.95× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,886.0 | 984.5 | 3.95× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,877.5 | 980.8 | 3.95× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 711.7 | 179.7 | 3.96× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,800.0 | 3.96× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,343.0 | 840.5 | 3.98× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,731.6 | 2,444.9 | 3.98× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,804.0 | 955.0 | 3.98× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,755.2 | 942.5 | 3.98× faster |
| Output reuse: less | 8 × 3, float64 | 382.5 | 96.0 | 3.98× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 703.9 | 176.6 | 3.99× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 217,415.8 | 54,505.5 | 3.99× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,578.3 | 1,648.8 | 3.99× faster |
| Output reuse: greater equal | 8 × 3, float64 | 382.3 | 95.7 | 3.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,599.9 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,199.9 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,599.9 | 900.0 | 4.00× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,200.0 | 2,800.0 | 4.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 800.0 | 200.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place left shift | 3 elements | 600.0 | 150.0 | 4.00× faster |
| in-place right shift | 3 elements | 600.0 | 150.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| argmax | 1,024 elements | 1,220.0 | 304.5 | 4.01× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 707.8 | 176.6 | 4.01× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,895.2 | 970.3 | 4.01× faster |
| stack | 1,024 elements | 1,915.1 | 476.5 | 4.02× faster |
| Output reuse: not equal | 8 × 3, float64 | 386.0 | 96.0 | 4.02× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,570.0 | 390.0 | 4.03× faster |
| around | 1,024 elements | 878.5 | 217.5 | 4.04× faster |
| full like | 3 elements | 687.7 | 169.7 | 4.05× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,958.0 | 975.8 | 4.06× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,407.5 | 8,972.7 | 4.06× faster |
| integer operator.true divide | 3 elements, int64 | 587.4 | 144.6 | 4.06× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,335.3 | 820.5 | 4.06× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 222,920.0 | 54,839.2 | 4.06× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,252.7 | 799.6 | 4.07× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,324.6 | 569.5 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,200.0 | 4.08× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,339.3 | 817.7 | 4.08× faster |
| Array protocol: repr | 1,024 int64 elements | 15,921.0 | 3,897.5 | 4.08× faster |
| identity | 2 × 2 | 1,112.0 | 272.0 | 4.09× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,321.5 | 14,705.2 | 4.10× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 562.8 | 137.0 | 4.11× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,516.0 | 369.0 | 4.11× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,215.0 | 295.0 | 4.12× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,357.5 | 329.5 | 4.12× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,579.5 | 383.3 | 4.12× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 40,378.3 | 9,787.0 | 4.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,266.4 | 791.4 | 4.13× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,260.9 | 305.5 | 4.13× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,318.0 | 560.9 | 4.13× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 28,925.0 | 6,998.5 | 4.13× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 750.0 | 4.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,464.0 | 837.5 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: take wrap | 8 × 3, float64 | 745.7 | 180.0 | 4.14× faster |
| searchsorted | 3 elements | 623.8 | 150.5 | 4.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,441.8 | 829.7 | 4.15× faster |
| interp | 3 elements | 688.0 | 165.7 | 4.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,448.5 | 830.3 | 4.15× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,223.0 | 775.3 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 600.0 | 4.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,379.7 | 571.1 | 4.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,344.1 | 562.5 | 4.17× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,982.8 | 954.3 | 4.17× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,243.5 | 774.8 | 4.19× faster |
| full | 3 elements | 538.0 | 128.5 | 4.19× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,220.5 | 291.5 | 4.19× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 50,028.7 | 11,944.5 | 4.19× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,349.0 | 799.5 | 4.19× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 704.3 | 168.0 | 4.19× faster |
| rad2deg | 1,024 elements | 1,226.7 | 292.1 | 4.20× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,000.0 | 4.20× faster |
| interp.unordered | 1,024 elements | 43,368.0 | 10,324.5 | 4.20× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 845.8 | 201.0 | 4.21× faster |
| logical and: int64 / int scalar first | 576 elements | 1,222.0 | 290.2 | 4.21× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,412.0 | 809.7 | 4.21× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 710.9 | 168.0 | 4.23× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 743.0 | 175.5 | 4.23× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,487.0 | 823.5 | 4.23× faster |
| cumsum | 1,024 elements | 4,310.0 | 1,015.0 | 4.25× faster |
| variable-count repeat | 8 elements, int64, contiguous | 849.9 | 200.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,481.3 | 819.0 | 4.25× faster |
| logical and: int64 / int scalar | 576 elements | 1,224.8 | 287.5 | 4.26× faster |
| hypot | 1,024 elements | 3,052.7 | 714.1 | 4.27× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,918.0 | 447.5 | 4.29× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 211,750.5 | 49,276.8 | 4.30× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,330.4 | 2,863.8 | 4.31× faster |
| Arguments: full like shape | 8 × 3, float64 | 863.2 | 200.0 | 4.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,441.0 | 795.3 | 4.33× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,901.7 | 901.8 | 4.33× faster |
| Output reuse: argmin | 8 × 3, float64 | 625.3 | 144.5 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,403.1 | 554.7 | 4.33× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,894.5 | 898.7 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| Arguments: index range | 8 × 3, float64 | 1,265.0 | 291.7 | 4.34× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 491.2 | 113.2 | 4.34× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,423.8 | 787.5 | 4.35× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 1,080.0 | 4.35× faster |
| repeat | 3 elements | 625.8 | 143.7 | 4.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| degrees | 1,024 elements | 1,270.3 | 291.5 | 4.36× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,594.9 | 595.3 | 4.36× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,289.5 | 42,689.7 | 4.36× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,287.2 | 752.7 | 4.37× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,301.8 | 984.7 | 4.37× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,624.5 | 42,934.7 | 4.37× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,464.8 | 792.2 | 4.37× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,620.0 | 370.0 | 4.38× faster |
| vecdot | 1,024 elements | 933.0 | 213.0 | 4.38× faster |
| meshgrid | two 32-element vectors | 7,181.8 | 1,639.5 | 4.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,387.1 | 771.9 | 4.39× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,247.5 | 739.5 | 4.39× faster |
| Arguments: ones like shape | 8 × 3, float64 | 876.7 | 199.3 | 4.40× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,618.7 | 594.9 | 4.40× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,874.8 | 880.3 | 4.40× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,180.0 | 722.2 | 4.40× faster |
| take | 3 elements | 625.7 | 142.0 | 4.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,460.0 | 785.0 | 4.41× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,946.0 | 441.5 | 4.41× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,612.7 | 365.8 | 4.41× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 216,369.0 | 49,018.5 | 4.41× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,979.8 | 42,499.0 | 4.42× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,406.6 | 769.1 | 4.43× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,323.5 | 975.5 | 4.43× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 687.2 | 155.0 | 4.43× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,518.4 | 567.2 | 4.44× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,644.9 | 595.3 | 4.44× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,245.2 | 730.0 | 4.45× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,811.0 | 23,079.7 | 4.45× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 476.7 | 107.0 | 4.46× faster |
| integer divide | 1,024 elements, int64 | 1,744.7 | 391.3 | 4.46× faster |
| integer true divide | 1,024 elements, int64 | 1,747.1 | 391.1 | 4.47× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,957.8 | 885.5 | 4.47× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,375.0 | 1,200.0 | 4.48× faster |
| Output reuse: argmax | 8 × 3, float64 | 639.5 | 142.7 | 4.48× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,597.7 | 22,875.7 | 4.49× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,215.8 | 717.0 | 4.49× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,618.2 | 1,028.5 | 4.49× faster |
| round | 1,024 elements | 833.5 | 185.5 | 4.49× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,699.9 | 600.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,776.0 | 394.5 | 4.50× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 103,166.7 | 22,913.2 | 4.50× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,784.3 | 396.3 | 4.50× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,784.5 | 396.3 | 4.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,552.7 | 566.4 | 4.51× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,427.2 | 22,697.5 | 4.51× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 432,735.7 | 95,720.7 | 4.52× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,395.3 | 308.6 | 4.52× faster |
| broadcast shapes | 1,024 elements | 848.3 | 187.5 | 4.52× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,867.3 | 22,731.0 | 4.53× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 482.0 | 106.5 | 4.53× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 104,295.5 | 23,040.0 | 4.53× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,306.3 | 730.3 | 4.53× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,781.2 | 393.3 | 4.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,028.1 | 889.1 | 4.53× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 715.6 | 157.8 | 4.53× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,596.2 | 9,829.5 | 4.54× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,770.0 | 390.0 | 4.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,028.9 | 887.5 | 4.54× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,340.7 | 955.7 | 4.54× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 43,687.3 | 9,617.2 | 4.54× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,319.5 | 729.3 | 4.55× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,597.7 | 570.3 | 4.55× faster |
| operator.matmul | 3 elements | 535.8 | 117.5 | 4.56× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 269,119.7 | 58,952.2 | 4.57× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,730.5 | 379.0 | 4.57× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,912.5 | 856.8 | 4.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,555.5 | 559.4 | 4.57× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,353.8 | 296.3 | 4.57× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 349.9 | 4.57× faster |
| broadcast shapes | 3 elements | 857.5 | 187.5 | 4.57× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,907.2 | 853.7 | 4.58× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,470.0 | 1,195.0 | 4.58× faster |
| Array method: mean | 1,024 elements | 1,640.0 | 356.8 | 4.60× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,815.8 | 45,142.3 | 4.60× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 212,454.7 | 46,136.0 | 4.60× faster |
| hstack | 1,024 elements | 1,473.6 | 319.1 | 4.62× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,761.7 | 1,030.2 | 4.62× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 212,043.2 | 45,866.3 | 4.62× faster |
| Output reuse: hypot | 8 × 3, float64 | 435.8 | 94.2 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,699.9 | 800.0 | 4.62× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,260.0 | 703.7 | 4.63× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 444.8 | 95.7 | 4.64× faster |
| Array protocol: contains | 1,024 int64 elements | 1,210.0 | 260.3 | 4.65× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 444.0 | 95.0 | 4.67× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,442.5 | 949.8 | 4.68× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,246.9 | 266.4 | 4.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,225.8 | 475.0 | 4.69× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,759.2 | 802.0 | 4.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,402.3 | 721.1 | 4.72× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,766.7 | 797.7 | 4.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,623.4 | 555.5 | 4.72× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,246.0 | 686.5 | 4.73× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,252.3 | 264.5 | 4.74× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,498.0 | 738.5 | 4.74× faster |
| ptp | 1,024 elements | 1,753.7 | 369.5 | 4.75× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 576,889.2 | 121,503.0 | 4.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,765.0 | 792.5 | 4.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,809.5 | 800.2 | 4.76× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,170.0 | 6,540.0 | 4.77× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 449.5 | 94.3 | 4.77× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 298.4 | 62.5 | 4.77× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 298.4 | 62.5 | 4.77× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,780.0 | 5,810.0 | 4.78× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,540.7 | 322.0 | 4.78× faster |
| Array method: sum | 3 elements | 401.2 | 83.8 | 4.79× faster |
| ravel multi index | 1,024 elements | 3,716.5 | 776.5 | 4.79× faster |
| moveaxis | 16 × 64 | 1,740.2 | 363.5 | 4.79× faster |
| Array method: any | 1,024 elements | 1,247.0 | 260.0 | 4.80× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 215,455.0 | 44,889.0 | 4.80× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,191.5 | 663.8 | 4.81× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 293.8 | 60.9 | 4.82× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,663.0 | 344.8 | 4.82× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,323.0 | 688.3 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,309.5 | 684.7 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| moveaxis | 1 × 3 | 1,744.3 | 360.0 | 4.85× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,310.2 | 682.7 | 4.85× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,767.9 | 363.8 | 4.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,331.6 | 683.6 | 4.87× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.0 | 320.0 | 4.87× faster |
| Output reuse: left shift | 8 × 3, int64 | 448.7 | 92.0 | 4.88× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,244.5 | 254.7 | 4.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 975.4 | 199.2 | 4.90× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,377.3 | 281.3 | 4.90× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,511.0 | 20,914.7 | 4.90× faster |
| Output reuse: right shift | 8 × 3, int64 | 446.7 | 91.0 | 4.91× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,555.0 | 6,420.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 979.7 | 199.2 | 4.92× faster |
| 2D vector cross product | pre-existing rows | 346.0 | 70.3 | 4.92× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,563.5 | 518.0 | 4.95× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 440.0 | 4.95× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 450.0 | 4.96× faster |
| around | 3 elements | 694.0 | 140.0 | 4.96× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,540.0 | 5,750.0 | 4.96× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,262.5 | 253.9 | 4.97× faster |
| inner | 3 elements | 542.2 | 109.0 | 4.97× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,394.9 | 279.7 | 4.99× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 164,208.5 | 32,854.7 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,659.0 | 731.0 | 5.01× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,210.3 | 1,240.3 | 5.01× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,225.0 | 5,010.0 | 5.03× faster |
| Arguments: fromiter count | 512 Python integers | 7,260.0 | 1,440.0 | 5.04× faster |
| argmin | 3 elements | 711.0 | 141.0 | 5.04× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 406.0 | 80.5 | 5.04× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,459.7 | 288.8 | 5.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,548.0 | 701.6 | 5.06× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,265.0 | 4,990.0 | 5.06× faster |
| argsort | 3 elements, non-monotonic | 819.2 | 161.8 | 5.06× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,330.0 | 460.0 | 5.07× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,282.5 | 648.0 | 5.07× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 852.0 | 168.0 | 5.07× faster |
| broadcast to | 3 elements | 1,538.0 | 302.2 | 5.09× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,371.9 | 2,034.3 | 5.10× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 853.1 | 167.2 | 5.10× faster |
| indices | 32 × 32 | 2,500.5 | 490.0 | 5.10× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 17,224.5 | 3,375.0 | 5.10× faster |
| stack | 3 elements | 1,380.5 | 270.0 | 5.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,864.8 | 559.4 | 5.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,360.0 | 265.5 | 5.12× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,250.0 | 1,216.7 | 5.14× faster |
| broadcast to | 1,024 elements | 1,533.8 | 298.5 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,150.0 | 1,000.0 | 5.15× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,143.5 | 1,191.0 | 5.16× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,677.5 | 518.5 | 5.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,099.9 | 600.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,931.0 | 566.5 | 5.17× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,549.5 | 685.5 | 5.18× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,010.0 | 580.0 | 5.19× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 420.0 | 5.19× faster |
| argmax | 3 elements | 708.2 | 136.2 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| zeros like: dtype=bool | 8 elements | 780.0 | 150.0 | 5.20× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,506.7 | 289.5 | 5.20× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 196,934.7 | 37,831.8 | 5.21× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,954.2 | 40,117.8 | 5.21× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 210,118.0 | 40,245.5 | 5.22× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,920.0 | 4,960.0 | 5.23× faster |
| array | 1,024 elements | 21,008.0 | 4,004.4 | 5.25× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,925.0 | 4,940.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 400.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 400.0 | 5.25× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,570.0 | 1,060.0 | 5.25× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,352.3 | 1,017.2 | 5.26× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 198,120.7 | 37,639.5 | 5.26× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 14,682.0 | 2,786.2 | 5.27× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 241,742.7 | 45,816.0 | 5.28× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,367.6 | 1,017.2 | 5.28× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 212,471.8 | 40,229.0 | 5.28× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,709.8 | 2,594.9 | 5.28× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 887.9 | 168.0 | 5.29× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 887.9 | 168.0 | 5.29× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,680.8 | 696.0 | 5.29× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,709.4 | 2,591.8 | 5.29× faster |
| sum | 1,024 elements | 1,111.7 | 209.9 | 5.30× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 536,175.5 | 101,224.5 | 5.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,650.0 | 500.0 | 5.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,745.0 | 5,030.0 | 5.32× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 509,044.3 | 95,717.0 | 5.32× faster |
| fromiter | 1,024 elements | 14,011.5 | 2,631.0 | 5.33× faster |
| amax | 1,024 elements | 999.8 | 187.5 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,599.9 | 300.0 | 5.33× faster |
| nonzero | 1,024 elements | 3,010.5 | 564.5 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 215,876.0 | 40,473.5 | 5.33× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 620,115.0 | 116,261.2 | 5.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,551.6 | 664.5 | 5.35× faster |
| take | 1,024 elements | 2,461.3 | 460.3 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,823.4 | 2,583.6 | 5.35× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,855.9 | 2,589.5 | 5.35× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 245,051.5 | 45,647.2 | 5.37× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 245,266.8 | 45,649.3 | 5.37× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,920.0 | 5,010.0 | 5.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 209,138.5 | 38,894.0 | 5.38× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 206,079.2 | 38,314.7 | 5.38× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,756.2 | 2,555.5 | 5.38× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,862.0 | 345.3 | 5.39× faster |
| amin | 1,024 elements | 1,002.8 | 185.9 | 5.39× faster |
| zeros like | 1,024 elements | 914.3 | 169.3 | 5.40× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 247,536.3 | 45,695.0 | 5.42× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,055.0 | 4,990.0 | 5.42× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,034.4 | 559.4 | 5.42× faster |
| flatnonzero | 1,024 elements | 3,380.2 | 623.0 | 5.43× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,652.8 | 36,118.0 | 5.44× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 13,985.9 | 2,558.6 | 5.47× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,614.0 | 295.2 | 5.47× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,250.0 | 4,980.0 | 5.47× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 115,620.5 | 21,107.3 | 5.48× faster |
| argwhere | 1,024 elements | 4,027.5 | 735.0 | 5.48× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 211,808.5 | 38,606.0 | 5.49× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 198,856.5 | 36,223.7 | 5.49× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 210,386.7 | 38,311.8 | 5.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 400.0 | 5.50× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,255.0 | 410.0 | 5.50× faster |
| zeros like: dtype=int | 512 elements | 935.0 | 170.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 400.0 | 5.50× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,778.8 | 1,231.0 | 5.51× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,326.7 | 1,147.3 | 5.51× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 870.3 | 157.4 | 5.53× faster |
| zeros like: dtype=float | 512 elements | 940.0 | 170.0 | 5.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,152.0 | 569.5 | 5.53× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 200,533.2 | 36,173.5 | 5.54× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,943.0 | 1,791.3 | 5.55× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,364.8 | 605.5 | 5.56× faster |
| interp | 1,024 elements | 4,827.7 | 868.5 | 5.56× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 228,625.3 | 41,125.7 | 5.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,423.0 | 614.8 | 5.57× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 214,890.2 | 38,560.2 | 5.57× faster |
| Output reuse: var | 512 × 3, float64 | 13,387.0 | 2,394.3 | 5.59× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,191.8 | 570.3 | 5.60× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,204.7 | 572.5 | 5.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,429.7 | 612.5 | 5.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,179.5 | 567.0 | 5.61× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 885.5 | 157.8 | 5.61× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,360.2 | 2,557.0 | 5.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,309.4 | 2,547.7 | 5.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,316.4 | 2,546.9 | 5.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,353.5 | 2,552.7 | 5.62× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,250.0 | 400.0 | 5.62× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,783.7 | 1,205.5 | 5.63× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,690.0 | 300.0 | 5.63× faster |
| Output reuse: stack | 8 × 3, float64 | 1,598.5 | 283.5 | 5.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,650.0 | 1,000.0 | 5.65× faster |
| expand dims | 1,024 elements | 1,074.5 | 189.7 | 5.66× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 900.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 204,605.0 | 36,081.2 | 5.67× faster |
| fabs | 1,024 elements | 1,569.5 | 276.8 | 5.67× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,325.2 | 1,113.3 | 5.68× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,247.3 | 2,505.1 | 5.69× faster |
| expand dims | 3 elements | 1,079.8 | 189.5 | 5.70× faster |
| Output reuse: amax | 8 × 3, float64 | 1,267.0 | 222.2 | 5.70× faster |
| split | 1,024 elements | 4,392.2 | 770.2 | 5.70× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,510.0 | 440.0 | 5.70× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,211.3 | 562.7 | 5.71× faster |
| meshgrid | two 3-element vectors | 6,590.5 | 1,154.7 | 5.71× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,474.8 | 784.0 | 5.71× faster |
| 3D vector dot product | pre-existing rows | 412.1 | 72.2 | 5.71× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 220,357.0 | 38,551.8 | 5.72× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 495,559.5 | 86,668.2 | 5.72× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 228,424.8 | 39,904.3 | 5.72× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,890.0 | 330.0 | 5.73× faster |
| unique: return index | 512 elements | 13,425.0 | 2,340.0 | 5.74× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 228,908.2 | 39,890.8 | 5.74× faster |
| Output reuse: std | 512 × 3, float64 | 14,151.7 | 2,458.3 | 5.76× faster |
| dot | 3 elements | 414.5 | 72.0 | 5.76× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 229,416.8 | 39,822.0 | 5.76× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,925.8 | 507.5 | 5.77× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,130.7 | 33,807.8 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,470.0 | 600.0 | 5.78× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 231,289.5 | 39,963.0 | 5.79× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,844.5 | 33,736.5 | 5.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,289.0 | 566.3 | 5.81× faster |
| Output reuse: stack | 512 × 3, float64 | 4,452.0 | 765.0 | 5.82× faster |
| Output reuse: amin | 8 × 3, float64 | 1,273.3 | 218.8 | 5.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,943.4 | 1,021.1 | 5.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,614.1 | 2,504.7 | 5.83× faster |
| array split | 1,024 elements | 4,010.5 | 687.0 | 5.84× faster |
| round | 3 elements | 629.3 | 107.6 | 5.85× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,473.2 | 422.5 | 5.85× faster |
| 2D vector dot product | pre-existing rows | 412.3 | 70.4 | 5.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 800.0 | 5.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 849.9 | 5.88× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 450.8 | 76.6 | 5.89× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 450.8 | 76.6 | 5.89× faster |
| split | 3 elements | 3,840.0 | 651.5 | 5.89× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 451.6 | 76.6 | 5.90× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 451.6 | 76.6 | 5.90× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,830.0 | 310.0 | 5.90× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,520.0 | 2,290.0 | 5.90× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,477.0 | 588.8 | 5.91× faster |
| array split | 3 elements | 3,390.8 | 573.5 | 5.91× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,025.8 | 173.4 | 5.91× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 453.1 | 76.6 | 5.92× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 453.1 | 76.6 | 5.92× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 227,963.3 | 38,444.2 | 5.93× faster |
| Array method: mean | 3 elements | 1,421.2 | 239.5 | 5.93× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 99,036.7 | 16,659.2 | 5.94× faster |
| Arguments: var correction | 512 × 3, float64 | 13,510.0 | 2,270.0 | 5.95× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,350.0 | 560.0 | 5.98× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 231,145.0 | 38,574.8 | 5.99× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,247.7 | 208.2 | 5.99× faster |
| in-place bitwise or | 3 elements | 599.9 | 100.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 100.0 | 6.00× faster |
| in-place floor divide | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place mod | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 100.0 | 6.00× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,060.0 | 2,340.0 | 6.01× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 508,890.3 | 84,563.2 | 6.02× faster |
| argmin | 1,024 elements | 1,228.3 | 203.7 | 6.03× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,870.0 | 310.0 | 6.03× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,637.0 | 2,422.0 | 6.04× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,091.0 | 180.5 | 6.04× faster |
| nansum | 1,024 elements, finite/NaN | 4,545.8 | 751.3 | 6.05× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,500.0 | 2,230.0 | 6.05× faster |
| Arguments: std correction | 512 × 3, float64 | 14,045.0 | 2,320.0 | 6.05× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,946.5 | 1,642.0 | 6.06× faster |
| searchsorted | 1,024 elements | 9,612.7 | 1,584.7 | 6.07× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,575.2 | 918.5 | 6.07× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,030.0 | 2,310.0 | 6.07× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 130.0 | 6.08× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 130.0 | 6.08× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,370.0 | 390.0 | 6.08× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,360.0 | 3,006.7 | 6.11× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,776.0 | 290.5 | 6.11× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,835.0 | 300.0 | 6.12× faster |
| radians | 1,024 elements | 1,222.5 | 199.8 | 6.12× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 707,841.0 | 115,377.0 | 6.14× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 140.0 | 6.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 300.0 | 6.17× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,783.3 | 289.0 | 6.17× faster |
| deg2rad | 1,024 elements | 1,229.7 | 198.4 | 6.20× faster |
| random.randint | 1,024 elements | 8,006.0 | 1,291.5 | 6.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| bincount | 1,024 elements | 1,575.5 | 254.0 | 6.20× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 746,049.5 | 119,968.7 | 6.22× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 44,082.2 | 7,088.5 | 6.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,050.0 | 649.9 | 6.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,478.1 | 557.0 | 6.24× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,750.0 | 600.0 | 6.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,185.5 | 509.4 | 6.25× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 403,188.5 | 64,186.5 | 6.28× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,465.5 | 29,732.0 | 6.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 406,114.8 | 64,035.0 | 6.34× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 472.7 | 74.5 | 6.35× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,355.0 | 370.0 | 6.36× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,263.0 | 984.0 | 6.36× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 188,525.7 | 29,560.0 | 6.38× faster |
| isneginf | 1,024 elements | 1,344.3 | 210.8 | 6.38× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 470.0 | 73.5 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,199.9 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| ones like | 3 elements | 830.7 | 129.7 | 6.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,660.0 | 415.0 | 6.41× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,100.0 | 170.0 | 6.47× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 193,136.0 | 29,561.5 | 6.53× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,064.0 | 927.7 | 6.54× faster |
| cumsum | 3 elements | 926.7 | 141.8 | 6.54× faster |
| Arguments: interp period | 8 elements | 6,029.2 | 920.8 | 6.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,599.9 | 700.0 | 6.57× faster |
| Arguments: take clip | 512 × 3, float64 | 3,750.0 | 570.0 | 6.58× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,824.2 | 29,607.5 | 6.58× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 195,372.0 | 29,636.0 | 6.59× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,588.0 | 29,946.7 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,130.0 | 29,405.3 | 6.60× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,603.7 | 29,580.5 | 6.65× faster |
| diagflat | 32 elements | 2,744.5 | 411.7 | 6.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 375.0 | 56.3 | 6.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 375.0 | 56.3 | 6.67× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,075.5 | 910.5 | 6.67× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,428.7 | 29,426.0 | 6.68× faster |
| ones | 3 elements | 585.9 | 87.7 | 6.68× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 162,323.0 | 24,245.7 | 6.69× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,340.0 | 29,433.3 | 6.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,181.2 | 474.2 | 6.71× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 199,478.5 | 29,679.5 | 6.72× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 199,770.3 | 29,721.0 | 6.72× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 562,206.0 | 83,641.8 | 6.72× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,315.0 | 1,230.0 | 6.76× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,270.0 | 1,220.0 | 6.78× faster |
| Output reuse: radians | 512 × 3, float64 | 1,611.5 | 237.3 | 6.79× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 382.8 | 56.3 | 6.81× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,531.8 | 811.2 | 6.82× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,830.0 | 2,310.0 | 6.85× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,144.5 | 166.5 | 6.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,618.4 | 525.8 | 6.88× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 443,794.3 | 64,000.7 | 6.93× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,314.2 | 189.5 | 6.94× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 444,518.5 | 63,993.3 | 6.95× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,841.7 | 1,984.0 | 6.98× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,533.3 | 219.5 | 6.99× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| Output reuse: round | 8 × 3, float64 | 604.0 | 86.0 | 7.02× faster |
| random.uniform | 3 elements | 1,234.8 | 175.5 | 7.04× faster |
| outer | 3 elements | 1,247.5 | 177.2 | 7.04× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 401,365.8 | 56,955.5 | 7.05× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,036.5 | 28,489.2 | 7.06× faster |
| tile | 1,024 elements | 2,226.5 | 315.5 | 7.06× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 187,994.0 | 26,609.7 | 7.06× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 188,930.5 | 26,738.5 | 7.07× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,698.7 | 28,464.3 | 7.09× faster |
| Output reuse: sum | 8 × 3, float64 | 1,171.8 | 165.3 | 7.09× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 571.2 | 80.5 | 7.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 450.0 | 7.11× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 407,318.0 | 57,111.5 | 7.13× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 755,140.5 | 105,781.0 | 7.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 700.0 | 7.14× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,558.7 | 774.3 | 7.18× faster |
| Output reuse: prod | 8 × 3, float64 | 1,118.0 | 155.5 | 7.19× faster |
| hstack | 3 elements | 1,002.6 | 138.7 | 7.23× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 47,793.7 | 6,606.0 | 7.23× faster |
| isneginf | 3 elements | 937.8 | 129.5 | 7.24× faster |
| 3D vector squared length | pre-existing rows | 450.0 | 62.1 | 7.24× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,830.0 | 390.0 | 7.26× faster |
| mean | 1,024 elements | 1,911.3 | 263.2 | 7.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 700.0 | 7.29× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 739,975.0 | 101,540.3 | 7.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,588.7 | 491.4 | 7.30× faster |
| any | 3 elements | 1,233.0 | 168.5 | 7.32× faster |
| clip | 3 elements | 1,222.5 | 166.9 | 7.32× faster |
| prod | 3 elements | 922.0 | 125.5 | 7.35× faster |
| Output reuse: logical and | 8 × 3, float64 | 921.0 | 125.3 | 7.35× faster |
| squared length | 3 elements | 456.9 | 62.1 | 7.35× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,869.7 | 254.0 | 7.36× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 209,937.3 | 28,480.3 | 7.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,611.7 | 353.9 | 7.38× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,716.8 | 4,016.3 | 7.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| unique: return index | 8 elements | 2,890.0 | 390.0 | 7.41× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,260.2 | 1,788.8 | 7.41× faster |
| interp.periodic | 3 elements | 5,965.0 | 802.5 | 7.43× faster |
| 2D vector squared length | pre-existing rows | 454.4 | 60.8 | 7.47× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,264.5 | 169.0 | 7.48× faster |
| Arguments: index memoryview | 8 × 3, float64 | 930.8 | 124.3 | 7.49× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,317.2 | 175.8 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 928.5 | 121.5 | 7.64× faster |
| cumprod | 3 elements | 845.3 | 110.5 | 7.65× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 327,036.2 | 42,742.3 | 7.65× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 140.0 | 7.71× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 14,502.0 | 1,876.8 | 7.73× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,715.0 | 350.0 | 7.76× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,098.7 | 141.5 | 7.77× faster |
| linspace: dtype=float64 | 8 samples | 2,955.0 | 380.0 | 7.78× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,115.3 | 142.7 | 7.81× faster |
| ptp | 3 elements | 1,503.2 | 192.3 | 7.82× faster |
| zeros like | 3 elements | 726.8 | 92.6 | 7.85× faster |
| linspace: dtype=int64 | 8 samples | 3,380.0 | 430.0 | 7.86× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,460.0 | 2,730.0 | 7.86× faster |
| diagflat | 3 elements | 2,450.3 | 311.5 | 7.87× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 316,246.5 | 40,096.7 | 7.89× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 283,620.0 | 35,887.0 | 7.90× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,245.5 | 157.5 | 7.91× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,121.2 | 141.7 | 7.91× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 338,429.2 | 42,776.5 | 7.91× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,700.0 | 1,600.0 | 7.94× faster |
| var | 1,024 elements | 5,827.5 | 733.5 | 7.94× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 340,920.5 | 42,709.5 | 7.98× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: logical or | 8 × 3, float64 | 907.7 | 113.3 | 8.02× faster |
| indices | 2 × 2 | 1,671.5 | 208.5 | 8.02× faster |
| isposinf | 1,024 elements | 1,713.7 | 213.8 | 8.02× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 735,243.0 | 91,607.3 | 8.03× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,354.8 | 168.3 | 8.05× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,070.0 | 380.0 | 8.08× faster |
| Arguments: unique options | 512 elements | 20,690.0 | 2,550.0 | 8.11× faster |
| std | 1,024 elements | 6,206.2 | 764.2 | 8.12× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,690.0 | 330.0 | 8.15× faster |
| Output reuse: logical xor | 8 × 3, float64 | 901.5 | 110.5 | 8.16× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,125.5 | 22,651.0 | 8.17× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,344.7 | 286.0 | 8.20× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,758.0 | 22,895.8 | 8.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,850.0 | 1,550.0 | 8.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,699.9 | 800.0 | 8.37× faster |
| Output reuse: any | 8 × 3, float64 | 1,201.2 | 142.0 | 8.46× faster |
| sum | 128 values, packed bool | 1,273.8 | 150.5 | 8.46× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 150.0 | 8.47× faster |
| Output reuse: take | 8 × 3, float64 | 1,027.3 | 121.3 | 8.47× faster |
| Array method: all | 3 elements | 678.1 | 79.8 | 8.50× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,299.8 | 270.3 | 8.51× faster |
| Output reuse: all | 8 × 3, float64 | 1,188.0 | 139.5 | 8.52× faster |
| linspace: dtype=bool | 8 samples | 3,155.0 | 370.0 | 8.53× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,785.0 | 560.0 | 8.54× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,370.0 | 160.0 | 8.56× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 368,727.5 | 42,813.2 | 8.61× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 724,520.5 | 83,716.3 | 8.65× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 370,799.3 | 42,779.0 | 8.67× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,420.0 | 1,540.0 | 8.71× faster |
| amax | 3 elements | 874.5 | 100.0 | 8.74× faster |
| amin | 3 elements | 876.7 | 99.3 | 8.83× faster |
| isposinf | 3 elements | 1,175.0 | 132.2 | 8.88× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,680.2 | 188.7 | 8.90× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 29,406.0 | 3,299.3 | 8.91× faster |
| squared length | 16,384 values, stepped bool | 5,095.5 | 568.2 | 8.97× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,617.5 | 180.2 | 8.97× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,678.5 | 186.7 | 8.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,073.5 | 118.7 | 9.04× faster |
| linspace: retstep=True | 8 samples | 2,730.0 | 300.0 | 9.10× faster |
| linspace: endpoint=False | 8 samples | 2,550.0 | 280.0 | 9.11× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,718.2 | 1,175.8 | 9.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,705.1 | 186.7 | 9.13× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,704.7 | 20,368.2 | 9.17× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,308.2 | 20,382.0 | 9.19× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,832.0 | 20,322.0 | 9.19× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 53,392.7 | 5,766.5 | 9.26× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 30,759.2 | 3,316.5 | 9.27× faster |
| Output reuse: take | 512 × 3, float64 | 3,485.0 | 375.5 | 9.28× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 189,408.8 | 20,406.0 | 9.28× faster |
| roll | 1,024 elements | 3,980.0 | 424.5 | 9.38× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,139.7 | 121.5 | 9.38× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 192,641.0 | 20,507.5 | 9.39× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 500.0 | 9.40× faster |
| linspace | 1,024 elements | 3,352.6 | 356.5 | 9.40× faster |
| squared distance | 3 elements | 714.8 | 75.3 | 9.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 200.0 | 9.50× faster |
| sum | 3 elements | 895.4 | 93.7 | 9.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.1 | 700.0 | 9.57× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,072.8 | 216.2 | 9.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,799.9 | 700.0 | 9.71× faster |
| Output reuse: any | 512 × 3, float64 | 4,318.5 | 443.3 | 9.74× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,777.5 | 182.0 | 9.77× faster |
| any | 1,024 elements | 1,696.5 | 172.8 | 9.82× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 280,372.8 | 28,474.0 | 9.85× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,365.0 | 240.0 | 9.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.1 | 700.0 | 9.86× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,347.5 | 136.5 | 9.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,950.0 | 500.0 | 9.90× faster |
| 2D vector squared distance | pre-existing rows | 714.9 | 71.9 | 9.94× faster |
| 3D vector squared distance | pre-existing rows | 751.7 | 75.2 | 10.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,400.0 | 340.0 | 10.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.1 | 700.0 | 10.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,684.4 | 165.6 | 10.17× faster |
| Output reuse: clip | 8 × 3, float64 | 1,281.0 | 125.8 | 10.19× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,345.0 | 230.0 | 10.20× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 210,131.3 | 20,602.5 | 10.20× faster |
| 2D vector distance | pre-existing rows | 1,140.5 | 111.5 | 10.23× faster |
| 3D vector distance | pre-existing rows | 1,143.1 | 111.6 | 10.25× faster |
| random.randint | 3 elements | 2,434.5 | 237.3 | 10.26× faster |
| distance | 3 elements | 1,141.8 | 111.2 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.1 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.1 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.1 | 700.0 | 10.29× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,780.5 | 172.5 | 10.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 300.0 | 10.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 250.0 | 10.40× faster |
| 3D vector length (norm) | pre-existing rows | 820.2 | 78.1 | 10.51× faster |
| linalg.norm | 3 elements | 820.8 | 78.0 | 10.53× faster |
| determinant | 3 × 3 | 1,462.6 | 138.9 | 10.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,125.0 | 770.0 | 10.55× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 341,300.0 | 32,341.0 | 10.55× faster |
| Output reuse: all | 512 × 3, float64 | 4,650.0 | 440.5 | 10.56× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 342,659.5 | 32,161.0 | 10.65× faster |
| all | 3 elements | 1,108.3 | 104.0 | 10.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 599.9 | 10.67× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,764.7 | 165.3 | 10.68× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,800.8 | 167.5 | 10.75× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,830.0 | 1,190.0 | 10.78× faster |
| Output reuse: isneginf | 8 × 3, float64 | 873.0 | 80.0 | 10.91× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,736.2 | 159.0 | 10.92× faster |
| linalg.det | 3 × 3 | 1,518.5 | 138.9 | 10.93× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 16,584.0 | 1,506.5 | 11.01× faster |
| 2D vector length (norm) | pre-existing rows | 839.2 | 76.1 | 11.03× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,490.0 | 1,120.0 | 11.15× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,560.0 | 1,120.0 | 11.21× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,245.3 | 200.0 | 11.23× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,440.7 | 1,103.8 | 11.27× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,388.5 | 123.0 | 11.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,255.9 | 199.2 | 11.32× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 17,237.5 | 1,508.3 | 11.43× faster |
| mean | 3 elements | 1,677.5 | 146.5 | 11.45× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,061.5 | 438.0 | 11.56× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,581.3 | 136.8 | 11.56× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,630.0 | 140.0 | 11.64× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 300.0 | 11.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 300.0 | 11.67× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 240,604.0 | 20,575.8 | 11.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,450.0 | 550.0 | 11.73× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,232.0 | 942.5 | 11.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| tile | 3 elements | 1,739.0 | 144.2 | 12.06× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,410.0 | 1,110.0 | 12.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 300.0 | 12.33× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,856.2 | 230.5 | 12.39× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,164.8 | 173.4 | 12.48× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,117.8 | 168.3 | 12.59× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,300.0 | 500.0 | 12.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,300.0 | 500.0 | 12.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,799.9 | 300.0 | 12.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 300.0 | 12.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,950.4 | 153.1 | 12.74× faster |
| argwhere | 3 elements | 1,397.0 | 109.3 | 12.78× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,995.0 | 2,110.0 | 12.79× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,960.0 | 2,100.0 | 12.84× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,891.2 | 146.8 | 12.89× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,799.9 | 450.0 | 12.89× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,266.6 | 175.5 | 12.92× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,970.0 | 920.0 | 13.01× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,130.0 | 2,070.0 | 13.11× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 206,731.5 | 15,705.0 | 13.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,036.7 | 154.7 | 13.17× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,115.0 | 2,050.0 | 13.23× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 107,731.3 | 8,075.7 | 13.34× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.1 | 500.0 | 13.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 450.0 | 13.44× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,030.0 | 150.0 | 13.53× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,799.9 | 500.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.1 | 500.0 | 13.60× faster |
| Output reuse: mean | 8 × 3, float64 | 2,324.8 | 169.0 | 13.76× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,899.9 | 500.0 | 13.80× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,108.2 | 80.0 | 13.85× faster |
| normalize | 3 elements | 1,281.4 | 91.8 | 13.96× faster |
| unique: return counts | 8 elements | 5,040.0 | 360.0 | 14.00× faster |
| roll | 3 elements | 3,658.5 | 259.7 | 14.08× faster |
| nanmin | 3 elements, finite/NaN | 1,769.5 | 124.7 | 14.18× faster |
| nanmax | 3 elements, finite/NaN | 1,763.3 | 122.3 | 14.42× faster |
| linspace | 3 elements | 2,609.4 | 179.0 | 14.58× faster |
| 3D vector normalization | pre-existing rows | 1,334.9 | 91.5 | 14.58× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,850.0 | 400.0 | 14.62× faster |
| Output reuse: var | 8 × 3, float64 | 5,499.7 | 375.5 | 14.65× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,585.0 | 585.0 | 14.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,899.9 | 400.0 | 14.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,434.4 | 164.1 | 14.84× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 55,473.5 | 3,731.7 | 14.87× faster |
| 2D vector normalization | pre-existing rows | 1,335.7 | 89.2 | 14.97× faster |
| random.seed | seed value | 1,435.3 | 95.7 | 14.99× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,630.0 | 1,960.0 | 15.12× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 29,357.5 | 1,939.5 | 15.14× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 22,636.7 | 1,483.5 | 15.26× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,296.2 | 477.2 | 15.29× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 23,628.5 | 1,541.0 | 15.33× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 15,142.3 | 979.0 | 15.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,200.0 | 400.0 | 15.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 26,979.3 | 1,734.0 | 15.56× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,905.0 | 1,590.0 | 15.66× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,085.0 | 1,580.0 | 15.88× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,325.0 | 1,910.0 | 15.88× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,480.0 | 470.0 | 15.92× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,400.0 | 400.0 | 16.00× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,712.7 | 168.8 | 16.08× faster |
| Array protocol: contains | 3 int64 elements | 975.3 | 60.7 | 16.08× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 333,258.0 | 20,632.2 | 16.15× faster |
| Output reuse: std | 8 × 3, float64 | 5,843.5 | 359.8 | 16.24× faster |
| coplanar: integer points | 576 elements | 18,604.5 | 1,144.0 | 16.26× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,600.0 | 400.0 | 16.50× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,490.0 | 1,540.0 | 16.55× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,715.0 | 1,540.0 | 16.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,585.5 | 153.9 | 16.80× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,365.0 | 1,960.0 | 17.02× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 23,541.3 | 1,346.3 | 17.49× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,725.0 | 1,920.0 | 17.57× faster |
| Arguments: unique equal nan | 8 elements | 4,751.8 | 268.0 | 17.73× faster |
| Arguments: unique options | 8 elements | 8,371.3 | 456.0 | 18.36× faster |
| nansum | 3 elements, finite/NaN | 2,365.5 | 126.5 | 18.70× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,908.0 | 207.5 | 18.83× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,876.5 | 203.0 | 19.10× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,521.5 | 287.0 | 19.24× faster |
| Arguments: var correction | 8 × 3, float64 | 5,590.0 | 280.5 | 19.93× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,505.0 | 122.3 | 20.49× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 42,197.0 | 1,983.0 | 21.28× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 41,613.7 | 1,948.5 | 21.36× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,865.8 | 1,908.2 | 21.42× faster |
| sum | 16,384 values, packed bool | 5,925.0 | 272.5 | 21.74× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,443.8 | 250.2 | 21.75× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 37,721.5 | 1,703.5 | 22.14× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 42,222.2 | 1,905.0 | 22.16× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 37,263.7 | 1,650.8 | 22.57× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,093.0 | 801.5 | 22.57× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,868.0 | 258.0 | 22.74× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 41,782.3 | 1,818.3 | 22.98× faster |
| Arguments: std correction | 8 × 3, float64 | 5,817.0 | 251.5 | 23.13× faster |
| unique: return counts | 512 elements | 7,520.0 | 325.0 | 23.14× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,770.5 | 246.5 | 23.41× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,330.5 | 444.5 | 25.49× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,133.8 | 927.0 | 26.03× faster |
| unique | 1,024 elements | 12,499.0 | 420.6 | 29.72× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 28,619.5 | 954.2 | 29.99× faster |
| unique | 3 elements | 5,400.0 | 167.9 | 32.17× faster |
| isclose | 3 elements | 8,389.0 | 256.7 | 32.67× faster |
| unique: axis=0, return counts | 512 × 2 | 136,820.0 | 4,170.0 | 32.81× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,720.8 | 529.3 | 33.48× faster |
| std | 3 elements | 5,297.5 | 156.5 | 33.85× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,800.0 | 4,450.0 | 34.56× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,125.0 | 5,320.0 | 35.17× faster |
| unique: axis=0, return index | 512 × 2 | 146,160.0 | 4,110.0 | 35.56× faster |
| unique: axis=0, return index | 8 × 2 | 14,620.0 | 410.0 | 35.66× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,160.0 | 530.0 | 38.04× faster |
| var | 3 elements | 4,979.8 | 126.0 | 39.52× faster |
| unique: axis=0, return counts | 8 × 2 | 16,575.0 | 400.0 | 41.44× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 67,951.2 | 1,513.8 | 44.89× faster |
| allclose | 3 elements | 9,441.8 | 178.5 | 52.89× faster |
| 3D vector cross product | pre-existing rows | 10,139.0 | 96.0 | 105.62× faster |
| cross | 3 elements | 10,157.0 | 95.9 | 105.88× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,672.5 | 197.0 | 115.09× faster |
| Array protocol: repr | 3 int64 elements | 11,302.0 | 87.7 | 128.89× faster |
| coplanar | 4 points | 12,597.8 | 68.2 | 184.58× faster |
| coplanar | 1,024 points | 797,768.3 | 998.8 | 798.77× faster |
| get vector math | Python setting | — | 54.8 | — |
| set vector math | Python setting | — | 54.0 | — |
| vector math | Python setting | — | 823.1 | — |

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
