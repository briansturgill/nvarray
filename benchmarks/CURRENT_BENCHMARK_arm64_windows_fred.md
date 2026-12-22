# nvarray full benchmark (arm64, windows)

**Run started** 2026-12-22 01:29 Mountain Standard Time on **fred**

Transcendental math: **scalar default**

**5813 benchmark measurements** · **2905 NumPy comparisons**

nvarray faster than NumPy: **2863/2905**
Output reuse at or above 2.0× NumPy: **650/854**
Median nvarray vs NumPy: **3.12× faster** · Average nvarray vs NumPy: **4.65× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| mean: empty rows **NumPy wins** | 10,000 elements | 7,094.2 | 48,415.0 | 6.82× slower |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,187.0 | 3,175.3 | 2.68× slower |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,199.8 | 3,203.7 | 2.67× slower |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,198.7 | 3,186.7 | 2.66× slower |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,207.5 | 3,202.0 | 2.65× slower |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,212.0 | 3,203.5 | 2.64× slower |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,217.2 | 3,202.7 | 2.63× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 13,026.8 | 25,440.0 | 1.95× slower |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,544.0 | 9,243.0 | 1.41× slower |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,594.5 | 9,240.5 | 1.40× slower |
| logical and: int64 / float scalar first **NumPy wins** | 10,000 elements | 6,645.8 | 9,280.8 | 1.40× slower |
| logical and: int64 / float scalar **NumPy wins** | 10,000 elements | 6,674.0 | 9,281.7 | 1.39× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,466.3 | 1,963.8 | 1.34× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 8,855.0 | 11,506.5 | 1.30× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 662.1 | 840.6 | 1.27× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 661.3 | 820.7 | 1.24× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 26,288.5 | 32,122.5 | 1.22× slower |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,329.5 | 8,871.0 | 1.21× slower |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,275.5 | 9,892.3 | 1.20× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,640.0 | 3,050.0 | 1.16× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,867.2 | 10,113.3 | 1.14× slower |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,633.8 | 6,016.8 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 76.5 | 81.5 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 77.3 | 81.8 | 1.06× slower |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,464.5 | 5,742.5 | 1.05× slower |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,482.7 | 4,710.8 | 1.05× slower |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,800.7 | 7,073.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 76.5 | 79.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 76.5 | 79.5 | 1.04× slower |
| log **NumPy wins** | 1,024 elements | 3,159.0 | 3,274.8 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,043.0 | 9,368.0 | 1.04× slower |
| log10 **NumPy wins** | 1,024 elements | 4,716.5 | 4,860.3 | 1.03× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,600.0 | 11,900.0 | 1.03× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,784.2 | 10,037.2 | 1.03× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,718.7 | 6,846.3 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 6,854.8 | 6,943.4 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 6,866.1 | 6,945.9 | 1.01× slower |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 400.0 | 404.3 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.4 | 51.5 | 1.00× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 8,540.2 | 8,561.1 | 1.00× slower |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 7,126.0 | 7,135.0 | 1.00× slower |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 6,500.0 | 6,499.9 | 1.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 700.0 | 699.9 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 51.5 | 51.4 | 1.00× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 482,705.3 | 481,364.8 | 1.00× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 10,659.5 | 10,617.7 | 1.00× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,554.5 | 5,523.9 | 1.01× faster |
| sinh | 1,024 elements | 4,927.0 | 4,895.5 | 1.01× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 26,438.5 | 26,264.0 | 1.01× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,099.2 | 10,032.5 | 1.01× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 400.7 | 397.5 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,132.3 | 6,073.5 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,036.0 | 6,963.0 | 1.01× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,451.5 | 4,403.0 | 1.01× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,160.7 | 5,099.0 | 1.01× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 413.2 | 406.5 | 1.02× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 493,059.0 | 483,951.0 | 1.02× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,192.5 | 3,131.2 | 1.02× faster |
| log1p | 1,024 elements | 4,862.7 | 4,769.0 | 1.02× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 491,331.2 | 481,002.0 | 1.02× faster |
| arctan | 1,024 elements | 3,602.5 | 3,523.5 | 1.02× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 495,371.5 | 484,370.8 | 1.02× faster |
| arcsin | 1,024 elements | 4,243.8 | 4,149.3 | 1.02× faster |
| arctan2 | 1,024 elements | 8,692.2 | 8,497.5 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 200.8 | 196.1 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 11,000.0 | 1.03× faster |
| log2 | 1,024 elements | 3,148.5 | 3,058.8 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,325.3 | 10,998.7 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 9,302.0 | 9,008.2 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.1 | 8,800.0 | 1.03× faster |
| expm1 | 1,024 elements | 2,982.5 | 2,880.8 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,140.5 | 3,990.5 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,199.9 | 7,900.1 | 1.04× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,430.2 | 4,264.0 | 1.04× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,544.0 | 4,372.5 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,250.0 | 8,900.0 | 1.04× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 4,486.5 | 4,315.7 | 1.04× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 396.5 | 379.5 | 1.04× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 418.3 | 400.3 | 1.04× faster |
| exp | 1,024 elements | 2,321.7 | 2,221.0 | 1.05× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 6,799.9 | 6,500.0 | 1.05× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 14,543.2 | 13,873.3 | 1.05× faster |
| Arguments: array copy | 512 × 3, float64 | 100.0 | 95.0 | 1.05× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,133.0 | 8,662.5 | 1.05× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 396.5 | 375.7 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,500.0 | 9,000.0 | 1.06× faster |
| sin | 1,024 elements | 4,123.3 | 3,903.2 | 1.06× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,394.5 | 6,967.5 | 1.06× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,257.5 | 2,125.0 | 1.06× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,411.0 | 6,969.0 | 1.06× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 7,578.0 | 7,120.5 | 1.06× faster |
| tan | 1,024 elements | 3,727.4 | 3,501.3 | 1.06× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 7,422.5 | 6,963.0 | 1.07× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 7,439.2 | 6,970.0 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,400.0 | 8,800.0 | 1.07× faster |
| sin out **Below 2.0×** | 512 elements | 2,750.0 | 2,570.0 | 1.07× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 464.8 | 434.2 | 1.07× faster |
| Array method: tolist | 3 elements | 104.4 | 97.6 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,109.0 | 5,698.0 | 1.07× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,247.5 | 3,023.3 | 1.07× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 8,499.9 | 7,900.1 | 1.08× faster |
| cos | 1,024 elements | 2,845.7 | 2,638.2 | 1.08× faster |
| arange: integer step | 10,000 elements | 1,983.5 | 1,830.3 | 1.08× faster |
| Array method: tobytes | 3 elements | 84.8 | 78.1 | 1.09× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,334.9 | 7,646.3 | 1.09× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 720.7 | 657.2 | 1.10× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,384.0 | 5,812.0 | 1.10× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 550.0 | 500.0 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 93.0 | 84.5 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 100.0 | 90.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 48,876.7 | 43,826.0 | 1.12× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,601.5 | 3,227.0 | 1.12× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,162.3 | 92,247.2 | 1.12× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,365.3 | 92,100.2 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,380.8 | 3,002.5 | 1.13× faster |
| arccos | 1,024 elements | 4,581.7 | 4,057.9 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 95.0 | 83.5 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 54,348.8 | 47,711.3 | 1.14× faster |
| Array method: reshape | 1,024 elements | 151.1 | 132.6 | 1.14× faster |
| Array method: transpose | 3 elements | 189.5 | 166.0 | 1.14× faster |
| Array method: tolist | 1,024 elements | 11,557.5 | 9,994.5 | 1.16× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,912.0 | 2,500.5 | 1.16× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 700.0 | 600.0 | 1.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 8,300.1 | 7,099.9 | 1.17× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 437,006.0 | 373,797.5 | 1.17× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 239,139.0 | 204,429.0 | 1.17× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 239,647.8 | 204,561.3 | 1.17× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 438,963.8 | 373,005.5 | 1.18× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,799.3 | 3,228.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 162.7 | 138.0 | 1.18× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 8,400.0 | 7,100.1 | 1.18× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 264,867.5 | 223,350.3 | 1.19× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 266,834.3 | 224,889.0 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 214.2 | 180.3 | 1.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 119.3 | 99.0 | 1.20× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,969.2 | 1,627.5 | 1.21× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,959.0 | 1,613.5 | 1.21× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,110.7 | 4,188.7 | 1.22× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 457,889.5 | 375,039.3 | 1.22× faster |
| Array method: transpose | 1,024 elements | 183.3 | 150.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 110.0 | 90.0 | 1.22× faster |
| mean: empty rows | 576 elements | 4,050.0 | 3,292.0 | 1.23× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,022.5 | 1,638.5 | 1.23× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,135.3 | 5,755.5 | 1.24× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 277,534.8 | 223,121.0 | 1.24× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,033.1 | 8,806.8 | 1.25× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 361.2 | 287.0 | 1.26× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 7,288.0 | 5,772.5 | 1.26× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 248,074.5 | 196,013.0 | 1.27× faster |
| Array method: ravel | 1,024 elements | 100.3 | 78.9 | 1.27× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 248,976.5 | 195,799.5 | 1.27× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 249,829.3 | 196,256.2 | 1.27× faster |
| Array method: ravel | 3 elements | 100.5 | 78.9 | 1.27× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,564.8 | 2,797.2 | 1.27× faster |
| isclose | 128 × 128, strided float64, broadcast column | 50,634.0 | 39,533.2 | 1.28× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 287,383.2 | 223,303.2 | 1.29× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,666.4 | 2,069.6 | 1.29× faster |
| Array method: reshape | 3 elements | 151.0 | 116.5 | 1.30× faster |
| allclose | 128 × 128, strided float64, broadcast column | 51,618.0 | 39,800.0 | 1.30× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 2,282.5 | 1,758.0 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,322.2 | 1,017.2 | 1.30× faster |
| Output reuse: maximum **Below 2.0×** | 512 × 3, float64 | 870.5 | 667.7 | 1.30× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,084.7 | 19,222.3 | 1.30× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 7,503.5 | 5,749.0 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,937.7 | 4,539.0 | 1.31× faster |
| Output reuse: minimum **Below 2.0×** | 512 × 3, float64 | 875.7 | 669.0 | 1.31× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,978.1 | 8,377.9 | 1.31× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 314.0 | 239.5 | 1.31× faster |
| minimum | 512 × 1, float64 | 463.3 | 352.8 | 1.31× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 287.8 | 219.0 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 46,681.8 | 35,425.7 | 1.32× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,943.0 | 4,509.8 | 1.32× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 317.2 | 240.3 | 1.32× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 50,666.0 | 38,285.0 | 1.32× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,296.3 | 6,251.2 | 1.33× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 8,900.0 | 6,700.1 | 1.33× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 8,900.1 | 6,700.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 105.0 | 79.0 | 1.33× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,286.5 | 19,745.5 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 899.9 | 1.33× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 512 × 9, float64/float64, strided output | 4,505.5 | 3,377.7 | 1.33× faster |
| arange: integer step float dtype | 10,000 elements | 3,388.8 | 2,536.2 | 1.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,532.2 | 3,388.5 | 1.34× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,100.1 | 6,800.1 | 1.34× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 731.5 | 545.8 | 1.34× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,926.8 | 1,437.2 | 1.34× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 310.0 | 230.5 | 1.34× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,491.5 | 2,586.0 | 1.35× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 9 by 9, float64/float64, strided output | 4,549.2 | 3,361.2 | 1.35× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,410.2 | 1,038.0 | 1.36× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 1,942.5 | 1,428.0 | 1.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,200.0 | 6,700.1 | 1.37× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,528.7 | 2,565.5 | 1.38× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 447.0 | 324.3 | 1.38× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 319.8 | 231.5 | 1.38× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 448.0 | 323.8 | 1.38× faster |
| arange: fractional step | 10,000 elements | 3,455.8 | 2,495.3 | 1.38× faster |
| float64 | scalar 3 | 108.7 | 78.5 | 1.39× faster |
| arange: descending float | 10,000 elements | 3,463.3 | 2,497.5 | 1.39× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 299.7 | 216.0 | 1.39× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,207.5 | 147,780.5 | 1.39× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,555.2 | 3,275.7 | 1.39× faster |
| float64 | scalar 1,024 | 110.0 | 79.0 | 1.39× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,556.3 | 3,272.0 | 1.39× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,547.0 | 3,248.8 | 1.40× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,621.2 | 3,289.0 | 1.41× faster |
| negative | 1,024 elements | 432.8 | 307.9 | 1.41× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 238,569.5 | 169,299.3 | 1.41× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 240,365.0 | 170,520.0 | 1.41× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 274.5 | 192.3 | 1.43× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,000.0 | 699.9 | 1.43× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 286.5 | 199.5 | 1.44× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,100.1 | 7,700.1 | 1.44× faster |
| zeros | 1,024 elements | 246.4 | 170.5 | 1.44× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 328.8 | 227.5 | 1.45× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,728.5 | 2,578.2 | 1.45× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 322.5 | 222.2 | 1.45× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 274.8 | 189.0 | 1.45× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,521.9 | 1,038.2 | 1.47× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 2,129.8 | 1,450.5 | 1.47× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 252.5 | 170.3 | 1.48× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,093.3 | 11,524.7 | 1.48× faster |
| iterable | 3 elements | 111.8 | 75.2 | 1.49× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 303.0 | 203.0 | 1.49× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 11,500.0 | 7,700.1 | 1.49× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 253,746.0 | 169,843.3 | 1.49× faster |
| iterable | 1,024 elements | 111.8 | 74.8 | 1.49× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 447.5 | 299.2 | 1.50× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,566.8 | 69,172.8 | 1.50× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 104,529.5 | 69,711.7 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| in-place power | 3 elements | 300.0 | 200.0 | 1.50× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 347.3 | 230.0 | 1.51× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,887.5 | 68,781.5 | 1.51× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 349.5 | 231.3 | 1.51× faster |
| nvarray | 1,024 elements | 246.9 | 162.5 | 1.52× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,504.2 | 5,592.7 | 1.52× faster |
| arange: integer step float dtype | 576 elements | 503.3 | 330.2 | 1.52× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,239.4 | 5,405.9 | 1.52× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 2,476.5 | 1,624.7 | 1.52× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 3 by 35,937 × 1, float64/float64 | 142,868.8 | 93,217.2 | 1.53× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 7,850.0 | 1.54× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,054.3 | 1,323.8 | 1.55× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 7,900.0 | 1.56× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,759.9 | 5,617.4 | 1.56× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,114.5 | 1,353.3 | 1.56× faster |
| integer add | 1,024 elements, int64 | 499.2 | 318.4 | 1.57× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,114.3 | 1,347.3 | 1.57× faster |
| interp.periodic | 1,024 elements | 25,625.8 | 16,279.0 | 1.57× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 15,925.3 | 10,102.7 | 1.58× faster |
| nvarray | 3 elements | 134.7 | 85.3 | 1.58× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 323.0 | 204.0 | 1.58× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,553.6 | 5,392.4 | 1.59× faster |
| frombuffer.writable | 3 elements | 170.0 | 106.7 | 1.59× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 272,084.2 | 170,375.2 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| frombuffer.writable | 1,024 elements | 171.7 | 107.2 | 1.60× faster |
| sqrt | 1,024 elements | 625.8 | 390.5 | 1.60× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 287.0 | 178.5 | 1.61× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,237.6 | 5,091.2 | 1.62× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,955.5 | 1,207.4 | 1.62× faster |
| zeros | 3 elements | 134.8 | 83.0 | 1.62× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 278.7 | 171.5 | 1.63× faster |
| arange: bool | 1 elements | 215.0 | 132.2 | 1.63× faster |
| empty | 3 elements | 135.0 | 83.1 | 1.63× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,889.0 | 3,620.1 | 1.63× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,269.3 | 1,388.8 | 1.63× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,950.8 | 1,192.6 | 1.64× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 900.0 | 550.0 | 1.64× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 900.0 | 550.0 | 1.64× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,970.3 | 1,203.5 | 1.64× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,613.8 | 1,592.5 | 1.64× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,969.1 | 1,199.6 | 1.64× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,960.5 | 1,192.2 | 1.64× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 320.0 | 194.5 | 1.65× faster |
| absolute | 1,024 elements | 437.6 | 265.9 | 1.65× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 2,266.7 | 1,376.8 | 1.65× faster |
| abs | 1,024 elements | 438.4 | 265.9 | 1.65× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,120.0 | 1,284.3 | 1.65× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 308.0 | 186.5 | 1.65× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,346.5 | 1,419.5 | 1.65× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 402.5 | 243.3 | 1.65× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 2,532.8 | 1,526.2 | 1.66× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,237.0 | 4,959.8 | 1.66× faster |
| integer operator.add | 1,024 elements, int64 | 506.4 | 304.6 | 1.66× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 2,004.3 | 1,204.7 | 1.66× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 14,842.5 | 8,901.5 | 1.67× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 321,684.5 | 192,645.5 | 1.67× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,009.2 | 1,196.5 | 1.68× faster |
| Output reuse: less equal **Below 2.0×** | 512 × 3, float64 | 736.7 | 438.0 | 1.68× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,357.4 | 1,395.3 | 1.69× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,200.0 | 8,400.0 | 1.69× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 349.3 | 206.2 | 1.69× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,359.8 | 1,393.4 | 1.69× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,357.4 | 1,389.1 | 1.70× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,360.5 | 1,390.6 | 1.70× faster |
| arange: bool | 2 elements | 223.2 | 131.5 | 1.70× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,363.3 | 1,391.0 | 1.70× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,591.2 | 1,519.7 | 1.71× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 8,599.9 | 1.71× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 576 elements | 1,121.8 | 656.3 | 1.71× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 256.7 | 150.0 | 1.71× faster |
| Output reuse: 2D logical xor with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 329,661.5 | 192,538.0 | 1.71× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 297.5 | 173.5 | 1.71× faster |
| frombuffer | 3 elements | 173.3 | 101.0 | 1.72× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,189.9 | 4,749.7 | 1.72× faster |
| logical and: int64 / float scalar first | 576 elements | 1,123.0 | 650.0 | 1.73× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 8,100.1 | 1.73× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 576 elements | 1,131.7 | 653.0 | 1.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 683.6 | 394.1 | 1.73× faster |
| arcsinh | 3 elements | 294.5 | 169.8 | 1.73× faster |
| frombuffer | 1,024 elements | 175.0 | 100.7 | 1.74× faster |
| sqrt out **Below 2.0×** | 512 elements | 470.0 | 270.0 | 1.74× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,580.1 | 1,481.2 | 1.74× faster |
| arange: integer step | 576 elements | 473.0 | 271.5 | 1.74× faster |
| logical and: int64 / float scalar | 576 elements | 1,131.7 | 649.0 | 1.74× faster |
| integer minimum | 1,024 elements, int64 | 523.4 | 300.1 | 1.74× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 15,000.0 | 8,600.0 | 1.74× faster |
| empty | 1,024 elements | 158.4 | 90.5 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 960.2 | 546.9 | 1.76× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 300.2 | 171.0 | 1.76× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,203.0 | 2,958.8 | 1.76× faster |
| sinh | 3 elements | 290.2 | 165.0 | 1.76× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,873.3 | 2,200.0 | 1.76× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 521.8 | 296.0 | 1.76× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 305.0 | 173.0 | 1.76× faster |
| sin out **Below 2.0×** | 8 elements | 300.0 | 170.0 | 1.76× faster |
| Output reuse: amax **Below 2.0×** | 512 × 3, float64 | 9,274.0 | 5,242.8 | 1.77× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 322.8 | 182.2 | 1.77× faster |
| integer maximum | 1,024 elements, int64 | 532.6 | 300.2 | 1.77× faster |
| integer floor divide | 3 elements, int64 | 272.9 | 153.7 | 1.78× faster |
| arctan | 3 elements | 288.8 | 161.8 | 1.79× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 871.2 | 486.7 | 1.79× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 402.0 | 224.5 | 1.79× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 1,560.0 | 870.0 | 1.79× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 3, float64/float64 | 2,090.8 | 1,164.3 | 1.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 7,499.9 | 1.80× faster |
| ones | 1,024 elements | 770.5 | 427.7 | 1.80× faster |
| arcsin | 3 elements | 287.8 | 159.5 | 1.80× faster |
| size | 3 elements | 185.0 | 102.5 | 1.80× faster |
| size | 1,024 elements | 184.5 | 102.0 | 1.81× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 3 by 512 × 1, float64/float64 | 2,095.0 | 1,157.7 | 1.81× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 405.0 | 223.7 | 1.81× faster |
| Arguments: searchsorted right | 512 elements | 690.0 | 380.0 | 1.82× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 1,938.7 | 1,066.0 | 1.82× faster |
| log10 | 3 elements | 283.7 | 156.0 | 1.82× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,534.1 | 4,686.1 | 1.82× faster |
| log1p | 3 elements | 292.2 | 160.3 | 1.82× faster |
| Column-major output: square | 16 × 8, float64, transposed | 344.8 | 189.0 | 1.82× faster |
| add | 1,024 elements | 507.8 | 277.8 | 1.83× faster |
| arctan2 | 3 elements | 286.5 | 156.8 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,831.1 | 2,095.6 | 1.83× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,343.8 | 734.5 | 1.83× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 725.8 | 396.1 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 709.4 | 386.3 | 1.84× faster |
| expm1 | 3 elements | 288.8 | 157.3 | 1.84× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,660.8 | 1,993.3 | 1.84× faster |
| subtract | 1,024 elements | 506.9 | 275.9 | 1.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 676.2 | 367.6 | 1.84× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 13,800.0 | 7,500.1 | 1.84× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,264.4 | 1,229.7 | 1.84× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 319.3 | 172.7 | 1.85× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 650.0 | 350.0 | 1.86× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 747.3 | 402.3 | 1.86× faster |
| copysign | 1,024 elements | 731.5 | 393.5 | 1.86× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,301.0 | 4,464.4 | 1.86× faster |
| multiply | 1,024 elements | 515.8 | 276.7 | 1.86× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 295.0 | 158.3 | 1.86× faster |
| integer mod | 3 elements, int64 | 272.0 | 145.9 | 1.86× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 400.0 | 214.5 | 1.86× faster |
| 2D vector component-wise division | pre-existing rows | 279.3 | 149.7 | 1.87× faster |
| Column-major output: add | 16 × 8, float64, transposed | 374.5 | 200.5 | 1.87× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 214.0 | 114.5 | 1.87× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 406.8 | 217.5 | 1.87× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 386.8 | 206.5 | 1.87× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 302,078.7 | 161,235.2 | 1.87× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| Output reuse: amin **Below 2.0×** | 512 × 3, float64 | 9,268.8 | 4,943.2 | 1.88× faster |
| exp | 3 elements | 283.8 | 151.0 | 1.88× faster |
| Array method: prod | 1,024 elements | 1,731.5 | 921.3 | 1.88× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 323.0 | 171.7 | 1.88× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 322.0 | 171.0 | 1.88× faster |
| square | 3 elements | 282.5 | 149.7 | 1.89× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,426.7 | 1,286.2 | 1.89× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,187.9 | 1,158.6 | 1.89× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 850.0 | 450.0 | 1.89× faster |
| integer remainder | 3 elements, int64 | 275.4 | 145.8 | 1.89× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,327.2 | 7,564.7 | 1.89× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 381.7 | 201.5 | 1.89× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 123,491.7 | 65,181.8 | 1.89× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 764.1 | 403.1 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 744.5 | 392.2 | 1.90× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,585.7 | 4,516.4 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 965.6 | 507.8 | 1.90× faster |
| log | 3 elements | 282.5 | 148.5 | 1.90× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 541.3 | 284.5 | 1.90× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,177.3 | 1,143.0 | 1.90× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,158.0 | 1,132.0 | 1.91× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,182.4 | 1,143.8 | 1.91× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 861.7 | 451.5 | 1.91× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 122,242.2 | 63,982.2 | 1.91× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,177.3 | 1,138.3 | 1.91× faster |
| arange: fractional step | 576 elements | 561.2 | 293.0 | 1.92× faster |
| arange: descending float | 576 elements | 561.5 | 292.7 | 1.92× faster |
| Array method: flatten | 3 elements | 174.3 | 90.9 | 1.92× faster |
| integer operator.power | 3 elements, int64 | 285.9 | 148.9 | 1.92× faster |
| isscalar | 1,024 elements | 439.0 | 228.5 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 690.6 | 359.4 | 1.92× faster |
| isscalar | 3 elements | 444.0 | 231.0 | 1.92× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,393.7 | 1,764.8 | 1.92× faster |
| sqrt out **Below 2.0×** | 8 elements | 250.0 | 130.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,188.7 | 1,137.5 | 1.92× faster |
| log2 | 3 elements | 283.0 | 147.0 | 1.93× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 27,983,666.7 | 14,535,450.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,350.0 | 1.93× faster |
| isnan | 1,024 elements | 454.7 | 236.0 | 1.93× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 375.5 | 194.5 | 1.93× faster |
| divmod | 1,024 elements | 7,933.1 | 4,107.9 | 1.93× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 2,042.5 | 1,056.7 | 1.93× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 401.0 | 207.0 | 1.94× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,193.8 | 1,132.0 | 1.94× faster |
| isinf | 1,024 elements | 460.3 | 237.5 | 1.94× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,957.0 | 1,009.5 | 1.94× faster |
| Arguments: empty like shape | 8 × 3, float64 | 278.3 | 143.5 | 1.94× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 768.8 | 396.1 | 1.94× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 739.8 | 380.5 | 1.94× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 734.8 | 377.7 | 1.95× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 408.5 | 209.7 | 1.95× faster |
| squared length | 128 values, packed bool | 208.0 | 106.7 | 1.95× faster |
| Output reuse: not equal **Below 2.0×** | 512 × 3, float64 | 741.8 | 380.5 | 1.95× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,438.3 | 737.8 | 1.95× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 739.8 | 379.0 | 1.95× faster |
| Output reuse: logical and **Below 2.0×** | 16 × 8, float64, column-major input and output | 378.2 | 193.8 | 1.95× faster |
| Output reuse: equal **Below 2.0×** | 512 × 3, float64 | 745.0 | 381.0 | 1.96× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 3,496.5 | 1,788.0 | 1.96× faster |
| Output reuse: greater equal **Below 2.0×** | 512 × 3, float64 | 740.7 | 378.5 | 1.96× faster |
| Column-major output: add | 16 × 8, int64, transposed | 368.2 | 188.0 | 1.96× faster |
| Array method: astype | 3 elements | 216.0 | 110.2 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,100.0 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 716.4 | 364.1 | 1.97× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 964.0 | 489.5 | 1.97× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 340.7 | 173.0 | 1.97× faster |
| Output reuse: less **Below 2.0×** | 512 × 3, float64 | 745.2 | 378.2 | 1.97× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 19,999.9 | 10,150.0 | 1.97× faster |
| square | 1,024 elements | 466.3 | 236.3 | 1.97× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,251.6 | 1,140.6 | 1.97× faster |
| empty like | 3 elements | 229.0 | 116.0 | 1.97× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,252.3 | 1,139.8 | 1.98× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 732.0 | 370.3 | 1.98× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 746.1 | 377.3 | 1.98× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 733.6 | 370.7 | 1.98× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,409.0 | 1,216.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,300.0 | 1.98× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,350.0 | 1.98× faster |
| Array method: copy | 3 elements | 171.9 | 86.8 | 1.98× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,266.0 | 1,143.0 | 1.98× faster |
| full | 1,024 elements | 726.8 | 366.5 | 1.98× faster |
| Output reuse: isnan **Below 2.0×** | 512 × 3, float64 | 386.3 | 194.8 | 1.98× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,261.3 | 1,139.8 | 1.98× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 20,250.0 | 10,200.0 | 1.99× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,268.7 | 1,140.6 | 1.99× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,389.8 | 1,199.2 | 1.99× faster |
| Array method: flatten | 1,024 elements | 359.7 | 180.5 | 1.99× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 373.7 | 187.5 | 1.99× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 344.3 | 172.5 | 2.00× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 387.5 | 194.0 | 2.00× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 2,415.2 | 1,209.0 | 2.00× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,590.5 | 796.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 300.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 850.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.0 | 160.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,414.5 | 1,207.0 | 2.00× faster |
| arange: float stop | 10,000 elements | 3,406.7 | 1,703.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 730.5 | 364.8 | 2.00× faster |
| maximum | 1,024 elements | 503.7 | 251.4 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,021.1 | 1,008.2 | 2.00× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 43,985.5 | 21,932.5 | 2.01× faster |
| true divide | 1,024 elements | 514.9 | 256.7 | 2.01× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,412.5 | 1,197.7 | 2.01× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,420.7 | 1,200.4 | 2.02× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,021.1 | 1,002.0 | 2.02× faster |
| Output reuse: Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 43,997.0 | 21,802.5 | 2.02× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 353.5 | 175.0 | 2.02× faster |
| Array method: copy | 1,024 elements | 361.1 | 178.7 | 2.02× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 733.2 | 362.5 | 2.02× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,775.0 | 1,368.0 | 2.03× faster |
| ndim | 3 elements | 158.3 | 78.0 | 2.03× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 700.8 | 344.9 | 2.03× faster |
| arccos | 3 elements | 251.3 | 123.6 | 2.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,301.6 | 1,130.5 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,791.0 | 1,367.2 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 700.4 | 343.0 | 2.04× faster |
| minimum | 1,024 elements | 508.4 | 248.8 | 2.04× faster |
| signbit | 3 elements | 278.0 | 136.0 | 2.04× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 346.0 | 169.0 | 2.05× faster |
| divide | 1,024 elements | 525.8 | 256.7 | 2.05× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 551.6 | 268.8 | 2.05× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 732.8 | 357.0 | 2.05× faster |
| degrees | 3 elements | 242.0 | 117.9 | 2.05× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,936.0 | 942.5 | 2.05× faster |
| logical and | 3 elements | 275.2 | 133.7 | 2.06× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 555.5 | 269.5 | 2.06× faster |
| ndim | 1,024 elements | 160.7 | 78.0 | 2.06× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.8 | 272.0 | 2.06× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,926.0 | 7,230.0 | 2.06× faster |
| Arguments: empty like shape | 512 × 3, float64 | 320.0 | 155.0 | 2.06× faster |
| rad2deg | 3 elements | 243.5 | 117.7 | 2.07× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 556.6 | 268.8 | 2.07× faster |
| operator.divmod | 3 elements | 593.8 | 286.6 | 2.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 722.3 | 348.4 | 2.07× faster |
| sin | 3 elements | 251.4 | 121.3 | 2.07× faster |
| Output reuse: copysign | 512 × 3, float64 | 929.0 | 447.5 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 726.2 | 349.2 | 2.08× faster |
| tan | 3 elements | 252.7 | 121.4 | 2.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 685.2 | 328.9 | 2.08× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,223.3 | 3,941.7 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| isfinite | 3 elements | 282.5 | 135.0 | 2.09× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,013.7 | 962.0 | 2.09× faster |
| cos | 3 elements | 247.1 | 118.0 | 2.09× faster |
| Output reuse: signbit | 512 × 3, float64 | 349.8 | 167.0 | 2.09× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 554.7 | 264.8 | 2.09× faster |
| right shift | 1,024 elements | 552.8 | 263.8 | 2.09× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 2,696.1 | 1,286.7 | 2.10× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 565.6 | 269.9 | 2.10× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 345.3 | 164.7 | 2.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 744.9 | 355.5 | 2.10× faster |
| fmax | 1,024 elements | 558.5 | 266.5 | 2.10× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 343.2 | 163.8 | 2.10× faster |
| radians | 3 elements | 242.6 | 115.7 | 2.10× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 365,359.7 | 174,210.0 | 2.10× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 201,381.0 | 95,795.0 | 2.10× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 363.3 | 172.7 | 2.10× faster |
| array | 3 elements | 233.8 | 110.9 | 2.11× faster |
| full like | 1,024 elements | 893.0 | 423.2 | 2.11× faster |
| fmin | 1,024 elements | 554.5 | 262.7 | 2.11× faster |
| fromiter | 3 elements | 399.5 | 189.0 | 2.11× faster |
| nanmin | 1,024 elements, finite/NaN | 1,913.0 | 905.0 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,957.0 | 925.8 | 2.11× faster |
| Arguments: transpose axes | 512 × 3, float64 | 360.0 | 170.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,313.3 | 1,092.2 | 2.12× faster |
| arange: float dtype | 10,000 elements | 3,392.7 | 1,600.7 | 2.12× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 275.3 | 129.7 | 2.12× faster |
| isinf | 3 elements | 291.2 | 137.0 | 2.13× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 742.6 | 349.2 | 2.13× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 830.0 | 390.0 | 2.13× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 364.5 | 171.3 | 2.13× faster |
| Output reuse: divmod | 512 × 3, float64 | 12,772.2 | 5,999.0 | 2.13× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 603.5 | 283.2 | 2.13× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,788.5 | 7,410.2 | 2.13× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 364.8 | 171.1 | 2.13× faster |
| deg2rad | 3 elements | 244.7 | 114.7 | 2.13× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,614.5 | 3,100.5 | 2.13× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,846.5 | 7,424.8 | 2.13× faster |
| nanmax | 1,024 elements, finite/NaN | 1,930.0 | 904.2 | 2.13× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 376.2 | 176.3 | 2.13× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 350.3 | 164.0 | 2.14× faster |
| isnan | 3 elements | 294.7 | 138.0 | 2.14× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 364.2 | 170.5 | 2.14× faster |
| hypot | 3 elements | 268.7 | 125.7 | 2.14× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 354.0 | 165.5 | 2.14× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 16,775.9 | 7,839.2 | 2.14× faster |
| squeeze | 1 × 16 × 64 | 265.5 | 124.0 | 2.14× faster |
| Output reuse: floor divide | 512 × 3, float64 | 12,488.2 | 5,831.0 | 2.14× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,623.0 | 3,092.2 | 2.14× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 56,838.3 | 26,527.0 | 2.14× faster |
| where(condition): 1d | 8 elements | 300.0 | 140.0 | 2.14× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 552.3 | 257.5 | 2.14× faster |
| Output reuse: invert | 512 × 3, int64 | 425.3 | 198.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,030.5 | 944.5 | 2.15× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 308.5 | 143.2 | 2.15× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 366.8 | 170.3 | 2.15× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 840.0 | 390.0 | 2.15× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,694.5 | 3,106.3 | 2.16× faster |
| Arguments: astype dtype | 8 × 3, float64 | 235.0 | 109.0 | 2.16× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 368.2 | 170.7 | 2.16× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 387.2 | 179.5 | 2.16× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 102,934.8 | 47,694.2 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.1 | 4,399.9 | 2.16× faster |
| Output reuse: floor divide | 8 × 3, float64 | 582.8 | 269.5 | 2.16× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 359.5 | 166.3 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 701.2 | 324.2 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,850.0 | 4,550.0 | 2.16× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,038.0 | 7,405.2 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| Output reuse: sign | 512 × 3, float64 | 951.2 | 439.0 | 2.17× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 369.5 | 170.5 | 2.17× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 355.7 | 164.0 | 2.17× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 342.7 | 158.0 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 705.5 | 325.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,466.4 | 1,135.9 | 2.17× faster |
| Output reuse: degrees | 8 × 3, float64 | 226.5 | 104.3 | 2.17× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 395.0 | 181.8 | 2.17× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 581.3 | 267.2 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,935.9 | 889.8 | 2.18× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,761.8 | 3,107.2 | 2.18× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,085.3 | 1,416.7 | 2.18× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,932.3 | 887.2 | 2.18× faster |
| integer divmod | 3 elements, int64 | 582.6 | 267.5 | 2.18× faster |
| rint | 3 elements | 274.3 | 125.8 | 2.18× faster |
| left shift | 1,024 elements | 533.3 | 244.4 | 2.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 717.6 | 328.9 | 2.18× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 960.0 | 440.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 714.5 | 327.3 | 2.18× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 381.5 | 174.7 | 2.18× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 16,233.0 | 7,434.2 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 4,350.0 | 2.18× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 277.0 | 126.7 | 2.19× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 372.2 | 170.2 | 2.19× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 275.5 | 126.0 | 2.19× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 374.0 | 171.0 | 2.19× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,404.7 | 1,099.2 | 2.19× faster |
| Arguments: interp period | 512 elements | 11,075.0 | 5,060.0 | 2.19× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,270.0 | 580.0 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,300.0 | 1,049.9 | 2.19× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,280.0 | 1,040.0 | 2.19× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 357.5 | 163.0 | 2.19× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 883.0 | 402.5 | 2.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 750.8 | 342.2 | 2.19× faster |
| where(condition): 2d | 8 × 2 | 450.0 | 205.0 | 2.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 750.0 | 341.4 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 748.4 | 340.6 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,500.0 | 2.20× faster |
| fmin.different | 1,024 elements | 528.0 | 240.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 373.0 | 169.3 | 2.20× faster |
| operator.right shift | 1,024 elements | 559.9 | 253.9 | 2.21× faster |
| pow | 3 elements | 287.3 | 130.2 | 2.21× faster |
| operator.floordiv | 3 elements | 289.0 | 131.0 | 2.21× faster |
| Output reuse: fmax | 512 × 3, float64 | 787.3 | 356.5 | 2.21× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,953.3 | 883.7 | 2.21× faster |
| linspace: dtype=float64 | 512 samples | 3,470.0 | 1,570.0 | 2.21× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 270.2 | 122.3 | 2.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 720.7 | 325.8 | 2.21× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 5,495.6 | 2,484.1 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,099.9 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 399.3 | 180.3 | 2.21× faster |
| shape | 3 elements | 173.0 | 78.0 | 2.22× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 155,387.5 | 70,010.8 | 2.22× faster |
| shape | 1,024 elements | 174.5 | 78.5 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,182.0 | 981.2 | 2.22× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 102,463.0 | 46,068.0 | 2.22× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,921.3 | 863.7 | 2.22× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,371.0 | 6,908.0 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 776.6 | 348.8 | 2.23× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 345.7 | 155.3 | 2.23× faster |
| Output reuse: fmin | 512 × 3, float64 | 788.5 | 354.0 | 2.23× faster |
| Column-major output: less | 16 × 8, float64, transposed | 377.7 | 169.5 | 2.23× faster |
| Arguments: fromiter count | 8 Python integers | 491.5 | 220.5 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 705.5 | 316.4 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 716.4 | 321.1 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 760.2 | 340.6 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,548.0 | 1,141.4 | 2.23× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 670.0 | 300.0 | 2.23× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 5,555.8 | 2,486.4 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,551.2 | 1,141.4 | 2.24× faster |
| power | 3 elements | 291.7 | 130.3 | 2.24× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 732.8 | 327.3 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,558.2 | 1,141.4 | 2.24× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,552.7 | 1,138.7 | 2.24× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 559.0 | 249.2 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 709.8 | 316.4 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 538.0 | 239.5 | 2.25× faster |
| minimum | 3 elements | 271.0 | 120.5 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 726.2 | 323.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,568.8 | 1,141.4 | 2.25× faster |
| result type | 1,024 elements | 152.0 | 67.5 | 2.25× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,706.5 | 6,084.5 | 2.25× faster |
| isfinite | 1,024 elements | 436.5 | 193.7 | 2.25× faster |
| trunc | 3 elements | 280.5 | 124.5 | 2.25× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 554.7 | 246.1 | 2.25× faster |
| result type | 3 elements | 152.0 | 67.4 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,980.9 | 878.1 | 2.26× faster |
| copysign | 3 elements | 306.3 | 135.7 | 2.26× faster |
| rint | 1,024 elements | 472.8 | 209.5 | 2.26× faster |
| bitwise invert | 3 elements | 244.6 | 108.4 | 2.26× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.2 | 350.8 | 2.26× faster |
| integer negative | 3 elements, int64 | 243.3 | 107.6 | 2.26× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 120,917,316.7 | 53,494,700.0 | 2.26× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,966.8 | 869.7 | 2.26× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 560.2 | 247.7 | 2.26× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,544.4 | 3,774.8 | 2.26× faster |
| Array protocol: unpickle | 3 int64 elements | 1,987.7 | 877.3 | 2.27× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 751.6 | 331.6 | 2.27× faster |
| maximum | 3 elements | 271.7 | 119.8 | 2.27× faster |
| invert | 3 elements | 245.3 | 108.2 | 2.27× faster |
| ones like | 1,024 elements | 1,030.0 | 454.0 | 2.27× faster |
| Output reuse: radians | 8 × 3, float64 | 227.0 | 100.0 | 2.27× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,514.1 | 3,748.5 | 2.27× faster |
| trunc | 1,024 elements | 468.0 | 206.0 | 2.27× faster |
| bitwise not | 3 elements | 245.7 | 108.1 | 2.27× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 560.9 | 246.9 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,247.7 | 989.1 | 2.27× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,577.1 | 2,453.3 | 2.27× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,518.7 | 1,107.7 | 2.27× faster |
| integer negative | 1,024 elements, int64 | 438.4 | 192.6 | 2.28× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 713.7 | 313.3 | 2.28× faster |
| Arguments: transpose axes | 8 × 3, float64 | 352.0 | 154.5 | 2.28× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,954.9 | 2,612.3 | 2.28× faster |
| Output reuse: sqrt | 8 × 3, float64 | 207.5 | 91.0 | 2.28× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 798.4 | 350.0 | 2.28× faster |
| bitwise or | 1,024 elements | 491.8 | 215.5 | 2.28× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 800.8 | 350.8 | 2.28× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 10,598.8 | 4,641.9 | 2.28× faster |
| integer subtract | 1,024 elements, int64 | 503.4 | 220.4 | 2.28× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,952.8 | 854.8 | 2.28× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 13,833.0 | 6,052.5 | 2.29× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,821.0 | 2,541.5 | 2.29× faster |
| Array method: min | 1,024 elements | 522.9 | 228.1 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 703.5 | 306.6 | 2.29× faster |
| operator.left shift | 1,024 elements | 540.9 | 235.7 | 2.29× faster |
| integer operator.remainder | 3 elements, int64 | 287.0 | 125.0 | 2.30× faster |
| bitwise and | 1,024 elements | 495.2 | 215.7 | 2.30× faster |
| bitwise xor | 1,024 elements | 493.6 | 215.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 514.5 | 224.0 | 2.30× faster |
| signbit | 1,024 elements | 422.3 | 183.8 | 2.30× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 569.1 | 247.7 | 2.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 840.6 | 365.6 | 2.30× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,593.8 | 3,737.8 | 2.30× faster |
| integer absolute | 1,024 elements, int64 | 441.3 | 191.9 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| argsort | 16 × 64, bool, strided axis 0 | 16,136.0 | 7,014.0 | 2.30× faster |
| integer positive | 1,024 elements, int64 | 432.9 | 188.1 | 2.30× faster |
| concatenate | 3 elements | 467.2 | 203.0 | 2.30× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,015.8 | 441.0 | 2.30× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 599.2 | 260.2 | 2.30× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,060.0 | 460.0 | 2.30× faster |
| Array method: max | 1,024 elements | 531.4 | 230.4 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 722.7 | 313.3 | 2.31× faster |
| integer minimum | 3 elements, int64 | 265.4 | 115.1 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,158.6 | 1,368.8 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,595.0 | 44,879.7 | 2.31× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 298.5 | 129.3 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 550.7 | 238.3 | 2.31× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,036.3 | 1,312.5 | 2.31× faster |
| floor | 1,024 elements | 433.5 | 187.4 | 2.31× faster |
| round.decimals | 3 elements | 1,585.5 | 684.7 | 2.32× faster |
| reshape | 1,024 elements | 465.5 | 201.0 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 845.3 | 364.8 | 2.32× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 813.2 | 350.7 | 2.32× faster |
| Arguments: bincount weights | 512 elements | 1,090.0 | 470.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,178.5 | 1,370.3 | 2.32× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.1 | 238.3 | 2.32× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,010.0 | 435.0 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,728.5 | 1,175.0 | 2.32× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 841.8 | 362.5 | 2.32× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.0 | 239.8 | 2.32× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 725.8 | 312.5 | 2.32× faster |
| empty like | 1,024 elements | 252.0 | 108.5 | 2.32× faster |
| around.decimals | 3 elements | 1,575.0 | 677.8 | 2.32× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 563.3 | 242.2 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 606.3 | 260.2 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 557.3 | 239.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 850.8 | 364.8 | 2.33× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 415.2 | 178.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 336.2 | 144.0 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 842.2 | 360.5 | 2.34× faster |
| integer abs | 1,024 elements, int64 | 447.6 | 191.6 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 852.3 | 364.8 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.2 | 339.1 | 2.34× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 218,311.7 | 93,400.0 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,737.5 | 1,171.1 | 2.34× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 559.0 | 239.1 | 2.34× faster |
| transpose | 1 × 3 | 291.2 | 124.5 | 2.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,673.4 | 715.2 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,729.3 | 1,166.0 | 2.34× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 534.2 | 228.0 | 2.34× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 113,409.2 | 48,369.5 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,744.9 | 1,170.3 | 2.35× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 559.4 | 238.3 | 2.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 722.7 | 307.8 | 2.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,739.1 | 1,166.4 | 2.35× faster |
| bitwise not | 1,024 elements | 441.1 | 187.8 | 2.35× faster |
| transpose | 16 × 64 | 293.2 | 124.8 | 2.35× faster |
| integer maximum | 3 elements, int64 | 266.5 | 113.3 | 2.35× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.5 | 238.3 | 2.35× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 557.8 | 237.1 | 2.35× faster |
| ceil | 1,024 elements | 432.3 | 183.7 | 2.35× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 800.0 | 339.8 | 2.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 732.0 | 310.9 | 2.35× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 584.5 | 248.2 | 2.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 217.2 | 92.3 | 2.36× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 370,934.7 | 157,493.7 | 2.36× faster |
| logical xor | 3 elements | 270.5 | 114.8 | 2.36× faster |
| integer abs | 3 elements, int64 | 244.9 | 103.9 | 2.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,985.9 | 841.4 | 2.36× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 552.3 | 234.0 | 2.36× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 618.0 | 261.7 | 2.36× faster |
| invert | 1,024 elements | 443.9 | 187.9 | 2.36× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,399.0 | 43,764.8 | 2.36× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,734.6 | 1,580.5 | 2.36× faster |
| integer absolute | 3 elements, int64 | 245.3 | 103.8 | 2.36× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,488.5 | 6,127.5 | 2.36× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,331.3 | 1,406.7 | 2.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 551.6 | 232.8 | 2.37× faster |
| bitwise invert | 1,024 elements | 444.8 | 187.7 | 2.37× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,472.7 | 1,464.0 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 503.5 | 212.2 | 2.37× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 412,459.5 | 173,824.3 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 807.4 | 340.2 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 518.0 | 218.0 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,417.6 | 1,437.9 | 2.38× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,587.7 | 6,978.5 | 2.38× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 14,409.0 | 6,060.5 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,378.1 | 1,000.0 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 547.0 | 229.5 | 2.38× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 112,803.5 | 47,307.7 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,099.9 | 1,300.0 | 2.38× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,223.2 | 1,351.2 | 2.39× faster |
| integer multiply | 1,024 elements, int64 | 796.0 | 333.5 | 2.39× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 557.8 | 233.6 | 2.39× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,814.5 | 759.7 | 2.39× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 545.3 | 228.1 | 2.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,468.3 | 5,214.7 | 2.39× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,573.5 | 1,494.5 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,700.1 | 2,800.0 | 2.39× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,882.3 | 2,457.7 | 2.39× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,890.3 | 2,460.8 | 2.39× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 557.4 | 232.8 | 2.39× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 549.2 | 229.3 | 2.40× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.3 | 288.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 523.7 | 218.5 | 2.40× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,474.0 | 1,865.2 | 2.40× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 545.7 | 227.3 | 2.40× faster |
| arange: float stop | 576 elements | 519.8 | 216.5 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 559.0 | 232.8 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 560.9 | 233.6 | 2.40× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 585.5 | 243.7 | 2.40× faster |
| integer operator.negative | 1,024 elements, int64 | 440.4 | 183.2 | 2.40× faster |
| sqrt | 3 elements | 240.0 | 99.8 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,390.6 | 993.7 | 2.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,634.4 | 678.9 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 551.5 | 229.0 | 2.41× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,557.1 | 3,551.2 | 2.41× faster |
| fmax | 3 elements | 320.7 | 133.0 | 2.41× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 749.2 | 310.5 | 2.41× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,948.2 | 807.0 | 2.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,700.0 | 6,490.0 | 2.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,735.0 | 6,490.0 | 2.42× faster |
| Output reuse: sign | 8 × 3, float64 | 223.7 | 92.2 | 2.43× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 906,251.3 | 373,547.8 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 622.7 | 256.3 | 2.43× faster |
| Output reuse: vecdot | 8 × 3, float64 | 551.3 | 226.7 | 2.43× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 338.7 | 139.2 | 2.43× faster |
| logical or | 3 elements | 270.0 | 111.0 | 2.43× faster |
| integer positive | 3 elements, int64 | 243.1 | 99.9 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 616.4 | 253.1 | 2.44× faster |
| frombuffer.offset | 3 elements | 343.0 | 140.8 | 2.44× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,965.0 | 6,550.0 | 2.44× faster |
| prod | 1,024 elements | 2,181.2 | 894.3 | 2.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 568.0 | 232.8 | 2.44× faster |
| arange | 1,024 elements | 491.4 | 201.2 | 2.44× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 502.0 | 205.5 | 2.44× faster |
| Output reuse: floor | 8 × 3, float64 | 213.7 | 87.5 | 2.44× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,281.5 | 42,273.5 | 2.44× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,100.0 | 450.0 | 2.44× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 565.6 | 231.2 | 2.45× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 548.4 | 224.2 | 2.45× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 382.3 | 156.0 | 2.45× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,367.8 | 1,374.2 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 924.2 | 377.0 | 2.45× faster |
| unravel index | 3 elements | 536.5 | 218.7 | 2.45× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 260,271.7 | 106,064.2 | 2.45× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 708.6 | 288.7 | 2.45× faster |
| sign | 3 elements | 250.1 | 101.9 | 2.46× faster |
| frombuffer.offset | 1,024 elements | 346.3 | 141.0 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 746.5 | 303.9 | 2.46× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.2 | 228.0 | 2.46× faster |
| Output reuse: rint | 8 × 3, float64 | 209.0 | 85.0 | 2.46× faster |
| positive | 3 elements | 247.3 | 100.5 | 2.46× faster |
| Output reuse: ceil | 8 × 3, float64 | 214.0 | 87.0 | 2.46× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 657.4 | 267.2 | 2.46× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 506.3 | 205.7 | 2.46× faster |
| round.decimals | 1,024 elements | 2,228.5 | 905.0 | 2.46× faster |
| fmin | 3 elements | 320.8 | 130.2 | 2.46× faster |
| negative | 3 elements | 248.1 | 100.7 | 2.46× faster |
| Array protocol: pickle | 3 int64 elements | 3,184.0 | 1,291.8 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 720.3 | 292.2 | 2.47× faster |
| linspace: retstep=True | 512 samples | 3,230.0 | 1,310.0 | 2.47× faster |
| operator.xor | 1,024 elements | 503.5 | 204.0 | 2.47× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,507.0 | 1,420.7 | 2.47× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 660.2 | 267.2 | 2.47× faster |
| around.decimals | 1,024 elements | 2,188.0 | 885.3 | 2.47× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 25,956.3 | 10,495.0 | 2.47× faster |
| bincount | 3 elements | 290.7 | 117.5 | 2.47× faster |
| integer greater | 1,024 elements, int64 | 464.0 | 187.3 | 2.48× faster |
| operator.divmod | 1,024 elements | 1,954.2 | 788.2 | 2.48× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 334.7 | 135.0 | 2.48× faster |
| Output reuse: sum | 512 × 3, float64 | 4,079.0 | 1,644.8 | 2.48× faster |
| fabs | 3 elements | 281.0 | 113.2 | 2.48× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,310.0 | 930.0 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 545.5 | 219.5 | 2.49× faster |
| Output reuse: add | 512 × 3, float64 | 614.3 | 247.0 | 2.49× faster |
| integer operator.absolute | 1,024 elements, int64 | 456.8 | 183.7 | 2.49× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,139.8 | 2,466.5 | 2.49× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 566.0 | 227.3 | 2.49× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 221,727.0 | 89,040.5 | 2.49× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,551.3 | 1,424.7 | 2.49× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.1 | 266.4 | 2.49× faster |
| integer operator.subtract | 1,024 elements, int64 | 507.8 | 203.5 | 2.50× faster |
| integer less equal | 1,024 elements, int64 | 461.5 | 184.9 | 2.50× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,210.0 | 3,289.8 | 2.50× faster |
| count nonzero | 3 elements | 229.8 | 92.0 | 2.50× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 264,968.5 | 105,999.0 | 2.50× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 799.9 | 2.50× faster |
| integer operator.positive | 1,024 elements, int64 | 448.4 | 179.3 | 2.50× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,234.9 | 3,292.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.8 | 265.6 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,860.9 | 1,141.8 | 2.51× faster |
| integer equal | 1,024 elements, int64 | 464.5 | 185.3 | 2.51× faster |
| integer operator.multiply | 1,024 elements, int64 | 801.0 | 319.6 | 2.51× faster |
| logical not | 3 elements | 244.0 | 97.3 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 724.2 | 288.7 | 2.51× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 724.5 | 288.5 | 2.51× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,868.0 | 1,141.8 | 2.51× faster |
| integer less | 1,024 elements, int64 | 464.6 | 184.9 | 2.51× faster |
| true divide | 3 elements | 265.2 | 105.5 | 2.51× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,869.9 | 1,140.6 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,869.5 | 1,139.1 | 2.52× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 551.2 | 218.7 | 2.52× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 228,877.5 | 90,753.7 | 2.52× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,662.0 | 1,451.2 | 2.52× faster |
| Output reuse: signbit | 8 × 3, float64 | 212.0 | 84.0 | 2.52× faster |
| integer greater equal | 1,024 elements, int64 | 466.7 | 184.9 | 2.52× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 657.8 | 260.5 | 2.52× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 548.4 | 217.2 | 2.53× faster |
| 3D vector absolute value | pre-existing rows | 252.3 | 99.9 | 2.53× faster |
| Output reuse: negative | 8 × 3, float64 | 218.5 | 86.5 | 2.53× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,740.9 | 1,478.9 | 2.53× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,711.3 | 1,862.5 | 2.53× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,050.0 | 415.0 | 2.53× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 549.6 | 217.2 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,891.0 | 1,141.4 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 4,500.0 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,031.7 | 407.2 | 2.53× faster |
| abs | 3 elements | 251.3 | 99.0 | 2.54× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,926.7 | 759.0 | 2.54× faster |
| mod | 1,024 elements | 7,522.8 | 2,962.6 | 2.54× faster |
| absolute | 3 elements | 251.6 | 99.0 | 2.54× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,240.0 | 1,668.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 662.5 | 260.2 | 2.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 662.5 | 260.2 | 2.55× faster |
| floor divide | 3 elements | 296.0 | 116.1 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,986.3 | 1,171.1 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,050.0 | 5,900.0 | 2.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 755.5 | 296.1 | 2.55× faster |
| Output reuse: concatenate | 8 × 3, float64 | 543.5 | 213.0 | 2.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 554.3 | 217.2 | 2.55× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 17,056.9 | 6,677.4 | 2.55× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 656.6 | 257.0 | 2.55× faster |
| isclose | 1,024 elements | 10,973.3 | 4,294.8 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,500.0 | 2.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 659.0 | 257.8 | 2.56× faster |
| 2D vector absolute value | pre-existing rows | 253.2 | 99.0 | 2.56× faster |
| divide | 3 elements | 270.0 | 105.6 | 2.56× faster |
| integer operator.invert | 1,024 elements, int64 | 453.5 | 177.3 | 2.56× faster |
| Output reuse: abs | 8 × 3, float64 | 217.5 | 85.0 | 2.56× faster |
| remainder | 1,024 elements | 7,508.6 | 2,933.6 | 2.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,990.6 | 1,168.0 | 2.56× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 622.7 | 243.0 | 2.56× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,121.0 | 826.7 | 2.57× faster |
| bool | scalar 1,024 | 199.0 | 77.5 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,544.5 | 990.6 | 2.57× faster |
| integer divmod | 1,024 elements, int64 | 1,936.2 | 753.4 | 2.57× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,538.6 | 3,321.4 | 2.57× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 623.4 | 242.2 | 2.57× faster |
| linspace: dtype=bool | 512 samples | 3,940.0 | 1,530.0 | 2.58× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,964.5 | 762.7 | 2.58× faster |
| Output reuse: isnan | 8 × 3, float64 | 219.0 | 85.0 | 2.58× faster |
| Output reuse: positive | 8 × 3, float64 | 217.7 | 84.5 | 2.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,700.1 | 2,600.0 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,025.0 | 1,173.4 | 2.58× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,895.0 | 735.0 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 536.5 | 208.0 | 2.58× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 250.3 | 97.0 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,014.8 | 1,168.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.1 | 4,300.0 | 2.58× faster |
| Output reuse: isfinite | 8 × 3, float64 | 217.5 | 84.3 | 2.58× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 619.5 | 239.8 | 2.58× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,317.7 | 1,671.5 | 2.58× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 623.8 | 241.4 | 2.58× faster |
| Output reuse: subtract | 512 × 3, float64 | 606.7 | 234.8 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 539.0 | 208.5 | 2.59× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,380.1 | 3,624.8 | 2.59× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,329.0 | 1,672.5 | 2.59× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,128.5 | 39,837.5 | 2.59× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 129,392.5 | 49,955.2 | 2.59× faster |
| bool | scalar 3 | 199.5 | 77.0 | 2.59× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,763.5 | 1,452.2 | 2.59× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,064.8 | 1,953.3 | 2.59× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 549.2 | 211.7 | 2.59× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 622.3 | 239.8 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 15,050.0 | 5,800.0 | 2.59× faster |
| floor | 3 elements | 247.6 | 95.4 | 2.60× faster |
| subtract | 3 elements | 265.3 | 102.1 | 2.60× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,600.0 | 5,230.9 | 2.60× faster |
| Output reuse: isinf | 8 × 3, float64 | 217.7 | 83.8 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 626.2 | 240.6 | 2.60× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 870.7 | 334.5 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 5,800.0 | 2.60× faster |
| Arguments: tobytes order | 8 × 3, float64 | 255.2 | 98.0 | 2.60× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,783.5 | 1,068.2 | 2.61× faster |
| where | 1,024 elements | 1,146.5 | 439.8 | 2.61× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,330.5 | 893.7 | 2.61× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 628.5 | 241.0 | 2.61× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 120,173.0 | 46,058.7 | 2.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 728.9 | 279.3 | 2.61× faster |
| concatenate | 1,024 elements | 990.0 | 379.2 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,049.5 | 402.0 | 2.61× faster |
| integer operator.negative | 3 elements, int64 | 259.4 | 99.3 | 2.61× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,282.3 | 874.0 | 2.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,672.7 | 5,230.1 | 2.61× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,936.5 | 740.8 | 2.61× faster |
| normalize | 1,024 elements | 1,979.1 | 756.9 | 2.61× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.3 | 239.8 | 2.62× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 121,360.2 | 46,391.8 | 2.62× faster |
| arange | 3 elements | 298.4 | 114.1 | 2.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 13,665.6 | 5,223.0 | 2.62× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,493.4 | 3,244.9 | 2.62× faster |
| Output reuse: multiply | 512 × 3, float64 | 616.0 | 235.3 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 626.2 | 239.1 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,758.6 | 671.1 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,073.0 | 1,172.7 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 15,200.0 | 5,800.0 | 2.62× faster |
| integer operator.invert | 3 elements, int64 | 259.4 | 98.9 | 2.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 555.1 | 211.7 | 2.62× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 120,478.3 | 45,951.5 | 2.62× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,086.5 | 11,469.5 | 2.62× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 659.0 | 251.2 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 14,700.0 | 5,600.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,700.0 | 5,600.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,700.0 | 5,600.0 | 2.62× faster |
| fliplr | 3 elements | 283.5 | 108.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 14,700.0 | 5,600.0 | 2.63× faster |
| integer not equal | 1,024 elements, int64 | 486.5 | 185.3 | 2.63× faster |
| integer operator.power | 1,024 elements, int64 | 1,335.0 | 508.4 | 2.63× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,256.9 | 3,141.8 | 2.63× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 445.0 | 2.63× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 626.6 | 238.3 | 2.63× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 120,649.0 | 45,872.8 | 2.63× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,389.7 | 1,668.0 | 2.63× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,610.0 | 990.0 | 2.64× faster |
| add | 3 elements | 267.7 | 101.4 | 2.64× faster |
| Arguments: bincount weights | 8 elements | 366.0 | 138.5 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,550.0 | 2,100.0 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,944.7 | 735.8 | 2.64× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 399.5 | 151.0 | 2.65× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,424.0 | 1,672.0 | 2.65× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,460.5 | 1,685.8 | 2.65× faster |
| reshape | 3 elements | 491.0 | 185.5 | 2.65× faster |
| fliplr | 1,024 elements | 284.0 | 107.3 | 2.65× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 401.5 | 151.5 | 2.65× faster |
| atleast 1d | 1,024 elements | 233.0 | 87.8 | 2.66× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,030.9 | 1,140.6 | 2.66× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 120,418.3 | 45,316.0 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,036.3 | 1,142.6 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 562.9 | 211.7 | 2.66× faster |
| atleast 1d | 3 elements | 234.0 | 88.0 | 2.66× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 734.0 | 275.8 | 2.66× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,031.6 | 1,139.1 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 559.4 | 210.2 | 2.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,039.1 | 1,141.0 | 2.66× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,389.7 | 10,272.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| in-place power | 1,024 elements | 800.0 | 300.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 562.5 | 210.9 | 2.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 749.9 | 2.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,400.0 | 899.9 | 2.67× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,595.0 | 1,721.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 636.3 | 238.3 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,052.3 | 1,143.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 564.1 | 210.9 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 628.9 | 235.2 | 2.67× faster |
| integer floor divide | 1,024 elements, int64 | 1,431.0 | 535.0 | 2.67× faster |
| sign | 1,024 elements | 966.3 | 361.0 | 2.68× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 642.2 | 239.8 | 2.68× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 475.0 | 177.3 | 2.68× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,323.0 | 1,613.7 | 2.68× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 570.3 | 212.9 | 2.68× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 588.5 | 219.5 | 2.68× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,204.7 | 1,195.3 | 2.68× faster |
| integer operator.absolute | 3 elements, int64 | 258.4 | 96.2 | 2.69× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,736.5 | 646.0 | 2.69× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,513.5 | 934.7 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 914.1 | 339.8 | 2.69× faster |
| ceil | 3 elements | 246.1 | 91.5 | 2.69× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,680.5 | 1,739.5 | 2.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 570.3 | 211.7 | 2.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 662.8 | 246.0 | 2.69× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,215.3 | 1,192.5 | 2.70× faster |
| Output reuse: invert | 8 × 3, int64 | 213.7 | 79.3 | 2.70× faster |
| multiply | 3 elements | 271.3 | 100.5 | 2.70× faster |
| linspace: dtype=int64 | 512 samples | 4,265.0 | 1,580.0 | 2.70× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.2 | 212.5 | 2.70× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,447.0 | 1,645.0 | 2.70× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,299.5 | 850.5 | 2.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 604.7 | 223.4 | 2.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 562.5 | 207.8 | 2.71× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 491.0 | 181.2 | 2.71× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 481.3 | 177.3 | 2.71× faster |
| copy | 1,024 elements | 532.0 | 196.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 570.7 | 210.2 | 2.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,976.2 | 726.6 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,024.2 | 743.7 | 2.72× faster |
| Output reuse: trunc | 8 × 3, float64 | 213.0 | 78.3 | 2.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 574.2 | 210.9 | 2.72× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,996.5 | 1,835.3 | 2.72× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 233,757.5 | 85,842.5 | 2.72× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,331.8 | 1,956.0 | 2.73× faster |
| unravel index | 1,024 elements | 1,932.5 | 708.7 | 2.73× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,267.5 | 1,930.2 | 2.73× faster |
| Array method: all | 1,024 elements | 1,183.4 | 433.6 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.1 | 3,700.0 | 2.73× faster |
| Arguments: tobytes order | 512 × 3, float64 | 970.0 | 355.0 | 2.73× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 610.2 | 223.0 | 2.74× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,519.9 | 921.1 | 2.74× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 120,570.5 | 44,052.0 | 2.74× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,495.0 | 2,006.5 | 2.74× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,000.0 | 1,095.0 | 2.74× faster |
| fmin.different | 3 elements | 292.7 | 106.8 | 2.74× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,145.8 | 1,875.5 | 2.74× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,548.5 | 928.8 | 2.74× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| operator.floordiv | 1,024 elements | 1,448.6 | 526.7 | 2.75× faster |
| diagonal | 1 × 3 | 488.2 | 177.5 | 2.75× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 119,302.5 | 43,367.2 | 2.75× faster |
| integer remainder | 1,024 elements, int64 | 1,433.1 | 520.5 | 2.75× faster |
| integer operator.less | 1,024 elements, int64 | 475.6 | 172.7 | 2.75× faster |
| bitwise or | 3 elements | 267.2 | 97.1 | 2.75× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 572.7 | 207.8 | 2.76× faster |
| integer not equal | 3 elements, int64 | 267.8 | 97.1 | 2.76× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 570.7 | 207.0 | 2.76× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 370.0 | 2.76× faster |
| integer operator.equal | 1,024 elements, int64 | 475.2 | 172.3 | 2.76× faster |
| bitwise and | 3 elements | 266.9 | 96.7 | 2.76× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,649.0 | 1,321.8 | 2.76× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,138.5 | 1,859.2 | 2.76× faster |
| integer mod | 1,024 elements, int64 | 1,428.8 | 516.3 | 2.77× faster |
| not equal | 3 elements | 273.4 | 98.8 | 2.77× faster |
| integer equal | 3 elements, int64 | 269.1 | 97.2 | 2.77× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,850.0 | 1,751.0 | 2.77× faster |
| atleast 2d | 1,024 elements | 412.7 | 149.0 | 2.77× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,456.5 | 1,608.0 | 2.77× faster |
| atleast 2d | 3 elements | 414.0 | 149.2 | 2.77× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 240,924.0 | 86,833.7 | 2.77× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,188.5 | 1,869.7 | 2.77× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,149.5 | 1,495.3 | 2.78× faster |
| integer operator.greater | 1,024 elements, int64 | 479.9 | 172.9 | 2.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,202.3 | 793.0 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| integer less | 3 elements, int64 | 270.0 | 97.1 | 2.78× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 240,900.8 | 86,590.0 | 2.78× faster |
| integer add | 3 elements, int64 | 268.4 | 96.5 | 2.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,925.4 | 690.6 | 2.79× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 601.5 | 215.8 | 2.79× faster |
| integer operator.less equal | 1,024 elements, int64 | 484.4 | 173.3 | 2.79× faster |
| integer greater equal | 3 elements, int64 | 271.4 | 97.1 | 2.79× faster |
| integer greater | 3 elements, int64 | 272.9 | 97.6 | 2.79× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 664.1 | 237.5 | 2.80× faster |
| integer less equal | 3 elements, int64 | 269.6 | 96.4 | 2.80× faster |
| left shift | 3 elements | 266.3 | 95.0 | 2.80× faster |
| bitwise xor | 3 elements | 267.6 | 95.4 | 2.81× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,548.7 | 1,620.8 | 2.81× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 664.5 | 236.7 | 2.81× faster |
| integer operator.greater equal | 1,024 elements, int64 | 484.0 | 172.3 | 2.81× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 262,710.7 | 93,540.3 | 2.81× faster |
| integer operator.positive | 3 elements, int64 | 258.3 | 92.0 | 2.81× faster |
| right shift | 3 elements | 265.2 | 94.4 | 2.81× faster |
| less equal | 3 elements | 277.5 | 98.7 | 2.81× faster |
| integer pow | 3 elements, int64 | 270.6 | 96.1 | 2.81× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 666.4 | 236.7 | 2.82× faster |
| 3D vector unary plus | pre-existing rows | 258.3 | 91.7 | 2.82× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,005.0 | 1,065.2 | 2.82× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 625.4 | 221.5 | 2.82× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,526.2 | 894.5 | 2.82× faster |
| greater | 3 elements | 279.0 | 98.8 | 2.82× faster |
| 2D vector unary plus | pre-existing rows | 259.7 | 91.9 | 2.83× faster |
| matmul | 1,024 elements | 922.8 | 326.5 | 2.83× faster |
| equal | 3 elements | 281.3 | 99.5 | 2.83× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,435.7 | 507.8 | 2.83× faster |
| sum method: out | 8 × 4 × 3, float64 | 990.0 | 350.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 669.9 | 236.7 | 2.83× faster |
| diagonal | 32 × 32 | 502.8 | 177.5 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,102.7 | 742.2 | 2.83× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.1 | 3,600.0 | 2.83× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 637.5 | 225.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 675.4 | 238.3 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 671.1 | 236.7 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 678.1 | 239.1 | 2.84× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,235.0 | 1,140.0 | 2.84× faster |
| greater equal | 3 elements | 280.6 | 98.8 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.3 | 236.7 | 2.84× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,988.2 | 1,754.8 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.1 | 238.3 | 2.85× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,810.2 | 45,948.8 | 2.85× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,500.0 | 1,580.2 | 2.85× faster |
| less | 3 elements | 276.6 | 97.0 | 2.85× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 670.3 | 235.2 | 2.85× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,230.7 | 782.5 | 2.85× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,598.3 | 1,612.0 | 2.85× faster |
| nonzero | 3 elements | 409.5 | 143.5 | 2.85× faster |
| 2D vector addition | indexed row, tuple as right operand | 554.5 | 194.3 | 2.85× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.1 | 237.5 | 2.86× faster |
| diag | 32 elements | 1,011.8 | 354.3 | 2.86× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,961.5 | 1,736.7 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,049.9 | 2.86× faster |
| integer subtract | 3 elements, int64 | 273.6 | 95.6 | 2.86× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 250,255.0 | 87,452.3 | 2.86× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,316.5 | 45,885.2 | 2.86× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,098.5 | 1,781.0 | 2.86× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 560.9 | 195.7 | 2.87× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 618.0 | 215.6 | 2.87× faster |
| Output reuse: fabs | 8 × 3, float64 | 240.3 | 83.8 | 2.87× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 132,402.5 | 46,143.2 | 2.87× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,112.3 | 1,082.8 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,542.8 | 36,001.7 | 2.88× faster |
| integer power | 3 elements, int64 | 274.0 | 95.2 | 2.88× faster |
| integer pow | 1,024 elements, int64 | 1,320.3 | 458.6 | 2.88× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 259,716.5 | 90,175.5 | 2.88× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 259.3 | 90.0 | 2.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,400.0 | 2.88× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 622.7 | 216.0 | 2.88× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 266,101.3 | 92,300.5 | 2.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 4,300.0 | 2.88× faster |
| Array method: max | 3 elements | 414.7 | 143.8 | 2.88× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 271,484.7 | 94,090.5 | 2.89× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,486.3 | 861.2 | 2.89× faster |
| Array method: min | 3 elements | 414.9 | 143.7 | 2.89× faster |
| sort | 1,024 elements, non-monotonic, repeated | 11,378.5 | 3,939.5 | 2.89× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,646.5 | 5,415.5 | 2.89× faster |
| integer operator.not equal | 1,024 elements, int64 | 500.7 | 173.3 | 2.89× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,027.3 | 1,393.4 | 2.89× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.2 | 224.7 | 2.89× faster |
| 2D vector negation | pre-existing rows | 262.4 | 90.7 | 2.89× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,125.5 | 1,770.5 | 2.89× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,553.5 | 35,749.5 | 2.90× faster |
| allclose | 1,024 elements | 12,227.2 | 4,216.5 | 2.90× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.0 | 235.2 | 2.90× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,491.2 | 858.3 | 2.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 566.4 | 195.1 | 2.90× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,049.2 | 705.5 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 4,300.0 | 2.91× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,874.8 | 1,675.5 | 2.91× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 402.3 | 138.3 | 2.91× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 268,872.7 | 92,390.5 | 2.91× faster |
| Output reuse: fmax | 8 × 3, float64 | 379.2 | 130.3 | 2.91× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 3,400.0 | 2.91× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 236,973.5 | 81,280.5 | 2.92× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,612.5 | 1,582.0 | 2.92× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,700.0 | 59,894.7 | 2.92× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,423.2 | 35,451.5 | 2.92× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,127.8 | 1,757.5 | 2.92× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 575.8 | 197.3 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,311.7 | 1,134.3 | 2.92× faster |
| integer power | 1,024 elements, int64 | 1,332.8 | 456.1 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 174,896.2 | 59,830.0 | 2.92× faster |
| squeeze | 1 × 3 | 285.7 | 97.8 | 2.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,900.0 | 649.9 | 2.92× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,169.3 | 1,424.8 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 657.5 | 224.5 | 2.93× faster |
| flip | 1,024 elements | 374.2 | 127.8 | 2.93× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,294.0 | 1,465.5 | 2.93× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,279.2 | 1,460.3 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 4,400.0 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 4,399.9 | 2.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,966.8 | 670.3 | 2.93× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,350.0 | 800.0 | 2.94× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,325.0 | 1,472.0 | 2.94× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,426.7 | 92,356.8 | 2.94× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 658.5 | 224.0 | 2.94× faster |
| Output reuse: right shift | 512 × 3, int64 | 653.3 | 222.0 | 2.94× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,227.6 | 3,473.8 | 2.94× faster |
| Output reuse: left shift | 512 × 3, int64 | 657.0 | 223.0 | 2.95× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,059.4 | 698.8 | 2.95× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 272,798.8 | 92,457.2 | 2.95× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,800.8 | 3,656.2 | 2.95× faster |
| integer multiply | 3 elements, int64 | 280.6 | 95.0 | 2.95× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,257.5 | 7,526.5 | 2.96× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 563.8 | 190.4 | 2.96× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 706.6 | 238.3 | 2.97× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 565.0 | 190.5 | 2.97× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 697.0 | 235.0 | 2.97× faster |
| isclose | 128 × 128, strided int64, broadcast column | 50,497.0 | 17,024.3 | 2.97× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 403.5 | 135.9 | 2.97× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 554.3 | 186.7 | 2.97× faster |
| 3D vector addition | indexed row, tuple as right operand | 581.2 | 195.8 | 2.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,093.4 | 705.1 | 2.97× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,244.1 | 1,092.2 | 2.97× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 403.9 | 135.9 | 2.97× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 240,114.0 | 80,777.2 | 2.97× faster |
| flip | 3 elements | 379.5 | 127.5 | 2.98× faster |
| intp | scalar 3 | 223.2 | 75.0 | 2.98× faster |
| Arguments: reshape copy | 8 × 3, float64 | 698.3 | 234.5 | 2.98× faster |
| 3D vector negation | pre-existing rows | 269.2 | 90.4 | 2.98× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 318,787.3 | 106,983.5 | 2.98× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 710.5 | 238.3 | 2.98× faster |
| 2D vector addition | indexed row, tuple as left operand | 563.5 | 188.7 | 2.99× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 585.8 | 196.0 | 2.99× faster |
| intp | scalar 1,024 | 224.2 | 75.0 | 2.99× faster |
| Array method: any | 3 elements | 779.7 | 260.3 | 3.00× faster |
| remainder | 3 elements | 291.2 | 97.1 | 3.00× faster |
| mod | 3 elements | 291.9 | 97.3 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,699.9 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| linspace: endpoint=False | 512 samples | 3,030.0 | 1,010.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 900.0 | 300.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 900.0 | 300.0 | 3.00× faster |
| in-place floor divide | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place mod | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 999.9 | 3.00× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,488.5 | 1,827.2 | 3.00× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 583.2 | 193.9 | 3.01× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,315.2 | 7,419.5 | 3.01× faster |
| int64 | scalar 1,024 | 225.7 | 75.0 | 3.01× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,980.0 | 989.0 | 3.01× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,468.0 | 3,470.5 | 3.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,442.5 | 478.0 | 3.02× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,285.7 | 4,402.3 | 3.02× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 13,287.0 | 4,400.5 | 3.02× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 554.4 | 183.5 | 3.02× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 321,331.0 | 106,265.8 | 3.02× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 279,284.2 | 92,310.8 | 3.03× faster |
| linalg.norm | 1,024 elements | 1,244.3 | 410.6 | 3.03× faster |
| Array method: astype | 1,024 elements | 650.7 | 214.6 | 3.03× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 561.1 | 184.9 | 3.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,461.3 | 481.5 | 3.03× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,087.8 | 1,676.0 | 3.04× faster |
| column stack | 3 elements | 1,326.2 | 436.8 | 3.04× faster |
| where(condition): 2d | 512 × 2 | 4,555.0 | 1,500.0 | 3.04× faster |
| clip | 1,024 elements | 1,967.7 | 647.9 | 3.04× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 280,660.0 | 92,288.7 | 3.04× faster |
| eye | 32 × 32 | 1,059.5 | 348.2 | 3.04× faster |
| Output reuse: fmin | 8 × 3, float64 | 375.2 | 123.3 | 3.04× faster |
| Output reuse: remainder | 8 × 3, float64 | 585.5 | 192.3 | 3.05× faster |
| int64 | scalar 3 | 227.0 | 74.5 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 279,733.5 | 91,766.3 | 3.05× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 1,000.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,499.9 | 1,800.0 | 3.06× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 319,805.5 | 104,618.8 | 3.06× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 25,994.5 | 8,503.0 | 3.06× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 695.3 | 227.3 | 3.06× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 570.9 | 186.5 | 3.06× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,502.8 | 817.0 | 3.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,961.7 | 639.8 | 3.07× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,337.4 | 2,719.1 | 3.07× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,750.0 | 2,200.0 | 3.07× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 695.7 | 226.6 | 3.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,450.0 | 2,099.9 | 3.07× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 715.2 | 232.8 | 3.07× faster |
| 3D vector addition | indexed row, tuple as left operand | 585.4 | 190.5 | 3.07× faster |
| Array method: sum | 1,024 elements | 616.0 | 200.4 | 3.07× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,098.7 | 682.5 | 3.08× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,533.2 | 2,774.1 | 3.08× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 4,037.5 | 1,312.5 | 3.08× faster |
| Array method: prod | 3 elements | 482.3 | 156.8 | 3.08× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 813.3 | 264.2 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 4,999.9 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,400.0 | 4,999.9 | 3.08× faster |
| sort | 3 elements, non-monotonic | 624.0 | 202.5 | 3.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 13,670.3 | 4,435.2 | 3.08× faster |
| Output reuse: divide | 8 × 3, float64 | 363.7 | 118.0 | 3.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 13,671.5 | 4,434.0 | 3.08× faster |
| outer | 1,024 elements | 7,014.0 | 2,273.7 | 3.08× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,183.8 | 707.2 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.1 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.1 | 2,200.0 | 3.09× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 565.2 | 182.8 | 3.09× faster |
| diag | 3 elements | 782.5 | 253.0 | 3.09× faster |
| count nonzero | 128 values, packed bool | 207.7 | 67.0 | 3.10× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,129.7 | 686.7 | 3.10× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 636,108.5 | 205,081.7 | 3.10× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,407.8 | 1,419.3 | 3.11× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,044.7 | 1,301.3 | 3.11× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,139.5 | 687.5 | 3.11× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,180.7 | 6,162.5 | 3.11× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,756.7 | 564.0 | 3.11× faster |
| 3D vector component-wise division | pre-existing rows | 277.6 | 89.1 | 3.12× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 331,835.5 | 106,481.0 | 3.12× faster |
| squared distance | 1,024 elements | 1,400.5 | 449.4 | 3.12× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 467.5 | 150.0 | 3.12× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,194.3 | 1,024.7 | 3.12× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,753.2 | 562.2 | 3.12× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 331,038.5 | 106,155.0 | 3.12× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,074.8 | 665.2 | 3.12× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,468.3 | 791.2 | 3.12× faster |
| random.rand | 1,024 elements | 3,869.0 | 1,240.3 | 3.12× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 29,109.0 | 9,325.7 | 3.12× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,181.3 | 59,959.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 4,900.0 | 3.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,363.3 | 1,077.0 | 3.12× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,652.8 | 60,084.8 | 3.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,500.0 | 4,000.0 | 3.13× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,188.0 | 1,019.2 | 3.13× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,632.0 | 59,984.5 | 3.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,150.0 | 3.13× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,752.3 | 59,965.0 | 3.13× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 13,924.2 | 4,444.1 | 3.13× faster |
| repeat | 1,024 elements | 1,642.7 | 524.2 | 3.13× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,314.3 | 2,652.2 | 3.13× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,319.2 | 2,652.8 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,899.9 | 2,200.0 | 3.14× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 457.2 | 145.8 | 3.14× faster |
| Output reuse: add | 8 × 3, float64 | 382.8 | 122.0 | 3.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 571.1 | 182.0 | 3.14× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 328,847.0 | 104,803.5 | 3.14× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 643,474.3 | 205,052.3 | 3.14× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 582.9 | 185.7 | 3.14× faster |
| logical and | 1,024 elements | 1,031.7 | 328.7 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 4,900.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 1,750.0 | 3.14× faster |
| matmul | 3 elements | 493.4 | 157.0 | 3.14× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,411.1 | 6,173.7 | 3.14× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,467.0 | 784.0 | 3.15× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,085.2 | 1,615.7 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,600.1 | 3,999.9 | 3.15× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 462.8 | 146.7 | 3.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,434.8 | 1,087.5 | 3.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,850.0 | 1,850.0 | 3.16× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,325.0 | 735.0 | 3.16× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,426.0 | 1,715.2 | 3.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 300.0 | 3.17× faster |
| eye | 2 × 2 | 768.8 | 242.7 | 3.17× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 458.8 | 144.7 | 3.17× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 827.2 | 261.0 | 3.17× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 292,304.2 | 92,193.5 | 3.17× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 350,750.0 | 110,455.5 | 3.18× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 14,852.0 | 4,676.0 | 3.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 17,165.5 | 5,400.8 | 3.18× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,444.3 | 1,397.8 | 3.18× faster |
| arange: float dtype | 576 elements | 504.0 | 158.5 | 3.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,979.3 | 936.7 | 3.18× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 319,080.8 | 100,311.2 | 3.18× faster |
| copy | 3 elements | 346.0 | 108.7 | 3.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,175.3 | 4,138.1 | 3.18× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 9,765.5 | 3,066.7 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 4,700.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 15,000.0 | 4,700.0 | 3.19× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 5,178.5 | 1,622.0 | 3.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 4,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 800.0 | 250.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 800.0 | 250.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 800.0 | 249.9 | 3.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,021.1 | 631.3 | 3.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,940.2 | 605.9 | 3.20× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 250,363.0 | 78,116.0 | 3.21× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 111,709.5 | 34,842.8 | 3.21× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 251,042.5 | 78,283.8 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,099.9 | 1,899.9 | 3.21× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,410.0 | 750.0 | 3.21× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,325.3 | 2,588.6 | 3.22× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 324,582.3 | 100,892.2 | 3.22× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 323,707.7 | 100,466.2 | 3.22× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,834.3 | 1,189.2 | 3.22× faster |
| floor divide | 1,024 elements | 7,531.2 | 2,335.9 | 3.22× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 325,621.3 | 100,991.5 | 3.22× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,551.9 | 2,651.8 | 3.22× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 620.3 | 192.1 | 3.23× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 633.7 | 196.2 | 3.23× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,889.2 | 34,643.8 | 3.23× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 970.0 | 300.0 | 3.23× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 340.0 | 3.24× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 112,597.5 | 34,801.3 | 3.24× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 104,732.0 | 32,367.5 | 3.24× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 566.4 | 175.0 | 3.24× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,950.0 | 4,000.0 | 3.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 738.7 | 228.1 | 3.24× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,440.0 | 1,370.0 | 3.24× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,195.3 | 677.3 | 3.24× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,700.1 | 3,300.0 | 3.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,400.0 | 740.0 | 3.24× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 112,170.8 | 34,570.5 | 3.24× faster |
| 3D vector component-wise multiplication | pre-existing rows | 284.7 | 87.7 | 3.25× faster |
| 2D vector subtraction | pre-existing rows | 283.0 | 87.1 | 3.25× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 111,650.2 | 34,365.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,499.9 | 2,000.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 13,000.0 | 4,000.0 | 3.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 13,000.0 | 3,999.9 | 3.25× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 261,431.2 | 80,398.7 | 3.25× faster |
| column stack | 1,024 elements | 2,383.8 | 732.7 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 4,600.0 | 3.26× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,213.0 | 678.5 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| greater equal | 1,024 elements | 603.9 | 185.0 | 3.26× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 326,990.0 | 100,135.0 | 3.27× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 328,352.2 | 100,548.5 | 3.27× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 464.2 | 141.9 | 3.27× faster |
| greater | 1,024 elements | 608.9 | 186.2 | 3.27× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 15,050.0 | 4,600.0 | 3.27× faster |
| 2D vector subtraction | existing row, tuple as right operand | 469.1 | 143.3 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.1 | 2,200.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.1 | 2,200.0 | 3.27× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,200.0 | 2,200.0 | 3.27× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 328,395.7 | 100,235.2 | 3.28× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 747.7 | 228.1 | 3.28× faster |
| operator.left shift | 3 elements | 279.9 | 85.4 | 3.28× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 111,352.2 | 33,951.0 | 3.28× faster |
| less equal | 1,024 elements | 607.4 | 185.1 | 3.28× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,280.7 | 695.0 | 3.28× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 262,204.7 | 79,850.3 | 3.28× faster |
| 2D vector component-wise multiplication | pre-existing rows | 283.6 | 86.4 | 3.28× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 562.1 | 171.1 | 3.29× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 103,572.0 | 31,508.8 | 3.29× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 325,590.2 | 98,966.7 | 3.29× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 103,226.5 | 31,372.7 | 3.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 379.2 | 115.3 | 3.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 560.5 | 170.3 | 3.29× faster |
| 2D vector addition | pre-existing rows | 284.4 | 86.4 | 3.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,850.0 | 3,900.0 | 3.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,250.0 | 2,200.0 | 3.30× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 20,451.5 | 6,202.5 | 3.30× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 854.2 | 259.0 | 3.30× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,120.7 | 946.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,599.9 | 2,000.0 | 3.30× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,134.0 | 949.2 | 3.30× faster |
| 3D vector addition | pre-existing rows | 290.0 | 87.7 | 3.30× faster |
| Output reuse: multiply | 8 × 3, float64 | 381.7 | 115.5 | 3.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 264,445.0 | 79,832.5 | 3.31× faster |
| 3D vector subtraction | pre-existing rows | 290.7 | 87.6 | 3.32× faster |
| equal | 1,024 elements | 614.8 | 185.3 | 3.32× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,238.0 | 674.2 | 3.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 265,549.0 | 79,944.8 | 3.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 4,000.0 | 3.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,300.0 | 4,000.0 | 3.32× faster |
| linalg.det | 32 × 32 | 6,459.4 | 1,942.3 | 3.33× faster |
| operator.right shift | 3 elements | 281.1 | 84.5 | 3.33× faster |
| integer operator.bitwise and | 3 elements, int64 | 282.8 | 85.0 | 3.33× faster |
| integer divide | 3 elements, int64 | 572.4 | 171.9 | 3.33× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 452.2 | 135.8 | 3.33× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 333,272.3 | 100,047.5 | 3.33× faster |
| determinant | 32 × 32 | 6,438.5 | 1,932.8 | 3.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,900.0 | 3.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,500.0 | 3.33× faster |
| Arguments: index tuple | 8 × 3, float64 | 961.0 | 288.0 | 3.34× faster |
| 3D vector subtraction | existing row, tuple as right operand | 485.1 | 145.3 | 3.34× faster |
| operator.matmul | 1,024 elements | 958.8 | 287.0 | 3.34× faster |
| Output reuse: copysign | 8 × 3, float64 | 370.0 | 110.7 | 3.34× faster |
| less | 1,024 elements | 611.5 | 183.0 | 3.34× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,840.5 | 1,149.3 | 3.34× faster |
| not equal | 1,024 elements | 620.4 | 185.5 | 3.34× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 484.4 | 144.8 | 3.34× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 685.2 | 204.7 | 3.35× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,860.5 | 1,152.0 | 3.35× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 688.7 | 205.5 | 3.35× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 268,817.7 | 80,113.8 | 3.36× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,165.2 | 943.2 | 3.36× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 655.5 | 195.3 | 3.36× faster |
| 2D vector addition | existing row, tuple as right operand | 479.3 | 142.8 | 3.36× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,008,918.0 | 300,536.0 | 3.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,001.6 | 596.1 | 3.36× faster |
| logical or | 1,024 elements | 1,034.8 | 308.1 | 3.36× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 332,406.7 | 98,943.0 | 3.36× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,847.0 | 1,144.7 | 3.36× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 690.0 | 3.36× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,300.0 | 3.36× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,335.5 | 694.1 | 3.36× faster |
| cumprod | 1,024 elements | 4,303.6 | 1,277.9 | 3.37× faster |
| integer operator.bitwise or | 3 elements, int64 | 288.3 | 85.5 | 3.37× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,150.0 | 3,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,250.1 | 2,150.0 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 3D vector addition | existing row, tuple as right operand | 487.3 | 144.3 | 3.38× faster |
| array equiv | 3 elements | 1,119.0 | 331.2 | 3.38× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 3,300.0 | 3.38× faster |
| random.rand | 3 elements | 448.7 | 132.7 | 3.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,007.4 | 593.7 | 3.38× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,343.0 | 692.2 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| Output reuse: logical not | 512 × 3, float64 | 788.3 | 232.5 | 3.39× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 1,937.1 | 570.3 | 3.40× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 474.7 | 139.7 | 3.40× faster |
| integer operator.not equal | 3 elements, int64 | 286.0 | 84.2 | 3.40× faster |
| integer operator.equal | 3 elements, int64 | 286.2 | 84.2 | 3.40× faster |
| 2D vector subtraction | existing row, tuple as left operand | 474.6 | 139.6 | 3.40× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,099.9 | 1,500.0 | 3.40× faster |
| in-place mod | 1,024 elements | 1,700.0 | 500.0 | 3.40× faster |
| count nonzero | 16,384 values, packed bool | 791.0 | 232.5 | 3.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,055.9 | 603.5 | 3.41× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,389.8 | 1,875.8 | 3.41× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,083.2 | 2,958.2 | 3.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 13,300.0 | 3,900.0 | 3.41× faster |
| 2D vector addition | existing row, tuple as left operand | 472.7 | 138.4 | 3.42× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,015.0 | 590.0 | 3.42× faster |
| diff | 3 elements | 1,333.7 | 390.5 | 3.42× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 682.2 | 199.8 | 3.42× faster |
| trace | 32 × 32 | 758.5 | 222.0 | 3.42× faster |
| rollaxis | 1 × 3 | 535.8 | 156.8 | 3.42× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,600.1 | 3,100.0 | 3.42× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,992.0 | 1,751.7 | 3.42× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 112,479.2 | 32,845.3 | 3.42× faster |
| 3D vector subtraction | existing row, tuple as left operand | 485.2 | 141.6 | 3.43× faster |
| integer operator.add | 3 elements, int64 | 282.4 | 82.4 | 3.43× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 462.2 | 134.7 | 3.43× faster |
| integer true divide | 3 elements, int64 | 589.7 | 171.8 | 3.43× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,890.0 | 550.0 | 3.44× faster |
| operator.xor | 3 elements | 284.1 | 82.6 | 3.44× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,160.8 | 337.2 | 3.44× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 380,288.3 | 110,478.5 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| integer operator.greater equal | 3 elements, int64 | 290.4 | 84.3 | 3.44× faster |
| integer operator.less | 3 elements, int64 | 289.9 | 84.2 | 3.44× faster |
| integer operator.less equal | 3 elements, int64 | 288.3 | 83.6 | 3.45× faster |
| random.uniform | 1,024 elements | 4,782.0 | 1,386.5 | 3.45× faster |
| array equal | 3 elements | 962.5 | 279.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,899.9 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.1 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.1 | 2,000.0 | 3.45× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,461.3 | 423.5 | 3.45× faster |
| integer operator.greater | 3 elements, int64 | 290.7 | 84.2 | 3.45× faster |
| diff | 1,024 elements | 1,612.8 | 467.0 | 3.45× faster |
| count nonzero | 1,024 elements | 596.2 | 172.5 | 3.46× faster |
| logical xor | 1,024 elements | 940.4 | 272.0 | 3.46× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,604.8 | 1,042.0 | 3.46× faster |
| integer operator.subtract | 3 elements, int64 | 286.5 | 82.6 | 3.47× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 723.4 | 208.6 | 3.47× faster |
| vstack | 1,024 elements | 1,989.5 | 573.5 | 3.47× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 721.1 | 207.8 | 3.47× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 461.8 | 133.0 | 3.47× faster |
| squared length | 16,384 values, packed bool | 786.8 | 226.2 | 3.48× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 371,940.8 | 106,881.5 | 3.48× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,121.5 | 1,470.8 | 3.48× faster |
| integer operator.multiply | 3 elements, int64 | 285.0 | 81.8 | 3.48× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,952.5 | 560.2 | 3.49× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 678.9 | 194.5 | 3.49× faster |
| all | 1,024 elements | 1,596.9 | 457.4 | 3.49× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 385,391.0 | 110,339.0 | 3.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 3,964.5 | 1,134.3 | 3.50× faster |
| dot | 1,024 elements | 844.8 | 241.6 | 3.50× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 23,710.6 | 6,779.1 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 700.0 | 200.0 | 3.50× faster |
| rollaxis | 16 × 64 | 539.0 | 154.0 | 3.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,270.0 | 1,220.0 | 3.50× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,795.8 | 1,084.2 | 3.50× faster |
| Arguments: searchsorted right | 8 elements | 651.5 | 186.0 | 3.50× faster |
| Arguments: unique equal nan | 512 elements | 7,925.0 | 2,260.0 | 3.51× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 497.2 | 141.7 | 3.51× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,860.0 | 530.0 | 3.51× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,999.2 | 569.3 | 3.51× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.0 | 370.0 | 3.51× faster |
| positive | 1,024 elements | 661.3 | 187.7 | 3.52× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 481.4 | 136.5 | 3.53× faster |
| coplanar: integer points | 10,000 elements | 66,260.5 | 18,790.0 | 3.53× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,075.7 | 1,439.0 | 3.53× faster |
| 3D vector addition | existing row, tuple as left operand | 495.5 | 140.3 | 3.53× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 651.6 | 184.4 | 3.53× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 478.4 | 135.2 | 3.54× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 389,756.8 | 110,150.0 | 3.54× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 140,893.3 | 39,814.2 | 3.54× faster |
| Output reuse: positive | 512 × 3, float64 | 749.3 | 211.2 | 3.55× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,211.3 | 904.7 | 3.55× faster |
| broadcast arrays | 3 elements | 859.3 | 242.0 | 3.55× faster |
| Output reuse: mean | 512 × 3, float64 | 5,321.5 | 1,497.3 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,399.9 | 1,800.0 | 3.56× faster |
| inner | 1,024 elements | 983.0 | 276.0 | 3.56× faster |
| ix | 1,024 elements | 1,528.0 | 428.3 | 3.57× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,565.8 | 998.8 | 3.57× faster |
| Output reuse: maximum | 8 × 3, float64 | 374.5 | 104.7 | 3.58× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,048.4 | 572.7 | 3.58× faster |
| logical not | 1,024 elements | 693.7 | 193.9 | 3.58× faster |
| Output reuse: minimum | 8 × 3, float64 | 374.7 | 104.7 | 3.58× faster |
| searchsorted | 3 elements | 621.3 | 173.5 | 3.58× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 190.6 | 53.1 | 3.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,994.5 | 555.5 | 3.59× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,050.8 | 571.1 | 3.59× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 24,239.6 | 6,749.1 | 3.59× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,057.8 | 2,521.9 | 3.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 568.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 666.4 | 185.2 | 3.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,700.0 | 749.9 | 3.60× faster |
| Arguments: take clip | 8 × 3, float64 | 711.7 | 197.5 | 3.60× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 224,922.7 | 62,402.2 | 3.60× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,024.0 | 561.5 | 3.60× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,361.7 | 932.2 | 3.61× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,122.3 | 2,526.6 | 3.61× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,543.8 | 978.3 | 3.62× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 665.2 | 183.6 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| broadcast arrays | 1,024 elements | 865.5 | 238.8 | 3.63× faster |
| trace | 1 × 3 | 755.2 | 208.2 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.1 | 1,900.0 | 3.63× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,092.2 | 575.3 | 3.64× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 224,930.5 | 61,839.0 | 3.64× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,434.7 | 54,821.5 | 3.64× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 645.3 | 177.3 | 3.64× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 560.2 | 153.9 | 3.64× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,292.5 | 3,372.8 | 3.64× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,958.5 | 1,360.0 | 3.65× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 193.7 | 53.1 | 3.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 849.9 | 3.65× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,095.3 | 54,846.5 | 3.65× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 678.5 | 185.9 | 3.65× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,990.8 | 545.5 | 3.65× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,352.2 | 918.5 | 3.65× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 644.5 | 176.6 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,082.4 | 570.3 | 3.65× faster |
| divmod | 3 elements | 606.5 | 166.1 | 3.65× faster |
| Output reuse: prod | 512 × 3, float64 | 3,813.5 | 1,044.3 | 3.65× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,922.7 | 1,074.0 | 3.65× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 673.4 | 184.4 | 3.65× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,447.7 | 669.9 | 3.65× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 645.3 | 176.6 | 3.65× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,120.7 | 580.1 | 3.66× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,850.0 | 1,600.0 | 3.66× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,203.2 | 875.7 | 3.66× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,517.6 | 688.3 | 3.66× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 551.6 | 150.8 | 3.66× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,207.7 | 875.7 | 3.66× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,218.0 | 878.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,299.9 | 900.0 | 3.67× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,186.5 | 54,581.0 | 3.67× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,747.5 | 54,720.2 | 3.67× faster |
| ix | 3 elements | 1,537.7 | 419.1 | 3.67× faster |
| identity | 32 × 32 | 1,389.0 | 378.5 | 3.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 3,839.8 | 1,043.8 | 3.68× faster |
| Arguments: astype dtype | 512 × 3, float64 | 920.0 | 250.0 | 3.68× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,373.6 | 373.2 | 3.68× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 3,844.5 | 1,043.7 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,900.0 | 1,600.0 | 3.69× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 639.8 | 173.4 | 3.69× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,342.6 | 905.9 | 3.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 559.4 | 151.6 | 3.69× faster |
| Array protocol: iter | 3 int64 elements | 398.8 | 108.0 | 3.69× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,538.3 | 687.5 | 3.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 562.5 | 152.3 | 3.69× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 187.5 | 50.8 | 3.69× faster |
| integer operator.matmul | 3 elements, int64 | 496.8 | 134.5 | 3.69× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 627.7 | 169.9 | 3.69× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,857.8 | 1,043.7 | 3.70× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 204,671.3 | 55,367.2 | 3.70× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 190.6 | 51.6 | 3.70× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,292.0 | 3,324.5 | 3.70× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 728,243.8 | 196,740.3 | 3.70× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,026.5 | 1,357.2 | 3.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,284.0 | 886.7 | 3.70× faster |
| ravel multi index | 3 elements | 686.2 | 185.3 | 3.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,299.9 | 1,700.0 | 3.71× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,610.0 | 974.0 | 3.71× faster |
| Output reuse: round | 512 × 3, float64 | 806.7 | 217.5 | 3.71× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 191.4 | 51.6 | 3.71× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,225.2 | 868.8 | 3.71× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,811.7 | 2,642.5 | 3.71× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,000.5 | 538.5 | 3.71× faster |
| array equiv | 1,024 elements | 1,561.7 | 419.2 | 3.73× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 562.5 | 150.8 | 3.73× faster |
| flatnonzero | 3 elements | 764.5 | 204.7 | 3.73× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 675.0 | 180.5 | 3.74× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 562.1 | 150.0 | 3.75× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,948.0 | 3,454.5 | 3.75× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 726.5 | 193.8 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 400.0 | 3.75× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,123.4 | 566.0 | 3.75× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,853.0 | 1,027.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 668.4 | 178.1 | 3.75× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,754.8 | 999.5 | 3.76× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,227.5 | 856.2 | 3.77× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.9 | 180.5 | 3.77× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,790.0 | 1,004.3 | 3.77× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 637.5 | 168.7 | 3.78× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,818.0 | 1,010.3 | 3.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,096.9 | 554.3 | 3.78× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,207.2 | 847.5 | 3.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,618.7 | 691.4 | 3.79× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,386.7 | 893.4 | 3.79× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 639.8 | 168.8 | 3.79× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,250.0 | 329.5 | 3.79× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 112,958.5 | 29,766.2 | 3.79× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,121.9 | 558.2 | 3.80× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 632.8 | 166.4 | 3.80× faster |
| vstack | 3 elements | 1,385.0 | 364.0 | 3.80× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 111,259.2 | 29,180.5 | 3.81× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,134.4 | 559.4 | 3.82× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,870.0 | 490.0 | 3.82× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,655.0 | 1,480.0 | 3.82× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,597.5 | 940.7 | 3.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,262.5 | 853.1 | 3.82× faster |
| Arguments: index range | 512 × 3, float64 | 17,140.0 | 4,480.0 | 3.83× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,784.8 | 988.5 | 3.83× faster |
| squared length | 1,024 elements | 881.6 | 230.1 | 3.83× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 920.0 | 240.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| array equal | 1,024 elements | 1,391.0 | 362.8 | 3.83× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,654.0 | 952.5 | 3.84× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 185.9 | 48.4 | 3.84× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,950.0 | 2,850.0 | 3.84× faster |
| distance | 1,024 elements | 1,872.3 | 486.9 | 3.85× faster |
| interp.unordered | 3 elements | 679.7 | 176.7 | 3.85× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,331.5 | 1,645.3 | 3.85× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,225.2 | 836.5 | 3.86× faster |
| squared length | 128 values, stepped bool | 256.5 | 66.5 | 3.86× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,890.0 | 490.0 | 3.86× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 411,833.5 | 106,651.3 | 3.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,448.8 | 893.0 | 3.86× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,544.9 | 2,470.3 | 3.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,646.5 | 943.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,550.0 | 400.0 | 3.87× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 400.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Array protocol: iter | 1,024 int64 elements | 19,408.0 | 5,002.0 | 3.88× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 238,147.0 | 61,294.0 | 3.89× faster |
| Output reuse: less equal | 8 × 3, float64 | 385.3 | 99.0 | 3.89× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,738.0 | 1,474.5 | 3.89× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 648.4 | 166.4 | 3.90× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 698.8 | 179.3 | 3.90× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,191.2 | 818.2 | 3.90× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 2,941.7 | 753.3 | 3.91× faster |
| vecdot | 3 elements | 497.3 | 127.3 | 3.91× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,286.0 | 840.2 | 3.91× faster |
| cross | 1,024 × 3 | 16,837.0 | 4,304.4 | 3.91× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,799.7 | 971.3 | 3.91× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 883.5 | 225.5 | 3.92× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 692.2 | 176.6 | 3.92× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,228.7 | 822.0 | 3.93× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,188.0 | 3,101.5 | 3.93× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,994.0 | 5,071.0 | 3.94× faster |
| Output reuse: equal | 8 × 3, float64 | 385.5 | 97.8 | 3.94× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,830.8 | 968.7 | 3.95× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,383.3 | 1,106.0 | 3.96× faster |
| Output reuse: not equal | 8 × 3, float64 | 382.5 | 96.5 | 3.96× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,306.8 | 329.5 | 3.97× faster |
| stack | 1,024 elements | 1,870.6 | 470.9 | 3.97× faster |
| identity | 2 × 2 | 1,078.5 | 270.7 | 3.98× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9,749.2 | 2,447.3 | 3.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,769.1 | 694.5 | 3.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,311.7 | 830.5 | 3.99× faster |
| in-place bitwise xor | 3 elements | 599.9 | 150.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,399.9 | 600.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 709.4 | 177.3 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 150.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 150.0 | 4.00× faster |
| in-place bitwise or | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 800.0 | 200.0 | 4.00× faster |
| argmax | 1,024 elements | 1,211.7 | 302.7 | 4.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 385.3 | 96.2 | 4.00× faster |
| Output reuse: less | 8 × 3, float64 | 384.5 | 96.0 | 4.01× faster |
| Arguments: take wrap | 8 × 3, float64 | 729.3 | 182.0 | 4.01× faster |
| integer operator.true divide | 3 elements, int64 | 590.5 | 147.3 | 4.01× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,598.0 | 1,645.5 | 4.01× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,790.2 | 695.3 | 4.01× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,108.5 | 774.0 | 4.02× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,050.0 | 2,750.0 | 4.02× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,570.0 | 390.0 | 4.03× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,110.5 | 772.5 | 4.03× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,341.0 | 825.8 | 4.05× faster |
| Output reuse: greater | 8 × 3, float64 | 385.5 | 95.3 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| full like | 3 elements | 686.0 | 168.7 | 4.07× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,224.5 | 792.0 | 4.07× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 200,292.5 | 49,053.0 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,900.0 | 1,200.0 | 4.08× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,343.5 | 818.7 | 4.08× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,114.5 | 762.5 | 4.08× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 700.4 | 171.1 | 4.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,144.5 | 768.0 | 4.09× faster |
| Array protocol: repr | 1,024 int64 elements | 15,967.0 | 3,895.9 | 4.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,237.1 | 789.8 | 4.10× faster |
| interp | 3 elements | 678.7 | 165.5 | 4.10× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,214.7 | 296.0 | 4.10× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,823.5 | 8,964.7 | 4.11× faster |
| around | 1,024 elements | 884.3 | 215.2 | 4.11× faster |
| where | 3 elements | 520.7 | 126.7 | 4.11× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 200,697.5 | 48,838.2 | 4.11× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 841.5 | 204.5 | 4.11× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,113.3 | 755.7 | 4.12× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 564.5 | 137.0 | 4.12× faster |
| Arguments: full like shape | 8 × 3, float64 | 855.0 | 207.5 | 4.12× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,333.6 | 564.8 | 4.13× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,122.0 | 14,537.7 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,899.9 | 700.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| degrees | 1,024 elements | 1,226.6 | 295.8 | 4.15× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,129.5 | 754.0 | 4.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,466.0 | 835.0 | 4.15× faster |
| logical and: int64 / int scalar first | 576 elements | 1,207.2 | 290.5 | 4.16× faster |
| rad2deg | 1,024 elements | 1,230.3 | 295.8 | 4.16× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,227.5 | 42,790.0 | 4.17× faster |
| interp.unordered | 1,024 elements | 42,776.0 | 10,266.2 | 4.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 600.0 | 4.17× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,772.5 | 905.0 | 4.17× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,261.8 | 42,762.2 | 4.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 714.1 | 171.1 | 4.17× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,219.7 | 292.3 | 4.17× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,607.5 | 384.8 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,489.8 | 835.0 | 4.18× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,345.3 | 560.2 | 4.19× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,063.5 | 9,806.3 | 4.19× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,678.5 | 42,629.0 | 4.19× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,536.0 | 42,592.5 | 4.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,239.5 | 772.7 | 4.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,309.8 | 788.3 | 4.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,398.8 | 570.7 | 4.20× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,346.9 | 557.8 | 4.21× faster |
| cumsum | 1,024 elements | 4,267.5 | 1,014.2 | 4.21× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 50,063.3 | 11,893.8 | 4.21× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,265.2 | 300.0 | 4.22× faster |
| full | 3 elements | 543.3 | 128.7 | 4.22× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,183.5 | 989.5 | 4.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,298.8 | 779.7 | 4.23× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,776.5 | 892.5 | 4.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 849.9 | 4.24× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,742.7 | 882.8 | 4.24× faster |
| logical and: int64 / int scalar | 576 elements | 1,222.0 | 288.0 | 4.24× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,565.0 | 368.5 | 4.25× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 381,057.5 | 89,721.7 | 4.25× faster |
| variable-count repeat | 8 elements, float64, contiguous | 849.9 | 200.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 399.9 | 4.25× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,127.5 | 735.5 | 4.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,398.8 | 798.4 | 4.26× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,757.0 | 881.8 | 4.26× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,698.8 | 867.2 | 4.27× faster |
| hypot | 1,024 elements | 3,052.6 | 715.5 | 4.27× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,704.7 | 866.8 | 4.27× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,183.7 | 976.3 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 350.0 | 4.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 349.9 | 4.29× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 750.0 | 174.5 | 4.30× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,000.0 | 4.30× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 487.0 | 113.3 | 4.30× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,104.0 | 718.0 | 4.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: ones like shape | 8 × 3, float64 | 879.0 | 202.5 | 4.34× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 1,080.0 | 4.34× faster |
| meshgrid | two 32-element vectors | 7,144.0 | 1,644.0 | 4.35× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,918.8 | 441.0 | 4.35× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 203,362.3 | 46,595.5 | 4.36× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,000.0 | 457.7 | 4.37× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,197.0 | 956.5 | 4.39× faster |
| Arguments: index range | 8 × 3, float64 | 1,267.3 | 288.8 | 4.39× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,209.0 | 731.0 | 4.39× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,625.0 | 370.0 | 4.39× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 406,641.2 | 92,531.8 | 4.39× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,618.4 | 593.4 | 4.41× faster |
| repeat | 3 elements | 630.3 | 142.8 | 4.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 203,286.2 | 46,013.0 | 4.42× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,619.0 | 366.2 | 4.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,209.5 | 724.5 | 4.43× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 711.7 | 160.5 | 4.43× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,058.3 | 45,073.5 | 4.44× faster |
| Output reuse: argmin | 8 × 3, float64 | 637.5 | 143.5 | 4.44× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,106.0 | 45,263.3 | 4.44× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,510.0 | 790.0 | 4.44× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,552.2 | 799.5 | 4.44× faster |
| integer divide | 1,024 elements, int64 | 1,743.6 | 392.3 | 4.44× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 409,648.7 | 92,091.7 | 4.45× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,649.6 | 595.3 | 4.45× faster |
| vecdot | 1,024 elements | 944.0 | 212.0 | 4.45× faster |
| Output reuse: argmax | 8 × 3, float64 | 643.0 | 144.2 | 4.46× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,500.8 | 560.9 | 4.46× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 688.3 | 154.3 | 4.46× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,796.7 | 849.8 | 4.47× faster |
| operator.matmul | 3 elements | 528.5 | 118.3 | 4.47× faster |
| hstack | 1,024 elements | 1,447.2 | 323.8 | 4.47× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,844.0 | 859.8 | 4.47× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,137.0 | 701.5 | 4.47× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 102,878.0 | 22,995.8 | 4.47× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 474.3 | 106.0 | 4.47× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 475.8 | 106.2 | 4.48× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,159.7 | 2,714.7 | 4.48× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,424.6 | 764.1 | 4.48× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,662.1 | 593.7 | 4.48× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,774.7 | 395.8 | 4.48× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 103,853.0 | 23,152.5 | 4.49× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,750.0 | 390.0 | 4.49× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,268.2 | 951.0 | 4.49× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,774.2 | 395.3 | 4.49× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,774.8 | 394.8 | 4.50× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 103,023.7 | 22,905.0 | 4.50× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 103,743.8 | 23,060.5 | 4.50× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,597.5 | 9,913.0 | 4.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 900.0 | 200.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,415.6 | 536.7 | 4.50× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,773.5 | 393.8 | 4.50× faster |
| integer true divide | 1,024 elements, int64 | 1,768.2 | 392.4 | 4.51× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,640.7 | 1,029.3 | 4.51× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,644.0 | 1,029.3 | 4.51× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,380.0 | 1,190.0 | 4.52× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 43,366.0 | 9,588.0 | 4.52× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 3,592.7 | 793.7 | 4.53× faster |
| take | 3 elements | 628.5 | 138.5 | 4.54× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,587.5 | 569.5 | 4.54× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,736.7 | 382.0 | 4.55× faster |
| Array method: mean | 1,024 elements | 1,632.7 | 358.8 | 4.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,532.8 | 556.2 | 4.55× faster |
| broadcast shapes | 1,024 elements | 854.2 | 187.5 | 4.56× faster |
| round | 1,024 elements | 851.2 | 186.8 | 4.56× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 211,034.5 | 46,199.2 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 350.0 | 4.57× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,630.0 | 793.5 | 4.57× faster |
| broadcast shapes | 3 elements | 861.5 | 188.2 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,393.0 | 303.9 | 4.58× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 3,649.0 | 794.8 | 4.59× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,543.4 | 553.9 | 4.59× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,510.0 | 1,190.0 | 4.63× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 440.5 | 95.0 | 4.64× faster |
| Output reuse: hypot | 8 × 3, float64 | 434.7 | 93.8 | 4.64× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,188.3 | 687.2 | 4.64× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,178.7 | 683.5 | 4.65× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,198.0 | 686.2 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,362.7 | 292.0 | 4.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 299.2 | 64.1 | 4.67× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 119,213.5 | 25,442.5 | 4.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,360.5 | 717.2 | 4.69× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,199.3 | 680.0 | 4.70× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,522.7 | 323.2 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,650.0 | 349.9 | 4.71× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,110.2 | 659.5 | 4.72× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 977.7 | 207.0 | 4.72× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 448.0 | 94.7 | 4.73× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 444.5 | 94.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 981.6 | 207.0 | 4.74× faster |
| ptp | 1,024 elements | 1,741.7 | 367.3 | 4.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,235.2 | 468.7 | 4.77× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,509.0 | 735.5 | 4.77× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 120,003.7 | 25,128.0 | 4.78× faster |
| Array method: any | 1,024 elements | 1,263.5 | 264.5 | 4.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,653.9 | 554.7 | 4.78× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,249.6 | 260.9 | 4.79× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 292.2 | 60.9 | 4.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,400.0 | 500.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| Array method: sum | 3 elements | 403.9 | 84.1 | 4.80× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,659.2 | 345.0 | 4.81× faster |
| ravel multi index | 1,024 elements | 3,721.0 | 773.5 | 4.81× faster |
| moveaxis | 16 × 64 | 1,750.5 | 362.7 | 4.83× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,527.3 | 730.5 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,450.0 | 300.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,258.6 | 260.2 | 4.84× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,772.8 | 366.2 | 4.84× faster |
| moveaxis | 1 × 3 | 1,753.8 | 362.0 | 4.84× faster |
| Array protocol: contains | 1,024 int64 elements | 1,265.5 | 261.2 | 4.85× faster |
| Output reuse: left shift | 8 × 3, int64 | 447.3 | 92.2 | 4.85× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 303.1 | 62.5 | 4.85× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,195.0 | 6,415.0 | 4.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,650.0 | 749.9 | 4.87× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,905.0 | 5,725.0 | 4.87× faster |
| Output reuse: right shift | 8 × 3, int64 | 445.2 | 91.3 | 4.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 450.0 | 4.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,429.3 | 700.8 | 4.89× faster |
| 2D vector cross product | pre-existing rows | 343.7 | 70.2 | 4.90× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 103,744.8 | 21,092.2 | 4.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,349.2 | 680.9 | 4.92× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 104,781.3 | 21,274.7 | 4.93× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,143.0 | 637.3 | 4.93× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 28,422.2 | 5,753.0 | 4.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,572.7 | 520.0 | 4.95× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,371.1 | 276.6 | 4.96× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,620.0 | 6,345.0 | 4.98× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,067.8 | 37,677.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 450.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 300.0 | 5.00× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,138.8 | 37,624.5 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,251.6 | 250.0 | 5.01× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,587.7 | 516.5 | 5.01× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 853.9 | 170.3 | 5.01× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 853.9 | 170.3 | 5.01× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,471.5 | 293.0 | 5.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,210.0 | 5,010.0 | 5.03× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.0 | 310.0 | 5.03× faster |
| inner | 3 elements | 542.5 | 107.7 | 5.03× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,270.0 | 5,000.0 | 5.05× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 204,111.5 | 40,372.0 | 5.06× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 407.0 | 80.5 | 5.06× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 435.0 | 5.06× faster |
| indices | 32 × 32 | 2,447.5 | 483.7 | 5.06× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,550.0 | 5,640.0 | 5.06× faster |
| argmin | 3 elements | 689.8 | 136.2 | 5.06× faster |
| Arguments: fromiter count | 512 Python integers | 7,300.0 | 1,440.0 | 5.07× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 203,306.0 | 40,087.3 | 5.07× faster |
| broadcast to | 1,024 elements | 1,524.0 | 300.2 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,400.4 | 275.8 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,262.5 | 248.4 | 5.08× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 166,205.0 | 32,595.0 | 5.10× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 205,282.8 | 40,255.5 | 5.10× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 204,631.8 | 40,113.0 | 5.10× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,546.8 | 694.8 | 5.11× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 199,582.0 | 39,082.0 | 5.11× faster |
| take | 1,024 elements | 2,469.2 | 483.2 | 5.11× faster |
| broadcast to | 3 elements | 1,513.8 | 296.2 | 5.11× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,012.2 | 38,884.2 | 5.12× faster |
| stack | 3 elements | 1,392.7 | 271.9 | 5.12× faster |
| around | 3 elements | 694.0 | 135.3 | 5.13× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,897.0 | 564.5 | 5.13× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 199,508.0 | 38,828.0 | 5.14× faster |
| argsort | 3 elements, non-monotonic | 822.8 | 160.0 | 5.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,868.0 | 557.0 | 5.15× faster |
| argmax | 3 elements | 701.5 | 136.0 | 5.16× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,361.0 | 38,838.8 | 5.16× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,550.0 | 300.0 | 5.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,550.0 | 300.0 | 5.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,542.5 | 685.5 | 5.17× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 236,063.7 | 45,676.3 | 5.17× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 235,948.2 | 45,626.8 | 5.17× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,000.0 | 580.0 | 5.17× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,309.8 | 1,219.0 | 5.18× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 236,372.8 | 45,665.0 | 5.18× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,480.5 | 285.7 | 5.18× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 236,644.5 | 45,603.7 | 5.19× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,618.7 | 38,648.5 | 5.19× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 200,028.5 | 38,504.5 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,340.0 | 450.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 201,122.8 | 38,662.3 | 5.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,451.2 | 663.3 | 5.20× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,875.0 | 4,970.0 | 5.21× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 189,537.5 | 36,351.0 | 5.21× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,581.5 | 36,262.2 | 5.23× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 200,681.5 | 38,356.3 | 5.23× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 189,879.5 | 36,257.0 | 5.24× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,930.0 | 4,950.0 | 5.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,347.5 | 257.0 | 5.24× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 189,969.0 | 36,204.0 | 5.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 400.0 | 5.25× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,565.0 | 1,060.0 | 5.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 898.4 | 171.1 | 5.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 898.4 | 171.1 | 5.25× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 17,813.0 | 3,378.0 | 5.27× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,346.9 | 1,013.3 | 5.28× faster |
| nonzero | 1,024 elements | 2,979.7 | 563.8 | 5.29× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 13,727.3 | 2,593.0 | 5.29× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 13,734.8 | 2,593.7 | 5.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,369.9 | 1,014.1 | 5.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,670.0 | 5,030.0 | 5.30× faster |
| array | 1,024 elements | 21,081.5 | 3,975.3 | 5.30× faster |
| sum | 1,024 elements | 1,113.3 | 209.8 | 5.31× faster |
| amax | 1,024 elements | 996.1 | 187.6 | 5.31× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 351,926.5 | 66,254.2 | 5.31× faster |
| zeros like | 1,024 elements | 911.3 | 171.1 | 5.33× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,185.0 | 410.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,599.9 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,600.0 | 300.0 | 5.33× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,849.2 | 2,593.7 | 5.34× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,868.4 | 2,594.1 | 5.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,850.0 | 5,010.0 | 5.36× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,577.3 | 1,226.3 | 5.36× faster |
| fromiter | 1,024 elements | 14,158.0 | 2,635.0 | 5.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 13,747.3 | 2,554.7 | 5.38× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 434,557.5 | 80,502.5 | 5.40× faster |
| flatnonzero | 1,024 elements | 3,360.2 | 622.0 | 5.40× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,234.5 | 1,151.2 | 5.42× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,097.0 | 571.5 | 5.42× faster |
| amin | 1,024 elements | 990.9 | 182.6 | 5.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,110.0 | 4,990.0 | 5.43× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,875.3 | 345.0 | 5.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,038.3 | 557.8 | 5.45× faster |
| argwhere | 1,024 elements | 4,023.2 | 738.3 | 5.45× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,154.3 | 1,129.3 | 5.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,101.5 | 567.5 | 5.47× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 13,987.1 | 2,559.0 | 5.47× faster |
| zeros like: dtype=int | 512 elements | 930.0 | 170.0 | 5.47× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,285.0 | 4,970.0 | 5.49× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,626.5 | 296.3 | 5.49× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.4 | 159.4 | 5.49× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 884.8 | 160.9 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,200.0 | 400.0 | 5.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,650.0 | 300.0 | 5.50× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,110.5 | 565.0 | 5.51× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,101.0 | 563.2 | 5.51× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,146.9 | 569.5 | 5.53× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 221,091.0 | 39,990.2 | 5.53× faster |
| interp | 1,024 elements | 4,843.3 | 874.2 | 5.54× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 221,236.0 | 39,882.5 | 5.55× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,939.5 | 1,790.5 | 5.55× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 900.0 | 5.56× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 221,422.5 | 39,849.5 | 5.56× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 221,480.7 | 39,777.2 | 5.57× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,014.7 | 33,719.0 | 5.58× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,462.2 | 33,552.5 | 5.59× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 170.0 | 5.59× faster |
| Output reuse: stack | 8 × 3, float64 | 1,580.8 | 282.7 | 5.59× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,680.0 | 300.0 | 5.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,400.0 | 250.0 | 5.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,194.9 | 569.5 | 5.61× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 15,929.5 | 2,838.5 | 5.61× faster |
| Output reuse: var | 512 × 3, float64 | 13,390.5 | 2,385.0 | 5.61× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 14,343.0 | 2,549.2 | 5.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,341.0 | 2,546.9 | 5.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 14,332.4 | 2,545.3 | 5.63× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,356.6 | 2,549.2 | 5.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 549.9 | 5.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,650.0 | 1,000.0 | 5.65× faster |
| fabs | 1,024 elements | 1,569.0 | 277.5 | 5.65× faster |
| Output reuse: amax | 8 × 3, float64 | 1,263.5 | 223.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,699.9 | 300.0 | 5.67× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,870.0 | 330.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,700.0 | 300.0 | 5.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 300.0 | 5.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 400.0 | 5.67× faster |
| expand dims | 3 elements | 1,077.5 | 189.5 | 5.69× faster |
| unique: return index | 512 elements | 13,310.0 | 2,340.0 | 5.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 14,273.0 | 2,509.0 | 5.69× faster |
| expand dims | 1,024 elements | 1,075.5 | 189.0 | 5.69× faster |
| split | 1,024 elements | 4,403.0 | 772.8 | 5.70× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,473.3 | 784.5 | 5.70× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,371.0 | 940.7 | 5.71× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 140.0 | 5.71× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 140.0 | 5.71× faster |
| Output reuse: std | 512 × 3, float64 | 13,961.5 | 2,443.0 | 5.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.0 | 900.0 | 5.72× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,356.3 | 585.9 | 5.73× faster |
| meshgrid | two 3-element vectors | 6,524.0 | 1,138.5 | 5.73× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 150.0 | 5.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,300.0 | 400.0 | 5.75× faster |
| dot | 3 elements | 414.6 | 72.0 | 5.76× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 495,033.2 | 85,785.8 | 5.77× faster |
| Output reuse: amin | 8 × 3, float64 | 1,259.0 | 217.7 | 5.78× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,500.0 | 605.0 | 5.79× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 14,595.7 | 2,514.8 | 5.80× faster |
| array split | 1,024 elements | 4,049.5 | 693.3 | 5.84× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,468.5 | 593.0 | 5.85× faster |
| split | 3 elements | 3,822.3 | 651.7 | 5.86× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,525.0 | 430.0 | 5.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 800.0 | 5.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,952.0 | 1,012.9 | 5.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,448.5 | 586.8 | 5.88× faster |
| 3D vector dot product | pre-existing rows | 424.2 | 72.1 | 5.88× faster |
| Array method: mean | 3 elements | 1,434.7 | 243.8 | 5.89× faster |
| array split | 3 elements | 3,387.5 | 575.5 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,299.9 | 900.0 | 5.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,040.2 | 176.6 | 5.89× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 451.6 | 76.6 | 5.90× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 451.6 | 76.6 | 5.90× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 451.6 | 76.6 | 5.90× faster |
| 2D vector dot product | pre-existing rows | 425.0 | 72.0 | 5.90× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 16,977.7 | 2,875.0 | 5.91× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 452.3 | 76.6 | 5.91× faster |
| Output reuse: stack | 512 × 3, float64 | 4,499.5 | 760.5 | 5.92× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,933.5 | 495.5 | 5.92× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,475.8 | 924.5 | 5.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,450.0 | 581.8 | 5.93× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,746.8 | 294.0 | 5.94× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,492.2 | 418.5 | 5.96× faster |
| Arguments: var correction | 512 × 3, float64 | 13,595.0 | 2,280.0 | 5.96× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 99,546.5 | 16,690.2 | 5.96× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,327.8 | 1,731.0 | 5.97× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 452.3 | 75.8 | 5.97× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,640.0 | 2,285.0 | 5.97× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,257.8 | 210.2 | 5.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 300.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 300.0 | 6.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 600.0 | 100.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place left shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| in-place right shift | 3 elements | 600.0 | 100.0 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 454.7 | 75.8 | 6.00× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,115.3 | 3,010.0 | 6.02× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,380.8 | 29,789.0 | 6.02× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,555.0 | 2,250.0 | 6.02× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,375.0 | 560.0 | 6.03× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,491.0 | 29,766.2 | 6.03× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,870.0 | 310.0 | 6.03× faster |
| deg2rad | 1,024 elements | 1,218.2 | 201.5 | 6.05× faster |
| searchsorted | 1,024 elements | 9,628.7 | 1,591.5 | 6.05× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,930.0 | 1,640.5 | 6.05× faster |
| nansum | 1,024 elements, finite/NaN | 4,528.5 | 748.0 | 6.05× faster |
| round | 3 elements | 650.9 | 107.4 | 6.06× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,455.2 | 29,621.0 | 6.06× faster |
| radians | 1,024 elements | 1,222.8 | 201.7 | 6.06× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.0 | 300.0 | 6.07× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 179,420.0 | 29,494.0 | 6.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,830.0 | 300.0 | 6.10× faster |
| Arguments: std correction | 512 × 3, float64 | 14,160.0 | 2,320.0 | 6.10× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,105.0 | 2,310.0 | 6.11× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,255.0 | 2,330.0 | 6.12× faster |
| argmin | 1,024 elements | 1,211.3 | 197.8 | 6.13× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,780.7 | 290.3 | 6.14× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,077.8 | 175.5 | 6.14× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,750.0 | 610.0 | 6.15× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 130.0 | 6.15× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,340.0 | 380.0 | 6.16× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 300.0 | 6.17× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 14,652.8 | 2,371.8 | 6.18× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 44,150.0 | 7,126.5 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,474.2 | 557.8 | 6.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,189.1 | 510.9 | 6.24× faster |
| random.randint | 1,024 elements | 8,066.3 | 1,287.7 | 6.26× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,640.0 | 420.0 | 6.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,200.0 | 350.0 | 6.29× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 187,140.5 | 29,737.0 | 6.29× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,826.8 | 925.7 | 6.29× faster |
| bincount | 1,024 elements | 1,569.3 | 249.3 | 6.30× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 469.5 | 74.5 | 6.30× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,512.0 | 29,697.0 | 6.31× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 188,068.5 | 29,760.5 | 6.32× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,621.3 | 29,656.7 | 6.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,229.5 | 29,561.5 | 6.33× faster |
| isneginf | 1,024 elements | 1,338.0 | 211.3 | 6.33× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,345.0 | 370.0 | 6.34× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,156.5 | 29,519.2 | 6.34× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 188,054.3 | 29,657.2 | 6.34× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,080.0 | 170.0 | 6.35× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 187,249.0 | 29,417.0 | 6.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 800.0 | 6.37× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 470.3 | 73.7 | 6.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,600.0 | 250.0 | 6.40× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 410,824.3 | 64,169.3 | 6.40× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,315.7 | 976.7 | 6.47× faster |
| ones like | 3 elements | 836.5 | 128.8 | 6.50× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,883.8 | 905.5 | 6.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,300.0 | 200.0 | 6.50× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 270,290.7 | 41,261.2 | 6.55× faster |
| cumsum | 3 elements | 923.5 | 140.3 | 6.58× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 375.8 | 57.0 | 6.59× faster |
| Arguments: interp period | 8 elements | 6,046.0 | 916.0 | 6.60× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 535,330.8 | 81,013.3 | 6.61× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 178,910.0 | 27,036.8 | 6.62× faster |
| ones | 3 elements | 586.6 | 88.5 | 6.63× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,650.0 | 700.0 | 6.64× faster |
| Arguments: take clip | 512 × 3, float64 | 3,730.0 | 560.0 | 6.66× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 375.0 | 56.3 | 6.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,183.2 | 477.0 | 6.67× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 162,344.5 | 24,220.3 | 6.70× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,865.0 | 2,365.0 | 6.71× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,134.0 | 169.0 | 6.71× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 178,758.0 | 26,558.5 | 6.73× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,463.5 | 810.7 | 6.74× faster |
| Arguments: sort descending | 512 × 3, float64 | 8,290.0 | 1,230.0 | 6.74× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,230.0 | 1,220.0 | 6.75× faster |
| diagflat | 32 elements | 2,778.0 | 410.7 | 6.76× faster |
| outer | 3 elements | 1,213.2 | 178.5 | 6.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,593.4 | 527.0 | 6.82× faster |
| Output reuse: round | 8 × 3, float64 | 591.7 | 86.8 | 6.82× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 384.4 | 56.3 | 6.83× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,581.5 | 29,183.0 | 6.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,150.0 | 600.0 | 6.92× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,876.7 | 29,131.5 | 6.93× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 630,645.5 | 90,954.2 | 6.93× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,294.7 | 186.5 | 6.94× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,533.3 | 220.7 | 6.95× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 446,810.7 | 64,103.3 | 6.97× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 279,997.3 | 40,050.2 | 6.99× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,200.0 | 600.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 300.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,400.0 | 200.0 | 7.00× faster |
| Output reuse: radians | 512 × 3, float64 | 1,612.0 | 229.5 | 7.02× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 566.2 | 80.5 | 7.03× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,591.0 | 28,628.3 | 7.04× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 201,537.5 | 28,509.0 | 7.07× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 651,515.5 | 92,040.8 | 7.08× faster |
| Output reuse: sum | 8 × 3, float64 | 1,172.8 | 165.5 | 7.09× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 14,045.0 | 1,981.2 | 7.09× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,490.5 | 773.7 | 7.10× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,832.0 | 258.0 | 7.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 450.0 | 7.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 449.9 | 7.11× faster |
| random.uniform | 3 elements | 1,229.5 | 172.7 | 7.12× faster |
| tile | 1,024 elements | 2,253.0 | 316.5 | 7.12× faster |
| hstack | 3 elements | 1,010.7 | 140.7 | 7.19× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 49,054.3 | 6,800.7 | 7.21× faster |
| Output reuse: prod | 8 × 3, float64 | 1,119.7 | 155.0 | 7.22× faster |
| Arguments: index memoryview | 8 × 3, float64 | 932.0 | 129.0 | 7.22× faster |
| clip | 3 elements | 1,227.0 | 169.5 | 7.24× faster |
| squared length | 3 elements | 448.5 | 61.9 | 7.24× faster |
| mean | 1,024 elements | 1,900.8 | 262.5 | 7.24× faster |
| 3D vector squared length | pre-existing rows | 449.8 | 62.1 | 7.24× faster |
| isneginf | 3 elements | 947.5 | 130.3 | 7.27× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,840.0 | 390.0 | 7.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| prod | 3 elements | 945.7 | 129.8 | 7.29× faster |
| interp.periodic | 3 elements | 5,994.7 | 821.0 | 7.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,569.1 | 488.7 | 7.30× faster |
| any | 3 elements | 1,230.8 | 168.3 | 7.32× faster |
| unique: return index | 8 elements | 2,865.0 | 390.0 | 7.35× faster |
| Output reuse: logical and | 8 × 3, float64 | 914.7 | 124.5 | 7.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,606.2 | 353.5 | 7.37× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,245.7 | 168.5 | 7.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| sort | 64 × 64, bool, strided axis 0 | 29,766.0 | 4,011.2 | 7.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,199.9 | 700.0 | 7.43× faster |
| 2D vector squared length | pre-existing rows | 449.2 | 60.4 | 7.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 200.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 200.0 | 7.50× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 140.0 | 7.57× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,150.0 | 1,600.0 | 7.59× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 487,083.5 | 64,127.3 | 7.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,315.0 | 172.2 | 7.63× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 919.0 | 120.3 | 7.64× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,675.0 | 350.0 | 7.64× faster |
| cumprod | 3 elements | 855.4 | 111.4 | 7.68× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,237.2 | 160.7 | 7.70× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 177,915.0 | 23,114.7 | 7.70× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,550.0 | 200.0 | 7.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| zeros like | 3 elements | 728.0 | 93.9 | 7.76× faster |
| isposinf | 1,024 elements | 1,685.8 | 216.0 | 7.80× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,207.8 | 22,722.5 | 7.84× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,200.0 | 1,550.0 | 7.87× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,125.8 | 142.7 | 7.89× faster |
| var | 1,024 elements | 5,837.5 | 738.2 | 7.91× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,525.0 | 2,720.0 | 7.91× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 453,318.5 | 57,090.5 | 7.94× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,350.0 | 170.0 | 7.94× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 638,922.5 | 80,435.0 | 7.94× faster |
| ptp | 3 elements | 1,508.2 | 189.3 | 7.97× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,030.0 | 380.0 | 7.97× faster |
| indices | 2 × 2 | 1,654.0 | 207.0 | 7.99× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,199.9 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,128.3 | 141.0 | 8.00× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,131.7 | 141.0 | 8.03× faster |
| linspace: dtype=int64 | 8 samples | 3,380.0 | 420.0 | 8.05× faster |
| diagflat | 3 elements | 2,494.7 | 309.8 | 8.05× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,352.0 | 167.8 | 8.06× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,660.0 | 330.0 | 8.06× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 345,689.0 | 42,816.5 | 8.07× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 346,577.8 | 42,841.5 | 8.09× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 658,385.2 | 81,124.0 | 8.12× faster |
| Output reuse: logical or | 8 × 3, float64 | 909.0 | 111.7 | 8.13× faster |
| std | 1,024 elements | 6,249.7 | 763.7 | 8.18× faster |
| linspace: dtype=float64 | 8 samples | 2,950.0 | 360.0 | 8.19× faster |
| Arguments: unique options | 512 elements | 21,180.0 | 2,580.0 | 8.21× faster |
| Output reuse: logical xor | 8 × 3, float64 | 908.5 | 110.5 | 8.22× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,354.2 | 285.5 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,299.9 | 400.0 | 8.25× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 470,680.5 | 56,961.5 | 8.26× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 661,457.5 | 79,939.3 | 8.27× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,552.0 | 21,452.0 | 8.32× faster |
| Output reuse: any | 8 × 3, float64 | 1,179.0 | 141.0 | 8.36× faster |
| Output reuse: all | 8 × 3, float64 | 1,173.3 | 139.7 | 8.40× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 178,472.7 | 21,214.5 | 8.41× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,071.7 | 21,160.7 | 8.42× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,286.5 | 271.5 | 8.42× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,002.8 | 21,127.0 | 8.43× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 150.0 | 8.47× faster |
| isposinf | 3 elements | 1,160.0 | 136.0 | 8.53× faster |
| Output reuse: take | 8 × 3, float64 | 1,038.7 | 121.5 | 8.55× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,018.0 | 20,567.8 | 8.66× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,627.0 | 187.7 | 8.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| sum | 128 values, packed bool | 1,295.8 | 149.5 | 8.67× faster |
| Arguments: take wrap | 512 × 3, float64 | 4,770.0 | 550.0 | 8.67× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 555,917.3 | 63,989.7 | 8.69× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 178,388.0 | 20,487.8 | 8.71× faster |
| Array method: all | 3 elements | 687.1 | 78.6 | 8.74× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 179,172.0 | 20,487.8 | 8.75× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 374,677.5 | 42,834.3 | 8.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,420.0 | 1,530.0 | 8.77× faster |
| linspace: dtype=bool | 8 samples | 3,165.0 | 360.0 | 8.79× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 377,214.8 | 42,822.7 | 8.81× faster |
| amax | 3 elements | 876.8 | 99.5 | 8.81× faster |
| amin | 3 elements | 877.7 | 98.9 | 8.87× faster |
| squared length | 16,384 values, stepped bool | 5,094.5 | 569.7 | 8.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.1 | 800.0 | 9.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,071.0 | 118.5 | 9.04× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 10,713.5 | 1,182.7 | 9.06× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,624.0 | 179.2 | 9.06× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,721.5 | 189.1 | 9.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,723.0 | 189.1 | 9.11× faster |
| Output reuse: take | 512 × 3, float64 | 3,463.3 | 375.2 | 9.23× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,128.2 | 121.5 | 9.29× faster |
| roll | 1,024 elements | 4,024.0 | 430.0 | 9.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 500.0 | 9.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 500.0 | 9.40× faster |
| linspace: retstep=True | 8 samples | 2,730.0 | 290.0 | 9.41× faster |
| linspace | 1,024 elements | 3,346.6 | 352.9 | 9.48× faster |
| 3D vector squared distance | pre-existing rows | 714.1 | 74.9 | 9.54× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,345.5 | 140.7 | 9.56× faster |
| squared distance | 3 elements | 720.4 | 75.3 | 9.56× faster |
| sum | 3 elements | 899.3 | 93.5 | 9.61× faster |
| linspace: endpoint=False | 8 samples | 2,550.0 | 265.0 | 9.62× faster |
| Output reuse: any | 512 × 3, float64 | 4,290.5 | 443.0 | 9.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.1 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.1 | 700.0 | 9.71× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 14,447.5 | 1,486.0 | 9.72× faster |
| any | 1,024 elements | 1,675.0 | 172.0 | 9.74× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,791.2 | 183.5 | 9.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,850.0 | 700.0 | 9.79× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,360.0 | 240.0 | 9.83× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,365.0 | 240.0 | 9.85× faster |
| 2D vector squared distance | pre-existing rows | 716.2 | 72.1 | 9.93× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,380.0 | 340.0 | 9.94× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,065.5 | 207.3 | 9.97× faster |
| 3D vector distance | pre-existing rows | 1,141.0 | 114.2 | 9.99× faster |
| Output reuse: clip | 8 × 3, float64 | 1,265.0 | 125.8 | 10.06× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,691.0 | 167.2 | 10.11× faster |
| distance | 3 elements | 1,135.9 | 112.2 | 10.12× faster |
| 2D vector distance | pre-existing rows | 1,139.7 | 111.6 | 10.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.1 | 700.0 | 10.29× faster |
| random.randint | 3 elements | 2,443.2 | 237.2 | 10.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,299.9 | 700.0 | 10.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,299.9 | 700.0 | 10.43× faster |
| linalg.norm | 3 elements | 817.4 | 78.1 | 10.47× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,787.2 | 170.0 | 10.51× faster |
| 3D vector length (norm) | pre-existing rows | 821.5 | 78.0 | 10.54× faster |
| all | 3 elements | 1,093.3 | 103.6 | 10.55× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 15,951.8 | 1,508.2 | 10.58× faster |
| Output reuse: all | 512 × 3, float64 | 4,656.2 | 440.0 | 10.58× faster |
| determinant | 3 × 3 | 1,461.4 | 136.7 | 10.69× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,783.3 | 166.7 | 10.69× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 345,736.7 | 32,199.3 | 10.74× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,768.0 | 164.5 | 10.75× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 347,272.3 | 32,257.2 | 10.77× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,736.0 | 161.2 | 10.77× faster |
| 2D vector length (norm) | pre-existing rows | 823.8 | 76.1 | 10.82× faster |
| Output reuse: isneginf | 8 × 3, float64 | 866.5 | 80.0 | 10.83× faster |
| linalg.det | 3 × 3 | 1,486.2 | 136.4 | 10.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,810.0 | 1,170.0 | 10.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.1 | 600.0 | 11.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.4 | 207.0 | 11.07× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,303.9 | 207.0 | 11.13× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,388.8 | 124.8 | 11.13× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,577.5 | 140.7 | 11.21× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,550.0 | 1,115.0 | 11.26× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,515.0 | 1,110.0 | 11.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,400.0 | 300.0 | 11.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,400.0 | 300.0 | 11.33× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,513.8 | 1,102.5 | 11.35× faster |
| mean | 3 elements | 1,676.5 | 146.5 | 11.44× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,105.0 | 700.0 | 11.58× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,040.7 | 432.2 | 11.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,499.9 | 300.0 | 11.67× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 13,030.0 | 1,110.0 | 11.74× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 140.0 | 11.79× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,277.3 | 940.5 | 11.99× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 300.0 | 12.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 300.0 | 12.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 300.0 | 12.00× faster |
| tile | 3 elements | 1,761.0 | 144.5 | 12.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 300.0 | 12.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 300.0 | 12.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,174.2 | 175.8 | 12.37× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,117.8 | 168.3 | 12.59× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,891.0 | 229.0 | 12.62× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,800.0 | 2,110.0 | 12.70× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,947.7 | 153.1 | 12.72× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,780.0 | 2,100.0 | 12.75× faster |
| argwhere | 3 elements | 1,403.8 | 109.7 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 500.0 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 500.0 | 12.80× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,874.7 | 145.5 | 12.88× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,262.5 | 175.2 | 12.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 200.0 | 13.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,130.0 | 2,080.0 | 13.04× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,930.0 | 910.0 | 13.11× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 206,679.5 | 15,698.8 | 13.17× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,175.0 | 2,060.0 | 13.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,024.6 | 153.1 | 13.22× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 107,355.7 | 8,096.0 | 13.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 500.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.1 | 500.0 | 13.60× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,045.0 | 150.0 | 13.63× faster |
| Output reuse: mean | 8 × 3, float64 | 2,270.0 | 166.3 | 13.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,850.0 | 500.0 | 13.70× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,089.0 | 79.3 | 13.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,899.9 | 500.0 | 13.80× faster |
| unique: return counts | 8 elements | 5,065.0 | 365.0 | 13.88× faster |
| normalize | 3 elements | 1,279.8 | 91.9 | 13.93× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,650.0 | 400.0 | 14.12× faster |
| 3D vector normalization | pre-existing rows | 1,316.1 | 91.9 | 14.31× faster |
| Output reuse: var | 8 × 3, float64 | 5,388.2 | 375.7 | 14.34× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 294,914.0 | 20,548.5 | 14.35× faster |
| roll | 3 elements | 3,632.7 | 252.8 | 14.37× faster |
| 2D vector normalization | pre-existing rows | 1,320.0 | 90.7 | 14.55× faster |
| nanmax | 3 elements, finite/NaN | 1,770.3 | 120.5 | 14.69× faster |
| nanmin | 3 elements, finite/NaN | 1,765.8 | 120.0 | 14.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 30,322.2 | 2,049.7 | 14.79× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 55,047.3 | 3,715.0 | 14.82× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,755.0 | 590.0 | 14.84× faster |
| linspace | 3 elements | 2,615.7 | 176.1 | 14.86× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,000.0 | 400.0 | 15.00× faster |
| random.seed | seed value | 1,442.0 | 95.8 | 15.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,458.6 | 162.5 | 15.13× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,650.0 | 1,950.0 | 15.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,099.9 | 400.0 | 15.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,403.0 | 476.5 | 15.54× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,250.0 | 400.0 | 15.62× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,130.0 | 1,600.0 | 15.71× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,985.0 | 1,590.0 | 15.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 21,498.5 | 1,362.7 | 15.78× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,320.0 | 1,920.0 | 15.79× faster |
| Output reuse: std | 8 × 3, float64 | 5,718.2 | 360.3 | 15.87× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,707.5 | 168.5 | 16.07× faster |
| Array protocol: contains | 3 int64 elements | 976.7 | 60.8 | 16.07× faster |
| coplanar: integer points | 576 elements | 18,664.0 | 1,142.7 | 16.33× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,480.0 | 1,550.0 | 16.44× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,600.1 | 400.0 | 16.50× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 25,386.5 | 1,538.5 | 16.50× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,685.0 | 1,550.0 | 16.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,581.3 | 153.9 | 16.77× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,300.0 | 1,970.0 | 16.90× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,450.0 | 440.0 | 16.93× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,730.0 | 1,935.0 | 17.43× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 26,462.5 | 1,486.8 | 17.80× faster |
| Arguments: unique equal nan | 8 elements | 4,838.3 | 268.0 | 18.05× faster |
| Arguments: unique options | 8 elements | 8,430.3 | 458.0 | 18.41× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,920.7 | 208.3 | 18.83× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,524.5 | 286.0 | 19.32× faster |
| nansum | 3 elements, finite/NaN | 2,366.2 | 121.7 | 19.44× faster |
| Arguments: var correction | 8 × 3, float64 | 5,520.8 | 280.3 | 19.70× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,911.0 | 198.0 | 19.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,496.8 | 120.8 | 20.68× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 41,146.0 | 1,980.8 | 20.77× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 35,957.3 | 1,694.0 | 21.23× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,281.8 | 1,882.3 | 21.40× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,982.5 | 1,908.5 | 21.47× faster |
| sum | 16,384 values, packed bool | 5,991.8 | 271.5 | 22.07× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,501.5 | 247.3 | 22.25× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,084.0 | 802.2 | 22.54× faster |
| unique: return counts | 512 elements | 7,440.0 | 330.0 | 22.55× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 40,577.2 | 1,794.7 | 22.61× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,906.8 | 256.8 | 23.01× faster |
| Arguments: std correction | 8 × 3, float64 | 5,877.0 | 250.8 | 23.44× faster |
| unique | 3 elements | 3,900.0 | 165.5 | 23.56× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,835.0 | 247.0 | 23.62× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,267.0 | 442.5 | 25.46× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 31,903.7 | 1,252.0 | 25.48× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,606.7 | 947.5 | 25.97× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 31,962.3 | 1,225.5 | 26.08× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 31,092.5 | 1,124.3 | 27.66× faster |
| unique | 1,024 elements | 12,523.0 | 420.2 | 29.80× faster |
| isclose | 3 elements | 8,335.5 | 255.8 | 32.59× faster |
| unique: axis=0, return counts | 512 × 2 | 136,625.0 | 4,190.0 | 32.61× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,705.3 | 532.2 | 33.26× faster |
| std | 3 elements | 5,275.8 | 156.0 | 33.82× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,160.0 | 4,435.0 | 34.76× faster |
| unique: axis=0, return index | 512 × 2 | 145,825.0 | 4,140.0 | 35.22× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,155.0 | 5,310.0 | 35.25× faster |
| unique: axis=0, return index | 8 × 2 | 14,465.0 | 390.0 | 37.09× faster |
| var | 3 elements | 4,947.7 | 130.3 | 37.99× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,320.0 | 530.0 | 38.34× faster |
| unique: axis=0, return counts | 8 × 2 | 16,470.0 | 400.0 | 41.18× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 68,465.3 | 1,546.3 | 44.28× faster |
| allclose | 3 elements | 9,472.2 | 179.0 | 52.92× faster |
| 3D vector cross product | pre-existing rows | 9,997.0 | 97.0 | 103.05× faster |
| cross | 3 elements | 10,065.0 | 96.8 | 104.03× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 23,387.7 | 193.5 | 120.87× faster |
| Array protocol: repr | 3 int64 elements | 11,374.5 | 87.7 | 129.69× faster |
| coplanar | 4 points | 12,725.0 | 68.0 | 187.13× faster |
| coplanar | 1,024 points | 799,709.2 | 993.7 | 804.74× faster |
| get vector math | Python setting | — | 54.7 | — |
| set vector math | Python setting | — | 53.9 | — |
| vector math | Python setting | — | 831.1 | — |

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
