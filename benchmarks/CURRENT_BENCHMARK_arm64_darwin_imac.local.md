# nvarray full benchmark (arm64, darwin)

**Run started** 2026-12-21 23:21 MST on **imac.local**

Transcendental math: **scalar default**

**5813 benchmark measurements** · **2905 NumPy comparisons**

nvarray faster than NumPy: **2892/2905**
Output reuse at or above 2.0× NumPy: **725/854**
Median nvarray vs NumPy: **3.62× faster** · Average nvarray vs NumPy: **5.68× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| mean: empty rows **NumPy wins** | 10,000 elements | 6,312.3 | 24,616.4 | 3.90× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,132.7 | 9,876.5 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 682.5 | 736.2 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 694.0 | 713.1 | 1.03× slower |
| power **NumPy wins** | 1,024 elements | 7,686.1 | 7,786.0 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,686.1 | 7,785.9 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.4 | 59.8 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 60.2 | 60.4 | 1.00× slower |
| asarray **NumPy wins** | 1,024 elements | 60.1 | 60.3 | 1.00× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 60.1 | 60.3 | 1.00× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 415.8 | 417.2 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 38.0 | 38.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 38.0 | 38.0 | 1.00× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 15,428.2 | 15,412.8 | 1.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,250.0 | 13,208.0 | 1.00× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,701.0 | 6,656.5 | 1.01× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,964.4 | 9,888.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 11,708.9 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,104.5 | 21,854.5 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 13,167.0 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,618.0 | 10,470.9 | 1.01× faster |
| arctan2 | 1,024 elements | 6,833.3 | 6,734.2 | 1.01× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 27,925.4 | 27,462.1 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 12,040.8 | 11,807.1 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,291.0 | 21,854.5 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 9,917.0 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 6,607.9 | 6,469.8 | 1.02× faster |
| arcsinh | 1,024 elements | 7,279.5 | 7,100.1 | 1.03× faster |
| arcsin | 1,024 elements | 4,523.0 | 4,405.6 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,167.7 | 6,005.2 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 9,672.5 | 9,417.5 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,870.0 | 7,655.2 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,709.0 | 12,354.5 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,459.0 | 13,083.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 13,187.5 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,458.5 | 12,083.1 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 217.8 | 211.2 | 1.03× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 5,422.2 | 5,233.3 | 1.04× faster |
| log1p | 1,024 elements | 4,589.5 | 4,424.6 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 11,687.5 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.5 | 9,208.0 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,374.9 | 9,958.0 | 1.04× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,652.7 | 9,256.9 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,395.5 | 9,959.0 | 1.04× faster |
| arccos | 1,024 elements | 4,178.8 | 3,996.1 | 1.05× faster |
| Array method: reshape | 1,024 elements | 143.7 | 137.0 | 1.05× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,780.2 | 5,509.8 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,374.9 | 8,917.1 | 1.05× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 8,017.9 | 7,625.6 | 1.05× faster |
| tan | 1,024 elements | 3,567.3 | 3,380.3 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.1 | 7,209.0 | 1.06× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,607.5 | 6,225.6 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,145.5 | 8,584.0 | 1.07× faster |
| sinh | 1,024 elements | 3,503.3 | 3,282.6 | 1.07× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,788.1 | 6,347.5 | 1.07× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,917.2 | 3,660.1 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 204.0 | 190.5 | 1.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.5 | 8,792.0 | 1.07× faster |
| arctan | 1,024 elements | 3,990.5 | 3,720.2 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 5,146.6 | 4,781.1 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,375.0 | 6,833.0 | 1.08× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,699.0 | 4,334.3 | 1.08× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,657.2 | 4,291.1 | 1.09× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| exp | 1,024 elements | 2,757.2 | 2,531.8 | 1.09× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,651.9 | 4,270.0 | 1.09× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 10,561.9 | 9,682.5 | 1.09× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,092.7 | 999.5 | 1.09× faster |
| log10 | 1,024 elements | 3,582.0 | 3,276.1 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,666.0 | 8,812.5 | 1.10× faster |
| log2 | 1,024 elements | 3,310.2 | 3,005.4 | 1.10× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,094.7 | 993.9 | 1.10× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,086.9 | 985.6 | 1.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,499.9 | 1.10× faster |
| log | 1,024 elements | 3,254.0 | 2,949.5 | 1.10× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,475.2 | 4,046.3 | 1.11× faster |
| Array method: tolist | 3 elements | 110.3 | 99.6 | 1.11× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 1,389.6 | 1,252.7 | 1.11× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 4,595.3 | 4,139.8 | 1.11× faster |
| expm1 | 1,024 elements | 3,240.4 | 2,918.1 | 1.11× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,080.0 | 971.7 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,118.8 | 10,896.3 | 1.11× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,093.1 | 980.9 | 1.11× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,680.0 | 2,402.9 | 1.12× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,079.6 | 967.0 | 1.12× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 937.5 | 833.1 | 1.13× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 3,729.7 | 3,308.1 | 1.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,977.5 | 1,753.6 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,481.4 | 57,977.5 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 51,711.1 | 45,729.0 | 1.13× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,562.7 | 3,140.7 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 59,794.3 | 52,571.8 | 1.14× faster |
| sin | 1,024 elements | 2,776.7 | 2,427.3 | 1.14× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,312.5 | 5,498.2 | 1.15× faster |
| Array method: transpose | 1,024 elements | 152.7 | 132.8 | 1.15× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,839.4 | 2,464.8 | 1.15× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 6,542.0 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| cos | 1,024 elements | 2,855.1 | 2,460.2 | 1.16× faster |
| sin out **Below 2.0×** | 512 elements | 1,775.0 | 1,525.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,352.8 | 38,003.6 | 1.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.1 | 500.0 | 1.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,051.1 | 1,738.9 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,788.4 | 5,736.8 | 1.18× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 458.0 | 1.18× faster |
| Array method: transpose | 3 elements | 154.9 | 130.5 | 1.19× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,792.0 | 6,437.5 | 1.21× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 3,720.6 | 3,072.8 | 1.21× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,108.3 | 89,101.5 | 1.21× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,257.7 | 1,035.1 | 1.22× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,256.5 | 88,731.7 | 1.22× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 15,026.3 | 12,278.0 | 1.22× faster |
| arange: integer step | 10,000 elements | 1,749.4 | 1,424.0 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 542.0 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.7 | 81.7 | 1.23× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,136.6 | 15,486.7 | 1.24× faster |
| Arguments: array copy | 8 × 3, float64 | 102.1 | 82.3 | 1.24× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,854.4 | 11,149.1 | 1.24× faster |
| Array method: reshape | 3 elements | 143.8 | 115.7 | 1.24× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 520.5 | 417.0 | 1.25× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 14,015.3 | 11,092.9 | 1.26× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 91.7 | 1.27× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,560.4 | 2,791.7 | 1.28× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,558.3 | 2,783.9 | 1.28× faster |
| Array method: tolist.rows | 3 × 3 float64 | 174.1 | 135.3 | 1.29× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 712.1 | 550.2 | 1.29× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 380.5 | 293.9 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.4 | 416.0 | 1.30× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,734.8 | 115,447.5 | 1.31× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,282.9 | 115,322.4 | 1.31× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 364.7 | 277.9 | 1.31× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,898.0 | 114,407.7 | 1.32× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 387.1 | 293.3 | 1.32× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,594.0 | 1,204.2 | 1.32× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,975.1 | 8,281.4 | 1.33× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,490.2 | 114,284.6 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.1 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 109.3 | 81.2 | 1.34× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 136.9 | 100.8 | 1.36× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 381.7 | 280.6 | 1.36× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 459.0 | 1.36× faster |
| Array method: ravel | 3 elements | 97.8 | 71.5 | 1.37× faster |
| Array method: ravel | 1,024 elements | 97.8 | 71.5 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.9 | 332.9 | 1.38× faster |
| zeros | 1,024 elements | 244.7 | 176.7 | 1.39× faster |
| float64 | scalar 1,024 | 86.7 | 62.0 | 1.40× faster |
| float64 | scalar 3 | 86.7 | 61.9 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,167.1 | 833.0 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,486.6 | 1,060.6 | 1.40× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,925.7 | 4,207.8 | 1.41× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,797.3 | 7,652.7 | 1.41× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 301.7 | 212.3 | 1.42× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 328.8 | 230.2 | 1.43× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,463.6 | 105,969.3 | 1.43× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,935.8 | 4,141.6 | 1.43× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,914.2 | 4,114.0 | 1.44× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,075.3 | 4,212.2 | 1.44× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 297.7 | 205.7 | 1.45× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,395.9 | 4,414.6 | 1.45× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,119.3 | 4,219.8 | 1.45× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,962.3 | 4,108.7 | 1.45× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,871.7 | 6,113.5 | 1.45× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,091.2 | 4,183.0 | 1.46× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,551.3 | 5,870.2 | 1.46× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,554.0 | 2,438.9 | 1.46× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,411.1 | 4,397.9 | 1.46× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,601.1 | 5,899.3 | 1.46× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 6,006.1 | 4,113.6 | 1.46× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,138.8 | 4,196.2 | 1.46× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,526.0 | 5,784.4 | 1.47× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,643.4 | 5,863.0 | 1.47× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,744.4 | 5,924.0 | 1.48× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,715.6 | 5,889.8 | 1.48× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,718.5 | 5,875.9 | 1.48× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,654.6 | 102,069.2 | 1.49× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,662.3 | 5,825.2 | 1.49× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 282.0 | 189.0 | 1.49× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,788.6 | 5,875.1 | 1.50× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,518.0 | 1,683.1 | 1.50× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,803.8 | 5,880.2 | 1.50× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,837.5 | 5,900.2 | 1.50× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,797.3 | 5,870.5 | 1.50× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,776.4 | 5,849.9 | 1.50× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,842.7 | 5,879.2 | 1.50× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,832.3 | 5,864.5 | 1.51× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 332.1 | 220.4 | 1.51× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 285.7 | 189.3 | 1.51× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,855.2 | 5,845.8 | 1.51× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 325.4 | 214.2 | 1.52× faster |
| sqrt | 1,024 elements | 600.7 | 393.9 | 1.52× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,436.6 | 4,212.8 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,630.0 | 1,065.4 | 1.53× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,450.5 | 4,209.8 | 1.53× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,458.5 | 6,121.0 | 1.55× faster |
| nvarray | 1,024 elements | 246.2 | 159.0 | 1.55× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 562.5 | 1.56× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 268.6 | 172.4 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,656.9 | 1,058.6 | 1.57× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,638.5 | 1,683.2 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 292.1 | 1.57× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 282.7 | 179.7 | 1.57× faster |
| sqrt out **Below 2.0×** | 512 elements | 420.8 | 266.6 | 1.58× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 256.8 | 162.7 | 1.58× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 330.1 | 209.2 | 1.58× faster |
| iterable | 3 elements | 92.4 | 58.4 | 1.58× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 276.8 | 174.6 | 1.59× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 287.1 | 180.6 | 1.59× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 268.3 | 167.3 | 1.60× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 318.4 | 198.4 | 1.60× faster |
| iterable | 1,024 elements | 93.4 | 58.1 | 1.61× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 1,548.7 | 962.7 | 1.61× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,771.7 | 7,887.0 | 1.62× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 316.9 | 194.8 | 1.63× faster |
| maximum | 1,024 elements | 501.8 | 307.1 | 1.63× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 458.0 | 1.64× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 277.1 | 167.9 | 1.65× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.1 | 500.0 | 1.67× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 627,249.7 | 376,103.7 | 1.67× faster |
| minimum | 1,024 elements | 502.2 | 301.1 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 834.0 | 500.0 | 1.67× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,300.8 | 1,974.6 | 1.67× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 11,267.7 | 6,737.0 | 1.67× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 629,972.7 | 376,543.7 | 1.67× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,387.1 | 829.1 | 1.67× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,290.8 | 1,958.5 | 1.68× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 629,986.3 | 374,109.6 | 1.68× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 630,462.0 | 371,663.6 | 1.70× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,385.1 | 3,156.5 | 1.71× faster |
| empty | 1,024 elements | 149.9 | 87.8 | 1.71× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,636.6 | 1,535.8 | 1.72× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,638.9 | 1,535.3 | 1.72× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 283.1 | 164.4 | 1.72× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,471.8 | 1,431.7 | 1.73× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 791.0 | 458.0 | 1.73× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,523.3 | 5,512.4 | 1.73× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 458.0 | 1.73× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 289.9 | 167.4 | 1.73× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 289.9 | 167.3 | 1.73× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,549.6 | 5,506.5 | 1.73× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,349.6 | 776.5 | 1.74× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,549.1 | 5,493.5 | 1.74× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,552.7 | 5,494.6 | 1.74× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,000.9 | 572.9 | 1.75× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,705.6 | 15,856.5 | 1.75× faster |
| arange: integer step | 576 elements | 410.1 | 234.6 | 1.75× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 292.7 | 167.2 | 1.75× faster |
| Array method: flatten | 1,024 elements | 345.9 | 197.1 | 1.75× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 197,753.7 | 112,689.8 | 1.75× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 197,609.4 | 112,489.8 | 1.76× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,900.4 | 112,654.8 | 1.76× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,687.0 | 112,450.2 | 1.76× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,734.0 | 4,940.1 | 1.77× faster |
| frombuffer.writable | 3 elements | 147.0 | 83.1 | 1.77× faster |
| sin out **Below 2.0×** | 8 elements | 266.7 | 150.0 | 1.78× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,532.4 | 3,108.5 | 1.78× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 389.6 | 218.5 | 1.78× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 531.4 | 297.3 | 1.79× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.1 | 417.0 | 1.80× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,315.6 | 1,835.8 | 1.81× faster |
| empty | 3 elements | 123.5 | 68.3 | 1.81× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,795.8 | 7,046.8 | 1.82× faster |
| arange: bool | 1 elements | 191.0 | 104.8 | 1.82× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 391.0 | 214.5 | 1.82× faster |
| Array method: copy | 1,024 elements | 346.9 | 189.7 | 1.83× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 390.8 | 213.5 | 1.83× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,321.6 | 1,804.7 | 1.84× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 394.3 | 213.8 | 1.84× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,504.8 | 1,357.9 | 1.84× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 392.9 | 212.9 | 1.85× faster |
| bitwise or | 1,024 elements | 455.8 | 246.4 | 1.85× faster |
| bitwise and | 1,024 elements | 456.1 | 246.4 | 1.85× faster |
| bitwise xor | 1,024 elements | 456.4 | 246.4 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,083.0 | 584.1 | 1.85× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,518.3 | 1,358.0 | 1.85× faster |
| frombuffer.writable | 1,024 elements | 154.7 | 83.3 | 1.86× faster |
| concatenate | 1,024 elements | 703.4 | 379.0 | 1.86× faster |
| mean: empty rows | 576 elements | 3,544.3 | 1,907.2 | 1.86× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 291.9 | 156.8 | 1.86× faster |
| arange: bool | 2 elements | 196.2 | 104.9 | 1.87× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 290.7 | 155.1 | 1.87× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 292.5 | 155.9 | 1.88× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,327.0 | 1,239.2 | 1.88× faster |
| nvarray | 3 elements | 129.6 | 69.0 | 1.88× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,077.1 | 1,102.8 | 1.88× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,014.0 | 4,778.6 | 1.89× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,018.7 | 4,780.4 | 1.89× faster |
| zeros | 3 elements | 129.5 | 68.5 | 1.89× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 385.0 | 203.8 | 1.89× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 392.0 | 207.4 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,166.0 | 1.89× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 61,019.6 | 32,157.8 | 1.90× faster |
| arange: integer step float dtype | 576 elements | 489.2 | 256.9 | 1.90× faster |
| add | 1,024 elements | 463.9 | 243.1 | 1.91× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 382.0 | 199.9 | 1.91× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 829.2 | 433.3 | 1.91× faster |
| size | 1,024 elements | 145.2 | 75.7 | 1.92× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 831.3 | 433.4 | 1.92× faster |
| arcsinh | 3 elements | 258.0 | 134.1 | 1.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,167.1 | 1.93× faster |
| divide | 1,024 elements | 490.3 | 253.6 | 1.93× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,538.0 | 2,858.0 | 1.94× faster |
| true divide | 1,024 elements | 491.8 | 253.7 | 1.94× faster |
| size | 3 elements | 145.0 | 74.8 | 1.94× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 99,748.9 | 51,380.1 | 1.94× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 470.5 | 242.2 | 1.94× faster |
| right shift | 1,024 elements | 495.6 | 254.6 | 1.95× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 308.3 | 1.95× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 470.7 | 241.9 | 1.95× faster |
| subtract | 1,024 elements | 462.4 | 236.9 | 1.95× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 406.1 | 207.9 | 1.95× faster |
| operator.xor | 1,024 elements | 473.2 | 242.1 | 1.95× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,723.5 | 1,392.6 | 1.96× faster |
| arcsin | 3 elements | 246.1 | 125.5 | 1.96× faster |
| left shift | 1,024 elements | 466.7 | 234.8 | 1.99× faster |
| ndim | 1,024 elements | 120.5 | 60.6 | 1.99× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,724.4 | 1,369.6 | 1.99× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 772.7 | 388.3 | 1.99× faster |
| integer operator.matmul | 1,024 elements, int64 | 857.5 | 430.3 | 1.99× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,723.1 | 1,366.2 | 1.99× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,723.3 | 1,366.2 | 1.99× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,724.8 | 1,366.9 | 1.99× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 772.5 | 387.5 | 1.99× faster |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,724.9 | 1,366.0 | 1.99× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 265.2 | 132.9 | 2.00× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,104.2 | 1,555.0 | 2.00× faster |
| ndim | 3 elements | 120.3 | 60.2 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 750.1 | 375.1 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 1,125.0 | 2.00× faster |
| sqrt out **Below 2.0×** | 8 elements | 241.7 | 120.9 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.1 | 1,125.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.1 | 375.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 732.4 | 366.0 | 2.00× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,530.1 | 2,763.6 | 2.00× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,775.2 | 1,385.1 | 2.00× faster |
| Output reuse: divide | 512 × 3, float64 | 632.6 | 315.4 | 2.01× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 316.6 | 157.5 | 2.01× faster |
| Output reuse: sign | 512 × 3, float64 | 987.8 | 489.5 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,583.5 | 784.2 | 2.02× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 730.3 | 361.7 | 2.02× faster |
| operator.right shift | 1,024 elements | 510.9 | 252.8 | 2.02× faster |
| Output reuse: tan | 8 × 3, float64 | 276.0 | 136.6 | 2.02× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 290.0 | 142.8 | 2.03× faster |
| log1p | 3 elements | 247.1 | 121.2 | 2.04× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,516.9 | 2,706.2 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 754.2 | 369.8 | 2.04× faster |
| exp | 3 elements | 242.3 | 118.8 | 2.04× faster |
| where(condition): 2d | 512 × 2 | 4,441.6 | 2,175.0 | 2.04× faster |
| frombuffer | 1,024 elements | 165.0 | 80.7 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 852.2 | 416.6 | 2.05× faster |
| Output reuse: add | 512 × 3, float64 | 554.1 | 270.2 | 2.05× faster |
| frombuffer | 3 elements | 165.6 | 80.7 | 2.05× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 308.3 | 150.0 | 2.06× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,342.7 | 1,139.8 | 2.06× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 362.5 | 176.1 | 2.06× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,381.0 | 1,156.7 | 2.06× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 317.8 | 154.3 | 2.06× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,624.7 | 73,308.1 | 2.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,595.0 | 770.8 | 2.07× faster |
| expm1 | 3 elements | 244.3 | 118.0 | 2.07× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 908.5 | 438.2 | 2.07× faster |
| divmod | 1,024 elements | 5,266.4 | 2,538.1 | 2.07× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 860.0 | 414.2 | 2.08× faster |
| Output reuse: Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,544.6 | 24,806.5 | 2.08× faster |
| integer abs | 1,024 elements, int64 | 406.7 | 195.7 | 2.08× faster |
| Arguments: empty like shape | 8 × 3, float64 | 273.2 | 131.5 | 2.08× faster |
| nanmax | 1,024 elements, finite/NaN | 1,638.0 | 787.0 | 2.08× faster |
| square | 1,024 elements | 412.6 | 198.2 | 2.08× faster |
| nanmin | 1,024 elements, finite/NaN | 1,640.6 | 787.7 | 2.08× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 286.5 | 137.5 | 2.08× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,675.7 | 1,763.4 | 2.08× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 317.3 | 152.1 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 870.1 | 416.9 | 2.09× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.1 | 459.0 | 2.09× faster |
| arange | 1,024 elements | 433.0 | 207.3 | 2.09× faster |
| operator.left shift | 1,024 elements | 486.2 | 232.7 | 2.09× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,837.2 | 879.1 | 2.09× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,742.2 | 72,115.7 | 2.09× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 491.2 | 234.9 | 2.09× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 317.8 | 151.9 | 2.09× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,837.3 | 877.4 | 2.09× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,710.8 | 24,674.2 | 2.10× faster |
| arctan | 3 elements | 246.5 | 117.5 | 2.10× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,462.4 | 1,173.2 | 2.10× faster |
| integer negative | 1,024 elements, int64 | 409.8 | 194.8 | 2.10× faster |
| sinh | 3 elements | 244.9 | 116.4 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 574.5 | 272.3 | 2.11× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,382.5 | 1,126.5 | 2.12× faster |
| log | 3 elements | 243.5 | 115.1 | 2.12× faster |
| log2 | 3 elements | 244.5 | 115.5 | 2.12× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 574.2 | 271.3 | 2.12× faster |
| log10 | 3 elements | 244.5 | 115.4 | 2.12× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 320,527.9 | 151,130.4 | 2.12× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 330.9 | 155.9 | 2.12× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 709.0 | 334.0 | 2.12× faster |
| reshape | 1,024 elements | 416.1 | 195.9 | 2.12× faster |
| invert | 1,024 elements | 406.6 | 191.4 | 2.12× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 333.1 | 2.13× faster |
| abs | 1,024 elements | 413.0 | 194.2 | 2.13× faster |
| multiply | 1,024 elements | 460.5 | 216.5 | 2.13× faster |
| integer absolute | 1,024 elements, int64 | 410.3 | 192.5 | 2.13× faster |
| integer add | 1,024 elements, int64 | 455.7 | 213.5 | 2.13× faster |
| trunc | 1,024 elements | 412.8 | 193.3 | 2.14× faster |
| absolute | 1,024 elements | 411.7 | 192.6 | 2.14× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,106.7 | 1,920.2 | 2.14× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,392.4 | 1,117.1 | 2.14× faster |
| bitwise not | 1,024 elements | 410.2 | 191.4 | 2.14× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 784.8 | 364.4 | 2.15× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 327.4 | 152.0 | 2.15× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 685.2 | 317.9 | 2.16× faster |
| unravel index | 1,024 elements | 1,884.1 | 872.8 | 2.16× faster |
| ceil | 1,024 elements | 410.8 | 190.1 | 2.16× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,969.0 | 69,852.0 | 2.16× faster |
| Arguments: empty like shape | 512 × 3, float64 | 306.3 | 141.7 | 2.16× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 669.4 | 309.7 | 2.16× faster |
| Arguments: transpose axes | 512 × 3, float64 | 333.3 | 154.2 | 2.16× faster |
| empty like | 3 elements | 184.3 | 85.0 | 2.17× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 23,889.3 | 11,005.9 | 2.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 791.0 | 364.1 | 2.17× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,518.2 | 1,159.1 | 2.17× faster |
| isnan | 1,024 elements | 392.5 | 180.6 | 2.17× faster |
| integer positive | 1,024 elements, int64 | 406.7 | 187.0 | 2.17× faster |
| Array method: copy | 3 elements | 178.4 | 82.0 | 2.18× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,557.9 | 1,634.4 | 2.18× faster |
| Output reuse: floor divide | 8 × 3, float64 | 477.4 | 219.3 | 2.18× faster |
| integer multiply | 1,024 elements, int64 | 725.4 | 333.1 | 2.18× faster |
| integer subtract | 1,024 elements, int64 | 454.1 | 208.5 | 2.18× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 323.5 | 148.4 | 2.18× faster |
| floor | 1,024 elements | 406.4 | 186.4 | 2.18× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,159.2 | 1,907.3 | 2.18× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,900.9 | 45,351.6 | 2.18× faster |
| isinf | 1,024 elements | 391.0 | 179.2 | 2.18× faster |
| bitwise invert | 1,024 elements | 409.0 | 187.2 | 2.18× faster |
| Output reuse: subtract | 512 × 3, float64 | 551.5 | 251.9 | 2.19× faster |
| negative | 1,024 elements | 421.9 | 192.7 | 2.19× faster |
| Output reuse: isfinite | 512 × 3, float64 | 351.5 | 160.5 | 2.19× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 359.5 | 164.1 | 2.19× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 328.7 | 150.0 | 2.19× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,385.3 | 1,088.3 | 2.19× faster |
| Output reuse: sin | 8 × 3, float64 | 264.9 | 120.8 | 2.19× faster |
| Output reuse: multiply | 512 × 3, float64 | 552.8 | 252.1 | 2.19× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 329.9 | 150.4 | 2.19× faster |
| Output reuse: sum | 512 × 3, float64 | 4,177.0 | 1,904.5 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 932.9 | 425.1 | 2.19× faster |
| Array method: flatten | 3 elements | 185.3 | 84.4 | 2.20× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,196.2 | 1,908.5 | 2.20× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 250,061.5 | 113,652.5 | 2.20× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 284.7 | 129.4 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 204.4 | 92.8 | 2.20× faster |
| Arguments: transpose axes | 8 × 3, float64 | 316.4 | 143.5 | 2.20× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 250,279.7 | 113,555.3 | 2.20× faster |
| arctan2 | 3 elements | 274.1 | 124.3 | 2.20× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,107.0 | 6,398.3 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 596.0 | 270.2 | 2.21× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,705.4 | 7,101.0 | 2.21× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 799.2 | 360.7 | 2.22× faster |
| arccos | 3 elements | 241.9 | 109.0 | 2.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 581.9 | 261.9 | 2.22× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,730.3 | 67,812.7 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 969.7 | 436.2 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,917.0 | 4,459.0 | 2.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,085.3 | 1,386.6 | 2.23× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 333.1 | 149.6 | 2.23× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,520.8 | 1,130.6 | 2.23× faster |
| Output reuse: degrees | 8 × 3, float64 | 224.2 | 100.5 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 729.7 | 327.1 | 2.23× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,660.3 | 7,020.2 | 2.23× faster |
| Array protocol: unpickle | 3 int64 elements | 1,933.3 | 865.8 | 2.23× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,269.0 | 67,696.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,979.5 | 1,333.1 | 2.24× faster |
| random.rand | 1,024 elements | 3,767.5 | 1,684.3 | 2.24× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,159.8 | 67,554.9 | 2.24× faster |
| Column-major output: add | 16 × 8, int64, transposed | 358.9 | 160.0 | 2.24× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,141.7 | 954.2 | 2.24× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,608.5 | 6,950.2 | 2.25× faster |
| fmin | 1,024 elements | 514.0 | 228.9 | 2.25× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,770.9 | 67,557.4 | 2.25× faster |
| fmax | 1,024 elements | 512.4 | 228.0 | 2.25× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,838.4 | 67,051.6 | 2.25× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,640.1 | 1,173.4 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,999.9 | 1,333.1 | 2.25× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,051.5 | 1,797.8 | 2.25× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 361.5 | 160.3 | 2.25× faster |
| Column-major output: add | 16 × 8, float64, transposed | 364.3 | 161.4 | 2.26× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 358.6 | 158.9 | 2.26× faster |
| integer operator.power | 3 elements, int64 | 274.9 | 121.7 | 2.26× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,214.5 | 1,866.0 | 2.26× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,269.2 | 1,890.2 | 2.26× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,741.6 | 1,655.4 | 2.26× faster |
| shape | 1,024 elements | 135.0 | 59.7 | 2.26× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,509.1 | 1,109.0 | 2.26× faster |
| integer maximum | 1,024 elements, int64 | 513.0 | 226.7 | 2.26× faster |
| integer minimum | 1,024 elements, int64 | 513.2 | 226.7 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,916.4 | 4,375.0 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,002.3 | 882.8 | 2.27× faster |
| Array method: astype | 3 elements | 220.3 | 97.1 | 2.27× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,914.9 | 1,724.4 | 2.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 687.2 | 302.6 | 2.27× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 689.8 | 303.7 | 2.27× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,743.7 | 1,647.6 | 2.27× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 248,249.6 | 109,245.7 | 2.27× faster |
| shape | 3 elements | 135.4 | 59.6 | 2.27× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,066.4 | 1,789.2 | 2.27× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 358.4 | 157.7 | 2.27× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,804.7 | 109,012.1 | 2.27× faster |
| concatenate | 3 elements | 395.8 | 174.1 | 2.27× faster |
| integer operator.multiply | 1,024 elements, int64 | 747.9 | 328.9 | 2.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 673.2 | 295.9 | 2.28× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 673.7 | 295.9 | 2.28× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 357.7 | 157.1 | 2.28× faster |
| integer floor divide | 1,024 elements, int64 | 1,610.0 | 706.9 | 2.28× faster |
| copysign | 3 elements | 261.2 | 114.7 | 2.28× faster |
| rint | 1,024 elements | 415.7 | 182.5 | 2.28× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,746.6 | 1,644.5 | 2.28× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 387.1 | 169.9 | 2.28× faster |
| integer equal | 1,024 elements, int64 | 438.6 | 192.3 | 2.28× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 358.0 | 156.9 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,604.5 | 4,208.0 | 2.28× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 379.3 | 166.1 | 2.28× faster |
| where(condition): 2d | 8 × 2 | 437.5 | 191.6 | 2.28× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 364.4 | 159.5 | 2.28× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,592.0 | 124,121.9 | 2.28× faster |
| integer less | 1,024 elements, int64 | 439.3 | 192.2 | 2.29× faster |
| arange: float stop | 576 elements | 492.6 | 215.4 | 2.29× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,475.9 | 123,944.6 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,625.0 | 4,207.9 | 2.29× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 359.1 | 157.0 | 2.29× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 358.2 | 156.6 | 2.29× faster |
| integer operator.add | 1,024 elements, int64 | 474.1 | 207.1 | 2.29× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 358.1 | 156.5 | 2.29× faster |
| integer less equal | 1,024 elements, int64 | 439.9 | 192.1 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.0 | 1,291.0 | 2.29× faster |
| integer operator.subtract | 1,024 elements, int64 | 469.7 | 204.9 | 2.29× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,506.4 | 1,091.1 | 2.30× faster |
| integer operator.absolute | 1,024 elements, int64 | 420.6 | 183.0 | 2.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,108.4 | 1,786.9 | 2.30× faster |
| atleast 1d | 1,024 elements | 162.7 | 70.7 | 2.30× faster |
| integer greater equal | 1,024 elements, int64 | 443.3 | 192.7 | 2.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,144.3 | 1,800.2 | 2.30× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,089.7 | 1,341.9 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 514.6 | 223.3 | 2.30× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 230,956.6 | 100,231.2 | 2.30× faster |
| where(condition): 1d | 8 elements | 268.8 | 116.6 | 2.30× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 348.0 | 150.8 | 2.31× faster |
| atleast 1d | 3 elements | 163.2 | 70.7 | 2.31× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 231,128.9 | 100,147.8 | 2.31× faster |
| integer greater | 1,024 elements, int64 | 444.1 | 192.1 | 2.31× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 590.8 | 255.5 | 2.31× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,277.3 | 40,739.2 | 2.31× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 728.2 | 314.6 | 2.31× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,369.9 | 40,757.8 | 2.32× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,661.8 | 2,012.5 | 2.32× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,720.2 | 1,174.0 | 2.32× faster |
| Column-major output: less | 16 × 8, float64, transposed | 365.1 | 157.5 | 2.32× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,243.5 | 1,830.1 | 2.32× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 365.7 | 157.7 | 2.32× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 369.5 | 159.3 | 2.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,780.5 | 103,762.5 | 2.32× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,948.5 | 103,826.0 | 2.32× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 369.4 | 159.2 | 2.32× faster |
| Output reuse: radians | 8 × 3, float64 | 223.9 | 96.5 | 2.32× faster |
| Arguments: reshape copy | 512 × 3, float64 | 918.7 | 395.8 | 2.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 976.6 | 420.6 | 2.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,012.9 | 866.9 | 2.32× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 367.4 | 158.1 | 2.32× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 329.2 | 141.6 | 2.33× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,867.1 | 1,662.4 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 614.6 | 264.2 | 2.33× faster |
| Output reuse: divmod | 8 × 3, float64 | 767.0 | 329.6 | 2.33× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,021.1 | 2,157.6 | 2.33× faster |
| isnan | 3 elements | 243.5 | 104.6 | 2.33× faster |
| in-place power | 3 elements | 290.9 | 124.9 | 2.33× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 367.1 | 157.6 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 613.9 | 263.3 | 2.33× faster |
| Output reuse: signbit | 512 × 3, float64 | 326.9 | 140.2 | 2.33× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,872.2 | 1,660.7 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 713.2 | 305.8 | 2.33× faster |
| Output reuse: isnan | 512 × 3, float64 | 369.9 | 158.5 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 628.1 | 269.2 | 2.33× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 367.7 | 157.4 | 2.34× faster |
| integer not equal | 1,024 elements, int64 | 449.0 | 192.1 | 2.34× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 242,941.0 | 103,912.5 | 2.34× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 367.8 | 157.3 | 2.34× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 242,786.7 | 103,786.1 | 2.34× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 242,988.3 | 103,859.9 | 2.34× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 242,863.5 | 103,799.5 | 2.34× faster |
| Column-major output: square | 16 × 8, float64, transposed | 332.5 | 142.1 | 2.34× faster |
| signbit | 3 elements | 236.6 | 101.0 | 2.34× faster |
| Output reuse: isinf | 512 × 3, float64 | 369.5 | 157.6 | 2.34× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,183.6 | 40,134.6 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 732.6 | 312.2 | 2.35× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 243,307.6 | 103,665.1 | 2.35× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,303.9 | 40,168.7 | 2.35× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 243,564.7 | 103,699.5 | 2.35× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 734.4 | 312.7 | 2.35× faster |
| sin | 3 elements | 241.1 | 102.5 | 2.35× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 633.0 | 269.0 | 2.35× faster |
| cos | 3 elements | 241.9 | 102.6 | 2.36× faster |
| tan | 3 elements | 241.9 | 102.6 | 2.36× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 516,308.4 | 219,010.1 | 2.36× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,032.4 | 2,131.8 | 2.36× faster |
| fmin.different | 1,024 elements | 493.5 | 208.8 | 2.36× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,786.3 | 1,601.1 | 2.36× faster |
| integer operator.negative | 1,024 elements, int64 | 428.6 | 181.2 | 2.37× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,428.4 | 5,251.3 | 2.37× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 967.7 | 408.9 | 2.37× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 621.9 | 262.7 | 2.37× faster |
| integer operator.positive | 1,024 elements, int64 | 422.5 | 178.4 | 2.37× faster |
| isinf | 3 elements | 243.5 | 102.8 | 2.37× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 11,591.7 | 4,892.9 | 2.37× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 394.7 | 166.6 | 2.37× faster |
| isfinite | 1,024 elements | 379.2 | 160.0 | 2.37× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 11,563.4 | 4,878.1 | 2.37× faster |
| fromiter | 3 elements | 356.6 | 150.4 | 2.37× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,629.0 | 4,903.5 | 2.37× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 515,473.5 | 217,279.9 | 2.37× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,623.7 | 4,898.0 | 2.37× faster |
| count nonzero | 16,384 values, packed bool | 755.5 | 318.3 | 2.37× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 11,669.3 | 4,915.1 | 2.37× faster |
| squared length | 16,384 values, packed bool | 754.9 | 317.9 | 2.37× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 11,588.3 | 4,878.3 | 2.38× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 11,582.8 | 4,872.5 | 2.38× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,637.2 | 4,894.6 | 2.38× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,654.4 | 4,898.9 | 2.38× faster |
| signbit | 1,024 elements | 362.0 | 152.1 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 705.4 | 296.2 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 778.3 | 326.8 | 2.38× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,355.4 | 1,828.2 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,979.5 | 1,250.1 | 2.38× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 515,897.9 | 216,361.1 | 2.38× faster |
| integer operator.equal | 1,024 elements, int64 | 454.4 | 190.5 | 2.39× faster |
| integer operator.less equal | 1,024 elements, int64 | 453.8 | 190.2 | 2.39× faster |
| operator.floordiv | 1,024 elements | 1,623.1 | 680.2 | 2.39× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 11,582.8 | 4,851.4 | 2.39× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 516,291.1 | 216,010.8 | 2.39× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 11,637.7 | 4,869.0 | 2.39× faster |
| operator.divmod | 1,024 elements | 2,272.0 | 950.2 | 2.39× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 335.5 | 140.2 | 2.39× faster |
| integer divmod | 1,024 elements, int64 | 2,240.9 | 935.8 | 2.39× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 11,616.1 | 4,850.9 | 2.39× faster |
| copy | 1,024 elements | 443.9 | 185.3 | 2.40× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 333.1 | 139.1 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 569.3 | 237.5 | 2.40× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 335.3 | 139.8 | 2.40× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 387.0 | 161.3 | 2.40× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 599.3 | 249.7 | 2.40× faster |
| interp.periodic | 1,024 elements | 22,148.6 | 9,225.8 | 2.40× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,037.0 | 2,097.9 | 2.40× faster |
| integer operator.less | 1,024 elements, int64 | 457.2 | 190.3 | 2.40× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,666.7 | 1,941.8 | 2.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 570.5 | 237.1 | 2.41× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 724.0 | 300.9 | 2.41× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,051.9 | 2,099.7 | 2.41× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,874.3 | 62,677.4 | 2.41× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,422.8 | 62,892.1 | 2.41× faster |
| isfinite | 3 elements | 244.3 | 101.5 | 2.41× faster |
| Array method: max | 1,024 elements | 478.8 | 198.7 | 2.41× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 782.1 | 323.9 | 2.41× faster |
| Arguments: bincount weights | 8 elements | 344.6 | 142.7 | 2.41× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 784.2 | 324.5 | 2.42× faster |
| integer operator.greater equal | 1,024 elements, int64 | 461.7 | 190.9 | 2.42× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 328.0 | 135.6 | 2.42× faster |
| isclose | 128 × 128, strided float64, broadcast column | 51,783.6 | 21,396.9 | 2.42× faster |
| Output reuse: remainder | 8 × 3, float64 | 478.2 | 197.6 | 2.42× faster |
| arange: fractional step | 576 elements | 532.8 | 220.1 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 542.2 | 223.8 | 2.42× faster |
| Array method: min | 1,024 elements | 479.4 | 197.8 | 2.42× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.7 | 233.5 | 2.43× faster |
| integer operator.greater | 1,024 elements, int64 | 461.9 | 190.3 | 2.43× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 700.4 | 288.0 | 2.43× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,727.5 | 1,532.3 | 2.43× faster |
| reshape | 3 elements | 424.9 | 174.4 | 2.44× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64, strided output | 363,214.7 | 148,975.6 | 2.44× faster |
| Arguments: interp period | 512 elements | 9,572.9 | 3,925.0 | 2.44× faster |
| Arguments: fromiter count | 8 Python integers | 431.9 | 176.9 | 2.44× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 305,660.6 | 125,103.4 | 2.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,721.0 | 1,522.9 | 2.44× faster |
| integer operator.invert | 1,024 elements, int64 | 417.2 | 170.7 | 2.44× faster |
| integer operator.not equal | 1,024 elements, int64 | 465.5 | 190.4 | 2.44× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,915.8 | 1,601.5 | 2.45× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 305,934.1 | 125,068.4 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 968.4 | 395.8 | 2.45× faster |
| arange: descending float | 576 elements | 534.3 | 218.2 | 2.45× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 728.8 | 297.5 | 2.45× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,333.0 | 95,538.0 | 2.45× faster |
| count nonzero | 3 elements | 167.4 | 68.2 | 2.45× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,333.2 | 1,765.7 | 2.45× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 22,148.5 | 9,024.0 | 2.45× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 729.2 | 297.0 | 2.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,738.2 | 1,522.7 | 2.45× faster |
| allclose | 128 × 128, strided float64, broadcast column | 52,886.6 | 21,531.4 | 2.46× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,649.3 | 1,892.5 | 2.46× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 769.9 | 313.1 | 2.46× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 584.3 | 237.6 | 2.46× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,237.5 | 909.6 | 2.46× faster |
| integer mod | 3 elements, int64 | 262.9 | 106.8 | 2.46× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,069.2 | 6,524.1 | 2.46× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 308,176.4 | 125,068.0 | 2.46× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 400.7 | 162.6 | 2.46× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 308,320.6 | 125,071.9 | 2.47× faster |
| integer remainder | 3 elements, int64 | 263.4 | 106.8 | 2.47× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 235,940.8 | 95,632.8 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 490.7 | 198.8 | 2.47× faster |
| normalize | 1,024 elements | 1,486.6 | 602.0 | 2.47× faster |
| integer floor divide | 3 elements, int64 | 262.9 | 106.4 | 2.47× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,606.8 | 1,865.0 | 2.47× faster |
| array | 3 elements | 229.2 | 92.7 | 2.47× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,110.2 | 6,514.0 | 2.47× faster |
| empty like | 1,024 elements | 211.0 | 85.3 | 2.47× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,776.4 | 1,525.3 | 2.48× faster |
| Arguments: tobytes order | 8 × 3, float64 | 248.6 | 100.4 | 2.48× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64, strided output | 362,584.3 | 146,407.5 | 2.48× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 574.5 | 231.9 | 2.48× faster |
| pow | 3 elements | 279.4 | 112.7 | 2.48× faster |
| power | 3 elements | 279.3 | 112.7 | 2.48× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 612.6 | 247.1 | 2.48× faster |
| arange: integer step float dtype | 10,000 elements | 3,542.8 | 1,426.9 | 2.48× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64, strided output | 363,642.8 | 146,418.0 | 2.48× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64, strided output | 364,725.4 | 146,443.1 | 2.49× faster |
| transpose | 16 × 64 | 244.4 | 98.0 | 2.49× faster |
| squared distance | 1,024 elements | 982.7 | 393.9 | 2.49× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 9,817.1 | 3,933.5 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,046.7 | 1,220.7 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 749.4 | 300.1 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.9 | 271.5 | 2.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 710.7 | 284.6 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 593.6 | 237.6 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 501.4 | 200.5 | 2.50× faster |
| copysign | 1,024 elements | 708.9 | 283.2 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 365.2 | 145.8 | 2.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.7 | 270.5 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 365.6 | 145.8 | 2.51× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,405.9 | 6,140.2 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 700.0 | 279.0 | 2.51× faster |
| around.decimals | 1,024 elements | 1,989.9 | 792.6 | 2.51× faster |
| transpose | 1 × 3 | 244.8 | 97.5 | 2.51× faster |
| round.decimals | 1,024 elements | 1,978.3 | 787.7 | 2.51× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,818.9 | 724.0 | 2.51× faster |
| square | 3 elements | 240.8 | 95.8 | 2.51× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 3,813.0 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 540.4 | 215.0 | 2.51× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 394.8 | 156.9 | 2.52× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 800.5 | 317.9 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 749.5 | 297.5 | 2.52× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,798.5 | 6,661.7 | 2.52× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,103.6 | 834.2 | 2.52× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,631.5 | 1,834.5 | 2.52× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 793.9 | 314.3 | 2.53× faster |
| degrees | 3 elements | 233.5 | 92.4 | 2.53× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 794.6 | 314.3 | 2.53× faster |
| operator.divmod | 3 elements | 629.2 | 248.8 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 700.2 | 276.7 | 2.53× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 224,615.4 | 88,750.7 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 747.2 | 295.1 | 2.53× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 573.9 | 226.6 | 2.53× faster |
| deg2rad | 3 elements | 233.2 | 92.0 | 2.53× faster |
| where(condition): 1d | 512 elements | 1,097.9 | 433.3 | 2.53× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 579.9 | 228.7 | 2.54× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 642,682.1 | 253,319.3 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 542.3 | 213.6 | 2.54× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 362.8 | 142.9 | 2.54× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,016.7 | 400.0 | 2.54× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 584.5 | 229.8 | 2.54× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 255.7 | 100.5 | 2.54× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,645.5 | 3,790.9 | 2.54× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,668.8 | 1,834.4 | 2.55× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 9,961.3 | 3,913.1 | 2.55× faster |
| integer divmod | 3 elements, int64 | 612.0 | 240.3 | 2.55× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 583.7 | 229.0 | 2.55× faster |
| rad2deg | 3 elements | 235.9 | 92.4 | 2.55× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 693.5 | 271.5 | 2.55× faster |
| squared length | 128 values, packed bool | 154.9 | 60.6 | 2.55× faster |
| unravel index | 3 elements | 472.7 | 185.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,792.0 | 1,875.0 | 2.56× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.1 | 3,896.0 | 2.56× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,688.0 | 6,134.6 | 2.56× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,830.6 | 715.6 | 2.56× faster |
| radians | 3 elements | 235.6 | 92.1 | 2.56× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,537.2 | 2,944.8 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,116.5 | 1,217.4 | 2.56× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 594.2 | 232.1 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 748.0 | 292.2 | 2.56× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,483.3 | 579.2 | 2.56× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,831.4 | 714.7 | 2.56× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 227,205.7 | 88,661.0 | 2.56× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 592.0 | 230.8 | 2.56× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,408.0 | 549.0 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 523.2 | 204.0 | 2.57× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,104.7 | 820.1 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 684.2 | 266.6 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.6 | 265.9 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 697.1 | 271.5 | 2.57× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,100.3 | 88,772.2 | 2.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 584.3 | 227.4 | 2.57× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,824.5 | 709.8 | 2.57× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,989.1 | 88,623.9 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 676.8 | 263.0 | 2.57× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,845.4 | 88,544.5 | 2.57× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 17,092.8 | 6,642.5 | 2.57× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 17,085.6 | 6,639.3 | 2.57× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 397,568.0 | 154,480.3 | 2.57× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,133.5 | 88,591.5 | 2.58× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 592.1 | 229.8 | 2.58× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 582.2 | 225.6 | 2.58× faster |
| invert | 3 elements | 235.4 | 91.1 | 2.59× faster |
| arange: fractional step | 10,000 elements | 3,599.8 | 1,391.7 | 2.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,110.0 | 1,202.1 | 2.59× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 229,708.7 | 88,784.9 | 2.59× faster |
| bitwise not | 3 elements | 235.4 | 91.0 | 2.59× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 303,399.1 | 117,216.6 | 2.59× faster |
| arange: descending float | 10,000 elements | 3,598.9 | 1,389.6 | 2.59× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 229,555.0 | 88,617.2 | 2.59× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 303,828.2 | 117,265.7 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 594.7 | 229.5 | 2.59× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,884.8 | 1,112.9 | 2.59× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 97,399,270.8 | 37,559,895.8 | 2.59× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 574.7 | 221.5 | 2.59× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,215.8 | 2,008.4 | 2.60× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.1 | 3,833.0 | 2.60× faster |
| Array protocol: pickle | 3 int64 elements | 2,876.4 | 1,106.6 | 2.60× faster |
| atleast 2d | 3 elements | 310.3 | 119.4 | 2.60× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 346.3 | 133.1 | 2.60× faster |
| minimum | 3 elements | 265.3 | 102.0 | 2.60× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 303,737.4 | 116,714.0 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 682.9 | 262.4 | 2.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,287.4 | 5,872.9 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 710.6 | 272.8 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.5 | 221.0 | 2.61× faster |
| atleast 2d | 1,024 elements | 310.8 | 119.2 | 2.61× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 578.8 | 221.7 | 2.61× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.9 | 219.7 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,791.0 | 1,833.0 | 2.61× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,345.8 | 5,870.8 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 640.0 | 244.6 | 2.62× faster |
| maximum | 3 elements | 265.4 | 101.4 | 2.62× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 686.0 | 262.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 702.8 | 268.4 | 2.62× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,476.6 | 1,327.4 | 2.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.7 | 219.2 | 2.62× faster |
| isscalar | 1,024 elements | 469.8 | 179.2 | 2.62× faster |
| result type | 3 elements | 134.3 | 51.2 | 2.62× faster |
| result type | 1,024 elements | 134.4 | 51.3 | 2.62× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 585.3 | 223.0 | 2.62× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,577.0 | 5,933.4 | 2.63× faster |
| bitwise invert | 3 elements | 237.8 | 90.6 | 2.63× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 709.0 | 269.9 | 2.63× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.9 | 217.8 | 2.63× faster |
| hypot | 3 elements | 263.3 | 100.1 | 2.63× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 27,087,812.5 | 10,293,076.3 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,625.0 | 4,416.5 | 2.63× faster |
| integer absolute | 3 elements, int64 | 236.0 | 89.6 | 2.63× faster |
| logical and | 3 elements | 269.0 | 102.2 | 2.63× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 694.2 | 263.5 | 2.63× faster |
| 2D vector component-wise division | pre-existing rows | 271.3 | 103.0 | 2.63× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 651.9 | 247.4 | 2.63× faster |
| rint | 3 elements | 236.7 | 89.8 | 2.64× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 579.3 | 219.7 | 2.64× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 579.3 | 219.7 | 2.64× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 303,154.2 | 114,984.4 | 2.64× faster |
| integer abs | 3 elements, int64 | 236.0 | 89.5 | 2.64× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 809.4 | 306.9 | 2.64× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 584.6 | 221.5 | 2.64× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 700.4 | 265.3 | 2.64× faster |
| sign | 1,024 elements | 984.6 | 372.9 | 2.64× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 581.1 | 220.1 | 2.64× faster |
| Output reuse: sqrt | 8 × 3, float64 | 203.0 | 76.9 | 2.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 582.5 | 220.5 | 2.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 537.9 | 203.5 | 2.64× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,943.6 | 735.4 | 2.64× faster |
| isscalar | 3 elements | 469.5 | 177.4 | 2.65× faster |
| integer negative | 3 elements, int64 | 235.0 | 88.7 | 2.65× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 282,245.5 | 106,428.9 | 2.65× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 282,435.7 | 106,447.6 | 2.65× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,293.7 | 487.5 | 2.65× faster |
| linalg.norm | 1,024 elements | 823.3 | 310.2 | 2.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 707.8 | 266.6 | 2.66× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,656.3 | 622.2 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 713.2 | 267.7 | 2.66× faster |
| vstack | 1,024 elements | 1,487.6 | 558.0 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,667.0 | 4,375.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 711.1 | 266.6 | 2.67× faster |
| in-place power | 1,024 elements | 667.1 | 250.1 | 2.67× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 284,231.6 | 106,491.5 | 2.67× faster |
| bincount | 3 elements | 245.1 | 91.8 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,621.7 | 606.6 | 2.67× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 255.9 | 95.7 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.3 | 232.1 | 2.68× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.3 | 232.1 | 2.68× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 537.6 | 200.8 | 2.68× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 626.0 | 233.7 | 2.68× faster |
| searchsorted | 1,024 elements | 8,123.7 | 3,032.8 | 2.68× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 813.4 | 303.4 | 2.68× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.8 | 236.3 | 2.68× faster |
| integer operator.power | 1,024 elements, int64 | 1,834.3 | 683.7 | 2.68× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 19,530.4 | 7,278.2 | 2.68× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 255.2 | 95.1 | 2.68× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 539.0 | 200.8 | 2.68× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 285,973.3 | 106,428.0 | 2.69× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,447.6 | 6,114.5 | 2.69× faster |
| trunc | 3 elements | 242.4 | 90.1 | 2.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,173.7 | 807.9 | 2.69× faster |
| diag | 32 elements | 882.6 | 328.0 | 2.69× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 578.6 | 214.8 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,916.5 | 4,416.4 | 2.70× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 583.0 | 216.0 | 2.70× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,951.4 | 4,428.1 | 2.70× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 895.5 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 710.0 | 263.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,645.5 | 4,312.5 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 630.7 | 233.4 | 2.70× faster |
| sign | 3 elements | 242.2 | 89.6 | 2.70× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,967.8 | 4,424.5 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 754.2 | 278.6 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.6 | 211.1 | 2.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,096.7 | 1,142.6 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,145.5 | 791.5 | 2.71× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 628.4 | 231.8 | 2.71× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,712.2 | 34,904.4 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,875.0 | 4,375.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 732.3 | 269.2 | 2.72× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,635.6 | 34,791.5 | 2.72× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 247.2 | 90.8 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 753.7 | 276.9 | 2.72× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 597.7 | 219.4 | 2.72× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 596.4 | 218.9 | 2.72× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 10,310.5 | 3,784.5 | 2.72× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 630.7 | 231.4 | 2.73× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 399.3 | 146.5 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,145.5 | 3,354.5 | 2.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 585.6 | 214.7 | 2.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,708.0 | 4,292.0 | 2.73× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.9 | 232.7 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,208.5 | 3,375.0 | 2.73× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 585.2 | 214.4 | 2.73× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 592.3 | 217.0 | 2.73× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 637.4 | 233.4 | 2.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 603.7 | 221.0 | 2.73× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 719.4 | 263.3 | 2.73× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,845.2 | 3,236.8 | 2.73× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.5 | 231.4 | 2.73× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 10,347.3 | 3,786.1 | 2.73× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,092.4 | 1,131.4 | 2.73× faster |
| Output reuse: square | 8 × 3, float64 | 207.9 | 75.9 | 2.74× faster |
| Output reuse: mean | 512 × 3, float64 | 5,217.2 | 1,904.7 | 2.74× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 714.7 | 260.8 | 2.74× faster |
| integer mod | 1,024 elements, int64 | 1,838.8 | 671.1 | 2.74× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 570.5 | 208.2 | 2.74× faster |
| integer remainder | 1,024 elements, int64 | 1,839.0 | 671.0 | 2.74× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 633.6 | 230.8 | 2.75× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 334.0 | 2.75× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,058.3 | 385.4 | 2.75× faster |
| column stack | 3 elements | 1,075.7 | 391.8 | 2.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 636.9 | 231.6 | 2.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 606.6 | 220.5 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 601.4 | 218.6 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,130.2 | 1,136.4 | 2.75× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 237.9 | 86.3 | 2.76× faster |
| flip | 3 elements | 268.8 | 97.4 | 2.76× faster |
| fabs | 3 elements | 241.5 | 87.5 | 2.76× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 740.6 | 268.2 | 2.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,584.0 | 3,833.0 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,812.0 | 3,187.5 | 2.76× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 555.2 | 200.6 | 2.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 755.9 | 273.1 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 738.1 | 266.6 | 2.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,729.0 | 3,875.0 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 791.5 | 285.8 | 2.77× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 640.3 | 231.1 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,834.1 | 3,187.5 | 2.77× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 577.8 | 208.3 | 2.77× faster |
| flip | 1,024 elements | 269.3 | 97.1 | 2.77× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 640.8 | 230.8 | 2.78× faster |
| sqrt | 3 elements | 233.1 | 83.9 | 2.78× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 639.6 | 230.1 | 2.78× faster |
| Arguments: tobytes order | 512 × 3, float64 | 868.7 | 312.5 | 2.78× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,895.2 | 1,400.8 | 2.78× faster |
| integer maximum | 3 elements, int64 | 261.1 | 93.8 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,958.0 | 4,292.0 | 2.79× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.2 | 208.2 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.1 | 208.0 | 2.79× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 791.5 | 2.79× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 578.8 | 207.4 | 2.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 597.8 | 214.1 | 2.79× faster |
| nonzero | 3 elements | 340.8 | 122.0 | 2.79× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,853.6 | 663.1 | 2.80× faster |
| diagonal | 32 × 32 | 401.9 | 143.6 | 2.80× faster |
| Output reuse: floor | 8 × 3, float64 | 209.4 | 74.8 | 2.80× faster |
| ix | 1,024 elements | 1,284.1 | 458.6 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.7 | 207.4 | 2.80× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,498.1 | 3,033.5 | 2.80× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,564.6 | 558.3 | 2.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,653.0 | 589.5 | 2.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 731.1 | 260.7 | 2.80× faster |
| arange | 3 elements | 264.6 | 94.3 | 2.81× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 401.0 | 142.8 | 2.81× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 583.3 | 207.7 | 2.81× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.3 | 223.6 | 2.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,000.0 | 4,271.0 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,497.1 | 887.7 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,495.4 | 887.0 | 2.81× faster |
| integer minimum | 3 elements, int64 | 262.3 | 93.2 | 2.81× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 609.0 | 216.4 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,498.2 | 886.9 | 2.82× faster |
| diagonal | 1 × 3 | 401.6 | 142.4 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,503.7 | 887.5 | 2.82× faster |
| fmin | 3 elements | 271.6 | 96.3 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,502.3 | 886.1 | 2.82× faster |
| Output reuse: rint | 8 × 3, float64 | 202.4 | 71.7 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,250.0 | 3,625.1 | 2.83× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,205.2 | 81,027.1 | 2.83× faster |
| Output reuse: abs | 8 × 3, float64 | 210.4 | 74.4 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,374.9 | 3,667.1 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.6 | 222.2 | 2.83× faster |
| Output reuse: concatenate | 8 × 3, float64 | 525.6 | 185.7 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,971.0 | 696.0 | 2.83× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,159.9 | 80,906.4 | 2.83× faster |
| fmax | 3 elements | 271.4 | 95.6 | 2.84× faster |
| integer power | 1,024 elements, int64 | 1,826.3 | 643.3 | 2.84× faster |
| Output reuse: ceil | 8 × 3, float64 | 208.8 | 73.4 | 2.84× faster |
| Output reuse: negative | 8 × 3, float64 | 210.4 | 74.0 | 2.85× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 667.3 | 234.5 | 2.85× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 593.3 | 208.4 | 2.85× faster |
| Arguments: astype dtype | 8 × 3, float64 | 242.7 | 85.2 | 2.85× faster |
| absolute | 3 elements | 241.6 | 84.8 | 2.85× faster |
| around.decimals | 3 elements | 1,461.5 | 512.5 | 2.85× faster |
| abs | 3 elements | 241.4 | 84.6 | 2.85× faster |
| 3D vector absolute value | pre-existing rows | 243.0 | 85.1 | 2.86× faster |
| negative | 3 elements | 239.8 | 83.9 | 2.86× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 704.9 | 246.6 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,067.9 | 723.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 715.3 | 250.0 | 2.86× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 596.0 | 208.2 | 2.86× faster |
| integer pow | 1,024 elements, int64 | 1,823.3 | 636.5 | 2.86× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 705.2 | 246.1 | 2.87× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 594.4 | 207.4 | 2.87× faster |
| integer operator.remainder | 3 elements, int64 | 272.3 | 95.0 | 2.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,730.6 | 949.9 | 2.87× faster |
| round.decimals | 3 elements | 1,450.7 | 504.4 | 2.88× faster |
| Output reuse: left shift | 512 × 3, int64 | 597.2 | 207.6 | 2.88× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 871.8 | 303.0 | 2.88× faster |
| operator.floordiv | 3 elements | 281.0 | 97.5 | 2.88× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 10,730.2 | 3,724.4 | 2.88× faster |
| 2D vector absolute value | pre-existing rows | 242.8 | 84.2 | 2.88× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 434.6 | 150.7 | 2.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 758.6 | 262.4 | 2.89× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,165.9 | 403.1 | 2.89× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,501.4 | 2,938.6 | 2.89× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,034.6 | 357.6 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.0 | 235.7 | 2.89× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,117.3 | 731.3 | 2.90× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,041.7 | 359.1 | 2.90× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,129.6 | 3,490.2 | 2.90× faster |
| column stack | 1,024 elements | 1,871.6 | 644.8 | 2.90× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,127.4 | 3,487.5 | 2.90× faster |
| 3D vector component-wise division | pre-existing rows | 272.8 | 93.9 | 2.91× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 238.5 | 82.1 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 746.4 | 256.8 | 2.91× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.7 | 234.1 | 2.91× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 694.7 | 238.8 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,979.8 | 680.0 | 2.91× faster |
| squeeze | 1 × 3 | 200.2 | 68.7 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,074.2 | 710.9 | 2.92× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,047.7 | 2,757.4 | 2.92× faster |
| bool | scalar 3 | 165.4 | 56.7 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 723.3 | 247.7 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,291.2 | 784.5 | 2.92× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 694.7 | 237.6 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 742.8 | 253.9 | 2.93× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,583.5 | 2,933.1 | 2.93× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,808.1 | 958.3 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 721.2 | 246.1 | 2.93× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,900.6 | 1,330.8 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.9 | 884.9 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,604.0 | 885.4 | 2.94× faster |
| fliplr | 3 elements | 233.7 | 79.5 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,605.5 | 885.6 | 2.94× faster |
| ix | 3 elements | 1,292.2 | 439.1 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,602.9 | 884.4 | 2.94× faster |
| integer positive | 3 elements, int64 | 236.2 | 80.2 | 2.94× faster |
| Output reuse: positive | 8 × 3, float64 | 214.2 | 72.7 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,333.0 | 792.0 | 2.95× faster |
| bool | scalar 1,024 | 164.8 | 55.9 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.1 | 792.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,625.0 | 4,624.9 | 2.95× faster |
| logical and: int64 / float scalar first | 576 elements | 1,019.0 | 345.7 | 2.95× faster |
| Array method: astype | 1,024 elements | 665.0 | 225.6 | 2.95× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,562.8 | 2,904.4 | 2.95× faster |
| logical not | 3 elements | 241.3 | 81.8 | 2.95× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,991.5 | 1,691.4 | 2.95× faster |
| fliplr | 1,024 elements | 234.3 | 79.4 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,608.1 | 883.5 | 2.95× faster |
| Arguments: reshape copy | 8 × 3, float64 | 710.7 | 240.7 | 2.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,459.7 | 1,171.5 | 2.95× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,113.6 | 715.1 | 2.96× faster |
| Output reuse: clip | 512 × 3, float64 | 2,172.5 | 733.2 | 2.96× faster |
| Array method: sum | 1,024 elements | 583.5 | 196.8 | 2.96× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 763.3 | 257.5 | 2.96× faster |
| random.uniform | 1,024 elements | 5,104.5 | 1,721.6 | 2.97× faster |
| logical and: int64 / float scalar | 576 elements | 1,019.3 | 343.6 | 2.97× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,673.0 | 1,574.7 | 2.97× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.3 | 229.8 | 2.97× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 16,868.5 | 5,679.0 | 2.97× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.3 | 229.7 | 2.97× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,883.9 | 5,681.2 | 2.97× faster |
| positive | 3 elements | 239.3 | 80.5 | 2.97× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,111.8 | 1,380.8 | 2.98× faster |
| Output reuse: vecdot | 8 × 3, float64 | 535.7 | 179.9 | 2.98× faster |
| Output reuse: maximum | 512 × 3, float64 | 922.1 | 309.6 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,667.0 | 4,584.0 | 2.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,302.9 | 771.8 | 2.98× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 731.1 | 245.0 | 2.98× faster |
| Output reuse: minimum | 512 × 3, float64 | 922.9 | 309.1 | 2.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,840.7 | 949.9 | 2.99× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 761.4 | 254.2 | 2.99× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,013.3 | 1,673.7 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 749.9 | 249.9 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 833.0 | 3.00× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,692.0 | 3,228.9 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 750.8 | 250.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 332.9 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 625.0 | 208.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,291.0 | 4,417.0 | 3.01× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 696.5 | 231.4 | 3.01× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,990.1 | 1,656.5 | 3.01× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 692.1 | 229.5 | 3.02× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,325.1 | 1,102.0 | 3.02× faster |
| Arguments: searchsorted right | 512 elements | 666.7 | 220.8 | 3.02× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 691.6 | 229.0 | 3.02× faster |
| matmul | 1,024 elements | 667.6 | 221.0 | 3.02× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 632.0 | 209.2 | 3.02× faster |
| arange: float dtype | 576 elements | 480.2 | 158.8 | 3.02× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 702.1 | 232.1 | 3.03× faster |
| integer operator.negative | 3 elements, int64 | 247.0 | 81.6 | 3.03× faster |
| logical xor | 3 elements | 265.3 | 87.6 | 3.03× faster |
| broadcast arrays | 1,024 elements | 751.8 | 248.2 | 3.03× faster |
| floor | 3 elements | 237.0 | 78.2 | 3.03× faster |
| dot | 1,024 elements | 515.8 | 170.1 | 3.03× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 738.8 | 243.5 | 3.03× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 693.8 | 228.7 | 3.03× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,812.5 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,292.0 | 4,375.0 | 3.04× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 613.5 | 201.9 | 3.04× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,312.2 | 1,418.4 | 3.04× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 700.4 | 230.3 | 3.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,805.8 | 921.7 | 3.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,808.4 | 922.5 | 3.04× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 465.5 | 152.7 | 3.05× faster |
| diag | 3 elements | 645.9 | 211.8 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,541.5 | 833.0 | 3.05× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 465.8 | 152.7 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.9 | 792.0 | 3.05× faster |
| determinant | 32 × 32 | 4,881.4 | 1,599.5 | 3.05× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,225.3 | 729.0 | 3.05× faster |
| Output reuse: sign | 8 × 3, float64 | 216.9 | 71.0 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 791.0 | 3.06× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,354.5 | 770.6 | 3.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 750.1 | 3.06× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 702.3 | 229.8 | 3.06× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,007.7 | 1,637.7 | 3.06× faster |
| linalg.det | 32 × 32 | 4,891.0 | 1,599.1 | 3.06× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 626.3 | 204.6 | 3.06× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 704.7 | 230.1 | 3.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,125.0 | 2,979.4 | 3.06× faster |
| Output reuse: logical not | 8 × 3, float64 | 215.3 | 70.2 | 3.07× faster |
| integer operator.invert | 3 elements, int64 | 249.4 | 81.3 | 3.07× faster |
| diff | 1,024 elements | 1,345.7 | 437.9 | 3.07× faster |
| broadcast arrays | 3 elements | 763.9 | 248.1 | 3.08× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,520.5 | 1,792.0 | 3.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,211.3 | 717.8 | 3.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,209.8 | 717.0 | 3.08× faster |
| true divide | 3 elements | 259.1 | 83.8 | 3.09× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,415.1 | 1,104.1 | 3.09× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,115.8 | 683.4 | 3.10× faster |
| divide | 3 elements | 257.6 | 83.2 | 3.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,166.0 | 2,959.0 | 3.10× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 741.3 | 239.2 | 3.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,792.0 | 2,833.1 | 3.10× faster |
| logical or | 3 elements | 268.0 | 86.3 | 3.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,459.0 | 791.0 | 3.11× faster |
| add | 3 elements | 265.9 | 85.3 | 3.12× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,158.3 | 4,860.7 | 3.12× faster |
| ceil | 3 elements | 239.8 | 76.9 | 3.12× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,765.5 | 565.2 | 3.12× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,779.1 | 3,130.5 | 3.12× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 22,186.5 | 7,096.7 | 3.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,542.0 | 812.5 | 3.13× faster |
| multiply | 3 elements | 262.9 | 83.9 | 3.13× faster |
| Output reuse: fabs | 8 × 3, float64 | 226.1 | 72.2 | 3.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,479.5 | 791.0 | 3.13× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,625.0 | 3,708.1 | 3.14× faster |
| integer operator.absolute | 3 elements, int64 | 249.5 | 79.4 | 3.14× faster |
| frombuffer.offset | 3 elements | 325.1 | 103.4 | 3.14× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,771.6 | 562.9 | 3.15× faster |
| subtract | 3 elements | 264.2 | 83.7 | 3.16× faster |
| Output reuse: invert | 8 × 3, int64 | 205.7 | 65.1 | 3.16× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 962.5 | 304.1 | 3.17× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,946.2 | 1,874.9 | 3.17× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,132.5 | 2,246.8 | 3.17× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,442.5 | 1,399.2 | 3.18× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,766.5 | 556.2 | 3.18× faster |
| Output reuse: amax | 512 × 3, float64 | 6,607.5 | 2,079.6 | 3.18× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 729.5 | 229.5 | 3.18× faster |
| hypot | 1,024 elements | 2,280.9 | 717.2 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 732.3 | 230.1 | 3.18× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,533.9 | 796.1 | 3.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,537.1 | 796.2 | 3.19× faster |
| eye | 32 × 32 | 984.5 | 309.0 | 3.19× faster |
| floor divide | 3 elements | 272.0 | 85.3 | 3.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,317.1 | 726.2 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,437.5 | 4,207.9 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,396.0 | 4,187.5 | 3.20× faster |
| random.rand | 3 elements | 353.6 | 110.5 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| sort | 3 elements, non-monotonic | 528.4 | 165.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| inner | 1,024 elements | 616.6 | 192.4 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.9 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 666.9 | 208.0 | 3.21× faster |
| in-place bitwise or | 1,024 elements | 667.1 | 208.0 | 3.21× faster |
| distance | 1,024 elements | 1,322.3 | 412.2 | 3.21× faster |
| integer power | 3 elements, int64 | 262.5 | 81.8 | 3.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,833.5 | 2,750.1 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,010.1 | 2,805.0 | 3.21× faster |
| frombuffer.offset | 1,024 elements | 332.2 | 103.3 | 3.21× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,889.3 | 3,384.0 | 3.22× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,102.9 | 33,559.0 | 3.22× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,215.2 | 33,580.5 | 3.22× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,826.0 | 566.6 | 3.22× faster |
| integer pow | 3 elements, int64 | 263.5 | 81.7 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 736.8 | 228.5 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,058.9 | 2,806.3 | 3.23× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,818.4 | 562.9 | 3.23× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 962.5 | 297.9 | 3.23× faster |
| Arguments: unique equal nan | 512 elements | 7,518.7 | 2,325.0 | 3.23× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,216.5 | 1,922.3 | 3.23× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,114.7 | 33,416.5 | 3.24× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,945.3 | 3,383.0 | 3.24× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 107,997.4 | 33,377.8 | 3.24× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,561.2 | 791.6 | 3.24× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 609.6 | 188.2 | 3.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,687.2 | 828.5 | 3.24× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,729.5 | 1,458.0 | 3.24× faster |
| Arguments: ones like shape | 512 × 3, float64 | 987.5 | 304.1 | 3.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,686.7 | 827.5 | 3.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,685.2 | 827.0 | 3.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,689.1 | 827.3 | 3.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,684.2 | 825.7 | 3.25× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 21,324.1 | 6,554.9 | 3.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,000.0 | 3,687.5 | 3.25× faster |
| array | 1,024 elements | 20,038.5 | 6,157.3 | 3.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,709.0 | 4,207.9 | 3.26× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 21,369.7 | 6,549.3 | 3.26× faster |
| integer add | 3 elements, int64 | 262.7 | 80.5 | 3.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 786.9 | 241.1 | 3.26× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,771.0 | 541.8 | 3.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,584.0 | 3,542.1 | 3.27× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,475.0 | 1,062.5 | 3.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,683.6 | 820.3 | 3.27× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 744.1 | 227.2 | 3.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,646.0 | 4,166.0 | 3.28× faster |
| Output reuse: fmax | 8 × 3, float64 | 358.6 | 109.4 | 3.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,645.4 | 1,416.0 | 3.28× faster |
| fmin.different | 3 elements | 251.9 | 76.8 | 3.28× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,007.5 | 915.8 | 3.28× faster |
| copy | 3 elements | 283.0 | 86.1 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,719.9 | 827.3 | 3.29× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,000.0 | 304.1 | 3.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 590.8 | 179.7 | 3.29× faster |
| stack | 1,024 elements | 1,567.7 | 476.5 | 3.29× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,938.5 | 1,804.1 | 3.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,723.0 | 826.5 | 3.29× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 604.0 | 183.2 | 3.30× faster |
| count nonzero | 1,024 elements | 513.1 | 155.6 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,125.0 | 3,979.5 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,271.0 | 4,020.5 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 14,046.3 | 4,253.6 | 3.30× faster |
| Output reuse: isnan | 8 × 3, float64 | 210.6 | 63.8 | 3.30× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 971.6 | 294.1 | 3.30× faster |
| cumprod | 1,024 elements | 4,517.2 | 1,367.1 | 3.30× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,845.8 | 558.4 | 3.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,583.5 | 3,500.0 | 3.31× faster |
| 2D vector unary plus | pre-existing rows | 251.8 | 76.0 | 3.31× faster |
| Output reuse: round | 512 × 3, float64 | 755.1 | 227.4 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 916.0 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,145.5 | 3,958.0 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 768.7 | 231.4 | 3.32× faster |
| integer less | 3 elements, int64 | 264.7 | 79.6 | 3.32× faster |
| 3D vector unary plus | pre-existing rows | 253.0 | 76.1 | 3.32× faster |
| integer operator.positive | 3 elements, int64 | 252.8 | 76.1 | 3.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,645.5 | 3,500.0 | 3.33× faster |
| integer not equal | 3 elements, int64 | 262.9 | 79.0 | 3.33× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,628.4 | 81,018.3 | 3.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,312.5 | 3,999.9 | 3.33× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,568.7 | 80,923.3 | 3.33× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,859.2 | 2,658.7 | 3.33× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,860.2 | 2,658.9 | 3.33× faster |
| bitwise and | 3 elements | 262.5 | 78.7 | 3.33× faster |
| integer equal | 3 elements, int64 | 263.4 | 79.0 | 3.33× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 34,159.1 | 10,240.1 | 3.34× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,014.5 | 304.1 | 3.34× faster |
| bitwise xor | 3 elements | 261.4 | 78.3 | 3.34× faster |
| integer less equal | 3 elements, int64 | 264.8 | 79.3 | 3.34× faster |
| logical and | 1,024 elements | 1,071.5 | 321.0 | 3.34× faster |
| hstack | 1,024 elements | 1,179.4 | 353.2 | 3.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 5,824.1 | 1,744.0 | 3.34× faster |
| positive | 1,024 elements | 637.9 | 190.9 | 3.34× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,443.6 | 1,329.8 | 3.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 5,816.0 | 1,740.0 | 3.34× faster |
| bitwise or | 3 elements | 262.0 | 78.4 | 3.34× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,892.3 | 2,657.2 | 3.35× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,891.9 | 2,656.9 | 3.35× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,245.0 | 969.0 | 3.35× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 398.3 | 118.8 | 3.35× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,767.5 | 527.1 | 3.35× faster |
| integer multiply | 3 elements, int64 | 261.9 | 78.0 | 3.36× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,406.1 | 1,609.4 | 3.36× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 5,800.3 | 1,726.7 | 3.36× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,050.0 | 312.5 | 3.36× faster |
| squared length | 1,024 elements | 534.6 | 158.9 | 3.36× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,917.0 | 3,542.0 | 3.36× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 5,820.6 | 1,729.6 | 3.37× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,082.9 | 916.1 | 3.37× faster |
| integer greater equal | 3 elements, int64 | 265.7 | 78.9 | 3.37× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,145.5 | 933.8 | 3.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,395.9 | 414.2 | 3.37× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 363,002.7 | 107,557.6 | 3.37× faster |
| integer greater | 3 elements, int64 | 265.6 | 78.7 | 3.38× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 362,946.0 | 107,432.7 | 3.38× faster |
| equal | 3 elements | 268.0 | 79.3 | 3.38× faster |
| less | 3 elements | 270.5 | 80.0 | 3.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 390.8 | 115.6 | 3.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,979.5 | 3,541.9 | 3.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 575.4 | 169.9 | 3.39× faster |
| flatnonzero | 3 elements | 589.9 | 174.1 | 3.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,394.6 | 410.1 | 3.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 403.0 | 118.5 | 3.40× faster |
| Output reuse: fmin | 8 × 3, float64 | 358.5 | 105.3 | 3.40× faster |
| vecdot | 1,024 elements | 621.4 | 182.5 | 3.40× faster |
| less equal | 3 elements | 270.3 | 79.3 | 3.41× faster |
| Output reuse: isinf | 8 × 3, float64 | 210.8 | 61.9 | 3.41× faster |
| integer subtract | 3 elements, int64 | 261.4 | 76.6 | 3.41× faster |
| vstack | 3 elements | 1,157.1 | 338.9 | 3.41× faster |
| greater equal | 3 elements | 270.9 | 79.3 | 3.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 749.7 | 219.5 | 3.42× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,958.0 | 3,500.0 | 3.42× faster |
| not equal | 3 elements | 271.1 | 79.3 | 3.42× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 708.0 | 207.0 | 3.42× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 570.5 | 166.8 | 3.42× faster |
| greater | 3 elements | 270.3 | 79.0 | 3.42× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,137.4 | 2,084.7 | 3.42× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,132.4 | 330.6 | 3.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,208.8 | 936.5 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 875.0 | 3.43× faster |
| Output reuse: positive | 512 × 3, float64 | 747.5 | 217.7 | 3.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,967.3 | 572.9 | 3.43× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,695.6 | 2,530.4 | 3.44× faster |
| int64 | scalar 3 | 190.3 | 55.3 | 3.44× faster |
| full | 1,024 elements | 643.1 | 186.9 | 3.44× faster |
| right shift | 3 elements | 261.4 | 75.9 | 3.45× faster |
| Output reuse: signbit | 8 × 3, float64 | 205.0 | 59.5 | 3.45× faster |
| 3D vector negation | pre-existing rows | 255.8 | 74.1 | 3.45× faster |
| Output reuse: isfinite | 8 × 3, float64 | 211.3 | 61.1 | 3.45× faster |
| rollaxis | 1 × 3 | 397.7 | 115.1 | 3.46× faster |
| rollaxis | 16 × 64 | 397.5 | 115.0 | 3.46× faster |
| int64 | scalar 1,024 | 190.8 | 55.2 | 3.46× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,118.1 | 1,479.3 | 3.46× faster |
| 2D vector negation | pre-existing rows | 255.8 | 73.8 | 3.47× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,334.0 | 1,250.0 | 3.47× faster |
| intp | scalar 1,024 | 192.0 | 55.3 | 3.47× faster |
| Output reuse: add | 8 × 3, float64 | 354.0 | 102.0 | 3.47× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,196.6 | 920.2 | 3.47× faster |
| eye | 2 × 2 | 681.1 | 196.0 | 3.47× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,041.0 | 875.1 | 3.48× faster |
| Array method: prod | 3 elements | 452.8 | 130.1 | 3.48× faster |
| left shift | 3 elements | 262.9 | 75.5 | 3.48× faster |
| operator.matmul | 1,024 elements | 667.9 | 191.8 | 3.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,201.7 | 919.1 | 3.48× faster |
| mod | 3 elements | 274.4 | 78.8 | 3.48× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,629.3 | 39,122.0 | 3.49× faster |
| intp | scalar 3 | 193.7 | 55.4 | 3.50× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,572.1 | 735.3 | 3.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.1 | 250.1 | 3.50× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,572.4 | 39,018.2 | 3.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,743.8 | 497.9 | 3.50× faster |
| 3D vector subtraction | pre-existing rows | 278.1 | 79.4 | 3.50× faster |
| remainder | 3 elements | 275.9 | 78.8 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,974.1 | 562.8 | 3.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,292.0 | 937.5 | 3.51× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,574.1 | 1,017.0 | 3.51× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,541.0 | 1,292.0 | 3.51× faster |
| logical not | 1,024 elements | 645.2 | 183.5 | 3.52× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,758.4 | 500.0 | 3.52× faster |
| Array method: max | 3 elements | 385.6 | 109.5 | 3.52× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,067.5 | 3,134.1 | 3.53× faster |
| equal | 1,024 elements | 678.5 | 192.1 | 3.53× faster |
| not equal | 1,024 elements | 679.8 | 192.4 | 3.53× faster |
| 3D vector component-wise multiplication | pre-existing rows | 282.2 | 79.8 | 3.54× faster |
| greater | 1,024 elements | 680.5 | 192.4 | 3.54× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 591.3 | 167.2 | 3.54× faster |
| greater equal | 1,024 elements | 681.8 | 192.7 | 3.54× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,776.1 | 501.8 | 3.54× faster |
| less | 1,024 elements | 680.2 | 192.2 | 3.54× faster |
| less equal | 1,024 elements | 681.2 | 192.3 | 3.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,497.6 | 704.6 | 3.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,974.0 | 556.8 | 3.55× faster |
| 2D vector subtraction | pre-existing rows | 276.7 | 78.0 | 3.55× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,437.4 | 1,532.8 | 3.55× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,770.1 | 498.9 | 3.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,391.3 | 2,643.6 | 3.55× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,765.1 | 496.4 | 3.56× faster |
| Array method: prod | 1,024 elements | 1,769.2 | 497.4 | 3.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,374.9 | 1,792.0 | 3.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 591.8 | 166.3 | 3.56× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,041.0 | 292.0 | 3.57× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,950.0 | 825.8 | 3.57× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,319.9 | 26,395.7 | 3.57× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,207.4 | 26,349.8 | 3.58× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 577.3 | 161.5 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,959.0 | 1,666.0 | 3.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,951.7 | 825.2 | 3.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,416.1 | 3,750.0 | 3.58× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 579.8 | 161.9 | 3.58× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,399.8 | 26,361.9 | 3.58× faster |
| Array method: min | 3 elements | 386.6 | 107.9 | 3.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,493.2 | 696.0 | 3.58× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,316.3 | 26,327.9 | 3.58× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,042.2 | 26,246.8 | 3.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 895.9 | 250.0 | 3.58× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,989.6 | 26,218.5 | 3.58× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,735.7 | 483.7 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,291.0 | 917.0 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,292.0 | 917.0 | 3.59× faster |
| 2D vector component-wise multiplication | pre-existing rows | 280.6 | 78.1 | 3.59× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,165.7 | 602.5 | 3.59× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,033.0 | 843.8 | 3.59× faster |
| integer operator.equal | 3 elements, int64 | 278.1 | 77.4 | 3.60× faster |
| 3D vector addition | pre-existing rows | 283.8 | 78.9 | 3.60× faster |
| integer operator.not equal | 3 elements, int64 | 278.8 | 77.5 | 3.60× faster |
| integer operator.less | 3 elements, int64 | 281.2 | 78.0 | 3.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,375.1 | 3,707.9 | 3.61× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,084.7 | 1,129.8 | 3.62× faster |
| diff | 3 elements | 1,137.5 | 314.6 | 3.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,588.2 | 715.5 | 3.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,589.0 | 714.8 | 3.62× faster |
| integer operator.less equal | 3 elements, int64 | 281.0 | 77.6 | 3.62× faster |
| Array protocol: iter | 3 int64 elements | 425.4 | 117.4 | 3.62× faster |
| integer operator.greater equal | 3 elements, int64 | 280.6 | 77.4 | 3.63× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,854.1 | 1,335.2 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,334.0 | 917.0 | 3.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,041.5 | 3,583.0 | 3.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,229.4 | 1,708.5 | 3.65× faster |
| arange: float stop | 10,000 elements | 3,551.7 | 973.7 | 3.65× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,571.9 | 703.8 | 3.65× faster |
| trace | 32 × 32 | 697.9 | 190.9 | 3.66× faster |
| full like | 1,024 elements | 756.8 | 206.9 | 3.66× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,653.2 | 997.6 | 3.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,579.1 | 704.1 | 3.66× faster |
| array equiv | 3 elements | 924.2 | 252.3 | 3.66× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,166.2 | 591.1 | 3.66× faster |
| variable-count repeat | 8 elements, int64, reversed | 916.0 | 249.9 | 3.66× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,769.7 | 482.7 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,270.6 | 1,709.0 | 3.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,165.9 | 590.2 | 3.67× faster |
| integer operator.greater | 3 elements, int64 | 282.8 | 77.0 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,145.5 | 584.1 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,145.5 | 584.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,895.5 | 1,604.6 | 3.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,012.0 | 547.4 | 3.68× faster |
| 2D vector addition | pre-existing rows | 283.1 | 77.0 | 3.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,062.5 | 3,541.5 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 541.9 | 3.69× faster |
| where | 1,024 elements | 1,054.2 | 285.5 | 3.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,178.2 | 589.7 | 3.69× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 541.0 | 3.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,590.7 | 2,322.9 | 3.70× faster |
| Output reuse: divide | 8 × 3, float64 | 346.8 | 93.7 | 3.70× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,865.7 | 3,476.0 | 3.70× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,084.0 | 833.1 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,250.0 | 1,687.5 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,334.0 | 1,709.0 | 3.71× faster |
| logical xor | 1,024 elements | 982.8 | 265.1 | 3.71× faster |
| Arguments: index tuple | 8 × 3, float64 | 941.6 | 253.6 | 3.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,625.5 | 2,321.9 | 3.71× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,318.8 | 6,543.8 | 3.72× faster |
| count nonzero | 128 values, packed bool | 154.5 | 41.6 | 3.72× faster |
| Arguments: index tuple | 512 × 3, float64 | 960.4 | 258.4 | 3.72× faster |
| identity | 32 × 32 | 1,220.6 | 328.3 | 3.72× faster |
| Output reuse: trunc | 8 × 3, float64 | 209.4 | 56.2 | 3.72× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,372.9 | 6,535.4 | 3.73× faster |
| integer operator.bitwise and | 3 elements, int64 | 277.9 | 74.4 | 3.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,916.5 | 1,583.5 | 3.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,386.7 | 1,172.0 | 3.74× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,703.8 | 722.3 | 3.74× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,705.6 | 721.7 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,625.0 | 1,500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,156.2 | 308.3 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,603.8 | 693.2 | 3.76× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 443.3 | 118.0 | 3.76× faster |
| integer operator.bitwise or | 3 elements, int64 | 279.0 | 74.2 | 3.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,875.0 | 1,562.5 | 3.76× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,479.6 | 393.1 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,958.5 | 1,583.0 | 3.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,575.8 | 948.2 | 3.77× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,477.0 | 1,450.0 | 3.78× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,204.2 | 583.3 | 3.78× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 14,964.8 | 3,958.1 | 3.78× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 650.7 | 172.0 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,833.5 | 1,541.9 | 3.78× faster |
| variable-count repeat | 8 elements, float64, contiguous | 791.0 | 209.1 | 3.78× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,489.5 | 1,450.0 | 3.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| operator.xor | 3 elements | 281.1 | 74.2 | 3.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,354.0 | 884.4 | 3.79× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,908.7 | 1,557.9 | 3.79× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,810.4 | 6,537.5 | 3.80× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,904.3 | 7,348.0 | 3.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,216.1 | 583.5 | 3.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,357.9 | 883.8 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,936.9 | 1,562.5 | 3.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,357.1 | 883.5 | 3.80× faster |
| array equal | 3 elements | 789.5 | 207.7 | 3.80× faster |
| integer operator.add | 3 elements, int64 | 282.1 | 74.2 | 3.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,365.7 | 884.3 | 3.81× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 208.0 | 3.81× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,367.5 | 884.1 | 3.81× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,342.6 | 877.4 | 3.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,020.5 | 792.1 | 3.81× faster |
| operator.right shift | 3 elements | 283.5 | 74.3 | 3.81× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,845.9 | 6,512.5 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,562.5 | 1,458.0 | 3.82× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,291.7 | 600.0 | 3.82× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,714.5 | 1,233.3 | 3.82× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 820.8 | 214.6 | 3.83× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 337,911.6 | 88,312.3 | 3.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,767.3 | 723.0 | 3.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 658.5 | 171.9 | 3.83× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,277.1 | 333.3 | 3.83× faster |
| integer operator.multiply | 3 elements, int64 | 283.1 | 73.8 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 500.0 | 3.83× faster |
| integer operator.subtract | 3 elements, int64 | 279.6 | 72.9 | 3.83× faster |
| array equiv | 1,024 elements | 1,394.6 | 363.6 | 3.83× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 562,867.7 | 146,580.4 | 3.84× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 339,609.9 | 88,413.0 | 3.84× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,341.3 | 869.5 | 3.84× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,877.1 | 487.5 | 3.85× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,344.4 | 868.2 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,583.6 | 1,707.9 | 3.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,667.0 | 1,728.9 | 3.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.1 | 583.0 | 3.86× faster |
| Array method: any | 3 elements | 770.8 | 199.7 | 3.86× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 692.1 | 179.2 | 3.86× faster |
| operator.left shift | 3 elements | 284.7 | 73.7 | 3.86× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,429.2 | 6,581.3 | 3.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,958.0 | 1,541.9 | 3.86× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,672.0 | 948.2 | 3.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,347.7 | 864.3 | 3.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,651.7 | 2,491.4 | 3.87× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,937.5 | 500.0 | 3.87× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,937.5 | 500.0 | 3.87× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,937.5 | 500.0 | 3.87× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,204.2 | 568.8 | 3.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,657.6 | 2,491.5 | 3.88× faster |
| Output reuse: subtract | 8 × 3, float64 | 353.5 | 91.1 | 3.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,354.2 | 863.8 | 3.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,883.6 | 741.2 | 3.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,645.5 | 1,708.0 | 3.89× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 792.0 | 3.89× faster |
| Output reuse: multiply | 8 × 3, float64 | 354.5 | 91.0 | 3.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,084.0 | 792.0 | 3.89× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 800.1 | 205.4 | 3.90× faster |
| Output reuse: copysign | 8 × 3, float64 | 351.1 | 90.1 | 3.90× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,084.0 | 790.9 | 3.90× faster |
| arange: float dtype | 10,000 elements | 3,545.2 | 909.2 | 3.90× faster |
| logical or | 1,024 elements | 1,069.5 | 273.6 | 3.91× faster |
| Output reuse: maximum | 8 × 3, float64 | 362.6 | 92.7 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 500.0 | 3.92× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,645.8 | 6,533.4 | 3.93× faster |
| Arguments: take clip | 8 × 3, float64 | 713.6 | 181.6 | 3.93× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,671.9 | 3,476.2 | 3.93× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,804.2 | 6,556.3 | 3.94× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,315.4 | 62,795.6 | 3.94× faster |
| Output reuse: minimum | 8 × 3, float64 | 362.0 | 91.9 | 3.94× faster |
| array equal | 1,024 elements | 1,257.1 | 319.1 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,583.5 | 1,417.0 | 3.94× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,190.7 | 809.3 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,583.0 | 1,416.0 | 3.94× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 669.6 | 169.6 | 3.95× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,055.2 | 62,575.2 | 3.95× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.9 | 145.5 | 3.95× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 959.0 | 3.95× faster |
| Array method: all | 1,024 elements | 1,069.9 | 270.4 | 3.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,887.5 | 729.5 | 3.96× faster |
| interp.unordered | 3 elements | 518.9 | 131.0 | 3.96× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,669.9 | 1,179.3 | 3.96× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,479.2 | 2,645.3 | 3.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,770.5 | 1,708.0 | 3.96× faster |
| isclose | 128 × 128, strided int64, broadcast column | 54,257.6 | 13,686.4 | 3.96× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 653.2 | 164.6 | 3.97× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 249,414.4 | 62,796.6 | 3.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,146.0 | 791.5 | 3.97× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.4 | 169.1 | 3.98× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,970.8 | 6,529.2 | 3.98× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 249,156.9 | 62,585.6 | 3.98× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 615.9 | 154.7 | 3.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 580.7 | 145.8 | 3.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.0 | 144.4 | 3.98× faster |
| Arguments: index range | 512 × 3, float64 | 16,862.5 | 4,225.0 | 3.99× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,077.8 | 770.6 | 3.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,167.0 | 792.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,167.0 | 792.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 875.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,833.5 | 958.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 124.9 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 124.9 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,099.6 | 1,024.1 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 833.0 | 208.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 578.5 | 144.4 | 4.01× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,102.9 | 1,023.9 | 4.01× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 519.5 | 129.6 | 4.01× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,845.8 | 460.4 | 4.01× faster |
| repeat | 1,024 elements | 1,256.2 | 313.3 | 4.01× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 661.5 | 164.7 | 4.02× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 462.9 | 115.1 | 4.02× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,121.6 | 1,024.7 | 4.02× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,375.0 | 1,583.0 | 4.03× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 587.4 | 145.8 | 4.03× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,159.5 | 3,015.1 | 4.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,078.1 | 762.9 | 4.03× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,405.7 | 348.2 | 4.04× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,586.5 | 392.9 | 4.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,688.8 | 665.4 | 4.04× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 590.7 | 146.2 | 4.04× faster |
| trace | 1 × 3 | 697.0 | 172.3 | 4.05× faster |
| ravel multi index | 3 elements | 614.1 | 151.7 | 4.05× faster |
| Output reuse: prod | 512 × 3, float64 | 3,811.3 | 941.0 | 4.05× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 442.6 | 109.3 | 4.05× faster |
| ones | 1,024 elements | 725.4 | 179.1 | 4.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,916.5 | 1,459.0 | 4.06× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,758.2 | 1,419.7 | 4.06× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 444.7 | 109.6 | 4.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,937.5 | 1,459.0 | 4.07× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 542.0 | 4.07× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,292.0 | 562.5 | 4.07× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 530.8 | 130.3 | 4.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,700.0 | 662.5 | 4.08× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 64,481.6 | 15,818.9 | 4.08× faster |
| integer true divide | 3 elements, int64 | 550.4 | 135.0 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,292.0 | 1,542.0 | 4.08× faster |
| in-place mod | 1,024 elements | 2,041.0 | 500.0 | 4.08× faster |
| integer divide | 3 elements, int64 | 550.7 | 134.9 | 4.08× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 676.8 | 165.4 | 4.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,068.7 | 749.7 | 4.09× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,582.9 | 875.0 | 4.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,918.3 | 712.6 | 4.10× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,681.7 | 897.5 | 4.10× faster |
| Output reuse: copysign | 512 × 3, float64 | 945.5 | 230.3 | 4.11× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,148.8 | 2,471.9 | 4.11× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 536.0 | 130.5 | 4.11× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.9 | 162.8 | 4.11× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 713.9 | 173.3 | 4.12× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 669.3 | 162.4 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,354.0 | 1,541.5 | 4.12× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 682.0 | 165.4 | 4.12× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 714.4 | 173.2 | 4.12× faster |
| round | 1,024 elements | 770.0 | 186.4 | 4.13× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,554.2 | 375.0 | 4.14× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,350.7 | 808.3 | 4.15× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,037.1 | 1,936.8 | 4.15× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 542.0 | 4.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,542.0 | 1,333.0 | 4.16× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,302.2 | 1,034.3 | 4.16× faster |
| 2D vector addition | indexed row, tuple as left operand | 543.5 | 130.6 | 4.16× faster |
| around | 1,024 elements | 798.5 | 191.8 | 4.16× faster |
| squared length | 128 values, stepped bool | 203.2 | 48.8 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,479.0 | 833.5 | 4.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,631.7 | 4,695.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,709.0 | 1,125.0 | 4.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,583.0 | 1,333.1 | 4.19× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 809.5 | 193.1 | 4.19× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,338.1 | 1,034.7 | 4.19× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 4,777.5 | 1,139.0 | 4.19× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 834.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,474.9 | 1,065.4 | 4.20× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 183.6 | 43.6 | 4.21× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,281.2 | 541.7 | 4.21× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 622.5 | 147.7 | 4.21× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,317.0 | 548.9 | 4.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,334.0 | 1,500.0 | 4.22× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,635.0 | 10,800.9 | 4.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,554.4 | 841.1 | 4.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.1 | 541.9 | 4.23× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 544.7 | 128.8 | 4.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,333.2 | 550.8 | 4.24× faster |
| Arguments: take wrap | 8 × 3, float64 | 731.5 | 172.5 | 4.24× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,585.5 | 373.9 | 4.24× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 534.0 | 125.9 | 4.24× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 554.6 | 130.6 | 4.25× faster |
| meshgrid | two 32-element vectors | 6,499.2 | 1,529.6 | 4.25× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 539.5 | 126.8 | 4.26× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 12,015.2 | 2,821.1 | 4.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,526.5 | 826.5 | 4.27× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 202.8 | 47.5 | 4.27× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,676.7 | 11,638.6 | 4.27× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 692.9 | 162.3 | 4.27× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,132.0 | 265.1 | 4.27× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 692.7 | 162.1 | 4.27× faster |
| 2D vector addition | indexed row, tuple as right operand | 544.2 | 127.4 | 4.27× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 181.0 | 42.3 | 4.28× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 558.6 | 130.5 | 4.28× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,539.2 | 826.8 | 4.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,575.7 | 834.8 | 4.28× faster |
| Array protocol: iter | 1,024 int64 elements | 19,889.6 | 4,641.0 | 4.29× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,541.8 | 826.2 | 4.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,834.0 | 1,125.0 | 4.30× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 205.7 | 47.9 | 4.30× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,731.6 | 2,494.6 | 4.30× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,067.7 | 713.1 | 4.30× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,666.0 | 1,083.5 | 4.31× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 528.3 | 122.6 | 4.31× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,749.3 | 2,494.3 | 4.31× faster |
| interp | 3 elements | 518.5 | 120.3 | 4.31× faster |
| argmax | 1,024 elements | 1,302.3 | 302.0 | 4.31× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 205.1 | 47.5 | 4.31× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 452.1 | 104.7 | 4.32× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,154.0 | 21,785.1 | 4.32× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,213.3 | 21,782.6 | 4.33× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 321.0 | 74.2 | 4.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,575.0 | 825.8 | 4.33× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,321.4 | 21,780.2 | 4.33× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,232.8 | 21,735.8 | 4.34× faster |
| 3D vector addition | indexed row, tuple as left operand | 566.0 | 130.5 | 4.34× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,593.9 | 597.7 | 4.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 206.4 | 47.5 | 4.34× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,334.0 | 1,458.0 | 4.34× faster |
| identity | 2 × 2 | 914.6 | 210.5 | 4.34× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,959.0 | 678.6 | 4.36× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,917.0 | 1,584.1 | 4.37× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 556.5 | 127.1 | 4.38× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,416.5 | 323.3 | 4.38× faster |
| indices | 32 × 32 | 2,089.7 | 476.6 | 4.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,591.5 | 589.5 | 4.40× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,597.8 | 589.7 | 4.41× faster |
| Output reuse: var | 512 × 3, float64 | 12,899.7 | 2,926.7 | 4.41× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 282,670.4 | 64,126.6 | 4.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.5 | 500.0 | 4.42× faster |
| 3D vector addition | indexed row, tuple as right operand | 566.4 | 128.2 | 4.42× faster |
| Arguments: searchsorted right | 8 elements | 636.4 | 144.0 | 4.42× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 563.7 | 127.5 | 4.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,792.0 | 1,083.5 | 4.42× faster |
| Output reuse: std | 512 × 3, float64 | 13,362.4 | 3,018.9 | 4.43× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 551.5 | 124.6 | 4.43× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,597.5 | 811.6 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 332.9 | 4.44× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,328.0 | 748.9 | 4.44× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,023.3 | 903.1 | 4.45× faster |
| floor divide | 1,024 elements | 5,159.7 | 1,157.6 | 4.46× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 39,610.1 | 8,844.3 | 4.48× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,670.8 | 372.9 | 4.48× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 778.6 | 173.7 | 4.48× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 8,538.4 | 1,904.6 | 4.48× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,717.4 | 605.1 | 4.49× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,514.7 | 1,671.7 | 4.50× faster |
| Array method: mean | 1,024 elements | 1,421.4 | 315.9 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 688.3 | 153.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 691.9 | 153.6 | 4.50× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,328.6 | 1,182.8 | 4.51× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 332.9 | 4.51× faster |
| Output reuse: argmin | 8 × 3, float64 | 576.4 | 127.7 | 4.51× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,005.4 | 887.4 | 4.51× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 637.7 | 141.3 | 4.51× faster |
| Output reuse: argmax | 8 × 3, float64 | 578.5 | 128.1 | 4.52× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,627.8 | 581.7 | 4.52× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,791.6 | 839.1 | 4.52× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,886.6 | 859.4 | 4.52× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 635.4 | 140.3 | 4.53× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,625.0 | 358.3 | 4.54× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 639.3 | 141.0 | 4.54× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,019.2 | 885.7 | 4.54× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 631.0 | 139.0 | 4.54× faster |
| Arguments: index range | 8 × 3, float64 | 1,268.9 | 279.5 | 4.54× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,630.0 | 359.0 | 4.54× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,715.0 | 597.5 | 4.54× faster |
| Output reuse: not equal | 512 × 3, float64 | 916.7 | 201.6 | 4.55× faster |
| ptp | 1,024 elements | 1,510.1 | 331.1 | 4.56× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,424.9 | 312.4 | 4.56× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,925.8 | 860.4 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 634.4 | 139.0 | 4.56× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,709.6 | 592.8 | 4.57× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 635.6 | 139.0 | 4.57× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,713.9 | 593.4 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,665.5 | 582.4 | 4.58× faster |
| integer operator.true divide | 3 elements, int64 | 574.9 | 125.5 | 4.58× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 194,762.7 | 42,462.6 | 4.59× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 850.8 | 185.4 | 4.59× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,956.2 | 1,079.2 | 4.59× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 196,565.4 | 42,779.6 | 4.59× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.5 | 178.4 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,687.5 | 583.5 | 4.61× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,512.0 | 4,235.6 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,687.4 | 583.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,687.5 | 583.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,687.5 | 583.0 | 4.61× faster |
| Output reuse: greater equal | 512 × 3, float64 | 918.4 | 199.1 | 4.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,682.8 | 581.4 | 4.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,500.0 | 541.0 | 4.62× faster |
| Output reuse: amin | 512 × 3, float64 | 6,614.5 | 1,428.5 | 4.63× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,124.9 | 458.5 | 4.63× faster |
| Arguments: ones like shape | 8 × 3, float64 | 815.6 | 175.9 | 4.64× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 629.9 | 135.4 | 4.65× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,000.5 | 5,372.0 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 631.0 | 135.3 | 4.67× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,408.6 | 1,159.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 630.7 | 135.1 | 4.67× faster |
| divmod | 3 elements | 631.0 | 135.1 | 4.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,089.7 | 875.0 | 4.67× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 750.3 | 160.4 | 4.68× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,178.9 | 465.8 | 4.68× faster |
| broadcast shapes | 3 elements | 754.1 | 160.9 | 4.69× faster |
| full | 3 elements | 486.4 | 103.5 | 4.70× faster |
| Arguments: var correction | 512 × 3, float64 | 13,314.6 | 2,822.9 | 4.72× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,366.7 | 2,833.3 | 4.72× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,881.3 | 1,458.3 | 4.72× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,116.7 | 872.4 | 4.72× faster |
| bincount | 1,024 elements | 1,558.7 | 330.3 | 4.72× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,324.8 | 492.6 | 4.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,415.9 | 723.3 | 4.72× faster |
| Arguments: fromiter count | 512 Python integers | 6,106.3 | 1,291.7 | 4.73× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,079.6 | 2,978.2 | 4.73× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,485.1 | 525.6 | 4.73× faster |
| Output reuse: greater equal | 8 × 3, float64 | 364.5 | 77.0 | 4.73× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,220.8 | 2,791.6 | 4.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 562.5 | 4.74× faster |
| prod | 1,024 elements | 2,170.7 | 457.3 | 4.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 500.0 | 4.75× faster |
| broadcast shapes | 1,024 elements | 762.7 | 160.5 | 4.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,583.5 | 332.9 | 4.76× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 604.5 | 4.76× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,514.6 | 736.8 | 4.77× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,604.2 | 545.8 | 4.77× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 465.1 | 97.4 | 4.78× faster |
| vecdot | 3 elements | 476.0 | 99.6 | 4.78× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,273.0 | 475.0 | 4.79× faster |
| in-place floor divide | 3 elements | 500.0 | 104.5 | 4.79× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,022.9 | 631.1 | 4.79× faster |
| Arguments: bincount weights | 512 elements | 1,637.5 | 341.7 | 4.79× faster |
| ones like | 1,024 elements | 879.8 | 183.5 | 4.79× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,729.2 | 2,854.2 | 4.81× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,195.1 | 871.7 | 4.81× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,420.8 | 710.2 | 4.82× faster |
| Arguments: std correction | 512 × 3, float64 | 13,756.2 | 2,854.2 | 4.82× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,847.9 | 2,872.9 | 4.82× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,998.3 | 621.9 | 4.82× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 637.1 | 132.1 | 4.82× faster |
| full like | 3 elements | 597.6 | 123.9 | 4.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 740.4 | 153.3 | 4.83× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,028.3 | 834.2 | 4.83× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 741.5 | 153.5 | 4.83× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,752.1 | 8,633.1 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D vector subtraction | existing row, tuple as right operand | 461.7 | 95.2 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D vector addition | existing row, tuple as right operand | 471.3 | 97.0 | 4.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,585.3 | 737.1 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,236.2 | 870.5 | 4.87× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,866.6 | 1,000.0 | 4.87× faster |
| moveaxis | 1 × 3 | 1,566.4 | 321.8 | 4.87× faster |
| moveaxis | 16 × 64 | 1,566.7 | 321.8 | 4.87× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,418.9 | 496.7 | 4.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,437.5 | 500.0 | 4.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,080.7 | 631.8 | 4.88× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,542.0 | 520.5 | 4.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,250.3 | 867.4 | 4.90× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,253.1 | 867.5 | 4.90× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,614.6 | 736.7 | 4.91× faster |
| 2D vector subtraction | existing row, tuple as left operand | 464.3 | 94.6 | 4.91× faster |
| Output reuse: less | 512 × 3, float64 | 916.9 | 186.8 | 4.91× faster |
| Output reuse: greater | 512 × 3, float64 | 917.8 | 186.9 | 4.91× faster |
| Output reuse: less equal | 512 × 3, float64 | 917.4 | 186.7 | 4.91× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,666.5 | 542.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,666.5 | 542.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,667.0 | 541.9 | 4.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 584.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 583.9 | 4.92× faster |
| Output reuse: equal | 512 × 3, float64 | 918.0 | 186.4 | 4.93× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.1 | 1,708.0 | 4.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,291.5 | 666.5 | 4.94× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,249.9 | 1,667.0 | 4.95× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,558.9 | 719.1 | 4.95× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,181.1 | 3,064.7 | 4.95× faster |
| matmul | 3 elements | 524.4 | 105.7 | 4.96× faster |
| fromiter | 1,024 elements | 11,794.6 | 2,376.1 | 4.96× faster |
| Output reuse: hypot | 8 × 3, float64 | 395.8 | 79.6 | 4.97× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,274.7 | 256.1 | 4.98× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 174,467.1 | 35,040.7 | 4.98× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,958.1 | 2,000.0 | 4.98× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,411.0 | 885.7 | 4.98× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,344.0 | 269.8 | 4.98× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 520.5 | 104.5 | 4.98× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 468.5 | 94.0 | 4.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 489.3 | 98.2 | 4.98× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 833.0 | 166.9 | 4.99× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 454.3 | 91.0 | 4.99× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 688,876.5 | 138,002.7 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 292.1 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.6 | 292.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,708.0 | 542.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| mod | 1,024 elements | 5,199.5 | 1,040.1 | 5.00× faster |
| remainder | 1,024 elements | 5,199.7 | 1,040.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,562.5 | 312.5 | 5.00× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 174,014.4 | 34,804.1 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,375.6 | 871.7 | 5.02× faster |
| where | 3 elements | 531.7 | 105.6 | 5.03× faster |
| 3D vector subtraction | existing row, tuple as right operand | 485.4 | 96.4 | 5.03× faster |
| 2D vector addition | existing row, tuple as left operand | 472.5 | 93.7 | 5.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,624.9 | 916.5 | 5.05× faster |
| zeros like | 1,024 elements | 821.0 | 162.7 | 5.05× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,472.2 | 885.7 | 5.05× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 583.6 | 115.5 | 5.05× faster |
| 3D vector addition | existing row, tuple as right operand | 494.7 | 97.9 | 5.05× faster |
| all | 1,024 elements | 1,481.2 | 292.9 | 5.06× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,673.7 | 725.6 | 5.06× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 457.7 | 90.2 | 5.07× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,479.5 | 291.5 | 5.08× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,733.9 | 1,915.0 | 5.08× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,349.0 | 5,966.3 | 5.09× faster |
| Array method: sum | 3 elements | 389.7 | 76.6 | 5.09× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,333.1 | 458.0 | 5.09× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 3,465.7 | 679.9 | 5.10× faster |
| zeros like: dtype=float | 512 elements | 829.2 | 162.5 | 5.10× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,630.6 | 711.2 | 5.10× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 562.5 | 5.11× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,530.9 | 886.1 | 5.11× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,020.5 | 1,959.0 | 5.12× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,156.2 | 420.8 | 5.12× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,354.5 | 459.0 | 5.13× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 19,232.1 | 3,746.1 | 5.13× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,895.5 | 562.5 | 5.15× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,499.9 | 291.0 | 5.15× faster |
| zeros like: dtype=int | 512 elements | 837.5 | 162.5 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 680.0 | 131.8 | 5.16× faster |
| 3D vector subtraction | existing row, tuple as left operand | 487.2 | 94.4 | 5.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,153.8 | 610.0 | 5.17× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 478.6 | 92.5 | 5.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 490.9 | 94.7 | 5.18× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 685.9 | 132.0 | 5.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,983.3 | 764.6 | 5.21× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,562.5 | 875.0 | 5.21× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,520.5 | 291.5 | 5.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,042.0 | 583.0 | 5.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,520.5 | 291.0 | 5.22× faster |
| stack | 3 elements | 1,254.9 | 240.1 | 5.23× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,834.0 | 542.0 | 5.23× faster |
| repeat | 3 elements | 576.0 | 110.1 | 5.23× faster |
| Output reuse: stack | 8 × 3, float64 | 1,474.4 | 281.8 | 5.23× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 481.9 | 92.1 | 5.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,166.5 | 604.5 | 5.24× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,313.9 | 632.1 | 5.24× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 171,366.7 | 32,611.9 | 5.25× faster |
| 3D vector addition | existing row, tuple as left operand | 495.5 | 94.3 | 5.26× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,827.1 | 535.9 | 5.28× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,831.5 | 536.6 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,331.2 | 630.7 | 5.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 583.5 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 291.5 | 5.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,541.0 | 291.4 | 5.29× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,351.2 | 633.5 | 5.29× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,493.8 | 471.4 | 5.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,242.0 | 423.5 | 5.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,541.0 | 291.0 | 5.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,541.0 | 291.0 | 5.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 291.0 | 5.29× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 326.1 | 61.6 | 5.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,602.9 | 302.4 | 5.30× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,598.7 | 301.6 | 5.30× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,600.6 | 301.9 | 5.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,875.1 | 542.0 | 5.30× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,603.0 | 302.1 | 5.31× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 30,083.4 | 5,668.7 | 5.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,924.3 | 738.9 | 5.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,103.9 | 583.5 | 5.32× faster |
| sum | 1,024 elements | 1,055.0 | 198.2 | 5.32× faster |
| 2D vector cross product | pre-existing rows | 303.1 | 56.8 | 5.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,666.0 | 500.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,666.0 | 500.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,333.0 | 625.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,666.5 | 500.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,666.6 | 500.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,666.5 | 875.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,667.0 | 875.0 | 5.33× faster |
| flatnonzero | 1,024 elements | 2,637.0 | 494.2 | 5.34× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,562.5 | 291.5 | 5.36× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,237.0 | 603.5 | 5.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,833.0 | 5.36× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 173,684.6 | 32,350.9 | 5.37× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 291.0 | 5.37× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,562.5 | 291.0 | 5.37× faster |
| clip | 1,024 elements | 1,899.2 | 353.7 | 5.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,792.0 | 5.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,658.7 | 681.0 | 5.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| Output reuse: less | 8 × 3, float64 | 364.2 | 67.5 | 5.40× faster |
| Output reuse: not equal | 8 × 3, float64 | 364.3 | 67.5 | 5.40× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,448.6 | 824.0 | 5.40× faster |
| nonzero | 1,024 elements | 2,391.6 | 442.7 | 5.40× faster |
| integer divide | 1,024 elements, int64 | 1,603.0 | 296.2 | 5.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 500.0 | 5.42× faster |
| Output reuse: greater | 8 × 3, float64 | 365.6 | 67.5 | 5.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,709.0 | 500.0 | 5.42× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,573.0 | 843.7 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,583.0 | 292.0 | 5.42× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,583.5 | 292.0 | 5.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,583.9 | 292.1 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.5 | 292.0 | 5.42× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,583.5 | 292.0 | 5.42× faster |
| Output reuse: equal | 8 × 3, float64 | 364.5 | 67.2 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.9 | 292.0 | 5.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,583.9 | 292.0 | 5.43× faster |
| integer operator.matmul | 3 elements, int64 | 508.0 | 93.6 | 5.43× faster |
| Output reuse: less equal | 8 × 3, float64 | 363.5 | 67.0 | 5.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| integer true divide | 1,024 elements, int64 | 1,609.8 | 295.9 | 5.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.9 | 291.0 | 5.44× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,264.0 | 21,899.0 | 5.45× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,228.0 | 775.9 | 5.45× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,233.2 | 776.4 | 5.45× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,716.7 | 5,633.3 | 5.45× faster |
| broadcast to | 1,024 elements | 1,381.3 | 252.6 | 5.47× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,198.4 | 21,780.5 | 5.47× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 556.7 | 101.7 | 5.48× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 667.2 | 121.7 | 5.48× faster |
| random.randint | 1,024 elements | 8,427.6 | 1,537.7 | 5.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,355.3 | 247.1 | 5.49× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,604.5 | 292.1 | 5.49× faster |
| broadcast to | 3 elements | 1,391.1 | 253.1 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.1 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.1 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,581.3 | 287.5 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.1 | 500.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,247.4 | 226.7 | 5.50× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,177.1 | 6,014.5 | 5.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.0 | 520.5 | 5.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.1 | 520.5 | 5.52× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,469.7 | 807.9 | 5.53× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 270.5 | 5.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 541.0 | 5.55× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 270.5 | 5.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,415.9 | 975.9 | 5.55× faster |
| zeros like: dtype=bool | 8 elements | 729.2 | 131.2 | 5.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 292.1 | 5.56× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,880.0 | 697.2 | 5.57× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,505.5 | 270.5 | 5.57× faster |
| ravel multi index | 1,024 elements | 3,629.0 | 650.7 | 5.58× faster |
| meshgrid | two 3-element vectors | 5,896.3 | 1,056.7 | 5.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,625.0 | 291.0 | 5.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 291.0 | 5.58× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,625.0 | 290.9 | 5.59× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,421.2 | 610.5 | 5.60× faster |
| interp.unordered | 1,024 elements | 52,909.7 | 9,434.6 | 5.61× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,416.8 | 965.0 | 5.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,812.5 | 500.0 | 5.63× faster |
| amin | 1,024 elements | 925.5 | 164.5 | 5.63× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,626.0 | 822.3 | 5.63× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,540.1 | 806.6 | 5.63× faster |
| amax | 1,024 elements | 922.2 | 163.7 | 5.63× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,921.3 | 695.5 | 5.64× faster |
| argwhere | 1,024 elements | 3,784.2 | 670.9 | 5.64× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,431.4 | 27,012.6 | 5.64× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,619.7 | 286.8 | 5.65× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 3,977.5 | 704.2 | 5.65× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 195,848.1 | 34,672.5 | 5.65× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,525.4 | 269.7 | 5.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,062.5 | 541.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 250.1 | 5.66× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 249.9 | 5.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,833.0 | 500.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 249.9 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 249.9 | 5.67× faster |
| zeros like: dtype=int | 8 elements | 733.3 | 129.1 | 5.68× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 330.1 | 57.9 | 5.70× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,875.0 | 504.2 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 437.5 | 5.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,104.5 | 542.0 | 5.73× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 225,564.2 | 39,376.7 | 5.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,624.9 | 458.0 | 5.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,625.0 | 458.0 | 5.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,368.2 | 587.2 | 5.74× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,907.9 | 506.8 | 5.74× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,424.3 | 944.7 | 5.74× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 250.1 | 5.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,687.3 | 815.0 | 5.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,437.5 | 249.9 | 5.75× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,339.5 | 579.3 | 5.76× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,399.2 | 589.5 | 5.77× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 330.4 | 57.3 | 5.77× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,162.5 | 375.0 | 5.77× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 171,302.5 | 29,660.9 | 5.78× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 172,623.9 | 29,875.5 | 5.78× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,095.8 | 362.5 | 5.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,625.0 | 1,833.5 | 5.79× faster |
| linspace: dtype=float64 | 512 samples | 3,093.7 | 533.3 | 5.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,528.3 | 607.7 | 5.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,666.0 | 458.5 | 5.81× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.5 | 458.5 | 5.82× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,308.3 | 568.7 | 5.82× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 229,947.2 | 39,510.2 | 5.82× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 500.0 | 5.83× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,607.1 | 618.5 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.5 | 250.1 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 250.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 249.9 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 249.9 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 249.9 | 5.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 249.9 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 249.9 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 249.9 | 5.83× faster |
| zeros like: dtype=float | 8 elements | 729.2 | 125.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 250.1 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 250.1 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 250.1 | 5.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 249.9 | 5.84× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 249.9 | 5.84× faster |
| tile | 1,024 elements | 1,870.6 | 320.4 | 5.84× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,335.4 | 400.0 | 5.84× faster |
| zeros like: dtype=bool | 512 elements | 779.2 | 133.4 | 5.84× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,178.5 | 544.1 | 5.84× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 417.0 | 5.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,583.0 | 270.5 | 5.85× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,959.9 | 39,971.5 | 5.85× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,341.7 | 570.7 | 5.86× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,453.2 | 760.1 | 5.86× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,014.8 | 39,938.9 | 5.86× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,453.2 | 759.6 | 5.86× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 309,967.0 | 52,799.5 | 5.87× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 173,732.4 | 29,582.8 | 5.87× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,666.7 | 283.3 | 5.88× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 173,251.1 | 29,406.7 | 5.89× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,458.0 | 417.0 | 5.89× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 57,675.4 | 9,763.6 | 5.91× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,411.0 | 915.6 | 5.91× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,801.5 | 39,542.5 | 5.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,707.9 | 458.0 | 5.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,709.0 | 458.0 | 5.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 250.0 | 5.92× faster |
| Array method: any | 1,024 elements | 1,190.6 | 201.0 | 5.92× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,752.0 | 633.3 | 5.92× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,276.7 | 552.5 | 5.93× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 174,704.0 | 29,453.9 | 5.93× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 436.5 | 73.6 | 5.93× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 333.5 | 5.93× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,979.5 | 333.0 | 5.94× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 84.1 | 5.95× faster |
| in-place mod | 3 elements | 500.0 | 84.1 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.1 | 5.95× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,729.5 | 458.6 | 5.95× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,207.7 | 202.8 | 5.96× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 996.1 | 167.0 | 5.96× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 997.1 | 167.0 | 5.97× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,225.6 | 205.1 | 5.98× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,427.1 | 740.6 | 5.98× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 436.2 | 72.9 | 5.98× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 436.2 | 72.9 | 5.98× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,766.0 | 462.0 | 5.99× faster |
| split | 1,024 elements | 3,888.7 | 649.4 | 5.99× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 436.9 | 72.9 | 5.99× faster |
| array split | 1,024 elements | 3,576.2 | 596.9 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,500.0 | 417.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 250.1 | 6.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 250.1 | 6.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 250.1 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 250.1 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 250.1 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 250.1 | 6.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.1 | 6.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 250.1 | 6.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.1 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 250.1 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 250.1 | 6.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 249.9 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 249.9 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 249.9 | 6.00× faster |
| argsort | 3 elements, non-monotonic | 719.6 | 119.8 | 6.01× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,106.3 | 350.0 | 6.02× faster |
| isneginf | 1,024 elements | 1,162.4 | 192.8 | 6.03× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,249.2 | 538.4 | 6.03× faster |
| take | 3 elements | 590.9 | 97.9 | 6.04× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 436.2 | 72.3 | 6.04× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 428.2 | 70.9 | 6.04× faster |
| radians | 1,024 elements | 1,276.5 | 211.4 | 6.04× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 421.6 | 69.8 | 6.04× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 436.5 | 72.3 | 6.04× faster |
| rad2deg | 1,024 elements | 1,277.0 | 211.4 | 6.04× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,638.6 | 766.7 | 6.05× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 420.1 | 69.4 | 6.06× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 428.9 | 70.7 | 6.06× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 421.3 | 69.5 | 6.06× faster |
| degrees | 1,024 elements | 1,274.9 | 210.1 | 6.07× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,845.9 | 304.1 | 6.07× faster |
| argmax | 3 elements | 614.3 | 101.0 | 6.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,520.5 | 250.1 | 6.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,520.5 | 250.1 | 6.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,374.3 | 225.9 | 6.08× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 964.6 | 158.3 | 6.09× faster |
| deg2rad | 1,024 elements | 1,274.5 | 209.1 | 6.09× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,714.6 | 609.1 | 6.10× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,062.4 | 666.0 | 6.10× faster |
| argmin | 3 elements | 616.1 | 100.9 | 6.10× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 442.8 | 72.5 | 6.11× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 5,037.7 | 824.0 | 6.11× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,212.5 | 1,179.1 | 6.12× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,714.2 | 2,240.5 | 6.12× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 235,403.4 | 38,449.2 | 6.12× faster |
| Output reuse: stack | 512 × 3, float64 | 6,078.0 | 991.5 | 6.13× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,027.3 | 819.8 | 6.13× faster |
| expand dims | 1,024 elements | 925.6 | 150.9 | 6.13× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,677.1 | 599.4 | 6.13× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,700.0 | 277.1 | 6.14× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,676.8 | 599.2 | 6.14× faster |
| expand dims | 3 elements | 930.0 | 151.5 | 6.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,359.1 | 221.0 | 6.15× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,465.9 | 238.3 | 6.15× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,389.5 | 387.8 | 6.16× faster |
| sort | 64 × 64, bool, strided axis 0 | 28,878.0 | 4,686.9 | 6.16× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,541.0 | 250.1 | 6.16× faster |
| operator.matmul | 3 elements | 514.3 | 83.4 | 6.16× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.5 | 250.1 | 6.16× faster |
| searchsorted | 3 elements | 595.3 | 96.6 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.9 | 250.1 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.9 | 250.1 | 6.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 250.1 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 250.1 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 249.9 | 6.17× faster |
| inner | 3 elements | 472.2 | 76.4 | 6.18× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 717.0 | 115.8 | 6.19× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 520.5 | 83.9 | 6.20× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,916.7 | 631.5 | 6.20× faster |
| around | 3 elements | 620.0 | 99.9 | 6.21× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,062.7 | 976.2 | 6.21× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,063.5 | 976.2 | 6.21× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,230.6 | 197.9 | 6.22× faster |
| Output reuse: left shift | 8 × 3, int64 | 419.8 | 67.3 | 6.24× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,387.1 | 702.9 | 6.24× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,124.9 | 500.0 | 6.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 249.9 | 6.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,562.5 | 249.9 | 6.25× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,745.8 | 279.1 | 6.26× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 901.2 | 143.9 | 6.26× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,325.4 | 211.6 | 6.26× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,389.2 | 700.0 | 6.27× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,785.3 | 443.5 | 6.28× faster |
| Array method: mean | 3 elements | 1,198.5 | 190.8 | 6.28× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,706.2 | 270.9 | 6.30× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,441.7 | 387.5 | 6.30× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,345.8 | 687.5 | 6.32× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,651.6 | 577.6 | 6.32× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 72,904.1 | 11,516.5 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 250.1 | 6.33× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,637.7 | 574.6 | 6.33× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 188,915.8 | 29,835.2 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 250.0 | 6.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,583.0 | 249.9 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.9 | 249.9 | 6.34× faster |
| Output reuse: right shift | 8 × 3, int64 | 418.9 | 66.0 | 6.34× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 322.3 | 50.8 | 6.35× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,037.5 | 1,579.2 | 6.36× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,710.4 | 426.1 | 6.36× faster |
| array split | 3 elements | 3,092.2 | 486.1 | 6.36× faster |
| split | 3 elements | 3,425.7 | 538.4 | 6.36× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,078.1 | 169.4 | 6.37× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,978.5 | 780.6 | 6.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,334.0 | 209.0 | 6.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 4,030.3 | 630.9 | 6.39× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,426.7 | 1,004.3 | 6.40× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,042.1 | 20,467.3 | 6.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 208.0 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 208.0 | 6.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 208.0 | 6.41× faster |
| hstack | 3 elements | 839.1 | 130.8 | 6.42× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,993.2 | 20,360.0 | 6.43× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 4,069.3 | 632.5 | 6.43× faster |
| in-place bitwise and | 3 elements | 541.0 | 84.1 | 6.44× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,247.1 | 193.7 | 6.44× faster |
| in-place bitwise or | 3 elements | 541.4 | 84.1 | 6.44× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 4,095.9 | 634.9 | 6.45× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,634.9 | 563.3 | 6.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,541.7 | 703.2 | 6.46× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,534.0 | 700.8 | 6.47× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 191,087.5 | 29,536.4 | 6.47× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,459.8 | 997.3 | 6.48× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,618.0 | 712.3 | 6.48× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,638.3 | 560.8 | 6.49× faster |
| linspace: dtype=int64 | 512 samples | 3,839.6 | 591.6 | 6.49× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,167.0 | 333.5 | 6.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 250.1 | 6.50× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,584.3 | 705.3 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,625.0 | 250.0 | 6.50× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,490.0 | 997.5 | 6.51× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,354.5 | 208.0 | 6.51× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,458.0 | 375.0 | 6.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,458.0 | 375.0 | 6.55× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,108.9 | 473.5 | 6.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 862.6 | 131.0 | 6.58× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 865.2 | 131.2 | 6.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.0 | 334.0 | 6.61× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,862.5 | 1,187.5 | 6.62× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,496.5 | 978.7 | 6.64× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 260,975.4 | 39,281.8 | 6.64× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,384.2 | 659.2 | 6.65× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 261,083.2 | 39,185.1 | 6.66× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,668.6 | 700.4 | 6.67× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,526.8 | 979.0 | 6.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,062.5 | 459.0 | 6.67× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,630.5 | 1,291.1 | 6.68× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 881.5 | 131.8 | 6.69× faster |
| diagflat | 32 elements | 2,514.5 | 375.7 | 6.69× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 194,047.9 | 28,988.6 | 6.69× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 883.6 | 132.0 | 6.69× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,395.5 | 208.0 | 6.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 229.5 | 6.72× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,714.6 | 255.2 | 6.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,164.1 | 470.7 | 6.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,490.0 | 518.4 | 6.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,208.5 | 625.0 | 6.73× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 195,859.0 | 29,086.6 | 6.73× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,428.4 | 954.1 | 6.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,492.9 | 517.1 | 6.76× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,258.3 | 333.3 | 6.77× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,830.3 | 859.9 | 6.78× faster |
| dot | 3 elements | 368.3 | 54.3 | 6.78× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,417.0 | 208.5 | 6.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,416.1 | 208.0 | 6.81× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,124.9 | 459.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,233.3 | 327.1 | 6.83× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,578.5 | 230.2 | 6.86× faster |
| 2D vector dot product | pre-existing rows | 368.8 | 53.6 | 6.88× faster |
| Output reuse: round | 8 × 3, float64 | 565.6 | 82.2 | 6.88× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,585.0 | 230.2 | 6.89× faster |
| mean | 1,024 elements | 1,598.1 | 232.1 | 6.89× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,225.0 | 758.4 | 6.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 416.5 | 6.90× faster |
| 3D vector dot product | pre-existing rows | 376.9 | 54.3 | 6.94× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,628.1 | 522.9 | 6.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,162.3 | 455.7 | 6.94× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,264.4 | 21,845.9 | 6.97× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,600.0 | 372.9 | 6.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,104.5 | 875.0 | 6.98× faster |
| Output reuse: radians | 512 × 3, float64 | 1,714.9 | 245.6 | 6.98× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.1 | 208.5 | 6.99× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 849.6 | 121.4 | 7.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 375.0 | 7.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,202.1 | 314.5 | 7.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,667.0 | 666.5 | 7.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,247.4 | 178.1 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,545.1 | 647.6 | 7.02× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,356.3 | 477.1 | 7.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,708.0 | 666.0 | 7.07× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 197,753.1 | 27,923.1 | 7.08× faster |
| round | 3 elements | 596.9 | 84.3 | 7.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 846.5 | 119.5 | 7.09× faster |
| Arguments: take clip | 512 × 3, float64 | 4,462.5 | 629.2 | 7.09× faster |
| ones | 3 elements | 558.7 | 78.7 | 7.10× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,660.0 | 514.9 | 7.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.1 | 187.5 | 7.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,667.0 | 375.0 | 7.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,083.5 | 291.0 | 7.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,583.0 | 500.0 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,131.1 | 157.3 | 7.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,604.5 | 500.0 | 7.21× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| fabs | 1,024 elements | 1,292.1 | 179.2 | 7.21× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 399.4 | 55.3 | 7.22× faster |
| ones like | 3 elements | 710.3 | 98.2 | 7.23× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,862.3 | 808.9 | 7.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,812.5 | 250.1 | 7.25× faster |
| Arguments: unique options | 512 elements | 20,402.0 | 2,808.3 | 7.26× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,224.9 | 719.1 | 7.27× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,520.5 | 209.0 | 7.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,520.5 | 209.0 | 7.28× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,325.5 | 731.4 | 7.28× faster |
| isclose | 1,024 elements | 9,759.2 | 1,337.7 | 7.30× faster |
| squared length | 3 elements | 387.5 | 52.9 | 7.32× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 400.4 | 54.7 | 7.32× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,656.3 | 499.3 | 7.32× faster |
| Output reuse: all | 512 × 3, float64 | 4,478.0 | 610.8 | 7.33× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,387.0 | 595.7 | 7.36× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 364.6 | 49.5 | 7.37× faster |
| 3D vector squared length | pre-existing rows | 391.2 | 53.0 | 7.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,624.9 | 625.0 | 7.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,624.9 | 625.0 | 7.40× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 208.0 | 7.41× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 208.0 | 7.41× faster |
| Output reuse: sum | 8 × 3, float64 | 1,121.5 | 151.1 | 7.42× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,385.3 | 590.6 | 7.42× faster |
| coplanar: integer points | 10,000 elements | 84,364.0 | 11,329.6 | 7.45× faster |
| linspace: dtype=bool | 512 samples | 3,514.5 | 470.8 | 7.46× faster |
| 2D vector squared length | pre-existing rows | 390.5 | 52.3 | 7.47× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 261,474.5 | 34,971.2 | 7.48× faster |
| allclose | 1,024 elements | 10,672.8 | 1,427.3 | 7.48× faster |
| argmin | 1,024 elements | 1,302.2 | 174.0 | 7.49× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,124.9 | 417.0 | 7.49× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 261,638.9 | 34,882.1 | 7.50× faster |
| unique: return index | 8 elements | 2,725.0 | 362.5 | 7.52× faster |
| unique: return index | 512 elements | 13,852.0 | 1,835.5 | 7.55× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,145.5 | 416.1 | 7.56× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,863.0 | 510.0 | 7.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,703.1 | 752.8 | 7.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,666.2 | 747.7 | 7.58× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,145.1 | 151.0 | 7.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,466.0 | 588.9 | 7.58× faster |
| cumsum | 3 elements | 837.8 | 110.3 | 7.59× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 331,287.7 | 43,574.5 | 7.60× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.5 | 208.0 | 7.61× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,294.3 | 695.2 | 7.62× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 331,426.0 | 43,485.1 | 7.62× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 170,755.6 | 22,403.9 | 7.62× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,301.8 | 695.5 | 7.62× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,052.0 | 1,579.1 | 7.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,063.3 | 663.1 | 7.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,062.9 | 663.0 | 7.64× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,310.3 | 695.3 | 7.64× faster |
| outer | 3 elements | 1,097.7 | 143.5 | 7.65× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,277.2 | 559.2 | 7.65× faster |
| vector norm: ord=1, axis=0 | 8 elements | 956.3 | 125.0 | 7.65× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,604.5 | 209.1 | 7.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,604.5 | 209.0 | 7.68× faster |
| outer | 1,024 elements | 8,614.2 | 1,121.1 | 7.68× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 566.5 | 73.6 | 7.69× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,634.3 | 470.4 | 7.73× faster |
| linspace: dtype=int64 | 8 samples | 3,060.4 | 395.8 | 7.73× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,197.2 | 4,291.8 | 7.74× faster |
| linspace: dtype=float64 | 8 samples | 2,643.8 | 341.7 | 7.74× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 194,723.4 | 25,149.6 | 7.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,937.5 | 249.9 | 7.75× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,114.3 | 143.5 | 7.76× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,110.5 | 142.9 | 7.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 375.0 | 7.78× faster |
| Output reuse: amax | 8 × 3, float64 | 1,169.7 | 150.3 | 7.78× faster |
| isposinf | 1,024 elements | 1,482.0 | 190.3 | 7.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 417.0 | 7.79× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,842.4 | 874.4 | 7.83× faster |
| Arguments: interp period | 8 elements | 5,485.4 | 699.6 | 7.84× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,312.5 | 166.9 | 7.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,518.6 | 446.6 | 7.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 375.1 | 7.89× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,622.2 | 457.9 | 7.91× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,634.2 | 458.4 | 7.93× faster |
| isneginf | 3 elements | 800.6 | 100.8 | 7.94× faster |
| random.uniform | 3 elements | 1,065.0 | 134.1 | 7.94× faster |
| Array protocol: contains | 1,024 int64 elements | 1,190.3 | 149.8 | 7.95× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,631.0 | 456.1 | 7.96× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,852.0 | 483.7 | 7.96× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,737.4 | 343.6 | 7.97× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.5 | 167.1 | 7.98× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 249.9 | 8.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 249.9 | 8.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,097.9 | 2,633.4 | 8.01× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,112.1 | 262.6 | 8.04× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 576,781.9 | 71,630.5 | 8.05× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 206,535.7 | 25,574.9 | 8.08× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 270,507.7 | 33,479.0 | 8.08× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,830.9 | 597.6 | 8.08× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,671.0 | 453.1 | 8.10× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 203,367.4 | 25,098.1 | 8.10× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,473.5 | 552.1 | 8.10× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 270,927.1 | 33,405.7 | 8.11× faster |
| take | 1,024 elements | 2,908.5 | 358.1 | 8.12× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,854.5 | 1,458.0 | 8.13× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,675.4 | 451.2 | 8.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,042.0 | 250.0 | 8.17× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,828.7 | 20,055.8 | 8.17× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,315.8 | 528.2 | 8.17× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,518.4 | 185.6 | 8.18× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,537.2 | 552.9 | 8.21× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,375.0 | 167.1 | 8.23× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,661.2 | 19,882.9 | 8.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,826.5 | 586.0 | 8.24× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,855.8 | 467.3 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 333.1 | 8.26× faster |
| Output reuse: prod | 8 × 3, float64 | 1,105.6 | 133.5 | 8.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,312.5 | 520.6 | 8.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,565.6 | 430.3 | 8.29× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 292,076.5 | 35,198.4 | 8.30× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,865.6 | 465.8 | 8.30× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 397,251.6 | 47,861.8 | 8.30× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 397,375.5 | 47,789.4 | 8.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,083.0 | 250.1 | 8.33× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,533.3 | 304.1 | 8.33× faster |
| Output reuse: amin | 8 × 3, float64 | 1,167.9 | 140.1 | 8.34× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,717.2 | 205.8 | 8.34× faster |
| linspace: endpoint=False | 512 samples | 2,662.5 | 318.8 | 8.35× faster |
| squared distance | 3 elements | 641.2 | 76.7 | 8.36× faster |
| indices | 2 × 2 | 1,500.1 | 179.2 | 8.37× faster |
| var | 1,024 elements | 5,243.2 | 625.9 | 8.38× faster |
| 3D vector squared distance | pre-existing rows | 646.7 | 77.1 | 8.39× faster |
| std | 1,024 elements | 5,498.1 | 655.3 | 8.39× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,735.7 | 325.8 | 8.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 208.0 | 8.41× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,322.7 | 513.2 | 8.42× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,667.4 | 435.4 | 8.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,166.0 | 375.0 | 8.44× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,704.3 | 201.4 | 8.46× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,537.5 | 5,966.6 | 8.47× faster |
| cross | 1,024 × 3 | 15,013.5 | 1,770.4 | 8.48× faster |
| linspace: retstep=True | 512 samples | 2,900.0 | 341.7 | 8.49× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,516.6 | 650.0 | 8.49× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,512.5 | 295.8 | 8.49× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,868.7 | 337.5 | 8.50× faster |
| linspace: dtype=bool | 8 samples | 2,825.0 | 331.3 | 8.53× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,270.5 | 500.0 | 8.54× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,562.5 | 417.0 | 8.54× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,842.7 | 565.6 | 8.56× faster |
| logical and: int64 / int scalar first | 576 elements | 1,091.7 | 127.4 | 8.57× faster |
| diagflat | 3 elements | 2,228.9 | 259.4 | 8.59× faster |
| Arguments: index memoryview | 8 × 3, float64 | 956.3 | 111.2 | 8.60× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.61× faster |
| cumprod | 3 elements | 816.2 | 94.7 | 8.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,604.5 | 417.1 | 8.64× faster |
| logical and: int64 / int scalar | 576 elements | 1,091.7 | 126.0 | 8.66× faster |
| 2D vector squared distance | pre-existing rows | 641.1 | 74.0 | 8.67× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 400.0 | 45.9 | 8.71× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,812.5 | 1,354.5 | 8.72× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 166.9 | 8.73× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 401.5 | 45.9 | 8.74× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 240,035.6 | 27,451.8 | 8.74× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 240,010.5 | 27,407.9 | 8.76× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,277.1 | 145.8 | 8.76× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,222.0 | 17,340.1 | 8.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,292.1 | 375.0 | 8.78× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 240,373.9 | 27,359.7 | 8.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 312.5 | 8.80× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 13,129.3 | 1,491.4 | 8.80× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,098.7 | 124.7 | 8.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,833.0 | 207.9 | 8.82× faster |
| Output reuse: all | 8 × 3, float64 | 1,113.8 | 126.0 | 8.84× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 333.5 | 8.87× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 240,131.9 | 27,040.8 | 8.88× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,110.5 | 125.0 | 8.88× faster |
| ptp | 3 elements | 1,318.2 | 148.3 | 8.89× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,682.7 | 301.4 | 8.90× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,221.9 | 586.4 | 8.91× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,949.9 | 555.4 | 8.91× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 241,282.1 | 26,997.1 | 8.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,354.5 | 375.0 | 8.95× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,116.1 | 236.0 | 8.97× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 166.9 | 8.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 166.9 | 8.99× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,810.5 | 645.8 | 9.00× faster |
| Output reuse: any | 8 × 3, float64 | 1,121.0 | 124.6 | 9.00× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,043.7 | 115.9 | 9.00× faster |
| linspace: endpoint=False | 8 samples | 2,254.1 | 250.0 | 9.02× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,302.7 | 144.5 | 9.02× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 811.9 | 90.0 | 9.02× faster |
| linspace: retstep=True | 8 samples | 2,445.9 | 270.9 | 9.03× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,612.5 | 620.8 | 9.04× faster |
| zeros like | 3 elements | 654.9 | 72.4 | 9.05× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,659.1 | 625.2 | 9.05× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 241,146.7 | 26,594.0 | 9.07× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,681.6 | 293.3 | 9.14× faster |
| Output reuse: any | 512 × 3, float64 | 4,158.3 | 453.5 | 9.17× faster |
| interp.periodic | 3 elements | 5,377.6 | 586.4 | 9.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 209.0 | 9.17× faster |
| Output reuse: logical and | 8 × 3, float64 | 878.5 | 95.7 | 9.18× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,266.7 | 2,204.2 | 9.19× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.0 | 166.9 | 9.23× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 309,865.5 | 33,482.2 | 9.25× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,313.3 | 141.8 | 9.26× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,937.5 | 209.0 | 9.27× faster |
| Output reuse: logical xor | 8 × 3, float64 | 873.1 | 94.2 | 9.27× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 458.0 | 9.28× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 311,532.8 | 33,561.4 | 9.28× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,547.6 | 29,158.4 | 9.31× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,627.3 | 29,086.1 | 9.34× faster |
| distance | 3 elements | 972.9 | 103.4 | 9.41× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,958.6 | 208.0 | 9.41× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,899.4 | 307.9 | 9.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,166.9 | 441.9 | 9.43× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,107.7 | 117.3 | 9.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,291.0 | 666.0 | 9.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 259,278.4 | 27,406.2 | 9.46× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,101.1 | 27,464.1 | 9.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,312.5 | 666.0 | 9.48× faster |
| prod | 3 elements | 862.5 | 90.8 | 9.50× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,337.0 | 27,404.6 | 9.50× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 41,691.9 | 4,385.8 | 9.51× faster |
| 3D vector distance | pre-existing rows | 986.7 | 103.5 | 9.54× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 130,005.2 | 13,626.5 | 9.54× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 259,091.8 | 27,140.7 | 9.55× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,450.9 | 151.5 | 9.58× faster |
| any | 3 elements | 1,123.4 | 116.7 | 9.63× faster |
| nansum | 1,024 elements, finite/NaN | 4,169.1 | 432.9 | 9.63× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 261,526.8 | 27,012.8 | 9.68× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,229.4 | 127.0 | 9.68× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,542.6 | 158.6 | 9.72× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 261,385.7 | 26,837.2 | 9.74× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 367,781.6 | 37,706.2 | 9.75× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 369,372.6 | 37,780.8 | 9.78× faster |
| 2D vector distance | pre-existing rows | 979.1 | 100.1 | 9.79× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,599.7 | 1,179.7 | 9.83× faster |
| linspace | 1,024 elements | 3,044.8 | 309.6 | 9.84× faster |
| Output reuse: take | 512 × 3, float64 | 3,818.9 | 387.9 | 9.84× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,216.7 | 225.0 | 9.85× faster |
| Array method: all | 3 elements | 652.7 | 66.2 | 9.86× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 98,816.0 | 10,009.6 | 9.87× faster |
| Output reuse: take | 8 × 3, float64 | 959.8 | 97.2 | 9.88× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,227.0 | 225.0 | 9.90× faster |
| Output reuse: logical or | 8 × 3, float64 | 882.6 | 89.1 | 9.91× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,300.9 | 532.7 | 9.95× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,301.1 | 532.2 | 9.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,250.0 | 625.0 | 10.00× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,651.4 | 563.5 | 10.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,187.5 | 417.0 | 10.04× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,570.9 | 156.2 | 10.05× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,136.5 | 510.4 | 10.06× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,291.0 | 625.0 | 10.07× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,107.8 | 404.3 | 10.16× faster |
| clip | 3 elements | 1,172.3 | 115.3 | 10.17× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,194.5 | 117.3 | 10.18× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,114.7 | 401.7 | 10.24× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,574.0 | 153.6 | 10.24× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,566.7 | 1,225.0 | 10.26× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,407.3 | 14,705.8 | 10.36× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,304.9 | 14,620.9 | 10.42× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,651.6 | 157.9 | 10.46× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,258.4 | 1,166.6 | 10.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,583.1 | 625.0 | 10.53× faster |
| roll | 1,024 elements | 3,494.5 | 330.7 | 10.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,625.0 | 625.0 | 10.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,329.2 | 1,162.5 | 10.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,666.0 | 625.0 | 10.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,667.0 | 625.0 | 10.67× faster |
| isposinf | 3 elements | 1,034.7 | 97.0 | 10.67× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,640.2 | 152.5 | 10.76× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,935.3 | 24,936.8 | 10.86× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,946.3 | 24,935.3 | 10.87× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,630.7 | 149.6 | 10.90× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,672.0 | 152.8 | 10.94× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,387.5 | 308.3 | 10.99× faster |
| linalg.norm | 3 elements | 678.0 | 61.7 | 10.99× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,591.1 | 24,704.3 | 10.99× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,578.7 | 24,701.5 | 10.99× faster |
| amax | 3 elements | 826.8 | 75.0 | 11.02× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,161.1 | 376.5 | 11.05× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,688.3 | 152.7 | 11.06× faster |
| 3D vector length (norm) | pre-existing rows | 682.4 | 61.7 | 11.07× faster |
| amin | 3 elements | 828.6 | 74.4 | 11.14× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,044.3 | 93.7 | 11.14× faster |
| sum | 3 elements | 864.8 | 77.6 | 11.15× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,661.7 | 19,140.0 | 11.22× faster |
| 2D vector length (norm) | pre-existing rows | 681.6 | 60.7 | 11.23× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,935.5 | 19,143.6 | 11.23× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,765.9 | 18,925.4 | 11.35× faster |
| squared length | 16,384 values, stepped bool | 5,494.6 | 484.1 | 11.35× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,921.9 | 18,923.5 | 11.36× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,038.6 | 90.5 | 11.47× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,416.7 | 645.9 | 11.48× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,726.2 | 408.1 | 11.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,417.0 | 208.5 | 11.59× faster |
| random.randint | 3 elements | 2,216.7 | 190.5 | 11.63× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,251.7 | 106.8 | 11.72× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,450.3 | 464.3 | 11.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,458.0 | 208.0 | 11.82× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,323.3 | 450.3 | 11.82× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,608.6 | 135.7 | 11.85× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,113.4 | 340.7 | 12.07× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,064.5 | 12,545.1 | 12.12× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,518.7 | 125.0 | 12.15× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,199.2 | 12,524.8 | 12.15× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,022.6 | 12,489.9 | 12.17× faster |
| interp | 1,024 elements | 4,955.5 | 406.8 | 12.18× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,141.6 | 1,229.2 | 12.32× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,032.4 | 407.8 | 12.34× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 462,065.0 | 37,367.7 | 12.37× faster |
| mean | 3 elements | 1,386.8 | 111.3 | 12.47× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,237.8 | 418.6 | 12.51× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,918.0 | 151.0 | 12.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,854.0 | 458.0 | 12.78× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,104.1 | 318.1 | 12.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,916.5 | 458.0 | 12.92× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,662.9 | 16,280.7 | 13.06× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,305.3 | 405.5 | 13.08× faster |
| all | 3 elements | 1,082.3 | 82.7 | 13.09× faster |
| any | 1,024 elements | 1,534.7 | 117.1 | 13.11× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,720.3 | 16,186.6 | 13.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,041.5 | 458.6 | 13.17× faster |
| determinant | 3 × 3 | 1,461.1 | 110.8 | 13.19× faster |
| linalg.det | 3 × 3 | 1,465.0 | 110.7 | 13.23× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,062.6 | 458.0 | 13.24× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,062.6 | 381.4 | 13.28× faster |
| Output reuse: mean | 8 × 3, float64 | 2,025.2 | 152.2 | 13.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,333.1 | 249.9 | 13.34× faster |
| Output reuse: isneginf | 8 × 3, float64 | 756.8 | 56.7 | 13.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,232.4 | 167.0 | 13.37× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,232.6 | 167.0 | 13.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,083.0 | 229.5 | 13.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,375.0 | 249.9 | 13.50× faster |
| Output reuse: clip | 8 × 3, float64 | 1,163.9 | 86.1 | 13.51× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,908.4 | 2,283.3 | 13.54× faster |
| sum | 128 values, packed bool | 1,237.1 | 90.8 | 13.62× faster |
| sum | 16,384 values, packed bool | 4,770.7 | 348.3 | 13.70× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,766.4 | 128.3 | 13.76× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,312.0 | 458.0 | 13.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,354.5 | 458.9 | 13.85× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,481.6 | 106.8 | 13.88× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,907.3 | 425.3 | 13.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,375.0 | 458.9 | 13.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,375.0 | 458.0 | 13.92× faster |
| argwhere | 3 elements | 1,275.0 | 91.6 | 13.92× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,541.6 | 2,258.4 | 13.97× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 250.1 | 14.00× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,417.7 | 384.3 | 14.10× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 60,498.2 | 4,280.5 | 14.13× faster |
| tile | 3 elements | 1,613.1 | 113.3 | 14.23× faster |
| unique: return counts | 8 elements | 4,458.3 | 312.5 | 14.27× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,910.4 | 133.4 | 14.32× faster |
| roll | 3 elements | 3,253.9 | 227.2 | 14.32× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,697.4 | 187.3 | 14.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,416.5 | 375.0 | 14.45× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 268,559.2 | 18,553.1 | 14.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 268,527.1 | 18,482.1 | 14.53× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,028.4 | 139.2 | 14.57× faster |
| linspace | 3 elements | 2,314.2 | 158.4 | 14.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,041.5 | 208.0 | 14.62× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,745.8 | 18,432.9 | 14.63× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,787.8 | 18,412.7 | 14.65× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,017.3 | 18,302.6 | 14.70× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,118.2 | 143.9 | 14.72× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,764.3 | 18,313.5 | 14.73× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,815.9 | 18,302.8 | 14.74× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,010.3 | 18,209.8 | 14.77× faster |
| normalize | 3 elements | 1,100.7 | 74.1 | 14.84× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,829.2 | 527.1 | 14.85× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 34,043.8 | 2,291.7 | 14.86× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,320.9 | 1,837.5 | 14.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,583.0 | 375.0 | 14.89× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,376.9 | 91.4 | 15.07× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,287.6 | 416.7 | 15.09× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,735.4 | 1,833.3 | 15.13× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,166.0 | 208.5 | 15.18× faster |
| 3D vector normalization | pre-existing rows | 1,135.4 | 74.2 | 15.30× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,302.3 | 345.9 | 15.33× faster |
| 2D vector normalization | pre-existing rows | 1,135.4 | 72.6 | 15.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,318.4 | 147.5 | 15.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,896.0 | 375.0 | 15.72× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,566.7 | 1,812.5 | 15.76× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,629.2 | 1,804.1 | 15.87× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,333.0 | 208.0 | 16.02× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,169.8 | 320.5 | 16.13× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,494.1 | 153.6 | 16.23× faster |
| Output reuse: var | 8 × 3, float64 | 4,958.5 | 304.6 | 16.28× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,892.5 | 421.8 | 16.34× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,840.5 | 1,691.5 | 16.46× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,744.3 | 767.2 | 16.61× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 295,191.7 | 17,740.5 | 16.64× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 295,699.8 | 17,769.2 | 16.64× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 295,521.8 | 17,730.8 | 16.67× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 296,297.6 | 17,736.5 | 16.71× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,893.8 | 412.5 | 16.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 209.0 | 16.75× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,318.7 | 1,570.8 | 16.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,604.5 | 334.0 | 16.78× faster |
| random.seed | seed value | 1,523.1 | 90.4 | 16.85× faster |
| Arguments: unique options | 8 elements | 7,670.4 | 454.6 | 16.87× faster |
| Arguments: unique equal nan | 8 elements | 4,336.9 | 256.9 | 16.88× faster |
| nanmin | 3 elements, finite/NaN | 1,533.8 | 90.3 | 16.98× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,664.6 | 1,566.7 | 17.02× faster |
| nanmax | 3 elements, finite/NaN | 1,528.7 | 88.6 | 17.25× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,057.6 | 347.4 | 17.44× faster |
| Output reuse: isposinf | 8 × 3, float64 | 989.4 | 56.5 | 17.52× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,145.5 | 292.0 | 17.62× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,187.5 | 1,541.6 | 17.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,875.0 | 332.9 | 17.65× faster |
| Output reuse: std | 8 × 3, float64 | 5,315.3 | 299.5 | 17.75× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,387.5 | 1,541.7 | 17.76× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,208.0 | 292.0 | 17.84× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,042.7 | 11,969.1 | 17.97× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,005.3 | 11,873.3 | 18.11× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,275.5 | 616.8 | 18.28× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 258,174.2 | 14,014.9 | 18.42× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 258,201.4 | 14,010.1 | 18.43× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,566.5 | 14,055.0 | 18.47× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,460.2 | 14,018.5 | 18.51× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,277.3 | 280.4 | 18.82× faster |
| Array protocol: contains | 3 int64 elements | 984.4 | 50.8 | 19.39× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,667.0 | 292.0 | 19.41× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,881.5 | 147.8 | 19.50× faster |
| Arguments: var correction | 8 × 3, float64 | 5,230.1 | 263.7 | 19.83× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,853.9 | 292.0 | 20.05× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,610.4 | 670.8 | 20.29× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,610.4 | 10,903.3 | 20.60× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,385.2 | 503.8 | 20.62× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,558.0 | 10,887.6 | 20.63× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 226,957.6 | 10,920.6 | 20.78× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 226,799.8 | 10,902.3 | 20.80× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,835.0 | 10,068.9 | 21.24× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,090.3 | 9,974.4 | 21.26× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,667.0 | 10,020.7 | 21.32× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,730.9 | 10,015.0 | 21.34× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,962.0 | 10,023.6 | 21.35× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,056.1 | 9,926.8 | 21.36× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,888.8 | 9,962.1 | 21.47× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,681.2 | 9,915.6 | 21.55× faster |
| unique: return counts | 512 elements | 7,597.9 | 350.0 | 21.71× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,538.3 | 254.3 | 21.78× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,124.1 | 235.2 | 21.79× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,285.3 | 104.2 | 21.94× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,920.8 | 2,262.5 | 22.95× faster |
| nansum | 3 elements, finite/NaN | 2,134.8 | 92.3 | 23.13× faster |
| Arguments: std correction | 8 × 3, float64 | 5,523.0 | 238.5 | 23.15× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,466.5 | 234.7 | 23.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,525.9 | 147.9 | 23.83× faster |
| unique | 3 elements | 3,770.9 | 155.1 | 24.31× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,028.6 | 162.4 | 24.80× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,135.5 | 155.6 | 26.57× faster |
| coplanar: integer points | 576 elements | 18,545.9 | 688.7 | 26.93× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 247,586.7 | 9,038.1 | 27.39× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,145.4 | 150.5 | 27.54× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 252,143.1 | 9,136.7 | 27.60× faster |
| unique | 1,024 elements | 13,642.5 | 484.5 | 28.16× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,900.9 | 1,330.4 | 28.49× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,565.8 | 360.1 | 29.34× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,942.0 | 525.3 | 30.35× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,762.5 | 6,304.2 | 30.74× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,225.1 | 587.5 | 31.02× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 337,018.3 | 10,779.4 | 31.27× faster |
| unique: axis=0, return index | 8 × 2 | 13,075.0 | 416.7 | 31.38× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 337,090.3 | 10,712.5 | 31.47× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 309,922.5 | 9,515.3 | 32.57× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 310,050.1 | 9,430.6 | 32.88× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 28,070.1 | 842.4 | 33.32× faster |
| unique: axis=0, return counts | 8 × 2 | 14,766.6 | 429.1 | 34.41× faster |
| unique: axis=0, return counts | 512 × 2 | 144,450.0 | 3,902.1 | 37.02× faster |
| std | 3 elements | 4,755.6 | 122.5 | 38.82× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 160,291.6 | 4,099.9 | 39.10× faster |
| isclose | 3 elements | 7,578.2 | 190.0 | 39.89× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 60,823.5 | 1,388.3 | 43.81× faster |
| unique: axis=0, return index | 512 × 2 | 152,973.0 | 3,406.2 | 44.91× faster |
| var | 3 elements | 4,469.7 | 94.2 | 47.47× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 310,394.3 | 6,503.8 | 47.73× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 311,879.6 | 6,426.8 | 48.53× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 244,950.1 | 4,855.7 | 50.45× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 243,154.7 | 4,754.8 | 51.14× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 249,568.2 | 4,834.7 | 51.62× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 243,575.2 | 4,708.1 | 51.74× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 274,533.2 | 5,235.8 | 52.43× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 274,664.5 | 5,149.8 | 53.34× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 322,065.4 | 5,785.0 | 55.67× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 322,168.7 | 5,688.6 | 56.63× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 298,628.3 | 4,900.3 | 60.94× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 298,804.7 | 4,731.0 | 63.16× faster |
| allclose | 3 elements | 8,407.8 | 125.0 | 67.26× faster |
| 3D vector cross product | pre-existing rows | 9,546.8 | 78.8 | 121.14× faster |
| cross | 3 elements | 9,667.5 | 78.7 | 122.80× faster |
| Array protocol: repr | 3 int64 elements | 9,980.2 | 80.8 | 123.44× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 25,348.0 | 131.6 | 192.67× faster |
| coplanar | 4 points | 11,776.8 | 50.3 | 234.08× faster |
| coplanar | 1,024 points | 704,966.7 | 1,086.3 | 648.99× faster |
| get vector math | Python setting | — | 42.8 | — |
| set vector math | Python setting | — | 40.7 | — |
| vector math | Python setting | — | 760.6 | — |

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
