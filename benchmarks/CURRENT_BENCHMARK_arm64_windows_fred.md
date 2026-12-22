# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-22 03:18 Mountain Standard Time on **fred**

Transcendental math: **scalar default**

**5881 benchmark measurements** · **2939 NumPy comparisons**

nvarray faster than NumPy: **2898/2939**
Output reuse at or above 2.0× NumPy: **657/854**
Median nvarray vs NumPy: **3.10× faster** · Average nvarray vs NumPy: **4.69× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| mean: empty rows **NumPy wins** | 10,000 elements | 7,251.7 | 48,405.2 | 6.67× slower |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,190.2 | 3,202.5 | 2.69× slower |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,190.8 | 3,200.7 | 2.69× slower |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,186.5 | 3,182.3 | 2.68× slower |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,197.0 | 3,203.5 | 2.68× slower |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,191.8 | 3,178.0 | 2.67× slower |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,214.5 | 3,205.7 | 2.64× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,028.2 | 25,275.0 | 1.94× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 9,293.3 | 13,797.5 | 1.48× slower |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,541.2 | 9,248.5 | 1.41× slower |
| logical and: int64 / float scalar first **NumPy wins** | 10,000 elements | 6,582.8 | 9,247.0 | 1.40× slower |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,599.2 | 9,245.5 | 1.40× slower |
| logical and: int64 / float scalar **NumPy wins** | 10,000 elements | 6,615.0 | 9,243.5 | 1.40× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,466.7 | 1,963.7 | 1.34× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,803.5 | 11,491.5 | 1.31× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 653.9 | 848.8 | 1.30× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 654.7 | 825.8 | 1.26× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,314.0 | 8,879.0 | 1.21× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,642.5 | 3,032.0 | 1.15× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,862.9 | 10,095.3 | 1.14× slower |
| asarray **NumPy wins** | 1,024 elements | 76.8 | 81.5 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 77.3 | 81.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.8 | 80.0 | 1.04× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,798.5 | 7,074.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 77.0 | 80.0 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,039.8 | 9,363.3 | 1.04× slower |
| log10 **NumPy wins** | 1,024 elements | 4,721.3 | 4,859.5 | 1.03× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,781.7 | 10,038.8 | 1.03× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,717.0 | 6,850.5 | 1.02× slower |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 396.0 | 403.7 | 1.02× slower |
| pow **NumPy wins** | 1,024 elements | 6,860.3 | 6,945.8 | 1.01× slower |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 408.5 | 413.5 | 1.01× slower |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 488,356.0 | 493,752.8 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 6,867.5 | 6,942.1 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.4 | 51.8 | 1.01× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,730.1 | 3,748.4 | 1.00× slower |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 398.7 | 400.0 | 1.00× slower |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,125.5 | 7,140.5 | 1.00× slower |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 100.0 | same speed |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 899.9 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 51.4 | 51.2 | 1.00× faster |
| sinh | 1,024 elements | 4,927.5 | 4,896.7 | 1.01× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,125.2 | 10,039.5 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,135.5 | 6,075.2 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,035.5 | 6,963.8 | 1.01× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,160.3 | 5,106.5 | 1.01× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,530.7 | 8,434.6 | 1.01× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,451.5 | 4,399.5 | 1.01× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,491.7 | 4,431.5 | 1.01× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,328.5 | 4,268.2 | 1.01× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 486,561.8 | 479,243.2 | 1.02× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 10,774.5 | 10,610.7 | 1.02× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 6,400.0 | 1.02× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 387.3 | 381.0 | 1.02× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,189.5 | 3,130.7 | 1.02× faster |
| log1p | 1,024 elements | 4,856.5 | 4,763.8 | 1.02× faster |
| arctan2 | 1,024 elements | 8,689.7 | 8,498.7 | 1.02× faster |
| arcsin | 1,024 elements | 4,248.0 | 4,154.3 | 1.02× faster |
| arctan | 1,024 elements | 3,608.2 | 3,528.5 | 1.02× faster |
| log | 1,024 elements | 3,151.7 | 3,076.3 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,000.0 | 1.03× faster |
| log2 | 1,024 elements | 3,144.8 | 3,059.0 | 1.03× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 495,886.7 | 481,330.8 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,333.5 | 11,000.0 | 1.03× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 498,066.0 | 483,068.8 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,466.3 | 5,292.7 | 1.03× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,872.1 | 5,678.7 | 1.03× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,151.2 | 4,004.7 | 1.04× faster |
| expm1 | 1,024 elements | 2,991.3 | 2,883.5 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,200.1 | 7,900.1 | 1.04× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,543.7 | 4,377.0 | 1.04× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 43,913.5 | 42,252.5 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,494.5 | 4,316.3 | 1.04× faster |
| exp | 1,024 elements | 2,320.7 | 2,221.8 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 8,900.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,100.0 | 1.05× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,482.4 | 13,856.1 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 8,700.1 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 203.4 | 194.3 | 1.05× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 414.2 | 394.3 | 1.05× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,415.3 | 3,243.0 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,850.0 | 6,499.9 | 1.05× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,073.5 | 8,607.0 | 1.05× faster |
| sin | 1,024 elements | 4,121.3 | 3,901.8 | 1.06× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 401.7 | 379.7 | 1.06× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,254.8 | 2,130.7 | 1.06× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 463.8 | 438.0 | 1.06× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,426.0 | 6,972.5 | 1.07× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,416.5 | 6,962.0 | 1.07× faster |
| tan | 1,024 elements | 3,733.4 | 3,500.1 | 1.07× faster |
| Array method: tolist | 3 elements | 104.3 | 97.8 | 1.07× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,449.7 | 6,980.5 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 8,900.1 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 8,800.1 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,095.0 | 5,698.5 | 1.07× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 983.3 | 917.8 | 1.07× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 718.0 | 670.0 | 1.07× faster |
| sin out **Below 2.0×** | 512 elements | 2,750.0 | 2,560.0 | 1.07× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 45,829.5 | 42,639.5 | 1.07× faster |
| cos | 1,024 elements | 2,850.1 | 2,650.1 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,500.1 | 7,900.1 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 91.8 | 85.0 | 1.08× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,689.5 | 7,118.0 | 1.08× faster |
| arccos | 1,024 elements | 4,579.1 | 4,238.7 | 1.08× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,404.5 | 5,814.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 84.5 | 76.5 | 1.10× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,609.0 | 9,552.7 | 1.11× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,671.8 | 92,316.3 | 1.11× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,792.0 | 92,416.0 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 94.5 | 84.5 | 1.12× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,385.8 | 3,019.8 | 1.12× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 265,070.5 | 235,641.8 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 50,184.7 | 44,606.0 | 1.13× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,636.7 | 3,228.3 | 1.13× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,822.5 | 2,476.5 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 55,479.2 | 48,581.3 | 1.14× faster |
| Array method: transpose | 3 elements | 181.3 | 158.5 | 1.14× faster |
| Array method: tolist | 1,024 elements | 11,584.5 | 10,077.0 | 1.15× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,460.8 | 3,007.5 | 1.15× faster |
| Array method: reshape | 1,024 elements | 150.8 | 130.6 | 1.15× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 431,499.3 | 372,579.7 | 1.16× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 350.0 | 300.0 | 1.17× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 192.5 | 165.0 | 1.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 7,199.9 | 1.17× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,516.0 | 7,291.3 | 1.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.1 | 7,099.9 | 1.17× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 269,929.0 | 229,337.5 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 160.8 | 136.3 | 1.18× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,670.0 | 2,260.0 | 1.18× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 445,367.2 | 376,075.3 | 1.18× faster |
| arange: integer step | 10,000 elements | 2,026.3 | 1,703.0 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 215.9 | 180.9 | 1.19× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 446,623.8 | 373,948.8 | 1.19× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,552.6 | 7,138.9 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 249,532.2 | 207,564.0 | 1.20× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,962.3 | 1,626.7 | 1.21× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,961.0 | 1,617.3 | 1.21× faster |
| Arguments: identity dtype | 512 × 512, int64 | 20,060.0 | 16,535.0 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 120.3 | 99.0 | 1.21× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,875.3 | 4,817.1 | 1.22× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,019.0 | 1,652.0 | 1.22× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 250,522.5 | 204,524.8 | 1.22× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 250,803.7 | 204,585.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 180.8 | 146.7 | 1.23× faster |
| mean: empty rows | 576 elements | 4,087.0 | 3,311.8 | 1.23× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 278,327.7 | 222,008.0 | 1.25× faster |
| Array method: ravel | 3 elements | 100.0 | 79.6 | 1.26× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 255,341.5 | 203,140.7 | 1.26× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,231.7 | 5,751.3 | 1.26× faster |
| Array method: ravel | 1,024 elements | 100.3 | 79.7 | 1.26× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 472,030.2 | 375,281.2 | 1.26× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 362.8 | 288.0 | 1.26× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,267.3 | 5,748.3 | 1.26× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,226.0 | 1,757.0 | 1.27× faster |
| isclose | 128 × 128, strided float64, broadcast column | 50,254.0 | 39,660.5 | 1.27× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,325.0 | 5,757.7 | 1.27× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 46,396.0 | 36,328.5 | 1.28× faster |
| minimum | 512 × 1, float64 | 451.5 | 353.3 | 1.28× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,935.0 | 8,527.0 | 1.28× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 291,092.0 | 226,662.5 | 1.28× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,670.8 | 2,064.7 | 1.29× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 864.7 | 668.3 | 1.29× faster |
| allclose | 128 × 128, strided float64, broadcast column | 51,568.8 | 39,826.8 | 1.29× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,212.1 | 6,324.8 | 1.30× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 256,342.0 | 195,671.2 | 1.31× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 315.5 | 240.8 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 105.0 | 80.0 | 1.31× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 318.0 | 241.8 | 1.32× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,212.5 | 38,932.5 | 1.32× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 873.5 | 664.0 | 1.32× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,260.8 | 19,193.7 | 1.32× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 289.3 | 219.7 | 1.32× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,737.7 | 35,501.0 | 1.32× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,974.3 | 4,533.5 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,982.3 | 4,539.0 | 1.32× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,392.7 | 1,056.2 | 1.32× faster |
| Array method: reshape | 3 elements | 151.3 | 114.6 | 1.32× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,950.0 | 6,750.1 | 1.33× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,675.3 | 2,771.5 | 1.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 6,700.1 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.0 | 90.0 | 1.33× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,660.0 | 1,245.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,176.2 | 19,624.0 | 1.33× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 735.2 | 550.8 | 1.33× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 433.2 | 324.0 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,493.5 | 3,353.5 | 1.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,491.5 | 3,340.8 | 1.34× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,941.2 | 1,435.7 | 1.35× faster |
| arange: integer step float dtype | 10,000 elements | 3,445.8 | 2,544.5 | 1.35× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,935.5 | 1,428.0 | 1.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.1 | 6,700.1 | 1.36× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 311.3 | 228.7 | 1.36× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 446.0 | 325.3 | 1.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 6,700.1 | 1.37× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 4,623.7 | 3,367.0 | 1.37× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 320.3 | 232.8 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,402.5 | 1,014.1 | 1.38× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 360.0 | 260.0 | 1.38× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 300.0 | 216.2 | 1.39× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,790.7 | 147,586.0 | 1.39× faster |
| negative | 1,024 elements | 429.1 | 309.2 | 1.39× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,549.5 | 3,268.5 | 1.39× faster |
| arange: descending float | 10,000 elements | 3,483.2 | 2,498.0 | 1.39× faster |
| float64 | scalar 3 | 109.5 | 78.5 | 1.39× faster |
| float64 | scalar 1,024 | 110.0 | 78.8 | 1.40× faster |
| arange: fractional step | 10,000 elements | 3,503.3 | 2,504.5 | 1.40× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,621.5 | 2,586.8 | 1.40× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 240,268.0 | 169,799.0 | 1.42× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,615.8 | 3,261.3 | 1.42× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 269.0 | 189.3 | 1.42× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 285.8 | 199.7 | 1.43× faster |
| zeros | 1,024 elements | 244.4 | 169.4 | 1.44× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,707.8 | 2,568.5 | 1.44× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 271.0 | 187.0 | 1.45× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.1 | 7,650.0 | 1.45× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,125.5 | 1,462.3 | 1.45× faster |
| iterable | 1,024 elements | 110.8 | 75.5 | 1.47× faster |
| iterable | 3 elements | 111.3 | 75.7 | 1.47× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 250,203.5 | 169,636.2 | 1.47× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,595.7 | 5,825.9 | 1.48× faster |
| Arguments: ones dtype | 512 × 3, int64 | 930.0 | 630.0 | 1.48× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 252.8 | 171.0 | 1.48× faster |
| Arguments: empty dtype | 8 × 3, int64 | 190.0 | 128.5 | 1.48× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 444.0 | 299.2 | 1.48× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 230.0 | 155.0 | 1.48× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 193.0 | 130.0 | 1.48× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 344.0 | 231.3 | 1.49× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 334.7 | 225.0 | 1.49× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 7,700.0 | 1.49× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,694.5 | 93,378.0 | 1.50× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 139,644.0 | 93,307.0 | 1.50× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,559.0 | 69,128.5 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 599.9 | 400.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 345.8 | 230.5 | 1.50× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,873.9 | 3,907.1 | 1.50× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 333.0 | 220.2 | 1.51× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 215.5 | 142.5 | 1.51× faster |
| nvarray | 1,024 elements | 244.2 | 161.4 | 1.51× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,267.9 | 5,462.8 | 1.51× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 7,899.9 | 1.52× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,306.5 | 5,449.3 | 1.52× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,495.2 | 3,604.4 | 1.52× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,587.1 | 1,040.5 | 1.53× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 262,729.0 | 170,654.8 | 1.54× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 7,900.1 | 1.56× faster |
| integer add | 1,024 elements, int64 | 496.5 | 318.1 | 1.56× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 303.0 | 194.0 | 1.56× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,008.7 | 1,285.0 | 1.56× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,108.0 | 1,348.3 | 1.56× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 265,914.3 | 169,848.0 | 1.57× faster |
| nvarray | 3 elements | 134.7 | 85.6 | 1.57× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 15,998.8 | 10,086.5 | 1.59× faster |
| interp.periodic | 1,024 elements | 25,913.7 | 16,233.2 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 499.9 | 1.60× faster |
| arange: bool | 1 elements | 216.2 | 134.3 | 1.61× faster |
| zeros | 3 elements | 134.6 | 83.5 | 1.61× faster |
| empty | 3 elements | 134.9 | 83.4 | 1.62× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,251.0 | 1,391.0 | 1.62× faster |
| sqrt | 1,024 elements | 632.2 | 390.1 | 1.62× faster |
| absolute | 1,024 elements | 433.6 | 267.2 | 1.62× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,955.5 | 1,204.3 | 1.62× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,499.9 | 3,386.0 | 1.62× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,952.0 | 1,200.8 | 1.63× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 328.3 | 201.7 | 1.63× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,955.5 | 1,196.1 | 1.63× faster |
| frombuffer.writable | 1,024 elements | 171.7 | 105.0 | 1.64× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 550.0 | 1.64× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,955.1 | 1,193.4 | 1.64× faster |
| arange: integer step float dtype | 576 elements | 548.5 | 334.7 | 1.64× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,262.5 | 1,380.7 | 1.64× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,607.3 | 1,591.0 | 1.64× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,957.0 | 1,193.7 | 1.64× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 280.5 | 171.0 | 1.64× faster |
| abs | 1,024 elements | 437.9 | 266.7 | 1.64× faster |
| Arguments: empty dtype | 512 × 3, int64 | 230.0 | 140.0 | 1.64× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 3, float64/float64 | 113,281.7 | 68,711.8 | 1.65× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 113,967.5 | 69,079.2 | 1.65× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,210.0 | 1,339.5 | 1.65× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 14,816.7 | 8,970.2 | 1.65× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,104.5 | 1,273.5 | 1.65× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,354.7 | 1,420.3 | 1.66× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 287.7 | 173.5 | 1.66× faster |
| integer operator.add | 1,024 elements, int64 | 506.2 | 304.8 | 1.66× faster |
| Arguments: full dtype | 512 × 3, int64 | 930.0 | 560.0 | 1.66× faster |
| frombuffer.writable | 3 elements | 172.7 | 104.0 | 1.66× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 401.0 | 241.3 | 1.66× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,991.4 | 1,196.1 | 1.66× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 345.8 | 206.0 | 1.68× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 313.5 | 186.0 | 1.69× faster |
| arange: bool | 2 elements | 223.7 | 132.8 | 1.69× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,018.0 | 1,197.0 | 1.69× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,345.7 | 1,389.8 | 1.69× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,357.0 | 1,394.9 | 1.69× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,360.9 | 1,393.7 | 1.69× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,360.5 | 1,393.0 | 1.69× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,359.8 | 1,391.0 | 1.70× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 4,872.5 | 2,864.7 | 1.70× faster |
| sin out **Below 2.0×** | 8 elements | 290.0 | 170.0 | 1.71× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,595.2 | 1,514.5 | 1.71× faster |
| frombuffer | 1,024 elements | 173.0 | 100.2 | 1.73× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 330.8 | 191.5 | 1.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 8,100.1 | 1.73× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 8,500.1 | 1.73× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 576 elements | 1,126.0 | 650.3 | 1.73× faster |
| frombuffer | 3 elements | 174.5 | 100.7 | 1.73× faster |
| integer floor divide | 3 elements, int64 | 267.1 | 154.2 | 1.73× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,303.8 | 4,788.9 | 1.73× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,564.5 | 1,477.7 | 1.74× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,222.0 | 4,737.6 | 1.74× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,857.7 | 2,219.0 | 1.74× faster |
| sqrt out **Below 2.0×** | 512 elements | 470.0 | 270.0 | 1.74× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 8,599.9 | 1.74× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 378.5 | 217.0 | 1.74× faster |
| sinh | 3 elements | 284.8 | 163.0 | 1.75× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 576 elements | 1,135.2 | 649.7 | 1.75× faster |
| arctan | 3 elements | 287.5 | 164.5 | 1.75× faster |
| arcsinh | 3 elements | 293.5 | 167.8 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 695.3 | 396.9 | 1.75× faster |
| logical and: int64 / float scalar first | 576 elements | 1,130.0 | 644.2 | 1.75× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,206.0 | 2,961.0 | 1.76× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,304.2 | 4,718.7 | 1.76× faster |
| Column-major output: add | 16 × 8, float64, transposed | 384.3 | 218.0 | 1.76× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 523.5 | 297.0 | 1.76× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,564.9 | 4,853.7 | 1.76× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 262.5 | 148.7 | 1.76× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,300.0 | 8,100.1 | 1.77× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 339,017.0 | 191,984.2 | 1.77× faster |
| Output reuse: amax **Below 2.0×** | 512 × 3, float64 | 9,255.5 | 5,241.0 | 1.77× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,095.0 | 620.0 | 1.77× faster |
| integer minimum | 1,024 elements, int64 | 528.7 | 299.3 | 1.77× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 301.7 | 170.7 | 1.77× faster |
| logical and: int64 / float scalar | 576 elements | 1,135.0 | 642.3 | 1.77× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,545.0 | 870.0 | 1.78× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 402.0 | 226.2 | 1.78× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 302.5 | 170.0 | 1.78× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 714.8 | 401.6 | 1.78× faster |
| empty | 1,024 elements | 158.7 | 89.1 | 1.78× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 871.2 | 489.0 | 1.78× faster |
| ones | 1,024 elements | 768.9 | 430.1 | 1.79× faster |
| integer maximum | 1,024 elements, int64 | 535.2 | 299.2 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 971.1 | 542.2 | 1.79× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,082.0 | 1,719.0 | 1.79× faster |
| arcsin | 3 elements | 287.5 | 160.3 | 1.79× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 301,998.5 | 168,109.7 | 1.80× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,691.8 | 2,053.8 | 1.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 7,500.1 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,091.8 | 1,158.8 | 1.81× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 402.0 | 222.5 | 1.81× faster |
| log1p | 3 elements | 291.5 | 161.3 | 1.81× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 395.7 | 218.8 | 1.81× faster |
| integer remainder | 3 elements, int64 | 265.5 | 146.6 | 1.81× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,313.3 | 4,591.4 | 1.81× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,233.4 | 4,543.2 | 1.81× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 309.0 | 170.3 | 1.81× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 327.3 | 180.3 | 1.82× faster |
| size | 1,024 elements | 184.5 | 101.5 | 1.82× faster |
| size | 3 elements | 185.0 | 101.5 | 1.82× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 1,934.0 | 1,060.0 | 1.82× faster |
| exp | 3 elements | 282.2 | 154.3 | 1.83× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 722.3 | 394.5 | 1.83× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,576.5 | 4,682.5 | 1.83× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,345.0 | 734.3 | 1.83× faster |
| arctan2 | 3 elements | 287.2 | 156.6 | 1.83× faster |
| expm1 | 3 elements | 287.0 | 156.5 | 1.83× faster |
| 2D vector component-wise division | pre-existing rows | 280.1 | 152.7 | 1.83× faster |
| multiply | 1,024 elements | 507.8 | 276.6 | 1.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 708.6 | 385.9 | 1.84× faster |
| add | 1,024 elements | 510.4 | 277.7 | 1.84× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 7,500.1 | 1.84× faster |
| Arguments: searchsorted right | 512 elements | 700.0 | 380.0 | 1.84× faster |
| integer mod | 3 elements, int64 | 270.6 | 146.9 | 1.84× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 653.0 | 351.7 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 324.5 | 174.5 | 1.86× faster |
| subtract | 1,024 elements | 511.6 | 274.9 | 1.86× faster |
| log2 | 3 elements | 281.0 | 151.0 | 1.86× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 297.8 | 159.7 | 1.86× faster |
| isnan | 1,024 elements | 454.0 | 242.7 | 1.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 681.6 | 364.5 | 1.87× faster |
| empty like | 3 elements | 227.5 | 121.5 | 1.87× faster |
| Output reuse: amin **Below 2.0×** | 512 × 3, float64 | 9,279.7 | 4,953.7 | 1.87× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,594.2 | 4,584.0 | 1.87× faster |
| isinf | 1,024 elements | 458.0 | 244.3 | 1.88× faster |
| square | 3 elements | 278.0 | 148.2 | 1.88× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,186.7 | 1,165.6 | 1.88× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 378.5 | 201.8 | 1.88× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 212.5 | 113.2 | 1.88× faster |
| Array method: prod | 1,024 elements | 1,727.8 | 918.0 | 1.88× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 28,043,266.7 | 14,899,550.0 | 1.88× faster |
| log10 | 3 elements | 295.7 | 157.0 | 1.88× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,346.4 | 1,244.7 | 1.89× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,175.4 | 1,153.1 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 408.5 | 216.2 | 1.89× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,158.5 | 1,140.8 | 1.89× faster |
| integer operator.power | 3 elements, int64 | 281.6 | 148.8 | 1.89× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,899.7 | 2,060.7 | 1.89× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 325.5 | 172.0 | 1.89× faster |
| copysign | 1,024 elements | 745.8 | 394.0 | 1.89× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 3, float64/float64 | 2,202.8 | 1,163.5 | 1.89× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 132,240.2 | 69,840.5 | 1.89× faster |
| log | 3 elements | 281.2 | 148.5 | 1.89× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,100.0 | 580.0 | 1.90× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,363.5 | 7,560.5 | 1.90× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,168.4 | 1,140.6 | 1.90× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 401.3 | 211.0 | 1.90× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 765.2 | 402.3 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 748.8 | 392.6 | 1.91× faster |
| Column-major output: square | 16 × 8, float64, transposed | 356.8 | 186.7 | 1.91× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 541.8 | 283.5 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 964.8 | 504.7 | 1.91× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,417.3 | 1,261.8 | 1.92× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 869.0 | 453.0 | 1.92× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 121,750.2 | 63,441.5 | 1.92× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,182.4 | 1,136.7 | 1.92× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,405.0 | 731.2 | 1.92× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,175.4 | 1,132.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,187.5 | 1,135.9 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,400.0 | 1.93× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,574.8 | 4,444.6 | 1.93× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 766.8 | 396.5 | 1.93× faster |
| Array method: flatten | 3 elements | 174.8 | 90.3 | 1.94× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,099.5 | 8,827.2 | 1.94× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 373.5 | 192.8 | 1.94× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 122,307.0 | 63,103.7 | 1.94× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 737.0 | 380.2 | 1.94× faster |
| Array method: astype | 3 elements | 215.5 | 111.2 | 1.94× faster |
| arange: integer step | 576 elements | 512.3 | 263.5 | 1.94× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 2,054.5 | 1,056.0 | 1.95× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 698.0 | 358.6 | 1.95× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 738.0 | 379.0 | 1.95× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 739.0 | 379.5 | 1.95× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,900.0 | 10,200.0 | 1.95× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 742.5 | 380.5 | 1.95× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 743.7 | 381.0 | 1.95× faster |
| arange: fractional step | 576 elements | 586.5 | 300.2 | 1.95× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,010.5 | 1,027.0 | 1.96× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 335.7 | 171.5 | 1.96× faster |
| divmod | 1,024 elements | 7,909.9 | 4,039.7 | 1.96× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,234.4 | 1,140.6 | 1.96× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 742.2 | 378.7 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 713.7 | 364.1 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 740.6 | 377.7 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,993.0 | 1,016.4 | 1.96× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,862.1 | 2,985.8 | 1.96× faster |
| Arguments: empty like shape | 8 × 3, float64 | 279.5 | 142.2 | 1.96× faster |
| isscalar | 3 elements | 440.3 | 224.0 | 1.97× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,568.8 | 798.0 | 1.97× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,248.8 | 1,141.4 | 1.97× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,250.8 | 1,140.6 | 1.97× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,254.7 | 1,142.2 | 1.97× faster |
| Array method: copy | 3 elements | 172.3 | 87.2 | 1.98× faster |
| full | 1,024 elements | 723.7 | 365.7 | 1.98× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,259.4 | 1,141.4 | 1.98× faster |
| isscalar | 1,024 elements | 441.5 | 223.0 | 1.98× faster |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,002.3 | 1,010.5 | 1.98× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 729.3 | 368.0 | 1.98× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,540.8 | 1,783.5 | 1.99× faster |
| ndim | 3 elements | 155.0 | 78.0 | 1.99× faster |
| squared length | 128 values, packed bool | 209.0 | 105.0 | 1.99× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 417.2 | 209.5 | 1.99× faster |
| ndim | 1,024 elements | 155.5 | 78.0 | 1.99× faster |
| arccos | 3 elements | 251.8 | 126.3 | 1.99× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,513.2 | 4,266.9 | 2.00× faster |
| sin | 3 elements | 251.5 | 126.0 | 2.00× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,410.9 | 1,207.8 | 2.00× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,394.5 | 1,199.2 | 2.00× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,401.2 | 1,200.8 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| true divide | 1,024 elements | 506.9 | 253.4 | 2.00× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 386,070.7 | 192,397.3 | 2.01× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 731.6 | 364.5 | 2.01× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,409.8 | 1,200.0 | 2.01× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,408.6 | 1,199.2 | 2.01× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,344.2 | 4,152.2 | 2.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,299.9 | 10,100.1 | 2.01× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 350.8 | 174.5 | 2.01× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,410.5 | 1,199.2 | 2.01× faster |
| Output reuse: isinf | 512 × 3, float64 | 385.5 | 191.8 | 2.01× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 972.0 | 483.0 | 2.01× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 735.2 | 364.8 | 2.01× faster |
| Output reuse: isnan | 512 × 3, float64 | 386.7 | 191.8 | 2.02× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 743.8 | 368.0 | 2.02× faster |
| tan | 3 elements | 251.7 | 124.5 | 2.02× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 365,328.5 | 180,659.0 | 2.02× faster |
| divide | 1,024 elements | 512.9 | 253.6 | 2.02× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,014.1 | 995.7 | 2.02× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 379.5 | 187.5 | 2.02× faster |
| isnan | 3 elements | 282.5 | 139.5 | 2.03× faster |
| cos | 3 elements | 247.2 | 122.0 | 2.03× faster |
| square | 1,024 elements | 473.5 | 233.8 | 2.03× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 735.9 | 363.3 | 2.03× faster |
| Array method: flatten | 1,024 elements | 364.4 | 179.7 | 2.03× faster |
| arange: descending float | 576 elements | 614.0 | 302.5 | 2.03× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 542.6 | 267.2 | 2.03× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 325.0 | 160.0 | 2.03× faster |
| arange: float stop | 10,000 elements | 3,473.8 | 1,709.5 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,779.7 | 1,364.1 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,784.8 | 1,365.2 | 2.04× faster |
| Array method: copy | 1,024 elements | 362.0 | 177.5 | 2.04× faster |
| maximum | 1,024 elements | 507.7 | 248.8 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,305.9 | 1,128.1 | 2.04× faster |
| minimum | 1,024 elements | 509.0 | 249.0 | 2.04× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,543.6 | 4,175.5 | 2.05× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 722.3 | 352.3 | 2.05× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 705.5 | 343.8 | 2.05× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 729.7 | 355.1 | 2.06× faster |
| isinf | 3 elements | 283.7 | 138.0 | 2.06× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 567.2 | 275.8 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.1 | 5,200.0 | 2.06× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 550.0 | 267.2 | 2.06× faster |
| logical and | 3 elements | 270.7 | 131.4 | 2.06× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 376.2 | 182.5 | 2.06× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 726.6 | 352.3 | 2.06× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 557.8 | 270.3 | 2.06× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,342.3 | 650.0 | 2.07× faster |
| Output reuse: copysign | 512 × 3, float64 | 933.5 | 452.0 | 2.07× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,590.0 | 2,700.0 | 2.07× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,574.0 | 760.2 | 2.07× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 565.2 | 273.0 | 2.07× faster |
| where(condition): 1d | 8 elements | 290.0 | 140.0 | 2.07× faster |
| signbit | 3 elements | 284.5 | 137.2 | 2.07× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 351.5 | 169.5 | 2.07× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,000.0 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,999.9 | 2.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 724.2 | 348.0 | 2.08× faster |
| hypot | 3 elements | 268.9 | 129.1 | 2.08× faster |
| right shift | 1,024 elements | 547.0 | 262.7 | 2.08× faster |
| sqrt out | 8 elements | 250.0 | 120.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,200.0 | 2.08× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 346.3 | 166.0 | 2.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 720.3 | 345.3 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,850.0 | 5,200.0 | 2.09× faster |
| isfinite | 3 elements | 288.5 | 138.2 | 2.09× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,949.8 | 933.5 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,931.3 | 924.6 | 2.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 55,353.0 | 26,449.0 | 2.09× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,699.2 | 1,286.7 | 2.10× faster |
| squeeze | 1 × 16 × 64 | 256.5 | 122.3 | 2.10× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 350.0 | 166.8 | 2.10× faster |
| Output reuse: signbit | 512 × 3, float64 | 353.5 | 168.3 | 2.10× faster |
| nanmin | 1,024 elements, finite/NaN | 1,916.3 | 912.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 694.1 | 329.7 | 2.11× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 194,420.7 | 92,298.7 | 2.11× faster |
| degrees | 3 elements | 243.1 | 115.4 | 2.11× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 275.0 | 130.5 | 2.11× faster |
| fromiter | 3 elements | 402.2 | 190.7 | 2.11× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 200,785.0 | 95,033.5 | 2.11× faster |
| operator.floordiv | 3 elements | 281.7 | 133.2 | 2.11× faster |
| operator.divmod | 3 elements | 597.7 | 282.5 | 2.12× faster |
| Column-major output: less | 16 × 8, float64, transposed | 368.3 | 174.0 | 2.12× faster |
| rad2deg | 3 elements | 244.7 | 115.5 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,005.9 | 946.1 | 2.12× faster |
| fmin | 1,024 elements | 559.2 | 263.5 | 2.12× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,723.2 | 7,399.5 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 755.5 | 355.5 | 2.13× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,743.5 | 7,407.0 | 2.13× faster |
| Output reuse: invert | 512 × 3, int64 | 425.3 | 200.0 | 2.13× faster |
| nanmax | 1,024 elements, finite/NaN | 1,928.8 | 907.0 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 365.6 | 171.9 | 2.13× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 830.0 | 390.0 | 2.13× faster |
| Column-major output: add | 16 × 8, int64, transposed | 390.8 | 183.5 | 2.13× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 245.5 | 115.3 | 2.13× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 559.4 | 262.5 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,775.8 | 5,995.2 | 2.13× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 746.1 | 350.0 | 2.13× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,865.3 | 7,433.5 | 2.13× faster |
| array | 3 elements | 235.5 | 110.2 | 2.14× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,616.8 | 3,093.7 | 2.14× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 15,849.0 | 7,406.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,339.8 | 1,093.0 | 2.14× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 364.0 | 170.0 | 2.14× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 267.3 | 124.8 | 2.14× faster |
| radians | 3 elements | 242.1 | 113.0 | 2.14× faster |
| full like | 1,024 elements | 874.2 | 407.7 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 731.3 | 341.0 | 2.14× faster |
| arange: float dtype | 10,000 elements | 3,453.8 | 1,610.3 | 2.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,501.7 | 5,825.8 | 2.15× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,958.0 | 6,967.5 | 2.15× faster |
| fmax | 1,024 elements | 567.0 | 264.0 | 2.15× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,951.5 | 908.0 | 2.15× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,645.5 | 3,091.7 | 2.15× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 355.0 | 165.0 | 2.15× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 365.6 | 169.9 | 2.15× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 16,788.4 | 7,800.0 | 2.15× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,270.0 | 590.0 | 2.15× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,653.0 | 3,090.3 | 2.15× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 280.0 | 130.0 | 2.15× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,651.8 | 3,088.2 | 2.15× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,232.7 | 3,817.9 | 2.16× faster |
| deg2rad | 3 elements | 243.9 | 113.0 | 2.16× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,239.1 | 3,815.8 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,453.1 | 1,135.5 | 2.16× faster |
| rint | 3 elements | 280.0 | 129.5 | 2.16× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 608.2 | 281.0 | 2.16× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 275.5 | 127.3 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 714.1 | 329.7 | 2.17× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 367.2 | 169.5 | 2.17× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 355.3 | 164.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 357.0 | 164.8 | 2.17× faster |
| left shift | 1,024 elements | 527.0 | 243.2 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 743.8 | 343.0 | 2.17× faster |
| Arguments: unravel index order | 8 coordinates, F order | 700.7 | 323.0 | 2.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 707.8 | 326.2 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,926.6 | 887.5 | 2.17× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 367.5 | 169.2 | 2.17× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 387.3 | 178.2 | 2.17× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 580.0 | 266.8 | 2.17× faster |
| Output reuse: floor divide | 8 × 3, float64 | 585.5 | 269.0 | 2.18× faster |
| integer negative | 3 elements, int64 | 244.1 | 112.2 | 2.18× faster |
| Output reuse: sign | 512 × 3, float64 | 951.0 | 436.5 | 2.18× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 276.5 | 126.8 | 2.18× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 960.0 | 440.0 | 2.18× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 817.3 | 374.2 | 2.18× faster |
| integer divmod | 3 elements, int64 | 586.5 | 268.6 | 2.18× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,575.9 | 3,926.7 | 2.18× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 384.3 | 175.8 | 2.19× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 357.0 | 163.3 | 2.19× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 356.5 | 163.0 | 2.19× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,387.5 | 1,091.4 | 2.19× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 375.7 | 171.8 | 2.19× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 356.8 | 163.0 | 2.19× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 371.2 | 169.5 | 2.19× faster |
| where(condition): 2d | 8 × 2 | 460.0 | 210.0 | 2.19× faster |
| Output reuse: degrees | 8 × 3, float64 | 226.7 | 103.5 | 2.19× faster |
| Arguments: interp period | 512 elements | 11,125.0 | 5,075.0 | 2.19× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,270.0 | 1,035.0 | 2.19× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 309.3 | 141.0 | 2.19× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,068.0 | 941.5 | 2.20× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 397.2 | 180.8 | 2.20× faster |
| unravel index | 3 elements | 535.0 | 243.2 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: empty like shape | 512 × 3, float64 | 330.0 | 150.0 | 2.20× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 373.2 | 169.5 | 2.20× faster |
| copysign | 3 elements | 299.5 | 136.0 | 2.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 748.8 | 339.8 | 2.20× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 119,183,166.7 | 54,082,233.3 | 2.20× faster |
| integer negative | 1,024 elements, int64 | 427.5 | 193.9 | 2.20× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 56,769.0 | 25,745.2 | 2.21× faster |
| shape | 3 elements | 173.5 | 78.5 | 2.21× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,089.0 | 944.7 | 2.21× faster |
| pow | 3 elements | 285.6 | 129.2 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,166.0 | 978.9 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| fmin.different | 1,024 elements | 529.2 | 239.0 | 2.21× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 396.5 | 179.0 | 2.22× faster |
| invert | 3 elements | 248.2 | 111.8 | 2.22× faster |
| operator.right shift | 1,024 elements | 562.2 | 253.2 | 2.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 554.3 | 249.6 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 557.2 | 250.7 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 720.7 | 324.2 | 2.22× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,538.7 | 1,141.8 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 776.6 | 349.2 | 2.22× faster |
| around.decimals | 3 elements | 1,587.8 | 714.0 | 2.22× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 8,217.3 | 3,694.8 | 2.22× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,776.3 | 46,205.5 | 2.22× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 706.2 | 317.2 | 2.23× faster |
| rint | 1,024 elements | 466.5 | 209.5 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 704.7 | 316.4 | 2.23× faster |
| power | 3 elements | 287.8 | 129.1 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 534.0 | 239.5 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,544.1 | 1,141.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 728.5 | 326.6 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,547.7 | 1,141.0 | 2.23× faster |
| bitwise invert | 3 elements | 249.8 | 111.7 | 2.24× faster |
| trunc | 1,024 elements | 460.8 | 206.0 | 2.24× faster |
| shape | 1,024 elements | 174.5 | 78.0 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,551.2 | 1,140.2 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,553.9 | 1,141.4 | 2.24× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 554.3 | 247.7 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 762.5 | 340.6 | 2.24× faster |
| bitwise or | 1,024 elements | 483.8 | 216.1 | 2.24× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,424.7 | 1,528.7 | 2.24× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 789.5 | 352.3 | 2.24× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,499.2 | 1,561.2 | 2.24× faster |
| integer operator.remainder | 3 elements, int64 | 280.8 | 125.2 | 2.24× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,606.5 | 6,067.0 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 732.8 | 326.6 | 2.24× faster |
| Arguments: astype dtype | 8 × 3, float64 | 234.5 | 104.5 | 2.24× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,398.2 | 6,861.8 | 2.24× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 346.5 | 154.3 | 2.25× faster |
| minimum | 3 elements | 271.1 | 120.7 | 2.25× faster |
| bitwise not | 3 elements | 250.3 | 111.4 | 2.25× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 555.1 | 246.9 | 2.25× faster |
| ones like | 1,024 elements | 1,026.5 | 456.5 | 2.25× faster |
| trunc | 3 elements | 280.8 | 124.8 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 732.0 | 325.0 | 2.25× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 350.0 | 155.2 | 2.25× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 402.7 | 178.5 | 2.26× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 292.2 | 129.5 | 2.26× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 794.5 | 352.0 | 2.26× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 735.9 | 325.8 | 2.26× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 794.5 | 351.6 | 2.26× faster |
| integer absolute | 3 elements, int64 | 244.3 | 108.0 | 2.26× faster |
| Array method: max | 1,024 elements | 520.0 | 229.9 | 2.26× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 557.0 | 246.1 | 2.26× faster |
| Array protocol: unpickle | 3 int64 elements | 2,020.6 | 891.8 | 2.27× faster |
| result type | 3 elements | 152.9 | 67.5 | 2.27× faster |
| Output reuse: fmin | 512 × 3, float64 | 809.0 | 356.7 | 2.27× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,599.9 | 2,469.1 | 2.27× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 547.7 | 241.4 | 2.27× faster |
| maximum | 3 elements | 271.0 | 119.4 | 2.27× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 560.2 | 246.9 | 2.27× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 387.5 | 170.7 | 2.27× faster |
| result type | 1,024 elements | 153.0 | 67.4 | 2.27× faster |
| bitwise xor | 1,024 elements | 487.5 | 214.6 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.8 | 990.6 | 2.27× faster |
| reshape | 1,024 elements | 467.5 | 205.8 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,995.7 | 878.1 | 2.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 440.0 | 2.27× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 888.5 | 390.8 | 2.27× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 556.7 | 244.8 | 2.27× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 725.4 | 318.7 | 2.28× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 837.5 | 368.0 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 715.6 | 314.1 | 2.28× faster |
| integer abs | 3 elements, int64 | 245.3 | 107.5 | 2.28× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,050.0 | 460.0 | 2.28× faster |
| Output reuse: fmax | 512 × 3, float64 | 819.5 | 359.0 | 2.28× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,528.6 | 1,107.7 | 2.28× faster |
| Array method: min | 1,024 elements | 528.8 | 231.6 | 2.28× faster |
| operator.left shift | 1,024 elements | 535.1 | 234.2 | 2.28× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 551.6 | 241.4 | 2.28× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,510.9 | 2,407.6 | 2.29× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 558.6 | 243.8 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 721.9 | 314.8 | 2.29× faster |
| Output reuse: radians | 8 × 3, float64 | 227.0 | 99.0 | 2.29× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 665.0 | 290.0 | 2.29× faster |
| concatenate | 3 elements | 471.5 | 205.5 | 2.29× faster |
| integer minimum | 3 elements, int64 | 264.4 | 115.2 | 2.30× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 109,982.5 | 47,884.7 | 2.30× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,025.8 | 44,845.7 | 2.30× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,921.8 | 836.0 | 2.30× faster |
| bitwise and | 1,024 elements | 495.4 | 215.5 | 2.30× faster |
| integer abs | 1,024 elements, int64 | 445.2 | 193.6 | 2.30× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,667.5 | 725.0 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 548.0 | 238.3 | 2.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 555.5 | 241.4 | 2.30× faster |
| Arguments: fromiter count | 8 Python integers | 504.3 | 219.0 | 2.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 557.4 | 241.8 | 2.31× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 371,099.0 | 160,785.2 | 2.31× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 555.9 | 240.6 | 2.31× faster |
| Arguments: transpose axes | 512 × 3, float64 | 370.0 | 160.0 | 2.31× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,854.0 | 5,987.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,171.9 | 1,370.3 | 2.31× faster |
| round.decimals | 3 elements | 1,580.5 | 682.5 | 2.32× faster |
| signbit | 1,024 elements | 421.5 | 182.0 | 2.32× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 835.9 | 360.9 | 2.32× faster |
| floor | 1,024 elements | 434.5 | 187.5 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,165.6 | 1,365.6 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,400.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 4,400.0 | 2.32× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.8 | 237.5 | 2.32× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 844.5 | 364.1 | 2.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,250.0 | 2.32× faster |
| integer maximum | 3 elements, int64 | 265.1 | 114.2 | 2.32× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.4 | 237.1 | 2.32× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 395.3 | 170.2 | 2.32× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.6 | 237.5 | 2.32× faster |
| transpose | 1 × 3 | 291.5 | 125.5 | 2.32× faster |
| arange: float stop | 576 elements | 526.2 | 226.2 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 846.9 | 364.1 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 790.6 | 339.8 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 609.4 | 261.7 | 2.33× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 380.7 | 163.5 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,723.8 | 1,169.1 | 2.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 551.6 | 236.7 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 788.3 | 338.3 | 2.33× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 415.5 | 178.3 | 2.33× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,658.0 | 2,427.2 | 2.33× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 300.0 | 2.33× faster |
| Arguments: transpose axes | 8 × 3, float64 | 359.5 | 154.0 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 716.8 | 307.0 | 2.33× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,058.0 | 1,309.8 | 2.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 724.2 | 310.2 | 2.34× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 845.7 | 362.1 | 2.34× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 793.8 | 339.8 | 2.34× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,737.1 | 1,171.5 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.1 | 4,150.0 | 2.34× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,032.0 | 441.5 | 2.34× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 599.2 | 256.3 | 2.34× faster |
| ceil | 1,024 elements | 427.6 | 182.9 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 774.6 | 331.2 | 2.34× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 601.2 | 257.0 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 855.5 | 365.6 | 2.34× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.8 | 238.3 | 2.34× faster |
| integer absolute | 1,024 elements, int64 | 451.7 | 192.9 | 2.34× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 719.1 | 307.0 | 2.34× faster |
| transpose | 16 × 64 | 294.0 | 125.5 | 2.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,736.3 | 1,167.2 | 2.34× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 547.7 | 233.6 | 2.34× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,349.5 | 6,118.5 | 2.35× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,004.3 | 1,279.2 | 2.35× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 412,293.7 | 175,478.3 | 2.35× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 112,950.3 | 48,065.2 | 2.35× faster |
| empty like | 1,024 elements | 251.5 | 107.0 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,753.9 | 1,171.5 | 2.35× faster |
| isfinite | 1,024 elements | 452.0 | 192.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,753.5 | 1,168.7 | 2.36× faster |
| Output reuse: vecdot | 8 × 3, float64 | 534.7 | 226.7 | 2.36× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,404.8 | 6,930.5 | 2.37× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 588.0 | 248.2 | 2.37× faster |
| integer positive | 1,024 elements, int64 | 443.1 | 187.0 | 2.37× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,608.7 | 6,997.5 | 2.37× faster |
| bitwise invert | 1,024 elements | 447.4 | 188.3 | 2.38× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 338.0 | 142.3 | 2.38× faster |
| logical xor | 3 elements | 267.4 | 112.4 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,389.8 | 1,003.1 | 2.38× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,365.5 | 1,412.5 | 2.38× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,918.3 | 805.0 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 544.8 | 228.5 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,085.0 | 455.0 | 2.38× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 112,341.5 | 47,079.0 | 2.39× faster |
| integer subtract | 1,024 elements, int64 | 515.4 | 216.0 | 2.39× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 583.5 | 244.5 | 2.39× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 607.8 | 254.7 | 2.39× faster |
| fmax | 3 elements | 311.8 | 130.5 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,100.0 | 2.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,470.3 | 5,210.7 | 2.39× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,364.0 | 1,405.5 | 2.39× faster |
| integer multiply | 1,024 elements, int64 | 795.7 | 332.4 | 2.39× faster |
| around.decimals | 1,024 elements | 2,214.5 | 923.7 | 2.40× faster |
| fmin | 3 elements | 316.5 | 132.0 | 2.40× faster |
| sign | 3 elements | 249.1 | 103.9 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 607.0 | 253.1 | 2.40× faster |
| Arguments: eye dtype | 512 × 3, int64 | 960.0 | 400.0 | 2.40× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 509.0 | 212.0 | 2.40× faster |
| Output reuse: sqrt | 8 × 3, float64 | 209.5 | 87.2 | 2.40× faster |
| sqrt | 3 elements | 240.1 | 100.0 | 2.40× faster |
| integer positive | 3 elements, int64 | 243.9 | 101.5 | 2.40× faster |
| bitwise not | 1,024 elements | 451.5 | 187.9 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 510.7 | 212.5 | 2.40× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,819.1 | 2,418.4 | 2.41× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 541.4 | 225.0 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 759.0 | 314.8 | 2.41× faster |
| Arguments: bincount weights | 512 elements | 1,110.0 | 460.0 | 2.41× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,967.2 | 815.2 | 2.41× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 683.2 | 283.0 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,394.5 | 991.8 | 2.41× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,942.0 | 804.0 | 2.42× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 562.5 | 232.8 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,899.9 | 1,200.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 551.8 | 228.2 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 521.0 | 215.5 | 2.42× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,360.5 | 6,350.0 | 2.42× faster |
| negative | 3 elements | 248.9 | 102.9 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 520.2 | 215.0 | 2.42× faster |
| invert | 1,024 elements | 454.7 | 187.9 | 2.42× faster |
| Output reuse: floor | 8 × 3, float64 | 215.5 | 89.0 | 2.42× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,090.0 | 450.0 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.9 | 231.2 | 2.43× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,300.0 | 1,360.0 | 2.43× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,980.7 | 3,287.5 | 2.43× faster |
| arange | 1,024 elements | 488.6 | 201.3 | 2.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 221.8 | 91.2 | 2.43× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 339.5 | 139.5 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 547.7 | 225.0 | 2.43× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,462.2 | 1,422.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,810.0 | 6,490.0 | 2.44× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 318.0 | 130.5 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,752.7 | 718.8 | 2.44× faster |
| Output reuse: add | 512 × 3, float64 | 605.5 | 248.3 | 2.44× faster |
| integer less equal | 1,024 elements, int64 | 450.6 | 184.7 | 2.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 756.6 | 310.2 | 2.44× faster |
| frombuffer.offset | 3 elements | 336.8 | 138.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 926.2 | 379.3 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 545.7 | 223.4 | 2.44× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,763.0 | 1,539.0 | 2.45× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,020.0 | 6,550.0 | 2.45× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,548.5 | 42,291.0 | 2.45× faster |
| prod | 1,024 elements | 2,189.3 | 893.2 | 2.45× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 657.8 | 268.4 | 2.45× faster |
| round.decimals | 1,024 elements | 2,205.2 | 899.5 | 2.45× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,930.0 | 6,490.0 | 2.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,668.7 | 679.7 | 2.46× faster |
| Output reuse: sum | 512 × 3, float64 | 4,034.5 | 1,642.7 | 2.46× faster |
| count nonzero | 3 elements | 230.5 | 93.8 | 2.46× faster |
| positive | 3 elements | 245.3 | 99.7 | 2.46× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| logical not | 3 elements | 246.4 | 100.1 | 2.46× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 222,091.3 | 90,201.8 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 748.4 | 303.9 | 2.46× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 548.4 | 222.7 | 2.46× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.2 | 227.3 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,800.0 | 2.46× faster |
| abs | 3 elements | 248.8 | 100.9 | 2.47× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 377.5 | 153.0 | 2.47× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 505.5 | 204.7 | 2.47× faster |
| bincount | 3 elements | 295.3 | 119.5 | 2.47× faster |
| fabs | 3 elements | 281.8 | 114.0 | 2.47× faster |
| Output reuse: multiply | 512 × 3, float64 | 597.2 | 241.5 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 540.5 | 218.5 | 2.47× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 26,106.8 | 10,537.2 | 2.48× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 506.7 | 204.4 | 2.48× faster |
| operator.divmod | 1,024 elements | 1,953.0 | 787.6 | 2.48× faster |
| concatenate | 1,024 elements | 943.5 | 379.7 | 2.48× faster |
| absolute | 3 elements | 249.4 | 100.3 | 2.49× faster |
| Output reuse: sign | 8 × 3, float64 | 225.0 | 90.5 | 2.49× faster |
| integer operator.subtract | 1,024 elements, int64 | 504.6 | 202.9 | 2.49× faster |
| frombuffer.offset | 1,024 elements | 342.5 | 137.8 | 2.49× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,526.3 | 1,417.8 | 2.49× faster |
| integer less | 1,024 elements, int64 | 461.2 | 185.4 | 2.49× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 616.4 | 247.7 | 2.49× faster |
| logical or | 3 elements | 271.9 | 109.0 | 2.49× faster |
| floor divide | 3 elements | 288.1 | 115.5 | 2.49× faster |
| Arguments: bincount weights | 8 elements | 370.0 | 148.2 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 544.5 | 218.0 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 657.8 | 263.3 | 2.50× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,050.0 | 420.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.8 | 269.5 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,965.5 | 786.0 | 2.50× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,168.0 | 2,466.2 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,858.2 | 1,142.2 | 2.50× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 571.5 | 228.2 | 2.50× faster |
| 2D vector absolute value | pre-existing rows | 249.1 | 99.4 | 2.51× faster |
| operator.xor | 1,024 elements | 509.9 | 203.4 | 2.51× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 110,327.7 | 43,995.8 | 2.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 461.7 | 184.1 | 2.51× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,861.7 | 1,140.6 | 2.51× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,865.2 | 1,141.8 | 2.51× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,245.3 | 3,285.4 | 2.51× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,684.7 | 1,865.0 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,000.3 | 398.0 | 2.51× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,860.0 | 740.0 | 2.51× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,864.8 | 1,139.5 | 2.51× faster |
| Array protocol: pickle | 3 int64 elements | 3,210.6 | 1,276.7 | 2.51× faster |
| arange | 3 elements | 293.9 | 116.9 | 2.51× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,869.1 | 1,140.6 | 2.52× faster |
| 3D vector absolute value | pre-existing rows | 249.1 | 99.0 | 2.52× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 732.0 | 290.7 | 2.52× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 714.1 | 283.6 | 2.52× faster |
| Output reuse: concatenate | 8 × 3, float64 | 542.8 | 215.5 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,015.0 | 403.0 | 2.52× faster |
| integer greater equal | 1,024 elements, int64 | 469.9 | 186.5 | 2.52× faster |
| integer operator.negative | 1,024 elements, int64 | 460.9 | 182.9 | 2.52× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,702.0 | 1,865.5 | 2.52× faster |
| remainder | 1,024 elements | 7,528.2 | 2,986.4 | 2.52× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 547.7 | 217.2 | 2.52× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 547.7 | 217.2 | 2.52× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 735.2 | 291.4 | 2.52× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 574.5 | 227.5 | 2.53× faster |
| reshape | 3 elements | 467.3 | 185.0 | 2.53× faster |
| Output reuse: isfinite | 8 × 3, float64 | 218.5 | 86.5 | 2.53× faster |
| true divide | 3 elements | 261.2 | 103.4 | 2.53× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,350.0 | 930.0 | 2.53× faster |
| mod | 1,024 elements | 7,511.2 | 2,968.2 | 2.53× faster |
| Output reuse: ceil | 8 × 3, float64 | 214.5 | 84.8 | 2.53× faster |
| divide | 3 elements | 261.7 | 103.4 | 2.53× faster |
| Output reuse: isinf | 8 × 3, float64 | 218.5 | 86.3 | 2.53× faster |
| integer equal | 1,024 elements, int64 | 469.2 | 184.9 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 549.2 | 216.4 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 556.0 | 219.0 | 2.54× faster |
| Output reuse: rint | 8 × 3, float64 | 208.3 | 82.0 | 2.54× faster |
| integer greater | 1,024 elements, int64 | 470.2 | 184.9 | 2.54× faster |
| integer operator.multiply | 1,024 elements, int64 | 811.3 | 319.0 | 2.54× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 612.1 | 240.6 | 2.54× faster |
| Output reuse: signbit | 8 × 3, float64 | 212.5 | 83.5 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.4 | 262.5 | 2.55× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,749.9 | 1,471.9 | 2.55× faster |
| Output reuse: isnan | 8 × 3, float64 | 218.5 | 85.8 | 2.55× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 613.3 | 240.6 | 2.55× faster |
| integer operator.positive | 1,024 elements, int64 | 460.2 | 180.4 | 2.55× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,510.8 | 1,374.5 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,991.8 | 1,171.1 | 2.55× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,127.0 | 6,694.2 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,994.9 | 1,169.9 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,990.6 | 1,168.0 | 2.56× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,730.3 | 1,455.6 | 2.56× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 271,800.3 | 106,029.0 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,543.0 | 991.8 | 2.56× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 272,220.5 | 106,093.3 | 2.57× faster |
| Output reuse: negative | 8 × 3, float64 | 218.7 | 85.3 | 2.57× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,111.3 | 822.7 | 2.57× faster |
| Arguments: tobytes order | 8 × 3, float64 | 251.5 | 98.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 732.4 | 285.2 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.4 | 260.2 | 2.57× faster |
| where | 1,024 elements | 1,138.0 | 442.6 | 2.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 618.8 | 240.6 | 2.57× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 392.3 | 152.5 | 2.57× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 857.3 | 333.2 | 2.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 623.0 | 242.2 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,720.7 | 668.7 | 2.57× faster |
| integer divmod | 1,024 elements, int64 | 1,945.2 | 755.7 | 2.57× faster |
| integer operator.negative | 3 elements, int64 | 258.8 | 100.5 | 2.58× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 545.3 | 211.7 | 2.58× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 619.9 | 240.6 | 2.58× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,233.3 | 3,195.7 | 2.58× faster |
| Output reuse: subtract | 512 × 3, float64 | 605.5 | 235.0 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 655.9 | 254.3 | 2.58× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 560.2 | 217.2 | 2.58× faster |
| bool | scalar 1,024 | 200.0 | 77.5 | 2.58× faster |
| integer operator.invert | 3 elements, int64 | 263.0 | 101.9 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 665.6 | 257.8 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,021.1 | 1,168.7 | 2.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,307.4 | 892.2 | 2.59× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.0 | 259.8 | 2.59× faster |
| integer not equal | 1,024 elements, int64 | 479.6 | 185.1 | 2.59× faster |
| bool | scalar 3 | 200.3 | 77.2 | 2.59× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 620.3 | 239.1 | 2.59× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,333.5 | 1,669.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 623.0 | 239.8 | 2.60× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,131.3 | 1,589.5 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 4,500.0 | 2.60× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,599.2 | 5,222.7 | 2.60× faster |
| floor | 3 elements | 246.5 | 94.7 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,060.5 | 1,174.2 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 536.3 | 205.5 | 2.61× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 119,554.2 | 45,815.0 | 2.61× faster |
| diagonal | 1 × 3 | 495.2 | 189.7 | 2.61× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.8 | 210.9 | 2.61× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 626.6 | 239.8 | 2.61× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.3 | 239.8 | 2.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,644.5 | 5,216.0 | 2.62× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,149.5 | 820.7 | 2.62× faster |
| integer operator.invert | 1,024 elements, int64 | 464.9 | 177.5 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,800.0 | 4,500.0 | 2.62× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.0 | 239.1 | 2.62× faster |
| normalize | 1,024 elements | 1,981.7 | 755.6 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 539.0 | 205.5 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 657.8 | 250.8 | 2.62× faster |
| add | 3 elements | 267.0 | 101.8 | 2.62× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,531.0 | 964.2 | 2.62× faster |
| multiply | 3 elements | 267.3 | 101.8 | 2.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,663.7 | 5,204.7 | 2.63× faster |
| integer operator.power | 1,024 elements, int64 | 1,331.3 | 506.5 | 2.63× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,391.0 | 1,669.2 | 2.63× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.2 | 240.6 | 2.63× faster |
| Output reuse: positive | 8 × 3, float64 | 219.7 | 83.5 | 2.63× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 119,959.5 | 45,581.5 | 2.63× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 250.6 | 95.2 | 2.63× faster |
| fliplr | 3 elements | 288.2 | 109.5 | 2.63× faster |
| atleast 1d | 3 elements | 233.0 | 88.5 | 2.63× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 120,071.0 | 45,575.0 | 2.63× faster |
| atleast 1d | 1,024 elements | 233.3 | 88.5 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 773.4 | 293.4 | 2.64× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.0 | 153.0 | 2.64× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 557.0 | 210.9 | 2.64× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 120,254.5 | 45,506.7 | 2.64× faster |
| integer operator.absolute | 3 elements, int64 | 257.8 | 97.6 | 2.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 730.9 | 276.2 | 2.65× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 556.6 | 210.2 | 2.65× faster |
| unravel index | 1,024 elements | 1,919.8 | 724.5 | 2.65× faster |
| fliplr | 1,024 elements | 284.3 | 107.3 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 4,300.0 | 2.65× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 561.3 | 211.7 | 2.65× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 119,340.0 | 45,000.0 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,899.9 | 2,600.0 | 2.65× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,030.5 | 1,141.8 | 2.65× faster |
| Arguments: array dtype | 512 × 3, int64 | 84,975.0 | 31,990.0 | 2.66× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,728.5 | 1,403.3 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,031.6 | 1,140.6 | 2.66× faster |
| subtract | 3 elements | 267.7 | 100.7 | 2.66× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.9 | 210.9 | 2.66× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,635.0 | 990.0 | 2.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 559.4 | 210.2 | 2.66× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 120,177.3 | 45,114.0 | 2.66× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,041.4 | 1,141.4 | 2.66× faster |
| Output reuse: abs | 8 × 3, float64 | 220.5 | 82.8 | 2.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,035.5 | 1,139.1 | 2.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 300.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,432.4 | 1,285.9 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,047.3 | 1,141.4 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 559.8 | 209.4 | 2.67× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,915.0 | 1,090.0 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 4,300.0 | 2.67× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,348.2 | 1,625.0 | 2.68× faster |
| ceil | 3 elements | 246.4 | 92.0 | 2.68× faster |
| sign | 1,024 elements | 968.8 | 361.8 | 2.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.1 | 2,500.0 | 2.68× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 670.3 | 250.0 | 2.68× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,152.5 | 11,244.5 | 2.68× faster |
| integer floor divide | 1,024 elements, int64 | 1,433.7 | 533.9 | 2.69× faster |
| diagonal | 32 × 32 | 520.2 | 193.8 | 2.69× faster |
| integer less | 3 elements, int64 | 266.6 | 99.3 | 2.69× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,364.0 | 880.0 | 2.69× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 556.3 | 207.0 | 2.69× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 557.0 | 207.0 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,655.5 | 10,271.2 | 2.69× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 561.7 | 208.6 | 2.69× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 564.1 | 209.4 | 2.69× faster |
| Output reuse: invert | 8 × 3, int64 | 212.5 | 78.8 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,750.0 | 2,500.0 | 2.70× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 559.4 | 207.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,000.4 | 740.2 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 739.1 | 273.4 | 2.70× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,504.0 | 926.2 | 2.70× faster |
| integer greater equal | 3 elements, int64 | 267.2 | 98.7 | 2.71× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 478.1 | 176.6 | 2.71× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,509.3 | 926.5 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| where(condition): 1d | 512 elements | 1,195.0 | 440.0 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,799.9 | 2,500.0 | 2.72× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 591.0 | 217.2 | 2.72× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 661.7 | 243.0 | 2.72× faster |
| integer add | 3 elements, int64 | 265.1 | 97.3 | 2.72× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 490.6 | 179.7 | 2.73× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 480.5 | 175.8 | 2.73× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,315.2 | 847.0 | 2.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 937.5 | 343.0 | 2.73× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 636.7 | 232.8 | 2.73× faster |
| sum method: out | 8 × 4 × 3, float64 | 985.0 | 360.0 | 2.74× faster |
| integer equal | 3 elements, int64 | 265.9 | 97.2 | 2.74× faster |
| integer less equal | 3 elements, int64 | 266.9 | 97.5 | 2.74× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 605.5 | 221.1 | 2.74× faster |
| Output reuse: trunc | 8 × 3, float64 | 213.2 | 77.8 | 2.74× faster |
| integer mod | 1,024 elements, int64 | 1,416.4 | 516.4 | 2.74× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 608.6 | 221.9 | 2.74× faster |
| integer greater | 3 elements, int64 | 268.8 | 98.0 | 2.74× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,730.0 | 1,722.8 | 2.75× faster |
| fmin.different | 3 elements | 292.0 | 106.2 | 2.75× faster |
| integer operator.positive | 3 elements, int64 | 257.7 | 93.8 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,323.2 | 1,207.0 | 2.75× faster |
| integer not equal | 3 elements, int64 | 268.8 | 97.6 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,700.0 | 5,699.9 | 2.75× faster |
| equal | 3 elements | 274.5 | 99.6 | 2.76× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,336.5 | 1,936.0 | 2.76× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 119,368.2 | 43,277.7 | 2.76× faster |
| 2D vector unary plus | pre-existing rows | 258.2 | 93.6 | 2.76× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,479.5 | 1,260.2 | 2.76× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,648.0 | 1,321.2 | 2.76× faster |
| operator.floordiv | 1,024 elements | 1,445.8 | 523.7 | 2.76× faster |
| integer multiply | 3 elements, int64 | 266.7 | 96.6 | 2.76× faster |
| less equal | 3 elements | 273.8 | 99.2 | 2.76× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 612.1 | 221.1 | 2.77× faster |
| atleast 2d | 3 elements | 410.5 | 148.2 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,533.0 | 1,636.2 | 2.77× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 120,141.8 | 43,355.0 | 2.77× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 249,101.2 | 89,875.5 | 2.77× faster |
| right shift | 3 elements | 266.1 | 96.0 | 2.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 676.7 | 244.0 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,799.9 | 2,450.0 | 2.78× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,135.3 | 1,849.2 | 2.78× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,000.0 | 360.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 899.9 | 2.78× faster |
| less | 3 elements | 279.3 | 100.6 | 2.78× faster |
| Array method: all | 1,024 elements | 1,208.6 | 435.0 | 2.78× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,336.3 | 1,200.8 | 2.78× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,505.1 | 901.6 | 2.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 662.5 | 238.3 | 2.78× faster |
| bitwise and | 3 elements | 266.4 | 95.8 | 2.78× faster |
| integer remainder | 1,024 elements, int64 | 1,427.9 | 513.2 | 2.78× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,748.5 | 628.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,600.0 | 5,600.0 | 2.79× faster |
| integer pow | 3 elements, int64 | 265.1 | 95.1 | 2.79× faster |
| atleast 2d | 1,024 elements | 414.0 | 148.5 | 2.79× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,857.7 | 5,686.5 | 2.79× faster |
| integer operator.less equal | 1,024 elements, int64 | 479.8 | 171.9 | 2.79× faster |
| left shift | 3 elements | 265.7 | 95.2 | 2.79× faster |
| greater equal | 3 elements | 276.1 | 98.7 | 2.80× faster |
| 3D vector unary plus | pre-existing rows | 259.3 | 92.6 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,605.8 | 1,644.5 | 2.80× faster |
| integer operator.greater equal | 1,024 elements, int64 | 483.9 | 172.8 | 2.80× faster |
| integer operator.greater | 1,024 elements, int64 | 482.5 | 172.2 | 2.80× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,577.0 | 1,276.8 | 2.80× faster |
| integer operator.equal | 1,024 elements, int64 | 481.5 | 171.8 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,700.0 | 5,600.0 | 2.80× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,692.0 | 1,673.2 | 2.80× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 593.8 | 211.5 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 669.1 | 238.3 | 2.81× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 664.8 | 236.7 | 2.81× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,451.5 | 1,940.5 | 2.81× faster |
| flip | 1,024 elements | 354.0 | 126.0 | 2.81× faster |
| integer power | 3 elements, int64 | 263.9 | 93.9 | 2.81× faster |
| bitwise or | 3 elements | 268.9 | 95.6 | 2.81× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,680.2 | 1,663.2 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 5,399.9 | 2.81× faster |
| bitwise xor | 3 elements | 268.4 | 95.3 | 2.82× faster |
| copy | 1,024 elements | 546.3 | 194.0 | 2.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.4 | 239.1 | 2.82× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,199.9 | 2.82× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,519.5 | 893.7 | 2.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 671.9 | 238.3 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 5,600.0 | 2.82× faster |
| integer operator.less | 1,024 elements, int64 | 484.8 | 171.7 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 849.9 | 2.82× faster |
| greater | 3 elements | 277.1 | 98.1 | 2.82× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 577,162.5 | 204,192.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 664.1 | 234.8 | 2.83× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,135.0 | 1,107.7 | 2.83× faster |
| integer subtract | 3 elements, int64 | 272.2 | 96.2 | 2.83× faster |
| Array method: max | 3 elements | 412.2 | 145.6 | 2.83× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,307.0 | 1,872.7 | 2.83× faster |
| matmul | 1,024 elements | 923.6 | 325.7 | 2.84× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.0 | 3,700.0 | 2.84× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,050.0 | 370.0 | 2.84× faster |
| Array method: min | 3 elements | 416.0 | 146.5 | 2.84× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,561.5 | 46,336.0 | 2.84× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,936.7 | 682.0 | 2.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,200.0 | 5,350.0 | 2.84× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,432.2 | 1,912.0 | 2.84× faster |
| nonzero | 3 elements | 407.7 | 143.5 | 2.84× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,580.0 | 1,611.5 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,350.0 | 5,400.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,350.0 | 5,400.0 | 2.84× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 556.9 | 195.6 | 2.85× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,014.3 | 1,409.5 | 2.85× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,988.7 | 45,991.0 | 2.85× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,705.5 | 1,652.0 | 2.85× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,337.0 | 1,873.3 | 2.85× faster |
| not equal | 3 elements | 282.6 | 99.2 | 2.85× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 670.3 | 235.2 | 2.85× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,248.2 | 46,038.2 | 2.85× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,196.5 | 45,960.0 | 2.85× faster |
| flip | 3 elements | 359.8 | 126.0 | 2.86× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,659.0 | 61,167.8 | 2.86× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,076.0 | 1,777.5 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 674.2 | 235.9 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,083.6 | 728.9 | 2.86× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 616.4 | 215.6 | 2.86× faster |
| where(condition): 2d | 512 × 2 | 4,290.0 | 1,500.0 | 2.86× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.7 | 235.2 | 2.86× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,026.0 | 1,756.2 | 2.86× faster |
| Output reuse: fmax | 8 × 3, float64 | 373.5 | 130.5 | 2.86× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,427.3 | 498.6 | 2.86× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 671.1 | 234.4 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,299.9 | 2,200.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 675.8 | 235.9 | 2.86× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,315.5 | 3,950.5 | 2.86× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 703.0 | 245.2 | 2.87× faster |
| diag | 32 elements | 1,025.5 | 357.7 | 2.87× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,576.5 | 1,594.7 | 2.87× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,670.0 | 1,625.2 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,282.0 | 1,836.2 | 2.88× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 276,363.7 | 95,980.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.1 | 2,500.0 | 2.88× faster |
| 2D vector addition | indexed row, tuple as right operand | 560.5 | 194.6 | 2.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,450.0 | 850.0 | 2.88× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,458.8 | 853.0 | 2.88× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 259.0 | 89.8 | 2.89× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 640.0 | 221.7 | 2.89× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,722.5 | 35,591.3 | 2.89× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,058.4 | 1,406.1 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| integer pow | 1,024 elements, int64 | 1,318.2 | 455.8 | 2.89× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,670.3 | 1,614.2 | 2.89× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,470.0 | 853.5 | 2.89× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 559.5 | 193.2 | 2.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.1 | 2,450.0 | 2.90× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 249,716.5 | 86,137.5 | 2.90× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,469.0 | 5,678.5 | 2.90× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,093.7 | 1,755.2 | 2.90× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,113.2 | 1,761.0 | 2.90× faster |
| Output reuse: fabs | 8 × 3, float64 | 241.0 | 83.0 | 2.90× faster |
| Arguments: eye dtype | 8 × 3, int64 | 784.0 | 270.0 | 2.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,010.2 | 691.4 | 2.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.0 | 214.8 | 2.91× faster |
| allclose | 1,024 elements | 12,276.0 | 4,217.2 | 2.91× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,015.0 | 691.2 | 2.92× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,500.1 | 3,600.0 | 2.92× faster |
| 3D vector addition | indexed row, tuple as right operand | 572.0 | 196.1 | 2.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 557.9 | 191.2 | 2.92× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,038.3 | 697.7 | 2.92× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,045.0 | 699.7 | 2.92× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,082.5 | 1,738.3 | 2.92× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 400.0 | 136.7 | 2.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,314.3 | 1,132.5 | 2.93× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,950.0 | 3,400.0 | 2.93× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 270,155.0 | 92,247.5 | 2.93× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 557.6 | 190.2 | 2.93× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 576.4 | 196.6 | 2.93× faster |
| 3D vector negation | pre-existing rows | 265.0 | 90.4 | 2.93× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,163.3 | 1,759.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,350.0 | 800.0 | 2.94× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,304.2 | 1,464.5 | 2.94× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 581.5 | 197.7 | 2.94× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 312,900.8 | 106,343.3 | 2.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,035.5 | 691.8 | 2.94× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 663.7 | 225.5 | 2.94× faster |
| int64 | scalar 3 | 226.7 | 77.0 | 2.94× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,202.3 | 7,538.2 | 2.95× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,238.3 | 3,476.1 | 2.95× faster |
| mod | 3 elements | 287.4 | 97.5 | 2.95× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,194.7 | 4,136.2 | 2.95× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 664.2 | 225.3 | 2.95× faster |
| remainder | 3 elements | 286.8 | 97.2 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 699.6 | 237.1 | 2.95× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 700.8 | 237.5 | 2.95× faster |
| isclose | 128 × 128, strided int64, broadcast column | 50,373.2 | 17,070.5 | 2.95× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 662.5 | 224.5 | 2.95× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,972.7 | 668.0 | 2.95× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 175,177.5 | 59,299.0 | 2.95× faster |
| int64 | scalar 1,024 | 227.5 | 77.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,799.9 | 2,300.0 | 2.96× faster |
| integer power | 1,024 elements, int64 | 1,323.8 | 447.5 | 2.96× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,079.5 | 1,716.7 | 2.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,195.3 | 741.4 | 2.96× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,066.0 | 697.7 | 2.96× faster |
| integer operator.not equal | 1,024 elements, int64 | 510.3 | 172.2 | 2.96× faster |
| 2D vector negation | pre-existing rows | 265.4 | 89.6 | 2.96× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 284,666.0 | 95,937.0 | 2.97× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 274,370.5 | 92,446.0 | 2.97× faster |
| squeeze | 1 × 3 | 283.8 | 95.5 | 2.97× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 575.1 | 193.4 | 2.97× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,291.8 | 1,778.8 | 2.97× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 609,207.7 | 204,235.3 | 2.98× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 708.6 | 237.5 | 2.98× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,150.0 | 3,400.0 | 2.99× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,342.2 | 2,794.1 | 2.99× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,905.5 | 3,651.8 | 2.99× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,498.5 | 1,838.5 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 400.0 | 133.6 | 2.99× faster |
| Output reuse: left shift | 512 × 3, int64 | 664.5 | 221.7 | 3.00× faster |
| Output reuse: fmin | 8 × 3, float64 | 375.5 | 125.3 | 3.00× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,291.5 | 4,431.5 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| intp | scalar 1,024 | 225.0 | 75.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 300.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place power | 3 elements | 300.0 | 100.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 554.2 | 184.7 | 3.00× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,451.0 | 816.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 553.9 | 184.4 | 3.00× faster |
| 2D vector addition | indexed row, tuple as left operand | 565.0 | 187.9 | 3.01× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,066.0 | 1,684.7 | 3.01× faster |
| Output reuse: right shift | 512 × 3, int64 | 662.3 | 220.0 | 3.01× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,055.5 | 682.8 | 3.01× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,470.4 | 3,475.8 | 3.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,402.0 | 1,461.0 | 3.01× faster |
| intp | scalar 3 | 226.0 | 75.0 | 3.01× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 261,304.0 | 86,487.7 | 3.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 2,250.0 | 3.02× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 243,754.5 | 80,630.5 | 3.02× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 8,947.0 | 2,958.5 | 3.02× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,306.3 | 1,093.0 | 3.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 579.8 | 191.5 | 3.03× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 243,468.5 | 80,333.5 | 3.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,128.9 | 702.3 | 3.03× faster |
| eye | 32 × 32 | 1,055.7 | 348.3 | 3.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,308.6 | 1,089.1 | 3.04× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,552.7 | 7,421.0 | 3.04× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 5,679.3 | 1,867.5 | 3.04× faster |
| sort | 3 elements, non-monotonic | 628.7 | 206.8 | 3.04× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 403.9 | 132.8 | 3.04× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 281,786.5 | 92,568.2 | 3.04× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,116.2 | 1,680.5 | 3.04× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,090.4 | 1,671.8 | 3.04× faster |
| linalg.norm | 1,024 elements | 1,247.9 | 409.8 | 3.05× faster |
| Output reuse: remainder | 8 × 3, float64 | 586.5 | 192.5 | 3.05× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 684.4 | 224.6 | 3.05× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,615.0 | 530.0 | 3.05× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 567.0 | 186.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,050.0 | 1,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 553.1 | 181.3 | 3.05× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 25,935.3 | 8,494.0 | 3.05× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,995.0 | 980.7 | 3.05× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,555.2 | 4,438.5 | 3.05× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 899.9 | 3.06× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,458.7 | 1,458.8 | 3.06× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 572.7 | 187.3 | 3.06× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 327,483.3 | 106,964.5 | 3.06× faster |
| Output reuse: add | 8 × 3, float64 | 371.5 | 121.3 | 3.06× faster |
| Output reuse: divide | 8 × 3, float64 | 362.5 | 118.3 | 3.07× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 275,957.2 | 89,940.5 | 3.07× faster |
| 3D vector addition | indexed row, tuple as left operand | 583.9 | 190.2 | 3.07× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 690.6 | 225.0 | 3.07× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 326,192.2 | 106,250.0 | 3.07× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 339,641.8 | 110,621.0 | 3.07× faster |
| Array method: sum | 1,024 elements | 615.2 | 200.4 | 3.07× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 581.3 | 189.0 | 3.08× faster |
| Array method: prod | 3 elements | 481.5 | 156.5 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,999.9 | 1,950.0 | 3.08× faster |
| Array method: astype | 1,024 elements | 655.1 | 212.9 | 3.08× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 760.0 | 3.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 13,638.7 | 4,426.2 | 3.08× faster |
| clip | 1,024 elements | 1,999.2 | 648.2 | 3.08× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 4,940.0 | 1,601.2 | 3.09× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 13,928.1 | 4,514.1 | 3.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 13,663.3 | 4,427.0 | 3.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 329,621.5 | 106,610.0 | 3.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,119.5 | 685.2 | 3.09× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 109,764.3 | 35,478.3 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,122.3 | 685.9 | 3.09× faster |
| diag | 3 elements | 790.0 | 255.2 | 3.10× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,535.4 | 2,753.6 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,099.9 | 1,000.0 | 3.10× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| column stack | 3 elements | 1,357.2 | 437.7 | 3.10× faster |
| Arguments: reshape copy | 8 × 3, float64 | 704.0 | 227.0 | 3.10× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 811.0 | 261.5 | 3.10× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 325,675.0 | 104,933.5 | 3.10× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,172.8 | 6,171.3 | 3.11× faster |
| Array method: any | 3 elements | 802.2 | 258.0 | 3.11× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,068.5 | 1,307.8 | 3.11× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 343,612.8 | 110,427.8 | 3.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,213.3 | 710.9 | 3.11× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,043.0 | 1,295.5 | 3.12× faster |
| repeat | 1,024 elements | 1,632.3 | 523.0 | 3.12× faster |
| random.rand | 1,024 elements | 3,820.5 | 1,224.0 | 3.12× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 286,608.7 | 91,771.0 | 3.12× faster |
| count nonzero | 128 values, packed bool | 208.8 | 66.7 | 3.13× faster |
| Arguments: index tuple | 512 × 3, float64 | 970.0 | 310.0 | 3.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,502.0 | 480.0 | 3.13× faster |
| 3D vector component-wise division | pre-existing rows | 280.4 | 89.6 | 3.13× faster |
| eye | 2 × 2 | 761.7 | 243.3 | 3.13× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,724.8 | 3,104.5 | 3.13× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,006.0 | 640.0 | 3.13× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 328,584.3 | 104,797.7 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,899.9 | 2,200.0 | 3.14× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 335,358.5 | 106,907.0 | 3.14× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 289,144.2 | 91,936.2 | 3.15× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,410.7 | 6,163.9 | 3.15× faster |
| squared distance | 1,024 elements | 1,407.7 | 446.9 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,773.3 | 562.8 | 3.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,417.6 | 1,084.4 | 3.15× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 562.1 | 178.1 | 3.16× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,129.5 | 674.8 | 3.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,450.0 | 4,250.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 29,557.0 | 9,322.3 | 3.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,000.0 | 4,100.0 | 3.17× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,581.7 | 2,705.3 | 3.17× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,484.0 | 783.0 | 3.17× faster |
| copy | 3 elements | 350.7 | 110.5 | 3.17× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 849.9 | 3.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,965.2 | 932.8 | 3.18× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 833.5 | 262.0 | 3.18× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 298,868.2 | 93,898.5 | 3.18× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 14,891.2 | 4,677.8 | 3.18× faster |
| logical and | 1,024 elements | 1,035.2 | 325.2 | 3.18× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,085.3 | 654.5 | 3.19× faster |
| outer | 1,024 elements | 7,263.3 | 2,279.0 | 3.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,515.0 | 475.3 | 3.19× faster |
| column stack | 1,024 elements | 2,346.5 | 735.5 | 3.19× faster |
| 3D vector subtraction | pre-existing rows | 283.3 | 88.8 | 3.19× faster |
| Output reuse: subtract | 8 × 3, float64 | 369.0 | 115.5 | 3.19× faster |
| floor divide | 1,024 elements | 7,543.2 | 2,358.7 | 3.20× faster |
| in-place right shift | 1,024 elements | 800.0 | 250.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 800.0 | 249.9 | 3.20× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,798.8 | 561.8 | 3.20× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 460.0 | 143.5 | 3.21× faster |
| Output reuse: multiply | 8 × 3, float64 | 368.7 | 115.0 | 3.21× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 471.5 | 147.0 | 3.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 4,050.0 | 3.21× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,488.5 | 774.5 | 3.21× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,453.5 | 32,174.5 | 3.22× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 468.0 | 145.5 | 3.22× faster |
| linalg.det | 32 × 32 | 6,356.1 | 1,975.1 | 3.22× faster |
| Output reuse: copysign | 8 × 3, float64 | 372.5 | 115.8 | 3.22× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 856.0 | 265.7 | 3.22× faster |
| matmul | 3 elements | 498.1 | 154.6 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 111,204.3 | 34,464.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,400.0 | 4,150.0 | 3.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,062.5 | 638.7 | 3.23× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 111,737.2 | 34,583.0 | 3.23× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 555.5 | 171.9 | 3.23× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,053.2 | 60,313.2 | 3.23× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,588.0 | 1,418.5 | 3.23× faster |
| 2D vector subtraction | pre-existing rows | 283.2 | 87.6 | 3.23× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 129,779.5 | 40,118.8 | 3.23× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 324,130.5 | 100,196.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 463.3 | 143.2 | 3.24× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,442.8 | 34,440.3 | 3.24× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,585.4 | 2,650.9 | 3.24× faster |
| 3D vector addition | pre-existing rows | 284.5 | 87.8 | 3.24× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,713.0 | 60,059.8 | 3.24× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,332.3 | 1,027.7 | 3.24× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 329,784.7 | 101,707.0 | 3.24× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,073.2 | 1,562.4 | 3.25× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 103,259.5 | 31,787.8 | 3.25× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,087.0 | 60,032.0 | 3.25× faster |
| equal | 1,024 elements | 601.1 | 184.8 | 3.25× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,055.7 | 34,126.7 | 3.25× faster |
| 3D vector component-wise multiplication | pre-existing rows | 282.9 | 86.8 | 3.26× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 326,800.3 | 100,314.5 | 3.26× faster |
| 2D vector subtraction | existing row, tuple as right operand | 474.2 | 145.5 | 3.26× faster |
| 2D vector component-wise multiplication | pre-existing rows | 282.4 | 86.7 | 3.26× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,505.3 | 6,290.7 | 3.26× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,450.0 | 1,365.0 | 3.26× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 196,142.2 | 60,149.2 | 3.26× faster |
| greater equal | 1,024 elements | 605.9 | 185.7 | 3.26× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 340.0 | 3.26× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 111,061.8 | 34,017.5 | 3.26× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 455.5 | 139.5 | 3.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 4,900.0 | 3.27× faster |
| greater | 1,024 elements | 602.0 | 184.2 | 3.27× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 255,385.5 | 78,153.0 | 3.27× faster |
| 2D vector addition | pre-existing rows | 285.0 | 87.2 | 3.27× faster |
| less equal | 1,024 elements | 603.9 | 184.6 | 3.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,599.9 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 110,838.5 | 33,865.8 | 3.27× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,343.5 | 1,021.5 | 3.27× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 552.3 | 168.7 | 3.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,212.5 | 675.8 | 3.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,100.0 | 4,000.0 | 3.27× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,576.8 | 34,050.0 | 3.28× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 741.4 | 226.2 | 3.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,900.0 | 4,850.0 | 3.28× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 330,696.0 | 100,614.2 | 3.29× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,265.0 | 2,210.0 | 3.29× faster |
| Arguments: index tuple | 8 × 3, float64 | 947.8 | 288.2 | 3.29× faster |
| operator.left shift | 3 elements | 283.2 | 86.1 | 3.29× faster |
| determinant | 32 × 32 | 6,496.8 | 1,975.1 | 3.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 666.0 | 202.3 | 3.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,091.4 | 635.2 | 3.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 553.1 | 168.0 | 3.29× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 330,308.5 | 100,274.5 | 3.29× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,613.3 | 1,398.7 | 3.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 4,850.0 | 3.30× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,410.0 | 730.0 | 3.30× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 650.0 | 196.9 | 3.30× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 301,784.8 | 91,390.0 | 3.30× faster |
| random.rand | 3 elements | 441.7 | 133.8 | 3.30× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 16,200.0 | 4,900.0 | 3.31× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 351,445.7 | 106,302.0 | 3.31× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 748.4 | 225.8 | 3.31× faster |
| not equal | 1,024 elements | 608.9 | 183.7 | 3.32× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 258,875.0 | 78,073.0 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 4,699.9 | 3.32× faster |
| 2D vector subtraction | existing row, tuple as left operand | 468.6 | 141.1 | 3.32× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 329,909.3 | 99,313.0 | 3.32× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,030.0 | 610.0 | 3.33× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 484.6 | 145.6 | 3.33× faster |
| arange: float dtype | 576 elements | 533.5 | 160.3 | 3.33× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 332,643.0 | 99,915.8 | 3.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,650.0 | 4,700.0 | 3.33× faster |
| operator.matmul | 1,024 elements | 957.0 | 287.2 | 3.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 330,314.8 | 98,933.5 | 3.34× faster |
| integer operator.bitwise or | 3 elements, int64 | 286.3 | 85.7 | 3.34× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,322.0 | 695.0 | 3.34× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 466.1 | 139.4 | 3.34× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.0 | 3,200.0 | 3.34× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 970.0 | 290.0 | 3.34× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,971.5 | 1,187.3 | 3.35× faster |
| less | 1,024 elements | 609.9 | 182.3 | 3.35× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 649.5 | 194.0 | 3.35× faster |
| 3D vector subtraction | existing row, tuple as right operand | 495.5 | 147.9 | 3.35× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,261.0 | 674.7 | 3.35× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,154.0 | 940.3 | 3.35× faster |
| 2D vector addition | existing row, tuple as right operand | 482.2 | 143.7 | 3.35× faster |
| diff | 3 elements | 1,322.7 | 394.0 | 3.36× faster |
| 3D vector addition | existing row, tuple as right operand | 487.7 | 145.2 | 3.36× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,001,205.3 | 298,051.5 | 3.36× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,750.0 | 3,200.0 | 3.36× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.9 | 199.2 | 3.36× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,300.0 | 3.36× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.1 | 3,300.0 | 3.36× faster |
| integer operator.less equal | 3 elements, int64 | 284.0 | 84.4 | 3.36× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,114.0 | 1,519.7 | 3.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,001.2 | 594.5 | 3.37× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 371,659.5 | 110,363.0 | 3.37× faster |
| integer operator.add | 3 elements, int64 | 283.5 | 84.2 | 3.37× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 4,600.0 | 3.37× faster |
| cumprod | 1,024 elements | 4,308.1 | 1,278.1 | 3.37× faster |
| integer operator.bitwise and | 3 elements, int64 | 284.2 | 84.3 | 3.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,998.4 | 592.2 | 3.37× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,330.0 | 690.0 | 3.38× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,330.5 | 689.8 | 3.38× faster |
| integer operator.equal | 3 elements, int64 | 285.3 | 84.4 | 3.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,350.0 | 3,950.0 | 3.38× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,331.6 | 689.8 | 3.38× faster |
| operator.xor | 3 elements | 284.2 | 84.1 | 3.38× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 338,048.5 | 99,967.5 | 3.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 685.2 | 202.3 | 3.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,022.7 | 597.3 | 3.39× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,241.2 | 957.0 | 3.39× faster |
| 2D vector addition | existing row, tuple as left operand | 467.4 | 137.9 | 3.39× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 677.2 | 199.7 | 3.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 4,600.0 | 3.39× faster |
| count nonzero | 16,384 values, packed bool | 788.5 | 232.5 | 3.39× faster |
| isclose | 1,024 elements | 10,939.2 | 3,225.2 | 3.39× faster |
| integer operator.greater equal | 3 elements, int64 | 286.8 | 84.5 | 3.39× faster |
| operator.right shift | 3 elements | 282.9 | 83.4 | 3.39× faster |
| diff | 1,024 elements | 1,597.2 | 470.5 | 3.39× faster |
| count nonzero | 1,024 elements | 590.0 | 173.8 | 3.40× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,500.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| logical or | 1,024 elements | 1,036.2 | 304.8 | 3.40× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,921.5 | 1,152.8 | 3.40× faster |
| integer operator.less | 3 elements, int64 | 287.6 | 84.5 | 3.40× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,283.7 | 964.8 | 3.40× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,454.2 | 1,601.7 | 3.41× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 273,279.0 | 80,160.2 | 3.41× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| random.uniform | 1,024 elements | 4,690.0 | 1,372.0 | 3.42× faster |
| integer divide | 3 elements, int64 | 579.6 | 169.5 | 3.42× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 268,939.5 | 78,523.0 | 3.42× faster |
| integer operator.multiply | 3 elements, int64 | 282.1 | 82.3 | 3.43× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 270,235.5 | 78,819.0 | 3.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,943.7 | 566.8 | 3.43× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 466.3 | 135.8 | 3.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,400.0 | 3,900.0 | 3.44× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 3,900.0 | 3.44× faster |
| Output reuse: positive | 512 × 3, float64 | 749.3 | 218.0 | 3.44× faster |
| Output reuse: logical not | 512 × 3, float64 | 794.0 | 231.0 | 3.44× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 1,600.0 | 3.44× faster |
| integer operator.greater | 3 elements, int64 | 290.4 | 84.4 | 3.44× faster |
| integer operator.not equal | 3 elements, int64 | 287.0 | 83.3 | 3.45× faster |
| rollaxis | 1 × 3 | 536.3 | 155.3 | 3.45× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 712.5 | 206.2 | 3.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 276,026.5 | 79,877.5 | 3.46× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 662.9 | 191.8 | 3.46× faster |
| 3D vector subtraction | existing row, tuple as left operand | 490.3 | 141.7 | 3.46× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,934.7 | 1,137.0 | 3.46× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 468.1 | 135.2 | 3.46× faster |
| Arguments: unique equal nan | 512 elements | 7,930.0 | 2,290.0 | 3.46× faster |
| integer true divide | 3 elements, int64 | 589.0 | 169.9 | 3.47× faster |
| array equiv | 3 elements | 1,128.7 | 325.3 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,700.0 | 3.47× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 461.5 | 132.9 | 3.47× faster |
| vstack | 1,024 elements | 1,956.5 | 563.2 | 3.47× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 638.3 | 183.6 | 3.48× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,159.5 | 333.5 | 3.48× faster |
| rollaxis | 16 × 64 | 539.0 | 155.0 | 3.48× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 384,916.7 | 110,553.7 | 3.48× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,122.1 | 1,470.3 | 3.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 279,010.5 | 80,004.8 | 3.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 716.8 | 205.5 | 3.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,955.0 | 1,133.5 | 3.49× faster |
| array equal | 3 elements | 960.5 | 275.3 | 3.49× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,885.0 | 540.0 | 3.49× faster |
| squared length | 16,384 values, packed bool | 789.8 | 226.0 | 3.49× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 3,800.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,473.7 | 421.0 | 3.50× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 110,204.7 | 31,444.0 | 3.50× faster |
| integer operator.subtract | 3 elements, int64 | 287.2 | 81.9 | 3.51× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 481.9 | 137.2 | 3.51× faster |
| broadcast arrays | 1,024 elements | 860.2 | 244.8 | 3.51× faster |
| 3D vector addition | existing row, tuple as left operand | 492.6 | 140.1 | 3.52× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 497.7 | 141.5 | 3.52× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,186.7 | 905.9 | 3.52× faster |
| all | 1,024 elements | 1,616.7 | 459.3 | 3.52× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 652.0 | 185.2 | 3.52× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,978.0 | 561.7 | 3.52× faster |
| Output reuse: mean | 512 × 3, float64 | 5,279.5 | 1,497.5 | 3.53× faster |
| logical xor | 1,024 elements | 945.3 | 268.1 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,999.9 | 1,700.0 | 3.53× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 850.0 | 3.53× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,072.7 | 1,153.5 | 3.53× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,299.9 | 1,500.0 | 3.53× faster |
| inner | 1,024 elements | 982.2 | 277.7 | 3.54× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,280.0 | 1,210.0 | 3.54× faster |
| Arguments: searchsorted right | 8 elements | 660.0 | 186.5 | 3.54× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 370.0 | 3.54× faster |
| dot | 1,024 elements | 850.1 | 239.9 | 3.54× faster |
| divmod | 3 elements | 597.2 | 168.5 | 3.54× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 24,154.4 | 6,813.5 | 3.55× faster |
| coplanar: integer points | 10,000 elements | 66,297.3 | 18,701.0 | 3.55× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 24,039.1 | 6,773.6 | 3.55× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 486.3 | 137.0 | 3.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,500.0 | 3,800.0 | 3.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| trace | 32 × 32 | 802.3 | 225.5 | 3.56× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,420.0 | 680.0 | 3.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,550.0 | 3,800.0 | 3.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,033.2 | 569.5 | 3.57× faster |
| trace | 1 × 3 | 758.7 | 212.5 | 3.57× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,869.0 | 1,083.0 | 3.57× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,995.5 | 558.0 | 3.58× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,014.2 | 562.7 | 3.58× faster |
| positive | 1,024 elements | 671.1 | 187.1 | 3.59× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,056.6 | 572.7 | 3.59× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 634.4 | 176.6 | 3.59× faster |
| broadcast arrays | 3 elements | 865.2 | 240.7 | 3.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 3,700.0 | 3.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,700.0 | 3,800.0 | 3.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,700.0 | 3,800.0 | 3.61× faster |
| ravel multi index | 3 elements | 678.7 | 188.2 | 3.61× faster |
| logical not | 1,024 elements | 698.0 | 193.2 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 671.9 | 185.9 | 3.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,005.5 | 554.7 | 3.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 621.5 | 171.9 | 3.62× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,934.0 | 533.2 | 3.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,800.0 | 3,800.0 | 3.63× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 638.7 | 175.8 | 3.63× faster |
| ix | 1,024 elements | 1,523.0 | 419.0 | 3.63× faster |
| identity | 32 × 32 | 1,388.7 | 382.0 | 3.64× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 719,523.0 | 197,788.0 | 3.64× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,103.5 | 578.1 | 3.64× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 695.3 | 191.0 | 3.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,430.1 | 667.6 | 3.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,060.5 | 565.6 | 3.64× faster |
| Output reuse: prod | 512 × 3, float64 | 3,807.2 | 1,044.8 | 3.64× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.3 | 184.4 | 3.65× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 666.8 | 182.8 | 3.65× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.0 | 150.8 | 3.65× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 544.5 | 149.2 | 3.65× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,098.0 | 2,492.6 | 3.65× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,048.0 | 2,478.1 | 3.65× faster |
| Output reuse: maximum | 8 × 3, float64 | 376.2 | 103.0 | 3.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,900.0 | 3,800.0 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,299.9 | 900.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,295.3 | 3,352.2 | 3.67× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,635.5 | 55,784.5 | 3.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 643.7 | 175.4 | 3.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.9 | 150.8 | 3.67× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,987.5 | 1,357.2 | 3.67× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,292.8 | 3,344.7 | 3.68× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,850.4 | 1,047.7 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,318.7 | 902.0 | 3.68× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 549.2 | 149.2 | 3.68× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 621.5 | 168.8 | 3.68× faster |
| Output reuse: minimum | 8 × 3, float64 | 378.7 | 102.7 | 3.69× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,526.6 | 685.2 | 3.69× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,377.0 | 373.0 | 3.69× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,530.1 | 685.2 | 3.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,865.6 | 1,046.1 | 3.70× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,870.3 | 1,046.5 | 3.70× faster |
| Arguments: astype dtype | 512 × 3, float64 | 925.0 | 250.0 | 3.70× faster |
| Array protocol: iter | 3 int64 elements | 401.2 | 108.3 | 3.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,090.2 | 564.1 | 3.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,300.0 | 1,700.0 | 3.71× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 722.7 | 195.0 | 3.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 553.5 | 149.2 | 3.71× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 191.4 | 51.6 | 3.71× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 191.4 | 51.6 | 3.71× faster |
| array equiv | 1,024 elements | 1,561.0 | 420.5 | 3.71× faster |
| Output reuse: round | 512 × 3, float64 | 806.0 | 216.5 | 3.72× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 230,338.5 | 61,857.3 | 3.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 550.8 | 147.7 | 3.73× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,998.8 | 535.8 | 3.73× faster |
| integer operator.matmul | 3 elements, int64 | 497.5 | 133.3 | 3.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,082.0 | 557.8 | 3.73× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 186.7 | 50.0 | 3.73× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,051.7 | 1,352.0 | 3.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,324.6 | 889.1 | 3.74× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,864.5 | 2,635.2 | 3.74× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 623.8 | 166.4 | 3.75× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 749.9 | 200.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,999.9 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 187.5 | 50.0 | 3.75× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 900.0 | 240.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| in-place bitwise or | 1,024 elements | 750.0 | 200.0 | 3.75× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,171.3 | 1,645.3 | 3.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,077.7 | 553.9 | 3.75× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,100.4 | 559.4 | 3.75× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 206,059.2 | 54,825.5 | 3.76× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,886.7 | 1,033.8 | 3.76× faster |
| array equal | 1,024 elements | 1,385.3 | 368.2 | 3.76× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 671.1 | 178.1 | 3.77× faster |
| distance | 1,024 elements | 1,853.9 | 492.1 | 3.77× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,677.8 | 975.5 | 3.77× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,251.0 | 331.7 | 3.77× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 13,128.0 | 3,472.7 | 3.78× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,006.5 | 530.5 | 3.78× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 234,005.5 | 61,800.7 | 3.79× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 195.3 | 51.6 | 3.79× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 195.3 | 51.6 | 3.79× faster |
| ix | 3 elements | 1,507.8 | 397.8 | 3.79× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,388.3 | 893.0 | 3.79× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,019.5 | 54,525.2 | 3.80× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,069.0 | 1,071.3 | 3.80× faster |
| Arguments: take clip | 8 × 3, float64 | 730.5 | 192.0 | 3.80× faster |
| Arguments: full dtype | 8 × 3, int64 | 668.0 | 175.5 | 3.81× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 633.6 | 166.4 | 3.81× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,850.5 | 54,781.5 | 3.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,634.0 | 690.6 | 3.81× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,154.1 | 3,185.9 | 3.81× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,010.5 | 29,086.8 | 3.82× faster |
| Arguments: index range | 512 × 3, float64 | 17,180.0 | 4,500.0 | 3.82× faster |
| flatnonzero | 3 elements | 764.0 | 200.0 | 3.82× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,359.2 | 878.2 | 3.82× faster |
| interp.unordered | 3 elements | 682.0 | 178.3 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 630.5 | 164.5 | 3.83× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,645.0 | 1,470.0 | 3.84× faster |
| squared length | 1,024 elements | 884.4 | 230.2 | 3.84× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 630.5 | 164.1 | 3.84× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,723.2 | 1,489.0 | 3.84× faster |
| squared length | 128 values, stepped bool | 256.7 | 66.7 | 3.85× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,432.0 | 892.2 | 3.85× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 882.2 | 229.0 | 3.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,549.2 | 2,471.9 | 3.86× faster |
| Output reuse: less equal | 8 × 3, float64 | 381.7 | 98.8 | 3.87× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 210,983.5 | 54,533.7 | 3.87× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,646.5 | 941.5 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,099.9 | 800.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.88× faster |
| Array protocol: iter | 1,024 int64 elements | 19,371.0 | 4,992.0 | 3.88× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,009.5 | 1,031.8 | 3.89× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,559.0 | 915.7 | 3.89× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,936.7 | 755.3 | 3.89× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,340.0 | 858.7 | 3.89× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,836.2 | 986.2 | 3.89× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,679.7 | 28,707.0 | 3.89× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 687.9 | 176.6 | 3.90× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 490.0 | 3.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,328.9 | 853.1 | 3.90× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 238,535.2 | 61,048.3 | 3.91× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,915.0 | 490.0 | 3.91× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,531.2 | 903.5 | 3.91× faster |
| vstack | 3 elements | 1,429.0 | 365.5 | 3.91× faster |
| cross | 1,024 × 3 | 16,866.0 | 4,313.2 | 3.91× faster |
| Output reuse: equal | 8 × 3, float64 | 383.5 | 98.0 | 3.91× faster |
| vecdot | 3 elements | 501.0 | 128.0 | 3.91× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,342.3 | 853.8 | 3.91× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,321.2 | 337.5 | 3.91× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,350.0 | 600.0 | 3.92× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,301.5 | 842.8 | 3.92× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,877.0 | 5,073.7 | 3.92× faster |
| Output reuse: greater | 8 × 3, float64 | 382.0 | 97.5 | 3.92× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,365.7 | 858.5 | 3.92× faster |
| argmax | 1,024 elements | 1,211.5 | 307.5 | 3.94× faster |
| Arguments: full like dtype | 8 × 3, int64 | 828.5 | 210.0 | 3.95× faster |
| full like | 3 elements | 693.5 | 175.7 | 3.95× faster |
| identity | 2 × 2 | 1,083.2 | 274.5 | 3.95× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,339.0 | 845.5 | 3.95× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,856.0 | 976.3 | 3.95× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,915.5 | 989.7 | 3.96× faster |
| Arguments: randint dtype | 512 Boolean elements | 3,165.0 | 800.0 | 3.96× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,153.5 | 291.5 | 3.96× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 2,800.0 | 3.96× faster |
| interp | 3 elements | 673.2 | 169.8 | 3.97× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,733.2 | 2,450.4 | 3.97× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,901.5 | 981.7 | 3.97× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,860.0 | 971.3 | 3.97× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,387.2 | 1,103.0 | 3.98× faster |
| Output reuse: greater equal | 8 × 3, float64 | 382.0 | 96.0 | 3.98× faster |
| Output reuse: less | 8 × 3, float64 | 384.3 | 96.5 | 3.98× faster |
| searchsorted | 3 elements | 626.5 | 157.3 | 3.98× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 696.1 | 174.6 | 3.99× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,801.5 | 953.5 | 3.99× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,767.6 | 693.0 | 3.99× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,771.1 | 693.7 | 3.99× faster |
| where | 3 elements | 514.2 | 128.6 | 4.00× faster |
| stack | 1,024 elements | 1,884.4 | 471.3 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 150.0 | 4.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 600.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,582.7 | 1,644.3 | 4.00× faster |
| Output reuse: not equal | 8 × 3, float64 | 382.5 | 95.5 | 4.01× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 702.0 | 175.0 | 4.01× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,947.5 | 976.0 | 4.04× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,580.0 | 390.0 | 4.05× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,404.5 | 840.0 | 4.05× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,994.0 | 985.2 | 4.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,362.1 | 829.3 | 4.05× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,834.0 | 942.7 | 4.07× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,593.2 | 8,963.3 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,899.9 | 1,200.0 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,200.0 | 4.08× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,337.3 | 817.2 | 4.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,324.2 | 569.1 | 4.08× faster |
| integer operator.true divide | 3 elements, int64 | 599.3 | 146.4 | 4.09× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,373.2 | 822.5 | 4.10× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 949.9 | 4.11× faster |
| Arguments: take wrap | 8 × 3, float64 | 741.2 | 180.5 | 4.11× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 355,677.3 | 86,453.7 | 4.11× faster |
| around | 1,024 elements | 910.0 | 221.0 | 4.12× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,650.0 | 400.0 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,165.2 | 767.2 | 4.13× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,202.0 | 11,919.2 | 4.13× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,329.3 | 564.1 | 4.13× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,259.2 | 789.2 | 4.13× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,164.1 | 766.0 | 4.13× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,954.0 | 957.3 | 4.13× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 378,912.0 | 91,652.2 | 4.13× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,140.0 | 14,538.7 | 4.14× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,520.7 | 367.5 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 565.0 | 136.3 | 4.15× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,200.0 | 2,700.0 | 4.15× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,371.8 | 812.0 | 4.15× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,219.5 | 774.8 | 4.16× faster |
| repeat | 3 elements | 605.0 | 145.5 | 4.16× faster |
| interp.unordered | 1,024 elements | 42,910.5 | 10,293.5 | 4.17× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 838.0 | 201.0 | 4.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,326.2 | 557.8 | 4.17× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,214.0 | 291.0 | 4.17× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 29,142.8 | 6,972.0 | 4.18× faster |
| Array protocol: repr | 1,024 int64 elements | 16,286.0 | 3,895.0 | 4.18× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 703.1 | 168.0 | 4.19× faster |
| full | 3 elements | 542.2 | 129.3 | 4.20× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,448.5 | 821.2 | 4.20× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,263.3 | 300.8 | 4.20× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,281.3 | 9,827.2 | 4.20× faster |
| rad2deg | 1,024 elements | 1,225.4 | 291.3 | 4.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,283.2 | 780.1 | 4.21× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,609.2 | 382.3 | 4.21× faster |
| degrees | 1,024 elements | 1,233.9 | 293.1 | 4.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,342.6 | 793.7 | 4.21× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 710.9 | 168.7 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,296.9 | 779.7 | 4.23× faster |
| Arguments: full like shape | 8 × 3, float64 | 858.8 | 203.0 | 4.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,400.8 | 567.2 | 4.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,515.7 | 828.5 | 4.24× faster |
| logical and: int64 / int scalar first | 576 elements | 1,211.5 | 285.2 | 4.25× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,391.5 | 798.2 | 4.25× faster |
| Output reuse: argmin | 8 × 3, float64 | 610.7 | 143.8 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,399.9 | 800.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| cumsum | 1,024 elements | 4,310.7 | 1,014.3 | 4.25× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,501.5 | 823.3 | 4.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,398.4 | 797.7 | 4.26× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 209,100.0 | 49,077.8 | 4.26× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,400.4 | 796.9 | 4.27× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 487.3 | 114.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| hypot | 1,024 elements | 3,064.1 | 714.1 | 4.29× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 675.0 | 157.0 | 4.30× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,000.0 | 4.30× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,237.5 | 287.3 | 4.31× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 750.2 | 174.0 | 4.31× faster |
| logical and: int64 / int scalar | 576 elements | 1,220.7 | 282.8 | 4.32× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,754.0 | 42,965.8 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,577.7 | 827.3 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 872.7 | 4.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,805.9 | 873.4 | 4.36× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,882.8 | 890.5 | 4.36× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,350.0 | 42,958.7 | 4.36× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 215,905.8 | 49,493.0 | 4.36× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,745.0 | 400.0 | 4.36× faster |
| Arguments: ones like shape | 8 × 3, float64 | 877.0 | 201.0 | 4.36× faster |
| meshgrid | two 32-element vectors | 7,167.0 | 1,640.7 | 4.37× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,914.0 | 896.0 | 4.37× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,976.2 | 42,535.5 | 4.37× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,216.7 | 734.5 | 4.38× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,239.5 | 739.5 | 4.38× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,940.2 | 442.7 | 4.38× faster |
| vecdot | 1,024 elements | 935.5 | 213.3 | 4.39× faster |
| Output reuse: argmax | 8 × 3, float64 | 622.8 | 141.7 | 4.39× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,872.8 | 880.0 | 4.40× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 499.9 | 4.40× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,614.8 | 366.5 | 4.41× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,740.0 | 1,075.0 | 4.41× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,303.5 | 974.3 | 4.42× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,490.0 | 790.0 | 4.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,489.1 | 563.3 | 4.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.0 | 350.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: index range | 8 × 3, float64 | 1,270.7 | 286.5 | 4.44× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,514.3 | 23,107.5 | 4.44× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 189,348.0 | 42,632.3 | 4.44× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,934.0 | 885.8 | 4.44× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,252.0 | 731.5 | 4.45× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,339.0 | 974.8 | 4.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,636.7 | 592.2 | 4.45× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,589.8 | 1,030.5 | 4.45× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,468.0 | 22,982.2 | 4.46× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,650.0 | 370.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,651.6 | 593.7 | 4.47× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,791.3 | 400.8 | 4.47× faster |
| broadcast shapes | 1,024 elements | 861.8 | 192.7 | 4.47× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,959.0 | 437.8 | 4.48× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,777.5 | 22,908.8 | 4.49× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,665.6 | 593.0 | 4.50× faster |
| integer true divide | 1,024 elements, int64 | 1,768.3 | 393.3 | 4.50× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,322.0 | 960.8 | 4.50× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,783.3 | 22,845.2 | 4.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,799.9 | 400.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| take | 3 elements | 653.7 | 145.2 | 4.50× faster |
| integer divide | 1,024 elements, int64 | 1,758.3 | 390.6 | 4.50× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,247.0 | 721.0 | 4.50× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,628.0 | 1,027.5 | 4.50× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,729.2 | 383.8 | 4.51× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 102,480.3 | 22,717.5 | 4.51× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,418.0 | 535.9 | 4.51× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,790.3 | 396.5 | 4.52× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,968.2 | 22,800.5 | 4.52× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,296.0 | 728.0 | 4.53× faster |
| Array method: mean | 1,024 elements | 1,651.8 | 364.0 | 4.54× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,784.7 | 393.0 | 4.54× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 268,513.2 | 59,063.8 | 4.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,520.7 | 553.9 | 4.55× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,258.0 | 715.7 | 4.55× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,520.3 | 553.5 | 4.55× faster |
| operator.matmul | 3 elements | 533.0 | 117.0 | 4.56× faster |
| around | 3 elements | 666.8 | 146.0 | 4.57× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,933.0 | 9,835.7 | 4.57× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| broadcast shapes | 3 elements | 863.0 | 188.7 | 4.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 718.8 | 157.0 | 4.58× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,941.3 | 860.7 | 4.58× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,591.0 | 565.6 | 4.58× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 43,942.5 | 9,580.8 | 4.59× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,337.5 | 945.5 | 4.59× faster |
| round | 1,024 elements | 855.5 | 186.4 | 4.59× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 444.0 | 96.7 | 4.59× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 212,353.7 | 46,214.8 | 4.59× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,907.3 | 850.2 | 4.60× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,274.5 | 711.8 | 4.60× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,475.0 | 1,190.0 | 4.60× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 208,027.3 | 45,173.2 | 4.61× faster |
| hstack | 1,024 elements | 1,516.5 | 329.0 | 4.61× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,360.3 | 728.3 | 4.61× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,689.3 | 799.5 | 4.61× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,829.7 | 396.5 | 4.61× faster |
| Output reuse: hypot | 8 × 3, float64 | 435.3 | 94.2 | 4.62× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 212,599.2 | 45,971.5 | 4.62× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,529.0 | 329.5 | 4.64× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,701.0 | 796.0 | 4.65× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,401.6 | 301.2 | 4.65× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 447.0 | 95.5 | 4.68× faster |
| ptp | 1,024 elements | 1,727.5 | 368.0 | 4.69× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 497.0 | 105.7 | 4.70× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 211,284.8 | 44,951.0 | 4.70× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 497.5 | 105.7 | 4.70× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 448.5 | 95.2 | 4.71× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,590.0 | 1,180.0 | 4.74× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,771.2 | 796.0 | 4.74× faster |
| ravel multi index | 1,024 elements | 3,711.0 | 782.7 | 4.74× faster |
| moveaxis | 16 × 64 | 1,728.5 | 364.2 | 4.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,640.2 | 555.5 | 4.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,440.2 | 723.4 | 4.76× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,791.8 | 797.2 | 4.76× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,439.4 | 2,193.9 | 4.76× faster |
| moveaxis | 1 × 3 | 1,730.8 | 363.2 | 4.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,214.8 | 464.8 | 4.76× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 971.9 | 203.9 | 4.77× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,264.8 | 684.5 | 4.77× faster |
| argsort | 3 elements, non-monotonic | 793.7 | 166.3 | 4.77× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 298.4 | 62.5 | 4.77× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 298.4 | 62.5 | 4.77× faster |
| 2D vector cross product | pre-existing rows | 336.7 | 70.5 | 4.78× faster |
| Array protocol: contains | 1,024 int64 elements | 1,241.7 | 259.8 | 4.78× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,238.3 | 258.6 | 4.79× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,289.8 | 686.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,410.5 | 1,959.7 | 4.80× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,394.5 | 290.3 | 4.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 981.3 | 203.9 | 4.81× faster |
| Array method: sum | 3 elements | 403.6 | 83.8 | 4.82× faster |
| Arguments: ones dtype | 8 × 3, int64 | 670.0 | 139.0 | 4.82× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 293.8 | 60.9 | 4.82× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,450.0 | 300.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,895.0 | 5,770.0 | 4.83× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,210.0 | 6,455.0 | 4.84× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,662.5 | 343.2 | 4.84× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,286.7 | 678.5 | 4.84× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,773.7 | 365.7 | 4.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 350.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 350.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 349.9 | 4.86× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,345.8 | 687.7 | 4.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,257.0 | 257.0 | 4.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,358.6 | 685.9 | 4.90× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,240.5 | 660.5 | 4.91× faster |
| Output reuse: left shift | 8 × 3, int64 | 446.7 | 91.0 | 4.91× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,540.3 | 517.2 | 4.91× faster |
| Array method: any | 1,024 elements | 1,290.5 | 262.5 | 4.92× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,601.5 | 20,856.8 | 4.92× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,650.0 | 6,405.0 | 4.94× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 440.0 | 4.95× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,609.5 | 727.8 | 4.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 444.2 | 89.5 | 4.96× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,605.0 | 726.0 | 4.97× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 102,253.0 | 20,573.3 | 4.97× faster |
| argmin | 3 elements | 696.0 | 140.0 | 4.97× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,580.0 | 5,740.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,499.9 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,499.9 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 299.9 | 5.00× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 403,342.5 | 80,488.8 | 5.01× faster |
| argmax | 3 elements | 692.0 | 138.0 | 5.01× faster |
| Arguments: fromiter count | 512 Python integers | 7,230.0 | 1,440.0 | 5.02× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,374.2 | 273.4 | 5.03× faster |
| inner | 3 elements | 545.5 | 108.5 | 5.03× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,226.5 | 641.3 | 5.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,235.0 | 5,010.0 | 5.04× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 163,918.5 | 32,449.2 | 5.05× faster |
| indices | 32 × 32 | 2,463.0 | 486.7 | 5.06× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,260.0 | 4,990.0 | 5.06× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,570.0 | 310.0 | 5.06× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,252.7 | 246.9 | 5.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,562.1 | 701.6 | 5.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,320.0 | 455.0 | 5.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 406.2 | 79.5 | 5.11× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,300.0 | 450.0 | 5.11× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,398.0 | 273.4 | 5.11× faster |
| stack | 3 elements | 1,390.6 | 271.7 | 5.12× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,902.2 | 566.8 | 5.12× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,264.8 | 246.9 | 5.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 862.1 | 168.0 | 5.13× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,024.2 | 2,144.6 | 5.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,860.2 | 556.3 | 5.14× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,121.0 | 40,269.5 | 5.14× faster |
| broadcast to | 1,024 elements | 1,524.5 | 296.0 | 5.15× faster |
| broadcast to | 3 elements | 1,533.5 | 297.5 | 5.15× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 862.9 | 167.2 | 5.16× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,099.9 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| zeros like: dtype=bool | 8 elements | 780.0 | 150.0 | 5.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,457.8 | 664.1 | 5.21× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 209,085.3 | 40,147.5 | 5.21× faster |
| fromiter | 1,024 elements | 13,958.8 | 2,678.3 | 5.21× faster |
| array | 1,024 elements | 21,044.5 | 4,036.5 | 5.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,650.0 | 700.0 | 5.21× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,875.0 | 4,960.0 | 5.22× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,010.0 | 575.0 | 5.23× faster |
| sum | 1,024 elements | 1,121.4 | 213.9 | 5.24× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,970.0 | 4,950.0 | 5.25× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 240,488.8 | 45,820.3 | 5.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 600.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 400.0 | 5.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,355.5 | 258.0 | 5.25× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,570.0 | 1,060.0 | 5.25× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,723.0 | 517.5 | 5.26× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,670.3 | 697.5 | 5.26× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,371.5 | 1,018.8 | 5.27× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 241,399.5 | 45,773.0 | 5.27× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 211,547.2 | 40,111.7 | 5.27× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,371.5 | 1,016.4 | 5.28× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 17,839.8 | 3,370.0 | 5.29× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 242,464.0 | 45,800.8 | 5.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,630.0 | 5,030.0 | 5.29× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 894.5 | 168.7 | 5.30× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,324.2 | 38,514.0 | 5.31× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 243,523.0 | 45,868.7 | 5.31× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 532,778.8 | 100,348.7 | 5.31× faster |
| nonzero | 1,024 elements | 2,993.5 | 562.7 | 5.32× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 200,013.5 | 37,595.5 | 5.32× faster |
| amin | 1,024 elements | 998.4 | 187.6 | 5.32× faster |
| amax | 1,024 elements | 1,003.8 | 188.4 | 5.33× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,651.5 | 685.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 200,953.5 | 37,659.0 | 5.34× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,711.7 | 2,567.6 | 5.34× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 214,762.0 | 40,184.8 | 5.34× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,699.2 | 2,557.8 | 5.36× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,840.0 | 5,010.0 | 5.36× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 427,880.3 | 79,865.8 | 5.36× faster |
| take | 1,024 elements | 2,487.8 | 464.3 | 5.36× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 904.3 | 168.7 | 5.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,150.0 | 400.0 | 5.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,516.0 | 281.8 | 5.38× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,503.0 | 278.5 | 5.40× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,394.0 | 38,423.8 | 5.40× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,153.5 | 1,139.7 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,699.9 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,658.8 | 38,439.2 | 5.40× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,863.7 | 2,562.5 | 5.41× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,856.3 | 2,557.0 | 5.42× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,027.2 | 36,355.7 | 5.42× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 207,929.8 | 38,339.3 | 5.42× faster |
| zeros like | 1,024 elements | 927.5 | 171.0 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 197,302.8 | 36,336.2 | 5.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,050.0 | 4,980.0 | 5.43× faster |
| flatnonzero | 1,024 elements | 3,365.0 | 619.5 | 5.43× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,867.3 | 343.2 | 5.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,035.5 | 557.0 | 5.45× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 209,038.0 | 38,306.0 | 5.46× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,754.7 | 2,520.3 | 5.46× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,270.0 | 4,970.0 | 5.49× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 211,383.5 | 38,494.8 | 5.49× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 198,864.2 | 36,178.2 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 400.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 210,757.3 | 38,312.2 | 5.50× faster |
| argwhere | 1,024 elements | 4,060.4 | 735.3 | 5.52× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,685.0 | 305.0 | 5.52× faster |
| zeros like: dtype=int | 512 elements | 940.0 | 170.0 | 5.53× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 212,552.8 | 38,373.0 | 5.54× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,142.2 | 565.6 | 5.56× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 405.0 | 5.56× faster |
| interp | 1,024 elements | 4,844.0 | 871.8 | 5.56× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,632.2 | 293.5 | 5.56× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 14,002.0 | 2,517.2 | 5.56× faster |
| Output reuse: var | 512 × 3, float64 | 13,297.2 | 2,385.3 | 5.57× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,362.7 | 1,140.7 | 5.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 950.0 | 5.58× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,984.5 | 1,789.2 | 5.58× faster |
| Output reuse: amin | 8 × 3, float64 | 1,248.8 | 223.5 | 5.59× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 170.0 | 5.59× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 250.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 202,873.5 | 36,200.8 | 5.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,356.6 | 2,560.9 | 5.61× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,359.4 | 2,561.3 | 5.61× faster |
| expand dims | 1,024 elements | 1,076.5 | 192.0 | 5.61× faster |
| expand dims | 3 elements | 1,074.0 | 191.5 | 5.61× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,373.4 | 2,558.6 | 5.62× faster |
| Array method: mean | 3 elements | 1,422.8 | 253.2 | 5.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,382.4 | 2,557.8 | 5.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 880.5 | 156.3 | 5.63× faster |
| Output reuse: stack | 8 × 3, float64 | 1,594.2 | 282.5 | 5.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,194.5 | 565.6 | 5.65× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,236.5 | 573.0 | 5.65× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 900.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,257.8 | 2,514.8 | 5.67× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,824.2 | 1,203.3 | 5.67× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,202.0 | 563.2 | 5.68× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 227,773.5 | 40,058.8 | 5.69× faster |
| Output reuse: amax | 8 × 3, float64 | 1,272.2 | 223.8 | 5.69× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 227,181.0 | 39,937.0 | 5.69× faster |
| Output reuse: std | 512 × 3, float64 | 13,994.0 | 2,456.8 | 5.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,700.0 | 1,000.0 | 5.70× faster |
| fabs | 1,024 elements | 1,578.0 | 276.3 | 5.71× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,237.3 | 566.0 | 5.72× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 893.8 | 156.2 | 5.72× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 16,000.3 | 2,796.8 | 5.72× faster |
| split | 1,024 elements | 4,401.3 | 769.2 | 5.72× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,354.7 | 585.9 | 5.73× faster |
| array split | 1,024 elements | 3,974.0 | 693.5 | 5.73× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 150.0 | 5.73× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,483.5 | 782.0 | 5.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,299.9 | 400.0 | 5.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,300.0 | 400.0 | 5.75× faster |
| round | 3 elements | 630.2 | 109.5 | 5.76× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,900.0 | 330.0 | 5.76× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 230,476.3 | 39,967.7 | 5.77× faster |
| unique: return index | 512 elements | 13,350.0 | 2,315.0 | 5.77× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,267.5 | 566.3 | 5.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,199.9 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 496,162.5 | 85,672.3 | 5.79× faster |
| dot | 3 elements | 414.9 | 71.5 | 5.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,614.8 | 2,515.6 | 5.81× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,970.3 | 1,027.3 | 5.81× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,500.0 | 430.0 | 5.81× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,612.5 | 33,604.8 | 5.82× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 231,401.7 | 39,725.2 | 5.83× faster |
| 3D vector dot product | pre-existing rows | 413.3 | 70.8 | 5.83× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,909.0 | 33,544.0 | 5.84× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,505.0 | 600.0 | 5.84× faster |
| split | 3 elements | 3,812.0 | 651.8 | 5.85× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 135.0 | 5.85× faster |
| array split | 3 elements | 3,389.5 | 578.0 | 5.86× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 98,060.8 | 16,690.7 | 5.88× faster |
| meshgrid | two 3-element vectors | 6,577.5 | 1,119.0 | 5.88× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,321.8 | 1,074.5 | 5.88× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,476.5 | 420.8 | 5.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,539.8 | 599.5 | 5.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,032.0 | 174.2 | 5.92× faster |
| Output reuse: stack | 512 × 3, float64 | 4,507.7 | 758.7 | 5.94× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,463.8 | 583.0 | 5.94× faster |
| 2D vector dot product | pre-existing rows | 416.3 | 70.0 | 5.94× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 456.2 | 76.6 | 5.96× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 457.8 | 76.6 | 5.98× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 457.8 | 76.6 | 5.98× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 457.8 | 76.6 | 5.98× faster |
| Arguments: var correction | 512 × 3, float64 | 13,585.0 | 2,270.0 | 5.98× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,720.0 | 2,290.0 | 5.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 100.0 | 6.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 100.0 | 6.00× faster |
| in-place floor divide | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place mod | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place right shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,080.0 | 180.0 | 6.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,532.8 | 588.8 | 6.00× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,948.0 | 490.3 | 6.01× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 456.2 | 75.8 | 6.02× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,870.0 | 310.0 | 6.03× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,515.0 | 2,240.0 | 6.03× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,942.5 | 1,644.8 | 6.04× faster |
| searchsorted | 1,024 elements | 9,628.2 | 1,590.7 | 6.05× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,189.0 | 3,002.7 | 6.06× faster |
| nansum | 1,024 elements, finite/NaN | 4,574.0 | 752.7 | 6.08× faster |
| radians | 1,024 elements | 1,223.3 | 201.1 | 6.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,830.0 | 300.0 | 6.10× faster |
| Arguments: std correction | 512 × 3, float64 | 14,160.0 | 2,320.0 | 6.10× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,100.0 | 2,310.0 | 6.10× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 457.8 | 75.0 | 6.10× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,780.0 | 291.5 | 6.11× faster |
| argmin | 1,024 elements | 1,218.2 | 199.0 | 6.12× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,270.0 | 2,330.0 | 6.12× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,840.0 | 300.0 | 6.13× faster |
| deg2rad | 1,024 elements | 1,233.6 | 200.9 | 6.14× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 130.0 | 6.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,271.5 | 206.2 | 6.16× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 44,005.5 | 7,135.5 | 6.17× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,775.0 | 610.0 | 6.19× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,784.0 | 288.3 | 6.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 249.9 | 6.20× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,813.0 | 2,384.3 | 6.21× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 826.8 | 133.0 | 6.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,196.1 | 513.7 | 6.22× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,385.0 | 380.0 | 6.28× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,395.0 | 540.0 | 6.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| random.randint | 1,024 elements | 8,109.3 | 1,286.0 | 6.31× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,411.3 | 29,541.5 | 6.31× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,097.0 | 173.5 | 6.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,481.3 | 550.0 | 6.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 300.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 300.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 300.0 | 6.33× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 259,001.5 | 40,867.8 | 6.34× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 465.0 | 73.0 | 6.37× faster |
| bincount | 1,024 elements | 1,578.0 | 247.2 | 6.38× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 466.0 | 73.0 | 6.38× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,293.0 | 985.2 | 6.39× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,375.0 | 370.0 | 6.42× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 189,521.0 | 29,467.0 | 6.43× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,958.2 | 926.2 | 6.43× faster |
| ones like | 3 elements | 832.0 | 129.3 | 6.44× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 189,763.0 | 29,473.3 | 6.44× faster |
| isneginf | 1,024 elements | 1,363.5 | 211.7 | 6.44× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,660.0 | 410.0 | 6.49× faster |
| cumsum | 3 elements | 932.8 | 143.2 | 6.51× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 193,911.0 | 29,633.5 | 6.54× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 193,950.0 | 29,605.2 | 6.55× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,041.0 | 29,562.7 | 6.56× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,072.7 | 29,529.0 | 6.57× faster |
| diagflat | 32 elements | 2,799.0 | 425.5 | 6.58× faster |
| Arguments: interp period | 8 elements | 6,074.3 | 923.0 | 6.58× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 194,361.2 | 29,480.0 | 6.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,597.5 | 29,624.0 | 6.60× faster |
| ones | 3 elements | 587.5 | 88.9 | 6.61× faster |
| Arguments: take clip | 512 × 3, float64 | 3,740.0 | 565.0 | 6.62× faster |
| outer | 3 elements | 1,215.7 | 183.5 | 6.63× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 195,647.5 | 29,507.0 | 6.63× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,020.2 | 906.2 | 6.64× faster |
| linspace: dtype=bool | 512 samples | 3,925.0 | 590.0 | 6.65× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 9,992.5 | 1,502.0 | 6.65× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 375.0 | 56.3 | 6.67× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 162,042.8 | 24,221.5 | 6.69× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 376.6 | 56.3 | 6.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,209.0 | 478.9 | 6.70× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,815.0 | 2,360.0 | 6.70× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 197,664.0 | 29,491.2 | 6.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,699.9 | 700.0 | 6.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 700.0 | 6.71× faster |
| Output reuse: radians | 512 × 3, float64 | 1,610.8 | 237.5 | 6.78× faster |
| linspace: dtype=int64 | 512 samples | 4,275.0 | 630.0 | 6.79× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,161.0 | 171.0 | 6.79× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 201,504.2 | 29,670.7 | 6.79× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,475.8 | 805.5 | 6.80× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,542.7 | 226.8 | 6.80× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 382.8 | 56.3 | 6.81× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 13,567.5 | 1,985.2 | 6.83× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 642,426.0 | 93,973.5 | 6.84× faster |
| Output reuse: round | 8 × 3, float64 | 592.3 | 86.5 | 6.85× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,360.0 | 1,220.0 | 6.85× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 441,861.3 | 64,042.5 | 6.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,635.2 | 525.8 | 6.91× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,050.0 | 730.0 | 6.92× faster |
| mean | 1,024 elements | 1,919.0 | 276.5 | 6.94× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,510.8 | 793.2 | 6.95× faster |
| random.uniform | 3 elements | 1,208.8 | 173.3 | 6.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 600.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| any | 3 elements | 1,238.0 | 176.8 | 7.00× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 646,556.0 | 91,453.7 | 7.07× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 187,773.5 | 26,535.0 | 7.08× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,280.0 | 1,170.0 | 7.08× faster |
| hstack | 3 elements | 1,014.5 | 142.6 | 7.12× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,509.5 | 773.0 | 7.13× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 565.5 | 79.0 | 7.16× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,529.3 | 771.8 | 7.16× faster |
| isneginf | 3 elements | 965.3 | 134.5 | 7.18× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 287,577.5 | 40,044.3 | 7.18× faster |
| squared length | 3 elements | 446.4 | 62.0 | 7.20× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 649,369.2 | 90,166.0 | 7.20× faster |
| tile | 1,024 elements | 2,269.5 | 315.0 | 7.20× faster |
| Output reuse: sum | 8 × 3, float64 | 1,182.2 | 164.0 | 7.21× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,326.8 | 183.8 | 7.22× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 192,475.8 | 26,603.8 | 7.23× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,450.0 | 200.0 | 7.25× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 207,644.7 | 28,532.0 | 7.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| unique: return index | 8 elements | 2,920.0 | 400.0 | 7.30× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,607.4 | 357.0 | 7.30× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,850.0 | 390.0 | 7.31× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,839.3 | 251.5 | 7.31× faster |
| Output reuse: prod | 8 × 3, float64 | 1,122.8 | 153.5 | 7.31× faster |
| clip | 3 elements | 1,254.2 | 171.4 | 7.32× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,539.0 | 4,031.7 | 7.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 450.0 | 7.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 300.0 | 7.33× faster |
| 3D vector squared length | pre-existing rows | 453.7 | 61.8 | 7.34× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 209,423.5 | 28,506.2 | 7.35× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 209,846.0 | 28,558.0 | 7.35× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 631,872.0 | 85,953.7 | 7.35× faster |
| interp.periodic | 3 elements | 6,011.0 | 815.3 | 7.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,597.3 | 487.5 | 7.38× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 211,678.8 | 28,680.5 | 7.38× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,457.0 | 6,540.5 | 7.41× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,256.2 | 169.2 | 7.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 700.0 | 7.43× faster |
| 2D vector squared length | pre-existing rows | 451.0 | 60.5 | 7.46× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| prod | 3 elements | 947.7 | 126.0 | 7.52× faster |
| cumprod | 3 elements | 852.6 | 113.3 | 7.52× faster |
| Arguments: index memoryview | 8 × 3, float64 | 937.0 | 124.5 | 7.53× faster |
| Output reuse: logical and | 8 × 3, float64 | 918.5 | 121.5 | 7.56× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,274.9 | 1,755.6 | 7.56× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,329.0 | 175.7 | 7.56× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 140.0 | 7.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 407,408.8 | 53,566.0 | 7.61× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 276,825.3 | 36,327.0 | 7.62× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,863.8 | 244.5 | 7.62× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,600.0 | 7.62× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 931.5 | 121.2 | 7.68× faster |
| zeros like | 3 elements | 732.2 | 95.2 | 7.69× faster |
| ptp | 3 elements | 1,496.5 | 194.2 | 7.70× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,122.7 | 145.5 | 7.72× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,550.0 | 200.0 | 7.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,550.0 | 200.0 | 7.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 443,563.5 | 57,018.0 | 7.78× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 25,690.5 | 3,300.0 | 7.79× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,470.0 | 2,735.0 | 7.85× faster |
| var | 1,024 elements | 5,838.5 | 735.8 | 7.94× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,109.5 | 139.5 | 7.95× faster |
| diagflat | 3 elements | 2,537.3 | 319.0 | 7.95× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,109.5 | 138.7 | 8.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,599.9 | 200.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,600.0 | 200.0 | 8.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 200.0 | 8.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,045.0 | 380.0 | 8.01× faster |
| indices | 2 × 2 | 1,674.0 | 208.7 | 8.02× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,730.0 | 340.0 | 8.03× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,365.0 | 170.0 | 8.03× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,335.7 | 166.2 | 8.03× faster |
| linspace: dtype=int64 | 8 samples | 3,375.0 | 420.0 | 8.04× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,268.5 | 157.8 | 8.04× faster |
| Arguments: unique options | 512 elements | 20,805.0 | 2,580.0 | 8.06× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 183,311.5 | 22,660.0 | 8.09× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 652,274.7 | 80,390.7 | 8.11× faster |
| std | 1,024 elements | 6,246.5 | 764.5 | 8.17× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 186,739.7 | 22,771.7 | 8.20× faster |
| isposinf | 1,024 elements | 1,731.3 | 210.5 | 8.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 469,195.0 | 56,855.5 | 8.25× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,725.0 | 330.0 | 8.26× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 667,049.3 | 80,327.5 | 8.30× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 264,005.8 | 31,692.0 | 8.33× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,500.0 | 1,500.0 | 8.33× faster |
| Output reuse: logical xor | 8 × 3, float64 | 897.7 | 107.0 | 8.39× faster |
| amax | 3 elements | 867.0 | 103.2 | 8.40× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,401.8 | 285.5 | 8.41× faster |
| Output reuse: any | 8 × 3, float64 | 1,191.0 | 141.5 | 8.42× faster |
| Array method: all | 3 elements | 682.8 | 81.0 | 8.43× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,265.0 | 150.0 | 8.43× faster |
| Output reuse: logical or | 8 × 3, float64 | 913.5 | 108.0 | 8.46× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 759,743.3 | 89,475.7 | 8.49× faster |
| amin | 3 elements | 874.7 | 102.8 | 8.51× faster |
| linspace: retstep=True | 512 samples | 3,235.0 | 380.0 | 8.51× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,770.0 | 560.0 | 8.52× faster |
| Output reuse: take | 8 × 3, float64 | 1,001.8 | 117.0 | 8.56× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,858.8 | 333.7 | 8.57× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 366,338.8 | 42,758.8 | 8.57× faster |
| linspace: endpoint=False | 512 samples | 3,000.0 | 350.0 | 8.57× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,300.0 | 268.2 | 8.57× faster |
| Output reuse: all | 8 × 3, float64 | 1,186.0 | 138.0 | 8.59× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 690,390.0 | 80,120.3 | 8.62× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 369,670.2 | 42,800.8 | 8.64× faster |
| sum | 128 values, packed bool | 1,314.8 | 150.0 | 8.77× faster |
| isposinf | 3 elements | 1,167.2 | 132.0 | 8.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,515.0 | 1,525.0 | 8.86× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 29,519.0 | 3,293.5 | 8.96× faster |
| linspace: dtype=bool | 8 samples | 3,145.0 | 350.0 | 8.99× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 14,846.3 | 1,651.7 | 8.99× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,640.0 | 20,641.8 | 8.99× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 578,927.7 | 64,184.0 | 9.02× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,616.0 | 178.5 | 9.05× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,654.0 | 1,171.0 | 9.10× faster |
| squared length | 16,384 values, stepped bool | 5,091.5 | 559.0 | 9.11× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 185,698.3 | 20,363.2 | 9.12× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,077.5 | 118.0 | 9.13× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 187,369.0 | 20,517.5 | 9.13× faster |
| sum | 3 elements | 895.1 | 97.9 | 9.14× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 187,387.2 | 20,490.5 | 9.15× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,690.5 | 184.7 | 9.15× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 52,925.2 | 5,771.2 | 9.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,721.5 | 186.7 | 9.22× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,730.1 | 187.5 | 9.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 187,793.8 | 20,335.3 | 9.23× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 188,651.8 | 20,394.5 | 9.25× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 188,940.5 | 20,347.0 | 9.29× faster |
| Output reuse: take | 512 × 3, float64 | 3,482.0 | 372.0 | 9.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,699.9 | 500.0 | 9.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 500.0 | 9.40× faster |
| any | 1,024 elements | 1,703.7 | 181.2 | 9.40× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,145.5 | 121.5 | 9.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 350.0 | 9.43× faster |
| roll | 1,024 elements | 4,039.8 | 427.7 | 9.44× faster |
| linspace | 1,024 elements | 3,369.5 | 355.0 | 9.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.1 | 700.0 | 9.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.1 | 700.0 | 9.57× faster |
| squared distance | 3 elements | 720.1 | 75.2 | 9.58× faster |
| 3D vector squared distance | pre-existing rows | 720.1 | 74.6 | 9.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.1 | 700.0 | 9.71× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,357.3 | 139.0 | 9.76× faster |
| Output reuse: any | 512 × 3, float64 | 4,313.5 | 441.5 | 9.77× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,350.0 | 240.0 | 9.79× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,360.0 | 240.0 | 9.83× faster |
| 2D vector squared distance | pre-existing rows | 712.9 | 72.4 | 9.85× faster |
| linspace: dtype=float64 | 512 samples | 3,450.0 | 350.0 | 9.86× faster |
| linspace: endpoint=False | 8 samples | 2,570.0 | 260.0 | 9.88× faster |
| linspace: retstep=True | 8 samples | 2,770.0 | 280.0 | 9.89× faster |
| Output reuse: clip | 8 × 3, float64 | 1,280.8 | 128.5 | 9.97× faster |
| 3D vector distance | pre-existing rows | 1,128.3 | 113.2 | 9.97× faster |
| distance | 3 elements | 1,129.4 | 113.1 | 9.99× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,077.0 | 207.7 | 10.00× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,778.0 | 177.5 | 10.02× faster |
| 2D vector distance | pre-existing rows | 1,131.8 | 111.6 | 10.14× faster |
| linalg.norm | 3 elements | 810.8 | 79.6 | 10.19× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 549,370.0 | 53,547.0 | 10.26× faster |
| random.randint | 3 elements | 2,415.7 | 235.3 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,199.9 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,199.9 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.1 | 700.0 | 10.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.1 | 700.0 | 10.29× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 332,287.7 | 32,285.2 | 10.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,706.2 | 165.6 | 10.30× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,410.0 | 330.0 | 10.33× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 335,891.8 | 32,468.0 | 10.35× faster |
| all | 3 elements | 1,108.4 | 106.5 | 10.40× faster |
| 3D vector length (norm) | pre-existing rows | 830.6 | 79.5 | 10.45× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 342,021.5 | 32,648.5 | 10.48× faster |
| Output reuse: all | 512 × 3, float64 | 4,618.7 | 438.8 | 10.53× faster |
| determinant | 3 × 3 | 1,456.4 | 136.9 | 10.64× faster |
| 2D vector length (norm) | pre-existing rows | 831.0 | 77.8 | 10.68× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,709.0 | 160.0 | 10.68× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 80.5 | 10.68× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,795.7 | 168.0 | 10.69× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 345,563.0 | 32,295.5 | 10.70× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,770.5 | 163.7 | 10.81× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 16,257.0 | 1,502.0 | 10.82× faster |
| linalg.det | 3 × 3 | 1,484.2 | 136.9 | 10.84× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,760.3 | 162.3 | 10.85× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,160.0 | 750.0 | 10.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,810.0 | 1,170.0 | 10.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.1 | 600.0 | 11.00× faster |
| mean | 3 elements | 1,673.2 | 152.0 | 11.01× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,387.2 | 125.0 | 11.10× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,525.0 | 1,120.0 | 11.18× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,575.0 | 1,120.0 | 11.23× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 16,955.7 | 1,508.3 | 11.24× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 300.0 | 11.33× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,567.3 | 138.2 | 11.34× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,324.2 | 204.7 | 11.35× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,328.1 | 204.7 | 11.37× faster |
| linspace: dtype=float64 | 8 samples | 2,970.0 | 260.0 | 11.42× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,546.5 | 1,097.2 | 11.43× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,019.5 | 435.7 | 11.52× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,645.0 | 140.0 | 11.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,550.0 | 300.0 | 11.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,550.0 | 300.0 | 11.83× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,204.8 | 941.5 | 11.90× faster |
| tile | 3 elements | 1,736.8 | 144.7 | 12.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 300.0 | 12.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,420.0 | 1,110.0 | 12.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.0 | 300.0 | 12.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 300.0 | 12.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,190.2 | 173.4 | 12.63× faster |
| argwhere | 3 elements | 1,399.5 | 110.6 | 12.65× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,932.5 | 230.3 | 12.74× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,790.0 | 2,100.0 | 12.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,399.9 | 500.0 | 12.80× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,880.0 | 2,100.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,940.6 | 151.6 | 12.80× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,131.0 | 166.3 | 12.82× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 207,464.5 | 16,165.0 | 12.83× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,882.0 | 145.0 | 12.98× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,264.2 | 174.3 | 12.99× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 108,035.5 | 8,294.3 | 13.03× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,100.0 | 920.0 | 13.15× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 8,873.0 | 672.7 | 13.19× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,180.0 | 2,060.0 | 13.19× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,230.0 | 2,055.0 | 13.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,014.1 | 150.8 | 13.36× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 150.0 | 13.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 200.0 | 13.50× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,750.0 | 500.0 | 13.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 200.0 | 13.50× faster |
| normalize | 3 elements | 1,265.8 | 93.8 | 13.50× faster |
| Output reuse: mean | 8 × 3, float64 | 2,252.7 | 165.8 | 13.59× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,087.5 | 80.0 | 13.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,799.9 | 500.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.1 | 500.0 | 13.60× faster |
| nanmin | 3 elements, finite/NaN | 1,773.3 | 129.0 | 13.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,899.9 | 500.0 | 13.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,899.9 | 500.0 | 13.80× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 283,470.5 | 20,521.5 | 13.81× faster |
| unique: return counts | 8 elements | 5,015.0 | 360.0 | 13.93× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,300.0 | 450.0 | 14.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,600.0 | 400.0 | 14.00× faster |
| roll | 3 elements | 3,616.2 | 258.0 | 14.02× faster |
| 3D vector normalization | pre-existing rows | 1,318.4 | 93.9 | 14.04× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,700.0 | 400.0 | 14.25× faster |
| nanmax | 3 elements, finite/NaN | 1,776.5 | 123.8 | 14.36× faster |
| 2D vector normalization | pre-existing rows | 1,319.0 | 91.7 | 14.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,800.0 | 400.0 | 14.50× faster |
| linspace | 3 elements | 2,634.6 | 179.0 | 14.71× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 54,811.8 | 3,707.2 | 14.79× faster |
| Output reuse: var | 8 × 3, float64 | 5,440.5 | 365.7 | 14.87× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,815.0 | 590.0 | 14.94× faster |
| random.seed | seed value | 1,452.0 | 97.0 | 14.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,999.9 | 400.0 | 15.00× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 30,177.0 | 2,003.2 | 15.06× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,670.0 | 1,960.0 | 15.14× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 30,504.3 | 1,998.3 | 15.27× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,454.3 | 160.2 | 15.32× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 27,832.0 | 1,778.8 | 15.65× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,950.0 | 1,590.0 | 15.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,299.9 | 400.0 | 15.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,095.0 | 1,590.0 | 15.78× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,385.0 | 1,920.0 | 15.83× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,401.2 | 466.8 | 15.86× faster |
| Output reuse: std | 8 × 3, float64 | 5,744.3 | 355.7 | 16.15× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 27,414.0 | 1,689.8 | 16.22× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,500.0 | 460.0 | 16.30× faster |
| Array protocol: contains | 3 int64 elements | 977.5 | 59.8 | 16.33× faster |
| coplanar: integer points | 576 elements | 18,739.5 | 1,144.2 | 16.38× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,715.5 | 165.5 | 16.41× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 25,360.5 | 1,541.3 | 16.45× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,525.0 | 1,550.0 | 16.47× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,725.0 | 1,540.0 | 16.70× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,375.0 | 1,970.0 | 16.94× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,587.9 | 150.4 | 17.21× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,780.0 | 1,920.0 | 17.59× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 26,320.5 | 1,453.0 | 18.11× faster |
| Arguments: unique equal nan | 8 elements | 4,839.0 | 266.7 | 18.14× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 27,348.2 | 1,495.0 | 18.29× faster |
| nansum | 3 elements, finite/NaN | 2,388.0 | 127.8 | 18.69× faster |
| Arguments: unique options | 8 elements | 8,554.0 | 453.0 | 18.88× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,959.2 | 209.2 | 18.92× faster |
| Arguments: var correction | 8 × 3, float64 | 5,491.7 | 279.0 | 19.68× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,622.3 | 283.5 | 19.83× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,971.5 | 199.3 | 19.93× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 41,106.0 | 1,954.0 | 21.04× faster |
| unique: return counts | 512 elements | 7,410.0 | 350.0 | 21.17× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,748.8 | 1,908.0 | 21.36× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,505.5 | 117.3 | 21.37× faster |
| sum | 16,384 values, packed bool | 5,894.3 | 275.5 | 21.39× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,972.5 | 1,914.5 | 21.40× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,468.0 | 246.0 | 22.23× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,081.0 | 801.2 | 22.57× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,924.8 | 255.0 | 23.23× faster |
| Arguments: std correction | 8 × 3, float64 | 5,891.8 | 252.5 | 23.33× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,806.7 | 244.5 | 23.75× faster |
| unique | 3 elements | 4,100.0 | 167.1 | 24.53× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,232.7 | 444.2 | 25.28× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 32,501.2 | 1,236.5 | 26.28× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,812.8 | 933.0 | 26.59× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 32,539.2 | 1,124.5 | 28.94× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 32,101.2 | 1,105.2 | 29.04× faster |
| unique | 1,024 elements | 12,538.5 | 424.5 | 29.54× faster |
| isclose | 3 elements | 8,309.8 | 253.0 | 32.84× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,537.2 | 529.5 | 33.12× faster |
| std | 3 elements | 5,357.5 | 160.0 | 33.48× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,825.0 | 5,350.0 | 34.92× faster |
| unique: axis=0, return index | 8 × 2 | 14,410.0 | 400.0 | 36.03× faster |
| unique: axis=0, return counts | 512 × 2 | 136,120.0 | 3,655.0 | 37.24× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,130.0 | 530.0 | 37.98× faster |
| unique: axis=0, return counts | 8 × 2 | 16,320.0 | 425.0 | 38.40× faster |
| var | 3 elements | 4,944.3 | 128.8 | 38.40× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,460.0 | 3,970.0 | 38.65× faster |
| unique: axis=0, return index | 512 × 2 | 145,485.0 | 3,600.0 | 40.41× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 68,012.5 | 1,540.0 | 44.16× faster |
| allclose | 3 elements | 9,494.7 | 181.5 | 52.31× faster |
| 3D vector cross product | pre-existing rows | 10,079.0 | 98.3 | 102.53× faster |
| cross | 3 elements | 10,121.0 | 98.4 | 102.89× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 23,317.5 | 198.3 | 117.62× faster |
| Array protocol: repr | 3 int64 elements | 11,271.0 | 86.6 | 130.16× faster |
| coplanar | 4 points | 12,747.0 | 66.8 | 190.97× faster |
| coplanar | 1,024 points | 799,214.3 | 993.8 | 804.24× faster |
| get vector math | Python setting | — | 54.7 | — |
| set vector math | Python setting | — | 53.0 | — |
| vector math | Python setting | — | 846.9 | — |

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
