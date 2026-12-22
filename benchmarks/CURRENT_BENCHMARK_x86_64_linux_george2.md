# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-22 03:14 MST on **george2**

Transcendental math: **scalar default**

**5881 benchmark measurements** · **2939 NumPy comparisons**

nvarray faster than NumPy: **2919/2939**
Output reuse at or above 2.0× NumPy: **696/854**
Median nvarray vs NumPy: **3.38× faster** · Average nvarray vs NumPy: **5.20× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| mean: empty rows **NumPy wins** | 10,000 elements | 14,676.1 | 129,482.1 | 8.82× slower |
| Temporary arrays: subtract **NumPy wins** | 9,801 elements, float64, vector/scalar | 4,500.3 | 5,749.6 | 1.28× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,279.0 | 1,611.9 | 1.26× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,272.7 | 1,536.4 | 1.21× slower |
| Temporary arrays: subtract **NumPy wins** | 35,937 elements, float64, vector/scalar | 15,983.2 | 19,189.4 | 1.20× slower |
| Temporary arrays: add **NumPy wins** | 9,801 × 3, float64, matrix/matrix | 17,417.5 | 20,038.3 | 1.15× slower |
| Temporary arrays: multiply **NumPy wins** | 35,937 elements, float64, vector/vector | 20,841.6 | 23,824.5 | 1.14× slower |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 15,972.8 | 18,113.2 | 1.13× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 9,571.5 | 10,718.0 | 1.12× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 26,401.7 | 29,145.3 | 1.10× slower |
| mean: empty rows **NumPy wins** | 576 elements | 7,605.3 | 8,333.0 | 1.10× slower |
| asarray **NumPy wins** | 1,024 elements | 81.3 | 87.1 | 1.07× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,196.5 | 18,377.5 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 82.4 | 86.8 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.8 | 85.6 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.9 | 85.6 | 1.03× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 22,350.4 | 22,734.1 | 1.02× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 89,380.8 | 90,475.4 | 1.01× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 26,386.5 | 26,562.4 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.3 | 47.5 | 1.00× slower |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,443.7 | 26,365.6 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 47.3 | 47.1 | 1.00× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,812.6 | 8,778.5 | 1.00× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,285.9 | 10,204.7 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 21,057.0 | 20,883.3 | 1.01× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,928.6 | 8,854.4 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,758.9 | 40,388.5 | 1.01× faster |
| power | 1,024 elements | 16,740.2 | 16,587.8 | 1.01× faster |
| arcsinh | 1,024 elements | 17,063.6 | 16,866.9 | 1.01× faster |
| pow | 1,024 elements | 16,760.2 | 16,565.4 | 1.01× faster |
| log | 1,024 elements | 6,182.3 | 6,079.5 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 25,033.2 | 24,567.7 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 214.6 | 210.5 | 1.02× faster |
| sinh | 1,024 elements | 13,980.4 | 13,705.7 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,252.5 | 40,440.5 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,163.5 | 49,151.5 | 1.02× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 65,810.0 | 64,463.4 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 12,819.2 | 12,553.7 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,418.5 | 49,266.0 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 11,563.0 | 11,268.4 | 1.03× faster |
| expm1 | 1,024 elements | 7,527.5 | 7,286.3 | 1.03× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 884.1 | 855.5 | 1.03× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 10,703.6 | 10,358.2 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,482.5 | 20,780.5 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 14,487.7 | 14,007.2 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,933.0 | 24,055.5 | 1.04× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,844.0 | 1,776.0 | 1.04× faster |
| log1p | 1,024 elements | 8,412.7 | 8,089.2 | 1.04× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 377,907.4 | 363,176.1 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,676.9 | 20,830.0 | 1.04× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 956.0 | 918.0 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,624.5 | 18,816.5 | 1.04× faster |
| arctan2 | 1,024 elements | 16,653.0 | 15,960.3 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,699.5 | 20,786.5 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,836.5 | 17,085.5 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,562.5 | 20,641.5 | 1.04× faster |
| arctan | 1,024 elements | 6,313.9 | 6,038.0 | 1.05× faster |
| tan | 1,024 elements | 8,132.5 | 7,772.6 | 1.05× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,607.0 | 1,533.0 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,343.5 | 24,171.0 | 1.05× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 6,320.9 | 6,022.2 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,021.5 | 19,067.0 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,606.4 | 21,495.7 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 20,971.0 | 19,937.1 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,607.0 | 17,672.5 | 1.05× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 375,691.0 | 356,292.6 | 1.05× faster |
| sin | 1,024 elements | 6,840.9 | 6,465.6 | 1.06× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 10,796.0 | 10,177.4 | 1.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,344.0 | 18,224.0 | 1.06× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,621.8 | 8,112.7 | 1.06× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,486.1 | 8,908.6 | 1.06× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,755.0 | 26,065.0 | 1.06× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 13,629.2 | 12,768.7 | 1.07× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,210.0 | 8,623.0 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 22,486.5 | 21,052.5 | 1.07× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,459.2 | 10,656.0 | 1.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,000.5 | 17,663.6 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,358.9 | 64,464.6 | 1.08× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,237.5 | 1,146.0 | 1.08× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 924.6 | 856.0 | 1.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,130.5 | 17,704.0 | 1.08× faster |
| log2 | 1,024 elements | 7,502.9 | 6,937.7 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,271.8 | 57,295.9 | 1.09× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 747.4 | 686.3 | 1.09× faster |
| Array method: transpose | 3 elements | 249.9 | 229.4 | 1.09× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,124.0 | 1,032.0 | 1.09× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 4,579.4 | 4,204.4 | 1.09× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 21,124.4 | 19,387.8 | 1.09× faster |
| exp | 1,024 elements | 6,054.4 | 5,555.4 | 1.09× faster |
| log10 | 1,024 elements | 9,459.5 | 8,674.4 | 1.09× faster |
| arcsin | 1,024 elements | 6,311.0 | 5,771.2 | 1.09× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,665.0 | 17,053.5 | 1.09× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,997.9 | 36,510.5 | 1.10× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 937.0 | 854.0 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,045.5 | 19,166.5 | 1.10× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 874.5 | 795.1 | 1.10× faster |
| sin out **Below 2.0×** | 512 elements | 4,029.9 | 3,658.0 | 1.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,013.0 | 916.5 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 124.2 | 112.4 | 1.11× faster |
| Array method: transpose | 1,024 elements | 238.6 | 215.1 | 1.11× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,583.0 | 1,425.1 | 1.11× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 267.6 | 240.2 | 1.11× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,947.5 | 15,190.5 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 135.4 | 121.2 | 1.12× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 669.2 | 599.2 | 1.12× faster |
| cos | 1,024 elements | 7,669.0 | 6,854.0 | 1.12× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,149.0 | 5,487.7 | 1.12× faster |
| arccos | 1,024 elements | 6,665.6 | 5,918.0 | 1.13× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 2,235.8 | 1,981.9 | 1.13× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 2,255.8 | 1,991.1 | 1.13× faster |
| Array method: tolist | 1,024 elements | 13,923.2 | 12,256.7 | 1.14× faster |
| Array method: tolist | 3 elements | 125.5 | 110.4 | 1.14× faster |
| Arguments: identity dtype | 512 × 512, int64 | 42,567.9 | 37,400.5 | 1.14× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 17,667.5 | 15,514.0 | 1.14× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 2,256.5 | 1,972.1 | 1.14× faster |
| Array method: reshape | 1,024 elements | 206.3 | 179.5 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 138.5 | 120.4 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 138.7 | 120.2 | 1.15× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 2,190.0 | 1,894.6 | 1.16× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 2,212.7 | 1,913.2 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 283.7 | 245.0 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 127.2 | 109.8 | 1.16× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,327.9 | 2,872.5 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,753.1 | 2,374.4 | 1.16× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 530.5 | 455.9 | 1.16× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 7,307.0 | 6,273.7 | 1.16× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,459.0 | 14,962.5 | 1.17× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 2,209.2 | 1,891.8 | 1.17× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 514.3 | 440.2 | 1.17× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,226.8 | 7,794.8 | 1.18× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 483.0 | 406.6 | 1.19× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 473.8 | 394.6 | 1.20× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 499.6 | 414.8 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.3 | 145.3 | 1.21× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 568.5 | 470.6 | 1.21× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,366.6 | 5,255.7 | 1.21× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 473.3 | 389.1 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,207.5 | 1,802.5 | 1.22× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,864.4 | 10,501.5 | 1.22× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 433.1 | 352.8 | 1.23× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,342.8 | 53,064.7 | 1.23× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 465.5 | 377.9 | 1.23× faster |
| Array method: tobytes | 3 elements | 107.1 | 86.9 | 1.23× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,346.0 | 5,134.0 | 1.24× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,120.9 | 11,411.3 | 1.24× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 990.9 | 793.5 | 1.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,974.5 | 1,577.5 | 1.25× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,257.6 | 11,309.8 | 1.26× faster |
| divmod | 1,024 elements | 10,863.4 | 8,594.6 | 1.26× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 949.5 | 747.5 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,347.5 | 9,597.3 | 1.29× faster |
| integer negative | 1,024 elements, int64 | 505.3 | 392.7 | 1.29× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,496.6 | 7,343.0 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,193.2 | 2,465.0 | 1.30× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,040.5 | 803.0 | 1.30× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,583.4 | 1,220.1 | 1.30× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,343.5 | 1,804.9 | 1.30× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 657,725.6 | 505,981.7 | 1.30× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 20,777.6 | 15,967.0 | 1.30× faster |
| Column-major output: add | 16 × 8, float64, transposed | 524.8 | 402.8 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,344.3 | 9,474.8 | 1.30× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.2 | 120.5 | 1.30× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,081.3 | 5,427.6 | 1.30× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 5,982.6 | 4,563.0 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,247.4 | 44,375.4 | 1.31× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 957.0 | 721.5 | 1.33× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,789.7 | 10,321.2 | 1.34× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 600.6 | 447.9 | 1.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 543,567.6 | 403,081.6 | 1.35× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 273.5 | 201.9 | 1.35× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 624.1 | 459.3 | 1.36× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 516.7 | 379.4 | 1.36× faster |
| Arguments: empty dtype | 8 × 3, int64 | 264.3 | 193.3 | 1.37× faster |
| square | 3 elements | 399.8 | 292.2 | 1.37× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 655,928.2 | 478,856.7 | 1.37× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 655,667.7 | 476,802.3 | 1.38× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 831,397.1 | 604,437.0 | 1.38× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 21,040.8 | 15,290.2 | 1.38× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 745.2 | 541.2 | 1.38× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,602.0 | 1,163.0 | 1.38× faster |
| Array method: ravel | 3 elements | 137.8 | 100.0 | 1.38× faster |
| sqrt | 1,024 elements | 1,188.4 | 861.3 | 1.38× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 516.7 | 374.3 | 1.38× faster |
| Arguments: astype copy | 8 × 3, float64 | 145.4 | 105.3 | 1.38× faster |
| Array method: ravel | 1,024 elements | 137.9 | 99.7 | 1.38× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,227.3 | 1,609.2 | 1.38× faster |
| Array method: reshape | 3 elements | 220.7 | 158.7 | 1.39× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 658,385.5 | 471,418.6 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,496.5 | 1,064.0 | 1.41× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 850,237.7 | 603,722.1 | 1.41× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 90,407.9 | 64,067.5 | 1.41× faster |
| ceil | 1,024 elements | 598.8 | 423.8 | 1.41× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 854,020.9 | 604,241.9 | 1.41× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 829,449.4 | 584,994.3 | 1.42× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 772.8 | 541.9 | 1.43× faster |
| arange: integer step float dtype | 10,000 elements | 5,505.6 | 3,850.9 | 1.43× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 616.3 | 430.6 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,365.0 | 952.0 | 1.43× faster |
| arange: float stop | 10,000 elements | 5,516.4 | 3,844.5 | 1.43× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,422.1 | 988.8 | 1.44× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 434.7 | 302.0 | 1.44× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 320.6 | 222.5 | 1.44× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 330.6 | 228.8 | 1.44× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,488.7 | 3,101.8 | 1.45× faster |
| arange: descending float | 10,000 elements | 5,555.0 | 3,828.0 | 1.45× faster |
| float64 | scalar 1,024 | 132.3 | 90.8 | 1.46× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 426.0 | 292.5 | 1.46× faster |
| arange: fractional step | 10,000 elements | 5,550.6 | 3,809.9 | 1.46× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 351.5 | 240.7 | 1.46× faster |
| float64 | scalar 3 | 132.2 | 90.4 | 1.46× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 351.2 | 240.0 | 1.46× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 427.0 | 291.8 | 1.46× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 19,326.2 | 13,191.7 | 1.47× faster |
| arange: float dtype | 10,000 elements | 5,470.1 | 3,720.7 | 1.47× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 535.4 | 362.6 | 1.48× faster |
| sqrt out **Below 2.0×** | 512 elements | 773.3 | 521.0 | 1.48× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 530.4 | 356.8 | 1.49× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 91,033.8 | 61,209.9 | 1.49× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,405.5 | 942.5 | 1.49× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 514.1 | 343.2 | 1.50× faster |
| integer divide | 1,024 elements, int64 | 2,351.0 | 1,565.7 | 1.50× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 461,604.5 | 306,169.1 | 1.51× faster |
| integer true divide | 1,024 elements, int64 | 2,361.1 | 1,565.9 | 1.51× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,334.5 | 884.9 | 1.51× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 729.8 | 483.2 | 1.51× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 982.8 | 650.5 | 1.51× faster |
| Array method: all | 1,024 elements | 1,258.8 | 832.7 | 1.51× faster |
| isfinite | 1,024 elements | 637.3 | 421.5 | 1.51× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,276.0 | 842.0 | 1.52× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,095.9 | 4,682.4 | 1.52× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 384,712.7 | 253,494.9 | 1.52× faster |
| true divide | 1,024 elements | 949.2 | 623.8 | 1.52× faster |
| floor | 1,024 elements | 647.6 | 424.8 | 1.52× faster |
| subtract | 1,024 elements | 818.0 | 536.2 | 1.53× faster |
| normalize | 1,024 elements | 2,639.3 | 1,726.1 | 1.53× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,335.9 | 872.0 | 1.53× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 4,977.1 | 3,245.8 | 1.53× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 268,262.8 | 173,005.8 | 1.55× faster |
| divide | 1,024 elements | 972.2 | 626.6 | 1.55× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 381,148.9 | 245,551.2 | 1.55× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 267,714.5 | 172,341.4 | 1.55× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 11,174.8 | 7,187.5 | 1.55× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 537.6 | 345.6 | 1.56× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 390,461.9 | 250,577.4 | 1.56× faster |
| integer operator.negative | 1,024 elements, int64 | 603.9 | 387.5 | 1.56× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 534.8 | 342.8 | 1.56× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 495,864.3 | 317,548.2 | 1.56× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 344,238.0 | 218,545.7 | 1.58× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 342,992.6 | 217,269.7 | 1.58× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,088.8 | 3,221.8 | 1.58× faster |
| Arguments: empty dtype | 512 × 3, int64 | 326.7 | 206.3 | 1.58× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,224.5 | 1,404.0 | 1.58× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,267.5 | 799.5 | 1.59× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 790.7 | 498.6 | 1.59× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,786.7 | 7,430.0 | 1.59× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 523.8 | 327.8 | 1.60× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,371.8 | 857.5 | 1.60× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,283.0 | 801.7 | 1.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,914.8 | 1,817.5 | 1.60× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 453,432.5 | 282,190.0 | 1.61× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 344,528.6 | 214,374.6 | 1.61× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,468.9 | 1,535.0 | 1.61× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,380.7 | 857.2 | 1.61× faster |
| arange: integer step float dtype | 576 elements | 718.7 | 445.4 | 1.61× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 344,583.0 | 213,519.5 | 1.61× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,011.3 | 1,864.5 | 1.62× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 20,768.2 | 12,849.3 | 1.62× faster |
| minimum | 512 × 1, float64 | 624.7 | 385.9 | 1.62× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 524.1 | 323.6 | 1.62× faster |
| arange: bool | 1 elements | 273.6 | 168.9 | 1.62× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 1,007.7 | 620.4 | 1.62× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,422.5 | 873.5 | 1.63× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 421.7 | 258.7 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 652.9 | 399.7 | 1.63× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,491.4 | 13,130.2 | 1.64× faster |
| random.rand | 1,024 elements | 6,272.2 | 3,828.6 | 1.64× faster |
| iterable | 1,024 elements | 135.2 | 82.5 | 1.64× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 355,609.3 | 216,905.9 | 1.64× faster |
| iterable | 3 elements | 135.8 | 82.7 | 1.64× faster |
| nvarray | 3 elements | 169.1 | 102.6 | 1.65× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,426.7 | 862.7 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,953.0 | 1,781.3 | 1.66× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 9,572.9 | 5,755.5 | 1.66× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,311.3 | 5,597.1 | 1.66× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 454,841.6 | 272,692.3 | 1.67× faster |
| arange: bool | 2 elements | 282.5 | 169.1 | 1.67× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 266,735.9 | 159,655.3 | 1.67× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 9,560.5 | 5,722.0 | 1.67× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 266,725.6 | 159,561.8 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,379.0 | 824.0 | 1.67× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 457,338.8 | 272,624.5 | 1.68× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 13,853.2 | 8,247.7 | 1.68× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,325.8 | 5,551.5 | 1.68× faster |
| Column-major output: less | 128 × 256, float64, transposed | 9,663.5 | 5,746.0 | 1.68× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,604.4 | 5,707.9 | 1.68× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,453.4 | 863.7 | 1.68× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,397.7 | 5,575.3 | 1.69× faster |
| add | 3 elements | 369.5 | 219.1 | 1.69× faster |
| greater | 1,024 elements | 536.9 | 316.6 | 1.70× faster |
| nvarray | 1,024 elements | 291.3 | 171.7 | 1.70× faster |
| less | 1,024 elements | 533.7 | 314.6 | 1.70× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 509.8 | 300.1 | 1.70× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,366.3 | 1,392.7 | 1.70× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 106,392.6 | 62,432.9 | 1.70× faster |
| empty | 3 elements | 166.9 | 97.9 | 1.70× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 9,768.2 | 5,730.3 | 1.70× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,866.0 | 8,133.9 | 1.70× faster |
| integer add | 1,024 elements, int64 | 674.8 | 395.6 | 1.71× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,828.6 | 8,106.4 | 1.71× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,418.0 | 5,508.0 | 1.71× faster |
| in-place floor divide | 1,024 elements | 1,961.5 | 1,146.5 | 1.71× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,878.9 | 6,346.9 | 1.71× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 838.6 | 489.2 | 1.71× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,698.0 | 5,072.6 | 1.71× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 9,708.2 | 5,661.4 | 1.71× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 105,939.8 | 61,631.5 | 1.72× faster |
| logical and: int64 / float scalar first | 10,000 elements | 13,831.1 | 8,039.6 | 1.72× faster |
| Array method: astype | 1,024 elements | 811.6 | 471.3 | 1.72× faster |
| zeros | 3 elements | 169.0 | 98.0 | 1.72× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 35,937 × 1, float64/float64 | 380,818.8 | 220,690.0 | 1.73× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,347.0 | 780.0 | 1.73× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 381,896.2 | 220,778.4 | 1.73× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 382,258.5 | 220,662.3 | 1.73× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,932.5 | 2,833.8 | 1.74× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,675.1 | 5,556.1 | 1.74× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 14,071.4 | 8,078.0 | 1.74× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 429,846.7 | 246,743.7 | 1.74× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 14,036.3 | 8,050.5 | 1.74× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 384,629.3 | 220,584.2 | 1.74× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 430,344.3 | 246,721.6 | 1.74× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 13,897.3 | 7,959.9 | 1.75× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 431,412.2 | 246,713.5 | 1.75× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,397.2 | 3,085.5 | 1.75× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 909.8 | 520.1 | 1.75× faster |
| greater equal | 1,024 elements | 551.7 | 315.3 | 1.75× faster |
| arange: integer step | 10,000 elements | 3,411.9 | 1,949.5 | 1.75× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 431,744.5 | 246,536.7 | 1.75× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 489.2 | 279.1 | 1.75× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,309.4 | 3,599.1 | 1.75× faster |
| subtract | 3 elements | 368.6 | 210.2 | 1.75× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 426,775.0 | 242,996.5 | 1.76× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 918.4 | 522.6 | 1.76× faster |
| logical and: int64 / float scalar | 10,000 elements | 14,041.9 | 7,987.7 | 1.76× faster |
| isinf | 1,024 elements | 624.7 | 354.8 | 1.76× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,742.8 | 88,974.0 | 1.76× faster |
| Output reuse: remainder **Below 2.0×** | 8 × 3, float64 | 769.7 | 436.7 | 1.76× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,250.1 | 88,635.5 | 1.76× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,692.6 | 5,496.1 | 1.76× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 500.3 | 283.4 | 1.77× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,383.1 | 11,538.7 | 1.77× faster |
| Column-major output: add | 16 × 8, int64, transposed | 647.3 | 366.2 | 1.77× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 374,258.2 | 211,611.5 | 1.77× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,861.5 | 19,138.8 | 1.77× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,772.9 | 2,131.4 | 1.77× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,596.3 | 21,220.9 | 1.77× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,527.7 | 4,242.1 | 1.77× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,150.3 | 1,211.5 | 1.77× faster |
| Array method: min | 1,024 elements | 717.9 | 404.3 | 1.78× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,326.0 | 746.6 | 1.78× faster |
| multiply | 3 elements | 378.0 | 212.6 | 1.78× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 632.1 | 355.0 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 637.5 | 357.1 | 1.79× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 374,959.3 | 209,962.6 | 1.79× faster |
| zeros | 1,024 elements | 327.3 | 182.8 | 1.79× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 33,967.9 | 18,941.4 | 1.79× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,705.5 | 5,935.4 | 1.80× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 99,879.4 | 55,327.0 | 1.81× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 33,823.5 | 18,730.7 | 1.81× faster |
| sinh | 3 elements | 417.9 | 231.4 | 1.81× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,528.4 | 11,313.3 | 1.81× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 607.2 | 334.2 | 1.82× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 13,968.6 | 7,685.2 | 1.82× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,444.0 | 2,995.1 | 1.82× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,932.3 | 3,810.3 | 1.82× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,149.6 | 631.6 | 1.82× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,595.8 | 4,167.7 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,440.7 | 1,886.3 | 1.82× faster |
| Arguments: empty like shape | 8 × 3, float64 | 376.7 | 206.3 | 1.83× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 485.6 | 265.7 | 1.83× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,552.8 | 5,756.5 | 1.83× faster |
| Array method: max | 1,024 elements | 716.4 | 390.2 | 1.84× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 726.3 | 395.6 | 1.84× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 13,986.7 | 7,617.1 | 1.84× faster |
| arcsinh | 3 elements | 427.1 | 232.0 | 1.84× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 888.7 | 482.5 | 1.84× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 592.6 | 321.7 | 1.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,097.4 | 595.4 | 1.84× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 624.0 | 338.5 | 1.84× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 22,933.5 | 12,430.6 | 1.84× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,936.5 | 3,756.9 | 1.85× faster |
| size | 3 elements | 224.9 | 121.6 | 1.85× faster |
| integer operator.add | 1,024 elements, int64 | 720.0 | 388.8 | 1.85× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 10,340.7 | 5,580.9 | 1.85× faster |
| Column-major output: add | 128 × 256, int64, transposed | 14,241.9 | 7,670.0 | 1.86× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 14,267.2 | 7,673.5 | 1.86× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 464,998.3 | 249,780.5 | 1.86× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 882.9 | 474.1 | 1.86× faster |
| size | 1,024 elements | 225.2 | 120.8 | 1.86× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 333.5 | 178.6 | 1.87× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,155.9 | 619.1 | 1.87× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,377.0 | 3,414.7 | 1.87× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 7,487.0 | 3,999.8 | 1.87× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,291.2 | 6,542.3 | 1.88× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,146.0 | 609.8 | 1.88× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 7,532.3 | 4,005.5 | 1.88× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 558.3 | 296.8 | 1.88× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 512 × 1, float64/float64 | 6,863.5 | 3,641.3 | 1.88× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 6,844.9 | 3,630.8 | 1.89× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 658.4 | 349.0 | 1.89× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 787.4 | 417.3 | 1.89× faster |
| empty | 1,024 elements | 217.9 | 115.1 | 1.89× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 745.3 | 392.2 | 1.90× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,194.7 | 627.8 | 1.90× faster |
| Column-major output: less | 16 × 8, float64, transposed | 603.9 | 317.0 | 1.91× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 10,378.3 | 5,444.7 | 1.91× faster |
| not equal | 1,024 elements | 551.0 | 288.4 | 1.91× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 10,301.1 | 5,388.1 | 1.91× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,110.4 | 580.5 | 1.91× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,360.7 | 3,320.0 | 1.92× faster |
| frombuffer.writable | 3 elements | 257.1 | 134.1 | 1.92× faster |
| expm1 | 3 elements | 396.9 | 206.9 | 1.92× faster |
| sin out **Below 2.0×** | 8 elements | 433.2 | 225.9 | 1.92× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,116.0 | 580.8 | 1.92× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 21,565.7 | 11,216.8 | 1.92× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,923.9 | 2,561.0 | 1.92× faster |
| 3D vector addition | pre-existing rows | 399.9 | 207.8 | 1.92× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,254.8 | 13,113.3 | 1.93× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 4,877.8 | 2,528.6 | 1.93× faster |
| log10 | 3 elements | 404.9 | 209.8 | 1.93× faster |
| log1p | 3 elements | 403.5 | 209.0 | 1.93× faster |
| Arguments: tobytes order | 512 × 3, float64 | 978.6 | 506.8 | 1.93× faster |
| integer minimum | 1,024 elements, int64 | 642.7 | 332.8 | 1.93× faster |
| Column-major output: square | 16 × 8, float64, transposed | 552.2 | 285.7 | 1.93× faster |
| negative | 1,024 elements | 598.7 | 309.7 | 1.93× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,120.2 | 579.3 | 1.93× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,112.1 | 574.0 | 1.94× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,575.5 | 5,456.2 | 1.94× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,122.6 | 579.1 | 1.94× faster |
| 2D vector addition | pre-existing rows | 399.1 | 205.9 | 1.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,126.3 | 580.4 | 1.94× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,215.0 | 624.9 | 1.94× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,646.4 | 1,360.2 | 1.95× faster |
| signbit | 1,024 elements | 573.6 | 293.8 | 1.95× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 25,242.1 | 12,929.8 | 1.95× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,219.5 | 624.6 | 1.95× faster |
| arctan2 | 3 elements | 421.2 | 215.4 | 1.96× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 603.2 | 308.4 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 297.1 | 151.9 | 1.96× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 500.8 | 255.4 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,966.2 | 1,511.9 | 1.96× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 993.2 | 506.1 | 1.96× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,250.7 | 4,713.2 | 1.96× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,113.9 | 5,152.3 | 1.96× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 997.8 | 508.2 | 1.96× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,283.5 | 652.6 | 1.97× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 755.6 | 384.1 | 1.97× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,284.3 | 652.8 | 1.97× faster |
| equal | 1,024 elements | 575.2 | 292.2 | 1.97× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 520.2 | 264.2 | 1.97× faster |
| cumprod | 1,024 elements | 5,119.6 | 2,598.6 | 1.97× faster |
| rint | 1,024 elements | 687.0 | 348.2 | 1.97× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,385.6 | 2,728.8 | 1.97× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,223.0 | 1,126.0 | 1.97× faster |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 921.6 | 466.6 | 1.97× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,639.8 | 1,842.6 | 1.98× faster |
| less equal | 1,024 elements | 565.3 | 286.2 | 1.98× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 937.2 | 474.3 | 1.98× faster |
| arcsin | 3 elements | 395.5 | 199.7 | 1.98× faster |
| log2 | 3 elements | 397.9 | 200.9 | 1.98× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,692.3 | 1,863.7 | 1.98× faster |
| frombuffer.writable | 1,024 elements | 258.1 | 130.2 | 1.98× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 102,086.3 | 51,482.7 | 1.98× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,306.9 | 657.6 | 1.99× faster |
| log | 3 elements | 395.1 | 198.7 | 1.99× faster |
| arctan | 3 elements | 395.9 | 199.1 | 1.99× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,424.0 | 715.2 | 1.99× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,214.3 | 609.8 | 1.99× faster |
| argsort | 64 × 64, bool, strided axis 0 | 28,049.9 | 14,084.8 | 1.99× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,097.3 | 2,056.4 | 1.99× faster |
| arange: integer step | 576 elements | 655.9 | 329.1 | 1.99× faster |
| exp | 3 elements | 394.1 | 197.6 | 1.99× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,218.0 | 609.9 | 2.00× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,282.6 | 642.2 | 2.00× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,981.1 | 1,492.4 | 2.00× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,299.1 | 650.1 | 2.00× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,768.0 | 103,349.7 | 2.00× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 565.0 | 282.2 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 899.1 | 449.0 | 2.00× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 989.7 | 494.3 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,285.9 | 641.7 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,301.2 | 649.0 | 2.00× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,659.2 | 103,023.6 | 2.01× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,401.3 | 698.5 | 2.01× faster |
| trunc | 1,024 elements | 695.4 | 346.6 | 2.01× faster |
| random.uniform | 1,024 elements | 7,923.0 | 3,947.0 | 2.01× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 549.9 | 273.9 | 2.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,209.8 | 602.5 | 2.01× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,251.4 | 623.2 | 2.01× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 543.9 | 270.7 | 2.01× faster |
| absolute | 1,024 elements | 598.9 | 297.7 | 2.01× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,376.7 | 1,678.8 | 2.01× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,010.3 | 1,495.2 | 2.01× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 37,520.4 | 18,626.8 | 2.01× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,642.4 | 18,654.5 | 2.02× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,064.4 | 2,010.0 | 2.02× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,979.5 | 978.1 | 2.02× faster |
| integer mod | 3 elements, int64 | 385.3 | 190.4 | 2.02× faster |
| integer remainder | 3 elements, int64 | 384.9 | 190.1 | 2.02× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,147.6 | 566.6 | 2.03× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 649.9 | 320.6 | 2.03× faster |
| 3D vector subtraction | pre-existing rows | 396.8 | 195.7 | 2.03× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,025.5 | 1,491.7 | 2.03× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.6 | 197.0 | 2.03× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 513.4 | 252.6 | 2.03× faster |
| searchsorted | 1,024 elements | 13,729.1 | 6,753.6 | 2.03× faster |
| Output reuse: signbit | 512 × 3, float64 | 585.4 | 287.7 | 2.03× faster |
| arange: descending float | 576 elements | 797.8 | 391.8 | 2.04× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 607.7 | 297.7 | 2.04× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,046.3 | 1,490.8 | 2.04× faster |
| frombuffer | 1,024 elements | 255.3 | 124.9 | 2.04× faster |
| arange: fractional step | 576 elements | 797.5 | 390.1 | 2.04× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 17,008.5 | 8,315.3 | 2.05× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,823.3 | 1,868.7 | 2.05× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,248.9 | 609.6 | 2.05× faster |
| concatenate | 1,024 elements | 1,097.1 | 535.1 | 2.05× faster |
| Arguments: interp period | 512 elements | 16,401.5 | 7,995.6 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,550.6 | 755.1 | 2.05× faster |
| frombuffer | 3 elements | 256.4 | 124.7 | 2.06× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 685.1 | 333.0 | 2.06× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 925.1 | 449.3 | 2.06× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,317.0 | 639.4 | 2.06× faster |
| ndim | 1,024 elements | 179.7 | 87.1 | 2.06× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,015.7 | 492.1 | 2.06× faster |
| tan | 3 elements | 341.5 | 165.4 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,019.3 | 1,461.6 | 2.07× faster |
| ndim | 3 elements | 179.6 | 86.8 | 2.07× faster |
| 2D vector component-wise multiplication | pre-existing rows | 404.4 | 195.2 | 2.07× faster |
| abs | 1,024 elements | 616.1 | 297.2 | 2.07× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,794.2 | 1,828.4 | 2.08× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 21,118.9 | 10,162.5 | 2.08× faster |
| column stack | 1,024 elements | 2,764.2 | 1,329.1 | 2.08× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,025.1 | 492.2 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,952.9 | 1,417.4 | 2.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,223.6 | 8,264.6 | 2.08× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 744.0 | 356.3 | 2.09× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,458.5 | 1,654.8 | 2.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,060.1 | 507.2 | 2.09× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 453.2 | 216.7 | 2.09× faster |
| Arguments: empty like shape | 512 × 3, float64 | 448.8 | 214.6 | 2.09× faster |
| Output reuse: isinf | 512 × 3, float64 | 650.2 | 310.4 | 2.09× faster |
| cos | 3 elements | 342.2 | 163.1 | 2.10× faster |
| empty like | 3 elements | 291.6 | 139.0 | 2.10× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 10,603.3 | 5,051.4 | 2.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,166.6 | 8,175.1 | 2.10× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,348.4 | 640.2 | 2.11× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,395.2 | 4,934.1 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,044.2 | 495.3 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,103.7 | 523.2 | 2.11× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,358.8 | 2,533.3 | 2.12× faster |
| arccos | 3 elements | 337.4 | 159.2 | 2.12× faster |
| integer floor divide | 3 elements, int64 | 385.7 | 181.9 | 2.12× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,180.0 | 1,025.1 | 2.13× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,984.6 | 1,872.9 | 2.13× faster |
| 2D vector subtraction | pre-existing rows | 414.1 | 194.3 | 2.13× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 577.5 | 270.8 | 2.13× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 931.4 | 436.5 | 2.13× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,018.0 | 476.6 | 2.14× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 432.0 | 201.7 | 2.14× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 402.2 | 187.8 | 2.14× faster |
| interp.periodic | 1,024 elements | 38,361.6 | 17,900.3 | 2.14× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 568.1 | 264.5 | 2.15× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,034.6 | 481.5 | 2.15× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,407.3 | 654.7 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,357.6 | 1,561.1 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,570.1 | 728.0 | 2.16× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 559.9 | 259.4 | 2.16× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 496.6 | 230.0 | 2.16× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,854.6 | 2,245.8 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,235.1 | 1,959.0 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,089.1 | 503.3 | 2.16× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,937.0 | 10,134.8 | 2.16× faster |
| Output reuse: isfinite | 512 × 3, float64 | 679.1 | 313.1 | 2.17× faster |
| integer less equal | 1,024 elements, int64 | 652.9 | 300.8 | 2.17× faster |
| squared distance | 1,024 elements | 1,544.8 | 710.3 | 2.17× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 22,788.9 | 10,468.7 | 2.18× faster |
| integer greater equal | 1,024 elements, int64 | 652.0 | 299.2 | 2.18× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 917.2 | 420.7 | 2.18× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,105.1 | 506.9 | 2.18× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 578.8 | 265.5 | 2.18× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 572.5 | 262.4 | 2.18× faster |
| power | 3 elements | 426.3 | 195.4 | 2.18× faster |
| pow | 3 elements | 426.6 | 195.2 | 2.19× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 376.6 | 172.3 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,293.6 | 1,961.3 | 2.19× faster |
| Array method: copy | 3 elements | 241.3 | 110.2 | 2.19× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,095.4 | 499.8 | 2.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,211.4 | 552.7 | 2.19× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,193.3 | 2,369.1 | 2.19× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,321.4 | 1,514.8 | 2.19× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,630.1 | 10,320.6 | 2.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,086.0 | 495.0 | 2.19× faster |
| Arguments: transpose axes | 512 × 3, float64 | 479.3 | 218.4 | 2.19× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,706.2 | 7,158.2 | 2.19× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 926.8 | 421.9 | 2.20× faster |
| unravel index | 3 elements | 783.6 | 356.6 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,555.2 | 1,162.6 | 2.20× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,610.0 | 1,641.5 | 2.20× faster |
| sin | 3 elements | 359.1 | 163.3 | 2.20× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,293.6 | 1,042.5 | 2.20× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,312.4 | 1,505.1 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,981.5 | 1,808.5 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,129.0 | 1,872.0 | 2.21× faster |
| operator.divmod | 3 elements | 980.4 | 444.0 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,403.6 | 635.5 | 2.21× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 10,443.4 | 4,726.7 | 2.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,151.1 | 1,878.2 | 2.21× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,105.1 | 500.0 | 2.21× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,908.0 | 10,314.4 | 2.22× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,240.2 | 4,159.5 | 2.22× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,236.0 | 556.1 | 2.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,108.0 | 497.9 | 2.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,970.6 | 1,334.6 | 2.23× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,443.8 | 4,242.2 | 2.23× faster |
| where(condition): 1d | 8 elements | 380.2 | 170.8 | 2.23× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 645.0 | 289.6 | 2.23× faster |
| integer operator.power | 3 elements, int64 | 404.9 | 181.6 | 2.23× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 914.6 | 410.1 | 2.23× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,868.3 | 837.7 | 2.23× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,045.4 | 468.6 | 2.23× faster |
| integer less | 1,024 elements, int64 | 671.5 | 300.9 | 2.23× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 17,033.8 | 7,628.0 | 2.23× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 18,763.2 | 8,396.2 | 2.23× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 488.7 | 218.7 | 2.23× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,085.5 | 485.1 | 2.24× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,046.0 | 467.3 | 2.24× faster |
| Output reuse: greater | 512 × 3, float64 | 787.3 | 351.7 | 2.24× faster |
| integer greater | 1,024 elements, int64 | 673.4 | 300.5 | 2.24× faster |
| Arguments: transpose axes | 8 × 3, float64 | 470.4 | 209.8 | 2.24× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,086.8 | 484.8 | 2.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,732.5 | 1,663.5 | 2.24× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 637.1 | 283.7 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,549.3 | 1,133.9 | 2.25× faster |
| fromiter | 3 elements | 545.2 | 242.4 | 2.25× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 498.8 | 221.8 | 2.25× faster |
| Output reuse: greater equal | 512 × 3, float64 | 791.6 | 351.3 | 2.25× faster |
| fmax | 1,024 elements | 785.8 | 348.3 | 2.26× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 10,451.0 | 4,630.0 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,388.9 | 614.4 | 2.26× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,687.9 | 7,379.4 | 2.26× faster |
| integer multiply | 1,024 elements, int64 | 755.8 | 334.2 | 2.26× faster |
| integer divmod | 3 elements, int64 | 958.3 | 423.4 | 2.26× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,198.3 | 3,176.8 | 2.27× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,109,417.2 | 489,604.3 | 2.27× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,770.5 | 7,390.8 | 2.27× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,096.8 | 481.4 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 801.0 | 351.2 | 2.28× faster |
| fmin | 1,024 elements | 793.7 | 347.9 | 2.28× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,634.7 | 2,030.6 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,776.0 | 3,839.0 | 2.29× faster |
| Array method: copy | 1,024 elements | 454.1 | 198.6 | 2.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,691.5 | 1,613.6 | 2.29× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 17,111.6 | 7,479.2 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,724.5 | 3,813.0 | 2.29× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 17,091.3 | 7,467.2 | 2.29× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,546.2 | 1,548.8 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 804.9 | 351.3 | 2.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,067.4 | 465.6 | 2.29× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 525.6 | 229.2 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,060.1 | 462.1 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,566.7 | 1,984.5 | 2.30× faster |
| deg2rad | 3 elements | 326.9 | 141.8 | 2.31× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,968.7 | 1,720.2 | 2.31× faster |
| rad2deg | 3 elements | 327.2 | 141.7 | 2.31× faster |
| signbit | 3 elements | 384.9 | 166.6 | 2.31× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 174,876.1 | 75,636.2 | 2.31× faster |
| integer operator.remainder | 3 elements, int64 | 406.3 | 175.6 | 2.31× faster |
| Array method: flatten | 1,024 elements | 434.6 | 187.6 | 2.32× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 610.3 | 263.5 | 2.32× faster |
| radians | 3 elements | 330.6 | 142.7 | 2.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,770.3 | 7,230.2 | 2.32× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,309.2 | 995.4 | 2.32× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 505.5 | 217.8 | 2.32× faster |
| where | 1,024 elements | 1,749.3 | 753.6 | 2.32× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,098.0 | 472.9 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 612.0 | 263.3 | 2.32× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,804.5 | 1,636.0 | 2.33× faster |
| Array method: flatten | 3 elements | 269.4 | 115.8 | 2.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,115.4 | 479.1 | 2.33× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,845.4 | 7,232.7 | 2.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,023.7 | 439.1 | 2.33× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,382.4 | 2,308.3 | 2.33× faster |
| multiply | 1,024 elements | 830.4 | 356.1 | 2.33× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 369,867.1 | 158,555.4 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,104.0 | 473.2 | 2.33× faster |
| all | 1,024 elements | 1,975.2 | 846.5 | 2.33× faster |
| integer absolute | 1,024 elements, int64 | 615.0 | 263.5 | 2.33× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 177,660.9 | 76,057.7 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,641.3 | 1,986.6 | 2.34× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,026.2 | 439.0 | 2.34× faster |
| Arguments: fromiter count | 8 Python integers | 693.7 | 296.6 | 2.34× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,172.2 | 500.8 | 2.34× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 662.9 | 283.1 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,625.5 | 1,975.4 | 2.34× faster |
| concatenate | 3 elements | 610.8 | 260.7 | 2.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 10,622.3 | 4,529.0 | 2.35× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,848.5 | 4,195.7 | 2.35× faster |
| argmax | 1,024 elements | 1,175.6 | 500.8 | 2.35× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,089.8 | 464.1 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,759.5 | 1,600.8 | 2.35× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,324.1 | 3,969.8 | 2.35× faster |
| Array method: astype | 3 elements | 331.6 | 141.2 | 2.35× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,544.8 | 1,508.2 | 2.35× faster |
| reshape | 1,024 elements | 663.2 | 282.2 | 2.35× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 952.5 | 404.8 | 2.35× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 505.4 | 214.7 | 2.35× faster |
| sqrt out | 8 elements | 370.7 | 157.5 | 2.35× faster |
| arange: float stop | 576 elements | 735.4 | 311.8 | 2.36× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,890.5 | 4,193.0 | 2.36× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 371,460.7 | 157,478.8 | 2.36× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,245.1 | 2,223.5 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,543.0 | 7,860.5 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,142.1 | 483.8 | 2.36× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,092.9 | 462.5 | 2.36× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 956.5 | 404.1 | 2.37× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 19,584.6 | 8,263.8 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,485.5 | 7,796.5 | 2.37× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 590.7 | 249.1 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,103.8 | 465.2 | 2.37× faster |
| hypot | 3 elements | 385.8 | 162.6 | 2.37× faster |
| transpose | 16 × 64 | 369.1 | 155.1 | 2.38× faster |
| Output reuse: degrees | 8 × 3, float64 | 361.2 | 151.4 | 2.39× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 369,633.2 | 154,864.8 | 2.39× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,422.3 | 1,431.9 | 2.39× faster |
| Arguments: bincount weights | 8 elements | 514.7 | 214.7 | 2.40× faster |
| atleast 1d | 3 elements | 243.1 | 101.3 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,105.3 | 460.3 | 2.40× faster |
| transpose | 1 × 3 | 369.8 | 153.9 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,037.4 | 431.7 | 2.40× faster |
| Output reuse: divide | 8 × 3, float64 | 593.5 | 246.8 | 2.40× faster |
| diff | 1,024 elements | 2,352.7 | 978.3 | 2.40× faster |
| logical and | 3 elements | 373.4 | 155.2 | 2.41× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 573.3 | 238.1 | 2.41× faster |
| ceil | 3 elements | 356.9 | 148.1 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,118.1 | 463.6 | 2.41× faster |
| atleast 1d | 1,024 elements | 243.0 | 100.7 | 2.41× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 369,696.4 | 153,108.6 | 2.41× faster |
| 3D vector component-wise division | pre-existing rows | 386.3 | 160.0 | 2.42× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,218.4 | 503.8 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,860.1 | 1,595.3 | 2.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,757.4 | 1,964.3 | 2.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,005.7 | 1,240.7 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 736.4 | 303.6 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,795.5 | 1,975.2 | 2.43× faster |
| empty like | 1,024 elements | 350.5 | 144.3 | 2.43× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 4,012.0 | 1,651.0 | 2.43× faster |
| floor divide | 1,024 elements | 10,169.3 | 4,184.2 | 2.43× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 673.4 | 277.0 | 2.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,109.2 | 456.2 | 2.43× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 555,787.2 | 228,396.1 | 2.43× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 686.1 | 281.9 | 2.43× faster |
| atleast 2d | 3 elements | 464.6 | 190.8 | 2.43× faster |
| degrees | 3 elements | 343.9 | 141.2 | 2.43× faster |
| isscalar | 3 elements | 683.9 | 280.9 | 2.43× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,475.3 | 1,426.8 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,877.0 | 7,338.5 | 2.44× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 652.1 | 267.1 | 2.44× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 369,920.8 | 151,221.4 | 2.45× faster |
| bitwise not | 3 elements | 330.3 | 135.0 | 2.45× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 825.4 | 337.3 | 2.45× faster |
| Arguments: astype dtype | 8 × 3, float64 | 372.6 | 152.3 | 2.45× faster |
| atleast 2d | 1,024 elements | 467.8 | 191.1 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 744.2 | 304.0 | 2.45× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,507.9 | 1,024.1 | 2.45× faster |
| isfinite | 3 elements | 397.6 | 162.3 | 2.45× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,058.8 | 1,656.7 | 2.45× faster |
| integer operator.subtract | 1,024 elements, int64 | 752.4 | 307.0 | 2.45× faster |
| Array protocol: unpickle | 3 int64 elements | 2,776.1 | 1,132.8 | 2.45× faster |
| isnan | 3 elements | 399.1 | 162.8 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,850.0 | 7,690.5 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 750.4 | 306.1 | 2.45× faster |
| floor | 3 elements | 368.6 | 150.3 | 2.45× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 556,576.6 | 226,964.4 | 2.45× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,124.4 | 458.3 | 2.45× faster |
| where(condition): 2d | 8 × 2 | 662.0 | 269.7 | 2.45× faster |
| operator.floordiv | 3 elements | 412.7 | 168.1 | 2.45× faster |
| Output reuse: add | 1,024 elements, packed float64 | 688.7 | 280.2 | 2.46× faster |
| shape | 1,024 elements | 205.6 | 83.6 | 2.46× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 888.6 | 361.3 | 2.46× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,461.9 | 4,659.0 | 2.46× faster |
| Output reuse: add | 8 × 3, float64 | 606.5 | 246.1 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,238.0 | 7,804.5 | 2.46× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 526.7 | 213.5 | 2.47× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 612.3 | 248.2 | 2.47× faster |
| isscalar | 1,024 elements | 681.8 | 276.1 | 2.47× faster |
| shape | 3 elements | 206.1 | 83.4 | 2.47× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 578.4 | 234.1 | 2.47× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 369,922.8 | 149,707.0 | 2.47× faster |
| isinf | 3 elements | 398.2 | 161.1 | 2.47× faster |
| 2D vector component-wise division | pre-existing rows | 386.9 | 156.5 | 2.47× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 690.9 | 279.4 | 2.47× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,824.5 | 737.3 | 2.47× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,544.4 | 1,432.0 | 2.48× faster |
| integer operator.less | 1,024 elements, int64 | 732.7 | 295.9 | 2.48× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,002.6 | 2,020.4 | 2.48× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 883.0 | 356.2 | 2.48× faster |
| fmin.different | 1,024 elements | 747.8 | 301.5 | 2.48× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 875.9 | 353.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,988.5 | 7,245.5 | 2.48× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,000.3 | 1,610.8 | 2.48× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 369,961.4 | 148,944.3 | 2.48× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,143.0 | 459.9 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,164.6 | 468.4 | 2.49× faster |
| integer operator.less equal | 1,024 elements, int64 | 731.9 | 294.1 | 2.49× faster |
| Arguments: tobytes order | 8 × 3, float64 | 361.9 | 145.1 | 2.49× faster |
| rint | 3 elements | 383.0 | 153.6 | 2.49× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,725.0 | 1,493.5 | 2.49× faster |
| invert | 3 elements | 337.2 | 135.1 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,143.9 | 458.2 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,201.6 | 2,083.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,302.0 | 6,924.5 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,990.7 | 1,196.7 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 727.1 | 290.7 | 2.50× faster |
| integer negative | 3 elements, int64 | 334.5 | 133.7 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,758.6 | 1,502.1 | 2.50× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 545.2 | 217.7 | 2.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,033.7 | 412.4 | 2.51× faster |
| integer operator.greater | 1,024 elements, int64 | 737.3 | 294.1 | 2.51× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,110.0 | 1,240.6 | 2.51× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 18,656.4 | 7,441.2 | 2.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,837.7 | 1,929.3 | 2.51× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,563.4 | 1,420.5 | 2.51× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 931.2 | 371.2 | 2.51× faster |
| array | 3 elements | 339.7 | 135.3 | 2.51× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 369,615.9 | 147,189.6 | 2.51× faster |
| maximum | 1,024 elements | 710.6 | 282.8 | 2.51× faster |
| isnan | 1,024 elements | 606.8 | 241.5 | 2.51× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.8 | 358.5 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 747.7 | 297.5 | 2.51× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,084.4 | 1,624.9 | 2.51× faster |
| integer operator.greater equal | 1,024 elements, int64 | 738.8 | 293.9 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,084.5 | 430.2 | 2.52× faster |
| logical and | 1,024 elements | 1,611.6 | 639.2 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,111.3 | 440.8 | 2.52× faster |
| diagonal | 32 × 32 | 603.8 | 239.4 | 2.52× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,824.5 | 1,912.1 | 2.52× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 618.5 | 245.1 | 2.52× faster |
| trunc | 3 elements | 394.7 | 156.4 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 16,993.0 | 6,733.0 | 2.52× faster |
| Output reuse: multiply | 8 × 3, float64 | 601.1 | 238.0 | 2.53× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,037.8 | 410.9 | 2.53× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 959.8 | 380.0 | 2.53× faster |
| in-place right shift | 1,024 elements | 1,258.5 | 498.0 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,088.5 | 430.5 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 815.7 | 322.2 | 2.53× faster |
| minimum | 1,024 elements | 714.3 | 281.8 | 2.54× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,529.5 | 603.0 | 2.54× faster |
| interp.unordered | 3 elements | 829.7 | 327.1 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,554.0 | 1,400.1 | 2.54× faster |
| result type | 1,024 elements | 183.3 | 72.2 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,482.0 | 1,371.0 | 2.54× faster |
| result type | 3 elements | 183.5 | 72.2 | 2.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,098.3 | 2,006.7 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,098.5 | 432.0 | 2.54× faster |
| integer equal | 1,024 elements, int64 | 615.3 | 241.9 | 2.54× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,088.6 | 428.0 | 2.54× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 189,555.7 | 74,411.6 | 2.55× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 661.7 | 259.7 | 2.55× faster |
| Output reuse: subtract | 8 × 3, float64 | 598.9 | 235.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,264.5 | 6,774.6 | 2.55× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,451.0 | 568.8 | 2.55× faster |
| count nonzero | 16,384 values, packed bool | 1,029.8 | 403.5 | 2.55× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 175,091.0 | 68,507.8 | 2.56× faster |
| diagonal | 1 × 3 | 608.4 | 238.0 | 2.56× faster |
| add | 1,024 elements | 663.5 | 259.5 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,496.7 | 2,149.5 | 2.56× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,130.9 | 2,006.4 | 2.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,202.0 | 2,031.4 | 2.56× faster |
| reshape | 3 elements | 664.5 | 259.4 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,051.5 | 1,191.0 | 2.56× faster |
| frombuffer.offset | 3 elements | 484.4 | 189.0 | 2.56× faster |
| squeeze | 1 × 3 | 291.5 | 113.7 | 2.56× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 418.2 | 163.0 | 2.57× faster |
| frombuffer.offset | 1,024 elements | 485.9 | 189.3 | 2.57× faster |
| bitwise invert | 3 elements | 347.1 | 135.2 | 2.57× faster |
| integer operator.absolute | 1,024 elements, int64 | 657.0 | 255.9 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,473.5 | 7,194.5 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,098.7 | 427.8 | 2.57× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,554.6 | 1,384.1 | 2.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,341.9 | 1,690.5 | 2.57× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,307.1 | 508.9 | 2.57× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 190,832.2 | 74,291.4 | 2.57× faster |
| where(condition): 1d | 512 elements | 1,471.5 | 572.1 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,794.5 | 1,474.7 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,351.5 | 7,128.0 | 2.57× faster |
| bincount | 3 elements | 386.5 | 150.1 | 2.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,114.5 | 1,209.0 | 2.58× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,285.2 | 5,543.3 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,543.7 | 2,147.4 | 2.58× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 178,187.2 | 69,008.7 | 2.58× faster |
| integer abs | 3 elements, int64 | 330.8 | 128.1 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 831.6 | 321.8 | 2.58× faster |
| Output reuse: less | 512 × 3, float64 | 786.3 | 304.3 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,724.9 | 1,828.0 | 2.58× faster |
| integer absolute | 3 elements, int64 | 332.1 | 128.4 | 2.59× faster |
| in-place floor divide | 3 elements | 851.1 | 329.0 | 2.59× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 640.6 | 247.6 | 2.59× faster |
| sign | 3 elements | 342.4 | 132.3 | 2.59× faster |
| Output reuse: equal | 512 × 3, float64 | 783.9 | 302.8 | 2.59× faster |
| copysign | 3 elements | 422.7 | 163.3 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,846.5 | 1,485.5 | 2.59× faster |
| squared length | 16,384 values, packed bool | 1,026.8 | 396.4 | 2.59× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 641.7 | 247.7 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,127.6 | 435.1 | 2.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,340.0 | 2,059.5 | 2.59× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 37,442.1 | 14,440.2 | 2.59× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,195.3 | 460.8 | 2.59× faster |
| interp | 3 elements | 830.2 | 320.0 | 2.59× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,159.2 | 446.6 | 2.60× faster |
| Output reuse: less equal | 512 × 3, float64 | 788.4 | 303.7 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,785.4 | 7,234.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,316.0 | 2,046.5 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,184.8 | 456.0 | 2.60× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,874.2 | 2,260.4 | 2.60× faster |
| integer not equal | 1,024 elements, int64 | 631.3 | 242.8 | 2.60× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 495.9 | 190.4 | 2.60× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 825.6 | 316.9 | 2.60× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,114.9 | 427.9 | 2.61× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,063.2 | 408.0 | 2.61× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,826.0 | 1,465.8 | 2.61× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,118.4 | 3,492.3 | 2.61× faster |
| Output reuse: not equal | 512 × 3, float64 | 791.6 | 303.0 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,107.5 | 7,313.4 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 756.5 | 289.5 | 2.61× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 389.2 | 148.8 | 2.62× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 929.5 | 355.3 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,653.0 | 2,925.5 | 2.62× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,281.3 | 871.9 | 2.62× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,715.0 | 1,418.1 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 937.1 | 357.5 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 823.8 | 314.1 | 2.62× faster |
| nanmax | 1,024 elements, finite/NaN | 2,935.3 | 1,119.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 825.0 | 314.3 | 2.63× faster |
| nonzero | 3 elements | 507.0 | 193.0 | 2.63× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,066.3 | 3,449.3 | 2.63× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 935.7 | 355.7 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,014.5 | 1,145.5 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,558.5 | 7,039.5 | 2.64× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 639.8 | 242.3 | 2.64× faster |
| maximum | 3 elements | 381.3 | 144.3 | 2.64× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,323.9 | 1,256.5 | 2.65× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,578.0 | 596.0 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,017.9 | 1,139.6 | 2.65× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 907.1 | 342.5 | 2.65× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 609.7 | 230.2 | 2.65× faster |
| outer | 1,024 elements | 12,407.6 | 4,681.6 | 2.65× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 914.7 | 345.0 | 2.65× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,062.9 | 1,530.2 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 939.6 | 353.8 | 2.66× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,035.1 | 2,647.1 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 935.3 | 351.6 | 2.66× faster |
| flip | 3 elements | 409.9 | 154.0 | 2.66× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,111.5 | 417.5 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,845.1 | 6,327.5 | 2.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,490.0 | 1,309.0 | 2.67× faster |
| Column-major output: add | 128 × 256, float64, transposed | 19,320.6 | 7,246.5 | 2.67× faster |
| minimum | 3 elements | 382.3 | 143.4 | 2.67× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 10,526.8 | 3,945.9 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,144.9 | 429.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 918.3 | 344.0 | 2.67× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,527.7 | 1,695.9 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,146.2 | 429.2 | 2.67× faster |
| flip | 1,024 elements | 411.1 | 153.9 | 2.67× faster |
| arange | 3 elements | 365.4 | 136.7 | 2.67× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,399.5 | 1,271.5 | 2.67× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,665.7 | 1,369.2 | 2.68× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 641.1 | 239.4 | 2.68× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,139.5 | 425.4 | 2.68× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,007.2 | 375.9 | 2.68× faster |
| fliplr | 1,024 elements | 355.1 | 132.5 | 2.68× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,069.0 | 6,740.1 | 2.68× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 918.6 | 342.0 | 2.69× faster |
| fabs | 3 elements | 383.6 | 142.7 | 2.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,658.8 | 6,570.4 | 2.69× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,306.4 | 1,601.9 | 2.69× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 618.5 | 230.1 | 2.69× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,612.5 | 1,714.0 | 2.69× faster |
| divide | 3 elements | 365.1 | 135.6 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,453.9 | 1,651.3 | 2.70× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,157.8 | 3,394.5 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,330.3 | 1,604.9 | 2.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,379.9 | 6,811.5 | 2.70× faster |
| matmul | 1,024 elements | 883.4 | 327.2 | 2.70× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,245.6 | 2,312.0 | 2.70× faster |
| integer divide | 3 elements, int64 | 813.7 | 300.8 | 2.70× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,437.1 | 531.1 | 2.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 922.9 | 340.7 | 2.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 922.4 | 340.3 | 2.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 676.6 | 249.5 | 2.71× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 4,071.2 | 1,501.3 | 2.71× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 929.0 | 342.4 | 2.71× faster |
| positive | 3 elements | 335.0 | 123.5 | 2.71× faster |
| nanmin | 1,024 elements, finite/NaN | 2,925.8 | 1,078.3 | 2.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 928.5 | 341.9 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,214.0 | 6,330.5 | 2.72× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,994.5 | 1,468.5 | 2.72× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,068.0 | 392.6 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,382.0 | 1,243.0 | 2.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,619.3 | 6,473.5 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,113.7 | 409.1 | 2.72× faster |
| Output reuse: isnan | 512 × 3, float64 | 617.7 | 226.7 | 2.72× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,621.4 | 13,802.9 | 2.73× faster |
| count nonzero | 3 elements | 273.6 | 100.4 | 2.73× faster |
| Array protocol: pickle | 3 int64 elements | 4,036.2 | 1,480.3 | 2.73× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 37,424.0 | 13,725.3 | 2.73× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 670.5 | 245.7 | 2.73× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,174.3 | 2,994.6 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,947.5 | 2,911.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,220.0 | 2,276.6 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,093.0 | 1,497.8 | 2.73× faster |
| sqrt | 3 elements | 327.6 | 119.8 | 2.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 740.6 | 270.8 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,512.0 | 1,283.5 | 2.74× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 886.9 | 324.1 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,962.5 | 9,484.5 | 2.74× faster |
| integer positive | 3 elements, int64 | 333.4 | 121.7 | 2.74× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,631.6 | 1,325.0 | 2.74× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 5,917.0 | 2,156.8 | 2.74× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,749.9 | 1,731.0 | 2.74× faster |
| bitwise xor | 1,024 elements | 665.7 | 242.3 | 2.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,852.6 | 1,401.3 | 2.75× faster |
| Output reuse: radians | 8 × 3, float64 | 364.2 | 132.5 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,321.3 | 1,570.1 | 2.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 914.9 | 332.4 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,128.6 | 1,499.7 | 2.75× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,930.7 | 701.2 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,121.7 | 1,495.9 | 2.76× faster |
| bitwise or | 1,024 elements | 641.3 | 232.8 | 2.76× faster |
| around.decimals | 3 elements | 2,407.8 | 873.7 | 2.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,205.1 | 1,162.4 | 2.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,812.9 | 657.4 | 2.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,238.0 | 2,261.0 | 2.76× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,472.1 | 1,257.6 | 2.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,662.6 | 964.4 | 2.76× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 8,067.5 | 2,921.9 | 2.76× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,276.5 | 462.0 | 2.76× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,905.5 | 4,665.6 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,082.5 | 9,428.5 | 2.77× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,329.9 | 480.7 | 2.77× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 740.3 | 267.5 | 2.77× faster |
| arange | 1,024 elements | 671.2 | 242.4 | 2.77× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,584.7 | 8,156.5 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,223.5 | 441.5 | 2.77× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 687.1 | 247.8 | 2.77× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,076.9 | 388.3 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,136.2 | 1,491.0 | 2.77× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 540,312.0 | 194,746.8 | 2.77× faster |
| copysign | 1,024 elements | 1,338.3 | 482.4 | 2.77× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 212,998.2 | 76,740.1 | 2.78× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 541,521.2 | 195,078.9 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 1,170.6 | 2.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,181.6 | 1,504.7 | 2.78× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,220.0 | 2,957.1 | 2.78× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,041.5 | 3,252.5 | 2.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,137.5 | 1,488.2 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,164.8 | 1,497.9 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,138.6 | 409.3 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,354.5 | 2,278.0 | 2.79× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,988.0 | 16,477.2 | 2.79× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 213,183.2 | 76,375.9 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 955.2 | 342.0 | 2.79× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 651.8 | 233.3 | 2.79× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,774.7 | 635.3 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,831.2 | 654.5 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,152.0 | 8,987.6 | 2.80× faster |
| square | 1,024 elements | 713.5 | 254.8 | 2.80× faster |
| bitwise and | 1,024 elements | 653.6 | 233.4 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,371.8 | 1,560.7 | 2.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,152.2 | 411.3 | 2.80× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 696.8 | 248.3 | 2.81× faster |
| fmax | 3 elements | 456.9 | 162.8 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,949.5 | 8,885.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,257.0 | 8,990.0 | 2.81× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,029.9 | 366.0 | 2.81× faster |
| integer maximum | 3 elements, int64 | 371.6 | 132.0 | 2.82× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,928.9 | 2,104.1 | 2.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,046.9 | 371.5 | 2.82× faster |
| vecdot | 1,024 elements | 770.3 | 273.3 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,060.0 | 8,529.0 | 2.82× faster |
| fmin | 3 elements | 454.7 | 161.0 | 2.82× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 33,453.7 | 11,840.4 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,003.2 | 1,416.9 | 2.83× faster |
| true divide | 3 elements | 382.4 | 135.3 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,232.7 | 1,497.8 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,048.7 | 370.9 | 2.83× faster |
| negative | 3 elements | 344.2 | 121.5 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,802.2 | 989.0 | 2.83× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 33,372.2 | 11,778.0 | 2.83× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,120.3 | 3,218.6 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,130.6 | 399.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,844.5 | 8,410.5 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 913.7 | 322.3 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,094.0 | 8,837.5 | 2.84× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,251.1 | 2,199.5 | 2.84× faster |
| logical not | 3 elements | 336.8 | 118.5 | 2.84× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 209,956.9 | 73,827.5 | 2.84× faster |
| integer operator.multiply | 1,024 elements, int64 | 855.3 | 300.7 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,162.3 | 407.9 | 2.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,264.3 | 1,496.2 | 2.85× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,112.5 | 1,442.5 | 2.85× faster |
| invert | 1,024 elements | 562.3 | 197.2 | 2.85× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,154.4 | 3,210.1 | 2.85× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 211,231.5 | 74,065.4 | 2.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,340.2 | 1,521.7 | 2.85× faster |
| fliplr | 3 elements | 359.0 | 125.8 | 2.85× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,103.4 | 386.4 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 675.2 | 236.4 | 2.86× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,169.2 | 409.4 | 2.86× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,634.8 | 571.9 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,159.6 | 405.7 | 2.86× faster |
| operator.right shift | 1,024 elements | 865.8 | 302.7 | 2.86× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,457.2 | 7,149.3 | 2.86× faster |
| Output reuse: invert | 512 × 3, int64 | 641.6 | 224.2 | 2.86× faster |
| abs | 3 elements | 342.6 | 119.7 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,143.4 | 399.4 | 2.86× faster |
| isclose | 128 × 128, strided float64, broadcast column | 74,284.5 | 25,933.5 | 2.86× faster |
| integer minimum | 3 elements, int64 | 372.9 | 130.2 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,392.4 | 1,881.8 | 2.87× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 675.3 | 235.6 | 2.87× faster |
| absolute | 3 elements | 343.5 | 119.8 | 2.87× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 931.8 | 324.8 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,251.0 | 8,104.5 | 2.87× faster |
| ones | 1,024 elements | 1,081.9 | 377.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,202.9 | 419.2 | 2.87× faster |
| operator.matmul | 1,024 elements | 839.4 | 292.3 | 2.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,164.1 | 405.2 | 2.87× faster |
| integer true divide | 3 elements, int64 | 863.4 | 300.5 | 2.87× faster |
| integer operator.negative | 3 elements, int64 | 353.4 | 122.9 | 2.87× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,028.0 | 357.6 | 2.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.4 | 939.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,403.0 | 1,181.5 | 2.88× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 934.4 | 324.4 | 2.88× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 20,228.7 | 7,019.4 | 2.88× faster |
| round.decimals | 3 elements | 2,399.6 | 832.6 | 2.88× faster |
| Output reuse: square | 512 × 3, float64 | 757.6 | 262.8 | 2.88× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 911.5 | 316.1 | 2.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,171.9 | 2,139.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,312.0 | 1,147.5 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,291.0 | 1,486.0 | 2.89× faster |
| bitwise invert | 1,024 elements | 563.8 | 195.1 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,015.3 | 351.2 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,041.5 | 7,969.5 | 2.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,249.7 | 1,122.5 | 2.89× faster |
| floor divide | 3 elements | 406.8 | 140.5 | 2.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,424.0 | 491.8 | 2.90× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 20,785.2 | 7,166.5 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,248.0 | 430.0 | 2.90× faster |
| hypot | 1,024 elements | 9,125.5 | 3,144.6 | 2.90× faster |
| Output reuse: add | 32,768 elements, packed float64 | 18,866.8 | 6,501.4 | 2.90× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 5,936.8 | 2,044.5 | 2.90× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,113.0 | 1,416.3 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,848.0 | 8,555.0 | 2.90× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,049.9 | 361.5 | 2.90× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 968.8 | 333.3 | 2.91× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,230.0 | 1,111.3 | 2.91× faster |
| logical xor | 1,024 elements | 1,606.8 | 552.8 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,598.5 | 8,112.0 | 2.91× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,055.5 | 362.8 | 2.91× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,025.5 | 352.4 | 2.91× faster |
| Arguments: bincount weights | 512 elements | 1,040.3 | 357.4 | 2.91× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,870.4 | 71,078.2 | 2.91× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 70,026.1 | 24,049.4 | 2.91× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,692.1 | 1,267.5 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,796.7 | 960.1 | 2.91× faster |
| Output reuse: vecdot | 8 × 3, float64 | 842.1 | 289.0 | 2.91× faster |
| dot | 1,024 elements | 670.6 | 230.0 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,016.1 | 348.2 | 2.92× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 695.7 | 238.4 | 2.92× faster |
| 3D vector absolute value | pre-existing rows | 344.0 | 117.8 | 2.92× faster |
| allclose | 128 × 128, strided float64, broadcast column | 76,733.7 | 26,276.7 | 2.92× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,889.8 | 70,816.4 | 2.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,780.0 | 4,373.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,341.0 | 7,979.6 | 2.93× faster |
| logical xor | 3 elements | 370.3 | 126.5 | 2.93× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 946.8 | 323.3 | 2.93× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 929.0 | 317.0 | 2.93× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 920.0 | 313.9 | 2.93× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 945.8 | 322.5 | 2.93× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 979,969.9 | 334,026.3 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,711.1 | 8,422.5 | 2.93× faster |
| Output reuse: sign | 512 × 3, float64 | 1,705.3 | 581.2 | 2.93× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,040.3 | 354.3 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,049.1 | 357.2 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,904.5 | 1,329.5 | 2.94× faster |
| 2D vector absolute value | pre-existing rows | 344.7 | 117.2 | 2.94× faster |
| sign | 1,024 elements | 1,191.5 | 405.2 | 2.94× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,052.2 | 357.6 | 2.94× faster |
| Output reuse: logical not | 8 × 3, float64 | 366.0 | 124.3 | 2.94× faster |
| integer operator.equal | 1,024 elements, int64 | 689.4 | 234.2 | 2.94× faster |
| integer operator.not equal | 1,024 elements, int64 | 689.5 | 234.2 | 2.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,207.1 | 1,428.7 | 2.94× faster |
| isclose | 128 × 128, strided int64, broadcast column | 76,835.7 | 26,074.5 | 2.95× faster |
| integer operator.absolute | 3 elements, int64 | 350.5 | 118.9 | 2.95× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 15,292.4 | 5,180.5 | 2.95× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 936.5 | 316.9 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,706.6 | 1,253.0 | 2.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,417.1 | 1,154.2 | 2.96× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,179.4 | 398.3 | 2.96× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,112.8 | 375.5 | 2.96× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,516.5 | 1,523.5 | 2.96× faster |
| squared length | 128 values, packed bool | 244.9 | 82.6 | 2.97× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,134.1 | 2,740.0 | 2.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,004.0 | 1,011.6 | 2.97× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,078.2 | 363.0 | 2.97× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,043.6 | 351.2 | 2.97× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 939.3 | 316.0 | 2.97× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,932.5 | 1,995.2 | 2.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,260.8 | 1,431.1 | 2.98× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 4,330.1 | 1,454.1 | 2.98× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,447.7 | 1,157.8 | 2.98× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,040.9 | 349.5 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,826.5 | 1,284.5 | 2.98× faster |
| bitwise not | 1,024 elements | 586.1 | 196.5 | 2.98× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 479,153.3 | 160,640.1 | 2.98× faster |
| Arguments: array dtype | 512 × 3, int64 | 122,181.6 | 40,940.3 | 2.98× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,116.2 | 373.7 | 2.99× faster |
| integer operator.invert | 3 elements, int64 | 367.2 | 122.9 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 943.8 | 315.7 | 2.99× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,512.3 | 505.7 | 2.99× faster |
| diag | 3 elements | 1,038.7 | 347.3 | 2.99× faster |
| round.decimals | 1,024 elements | 3,784.6 | 1,262.3 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,104.5 | 367.7 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,034.6 | 344.4 | 3.00× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 254,837,270.5 | 84,714,773.0 | 3.01× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 538,747.2 | 178,946.7 | 3.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,149.9 | 381.7 | 3.01× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 945.7 | 313.6 | 3.02× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 537,939.3 | 178,406.9 | 3.02× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,976.1 | 1,650.0 | 3.02× faster |
| logical not | 1,024 elements | 1,082.9 | 358.9 | 3.02× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,466.5 | 2,142.6 | 3.02× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,941.9 | 1,968.2 | 3.02× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,851.0 | 1,604.6 | 3.02× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,602.1 | 1,191.5 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,718.0 | 7,507.5 | 3.03× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 495.2 | 163.6 | 3.03× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,499.5 | 1,155.8 | 3.03× faster |
| around.decimals | 1,024 elements | 3,787.7 | 1,250.9 | 3.03× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 480,456.9 | 158,633.6 | 3.03× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 476.2 | 157.1 | 3.03× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,179.2 | 1,708.7 | 3.03× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,498.5 | 1,153.9 | 3.03× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 476.1 | 156.8 | 3.04× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,206.5 | 2,702.4 | 3.04× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 6,013.2 | 1,976.6 | 3.04× faster |
| Output reuse: Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 24,649.9 | 8,088.5 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,020.0 | 7,552.5 | 3.05× faster |
| Arguments: take clip | 512 × 3, float64 | 2,463.2 | 808.1 | 3.05× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 189,435.7 | 62,060.5 | 3.05× faster |
| inner | 1,024 elements | 867.5 | 284.0 | 3.06× faster |
| distance | 1,024 elements | 2,390.5 | 782.4 | 3.06× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,977.3 | 2,610.8 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,484.5 | 1,467.0 | 3.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,248.1 | 1,389.2 | 3.06× faster |
| integer pow | 3 elements, int64 | 365.9 | 119.6 | 3.06× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,752.8 | 1,225.8 | 3.06× faster |
| integer power | 3 elements, int64 | 366.2 | 119.6 | 3.06× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 189,321.5 | 61,775.9 | 3.06× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,736.0 | 1,218.5 | 3.07× faster |
| Output reuse: clip | 512 × 3, float64 | 2,500.9 | 815.2 | 3.07× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,267.2 | 2,042.5 | 3.07× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,367.6 | 1,095.7 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,220.7 | 1,698.0 | 3.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,531.0 | 1,148.2 | 3.08× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,286.2 | 1,068.6 | 3.08× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,913.7 | 1,922.9 | 3.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,607.2 | 1,172.5 | 3.08× faster |
| Output reuse: sqrt | 8 × 3, float64 | 340.0 | 110.5 | 3.08× faster |
| Output reuse: rint | 8 × 3, float64 | 339.5 | 110.3 | 3.08× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 189,458.8 | 61,546.3 | 3.08× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 63,412,896.2 | 20,590,410.0 | 3.08× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,767.6 | 1,223.3 | 3.08× faster |
| sort | 3 elements, non-monotonic | 843.8 | 273.9 | 3.08× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,104.1 | 357.8 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,621.2 | 1,172.3 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,818.0 | 1,234.1 | 3.09× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,379.7 | 1,092.2 | 3.09× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 555,247.0 | 179,424.4 | 3.09× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 899.4 | 290.4 | 3.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,188.9 | 1,674.8 | 3.10× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,243.5 | 2,337.1 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,575.2 | 1,153.3 | 3.10× faster |
| in-place power | 3 elements | 445.0 | 143.5 | 3.10× faster |
| column stack | 3 elements | 1,766.3 | 569.5 | 3.10× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,642.0 | 4,393.6 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,191.6 | 383.6 | 3.11× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 556,250.2 | 178,895.8 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,669.5 | 1,180.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,339.1 | 1,073.7 | 3.11× faster |
| integer operator.positive | 3 elements, int64 | 351.9 | 113.1 | 3.11× faster |
| argmin | 1,024 elements | 1,166.1 | 374.8 | 3.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,110.0 | 356.7 | 3.11× faster |
| squared length | 1,024 elements | 709.1 | 227.7 | 3.11× faster |
| logical or | 3 elements | 374.4 | 120.2 | 3.12× faster |
| Arguments: unique equal nan | 512 elements | 11,088.6 | 3,559.0 | 3.12× faster |
| bool | scalar 3 | 259.5 | 83.3 | 3.12× faster |
| ix | 1,024 elements | 1,910.3 | 612.3 | 3.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,002.7 | 962.4 | 3.12× faster |
| bool | scalar 1,024 | 259.6 | 83.2 | 3.12× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,118.2 | 358.3 | 3.12× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,119.1 | 358.6 | 3.12× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,846.0 | 4,754.8 | 3.12× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,613.5 | 1,157.1 | 3.12× faster |
| integer operator.invert | 1,024 elements, int64 | 617.3 | 197.6 | 3.12× faster |
| integer positive | 1,024 elements, int64 | 591.0 | 189.1 | 3.12× faster |
| Output reuse: sign | 8 × 3, float64 | 371.1 | 118.8 | 3.12× faster |
| logical and: int64 / float scalar first | 576 elements | 1,808.2 | 577.6 | 3.13× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,201.8 | 2,939.4 | 3.13× faster |
| vstack | 1,024 elements | 2,486.9 | 793.8 | 3.13× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 189,613.7 | 60,511.7 | 3.13× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,498.0 | 796.0 | 3.14× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,943.5 | 1,256.5 | 3.14× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 27,801.2 | 8,856.2 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,322.3 | 1,376.3 | 3.14× faster |
| Array protocol: contains | 1,024 int64 elements | 1,725.3 | 549.0 | 3.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,693.5 | 1,492.4 | 3.14× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,297.2 | 412.2 | 3.15× faster |
| greater | 3 elements | 380.4 | 120.8 | 3.15× faster |
| Output reuse: floor | 8 × 3, float64 | 352.7 | 111.9 | 3.15× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,845.7 | 1,537.4 | 3.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,092.7 | 980.9 | 3.15× faster |
| bitwise xor | 3 elements | 367.3 | 116.3 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,124.6 | 355.9 | 3.16× faster |
| integer operator.true divide | 3 elements, int64 | 859.2 | 271.7 | 3.16× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,313.0 | 415.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,174.7 | 371.1 | 3.17× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,480.7 | 1,098.9 | 3.17× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,283.2 | 1,035.7 | 3.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,483.0 | 8,351.4 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,111.5 | 350.4 | 3.17× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 362.0 | 114.1 | 3.17× faster |
| integer less equal | 3 elements, int64 | 374.1 | 117.9 | 3.17× faster |
| integer less | 3 elements, int64 | 366.9 | 115.6 | 3.17× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,175.8 | 370.2 | 3.18× faster |
| Output reuse: ceil | 8 × 3, float64 | 355.8 | 111.7 | 3.18× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 176,243.1 | 55,328.2 | 3.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,478.1 | 463.7 | 3.19× faster |
| isneginf | 1,024 elements | 1,799.4 | 564.5 | 3.19× faster |
| less equal | 3 elements | 379.5 | 119.0 | 3.19× faster |
| less | 3 elements | 378.4 | 118.7 | 3.19× faster |
| not equal | 3 elements | 377.6 | 118.3 | 3.19× faster |
| ptp | 1,024 elements | 2,550.4 | 798.7 | 3.19× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,594.5 | 3,002.7 | 3.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,882.5 | 1,527.5 | 3.20× faster |
| flatnonzero | 3 elements | 914.6 | 286.0 | 3.20× faster |
| integer greater equal | 3 elements, int64 | 368.0 | 115.0 | 3.20× faster |
| in-place power | 1,024 elements | 808.0 | 252.5 | 3.20× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 24,368.2 | 7,613.0 | 3.20× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,586.9 | 1,432.6 | 3.20× faster |
| greater equal | 3 elements | 379.7 | 118.6 | 3.20× faster |
| integer not equal | 3 elements, int64 | 366.1 | 114.3 | 3.20× faster |
| Output reuse: hypot | 8 × 3, float64 | 804.5 | 251.0 | 3.20× faster |
| random.rand | 3 elements | 565.2 | 176.3 | 3.21× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.9 | 342.2 | 3.22× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 176,078.8 | 54,717.5 | 3.22× faster |
| logical and: int64 / float scalar | 576 elements | 1,832.5 | 569.4 | 3.22× faster |
| integer operator.greater | 3 elements, int64 | 394.3 | 122.5 | 3.22× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,310.0 | 1,027.9 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,218.7 | 378.3 | 3.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,109.1 | 344.2 | 3.22× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,091.8 | 338.9 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,494.0 | 3,567.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,651.5 | 1,132.5 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,090.5 | 1,268.1 | 3.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,798.7 | 1,486.0 | 3.23× faster |
| integer add | 3 elements, int64 | 363.2 | 112.4 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,314.5 | 3,500.9 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,367.0 | 1,041.4 | 3.23× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 949.4 | 293.6 | 3.23× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,912.6 | 1,209.6 | 3.23× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,627.3 | 1,121.3 | 3.23× faster |
| ix | 3 elements | 1,910.8 | 590.4 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,139.5 | 3,750.0 | 3.24× faster |
| bitwise or | 3 elements | 368.8 | 113.9 | 3.24× faster |
| equal | 3 elements | 379.2 | 117.1 | 3.24× faster |
| diag | 32 elements | 1,425.3 | 440.1 | 3.24× faster |
| integer subtract | 3 elements, int64 | 362.5 | 111.9 | 3.24× faster |
| copy | 3 elements | 457.5 | 141.2 | 3.24× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,359.1 | 1,036.4 | 3.24× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,342.9 | 1,030.4 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,160.0 | 3,747.5 | 3.24× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 34,103.3 | 10,500.9 | 3.25× faster |
| 2D vector unary plus | pre-existing rows | 372.6 | 114.7 | 3.25× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 657.6 | 202.2 | 3.25× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,043.6 | 628.2 | 3.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,033.4 | 932.3 | 3.25× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,524.9 | 1,695.8 | 3.26× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,955.0 | 600.0 | 3.26× faster |
| where(condition): 2d | 512 × 2 | 5,582.1 | 1,713.0 | 3.26× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,887.6 | 579.1 | 3.26× faster |
| Arguments: randint dtype | 512 Boolean elements | 5,262.5 | 1,613.7 | 3.26× faster |
| operator.xor | 1,024 elements | 703.3 | 215.4 | 3.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,712.6 | 1,136.8 | 3.27× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,136.5 | 348.0 | 3.27× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 303.5 | 92.9 | 3.27× faster |
| integer greater | 3 elements, int64 | 383.2 | 117.3 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,272.0 | 3,756.5 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,784.0 | 1,158.0 | 3.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,591.6 | 1,405.1 | 3.27× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,612.4 | 1,105.2 | 3.27× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,355.1 | 414.2 | 3.27× faster |
| Output reuse: negative | 8 × 3, float64 | 354.8 | 108.4 | 3.27× faster |
| bitwise and | 3 elements | 381.9 | 116.7 | 3.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,247.0 | 3,736.5 | 3.28× faster |
| integer equal | 3 elements, int64 | 377.6 | 115.1 | 3.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,389.6 | 1,642.3 | 3.28× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,969.4 | 1,209.2 | 3.28× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,491.9 | 454.2 | 3.28× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,490.2 | 453.6 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,309.5 | 3,441.0 | 3.29× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,902.2 | 1,185.3 | 3.29× faster |
| 3D vector unary plus | pre-existing rows | 374.8 | 113.8 | 3.29× faster |
| remainder | 3 elements | 405.2 | 123.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,506.0 | 3,492.5 | 3.29× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,171.6 | 2,783.7 | 3.29× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,939.0 | 1,195.0 | 3.30× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,905.0 | 577.9 | 3.30× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 305.2 | 92.5 | 3.30× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 704.4 | 213.5 | 3.30× faster |
| Output reuse: isnan | 8 × 3, float64 | 359.2 | 108.9 | 3.30× faster |
| mod | 3 elements | 405.7 | 122.8 | 3.30× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 654.0 | 197.8 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,011.5 | 1,213.5 | 3.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,588.1 | 1,387.7 | 3.31× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,819.9 | 1,155.3 | 3.31× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 980.5 | 296.2 | 3.31× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 6,382.4 | 1,927.9 | 3.31× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,631.4 | 1,096.9 | 3.31× faster |
| right shift | 3 elements | 367.1 | 110.8 | 3.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,356.0 | 1,011.1 | 3.32× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,089.7 | 328.2 | 3.32× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 477,214.0 | 143,614.9 | 3.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,623.4 | 1,089.7 | 3.33× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,560.8 | 1,069.7 | 3.33× faster |
| Output reuse: signbit | 8 × 3, float64 | 349.7 | 105.0 | 3.33× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 475,814.6 | 142,791.6 | 3.33× faster |
| ones like | 1,024 elements | 1,442.4 | 432.8 | 3.33× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 6,508.5 | 1,950.9 | 3.34× faster |
| fmin.different | 3 elements | 424.3 | 127.1 | 3.34× faster |
| in-place left shift | 1,024 elements | 1,142.0 | 342.0 | 3.34× faster |
| integer operator.positive | 1,024 elements, int64 | 635.2 | 190.1 | 3.34× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,234.5 | 1,266.9 | 3.34× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,214.5 | 363.3 | 3.34× faster |
| Output reuse: abs | 8 × 3, float64 | 355.7 | 106.4 | 3.34× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 41,684.1 | 12,464.2 | 3.34× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,011.0 | 899.6 | 3.35× faster |
| arange: float dtype | 576 elements | 712.6 | 212.6 | 3.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,558.5 | 1,359.2 | 3.35× faster |
| array equal | 1,024 elements | 1,730.1 | 515.7 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,087.0 | 1,812.0 | 3.36× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,034.3 | 307.8 | 3.36× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,637.2 | 1,082.0 | 3.36× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,524.1 | 453.0 | 3.36× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 6,257.0 | 1,859.5 | 3.36× faster |
| 3D vector negation | pre-existing rows | 363.7 | 108.1 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,316.5 | 3,354.5 | 3.37× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 298.4 | 88.4 | 3.38× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,001.5 | 2,663.6 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,230.0 | 1,250.1 | 3.38× faster |
| Output reuse: round | 512 × 3, float64 | 1,350.9 | 399.2 | 3.38× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 537.9 | 158.9 | 3.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,470.0 | 1,320.0 | 3.39× faster |
| logical and: int64 / int scalar first | 10,000 elements | 13,945.0 | 4,111.1 | 3.39× faster |
| cumsum | 1,024 elements | 4,038.9 | 1,190.3 | 3.39× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,356.0 | 1,283.5 | 3.39× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,392.8 | 704.8 | 3.39× faster |
| diff | 3 elements | 1,760.7 | 518.1 | 3.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,864.1 | 7,601.4 | 3.40× faster |
| full like | 1,024 elements | 1,180.9 | 347.0 | 3.40× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,651.5 | 1,072.9 | 3.40× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 6,452.7 | 1,894.1 | 3.41× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,644.1 | 1,069.5 | 3.41× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 424,625.3 | 124,593.4 | 3.41× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,613.0 | 4,580.0 | 3.41× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,729.8 | 1,973.8 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,616.0 | 1,352.5 | 3.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,014.7 | 7,618.4 | 3.41× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,661.5 | 1,364.7 | 3.42× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 479,586.7 | 140,163.2 | 3.42× faster |
| Output reuse: positive | 8 × 3, float64 | 350.0 | 102.3 | 3.42× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 524.7 | 153.3 | 3.42× faster |
| eye | 2 × 2 | 1,133.3 | 331.0 | 3.42× faster |
| left shift | 3 elements | 372.4 | 108.7 | 3.43× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,029.0 | 4,387.5 | 3.43× faster |
| Arguments: take wrap | 8 × 3, float64 | 974.4 | 284.4 | 3.43× faster |
| logical and: int64 / int scalar | 10,000 elements | 13,966.4 | 4,075.9 | 3.43× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 482,018.6 | 140,636.1 | 3.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,668.0 | 7,779.5 | 3.43× faster |
| integer multiply | 3 elements, int64 | 380.4 | 111.0 | 3.43× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,182.6 | 2,386.5 | 3.43× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 527.9 | 153.8 | 3.43× faster |
| 2D vector negation | pre-existing rows | 366.9 | 106.8 | 3.43× faster |
| broadcast arrays | 1,024 elements | 1,220.6 | 355.3 | 3.44× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 13,925.4 | 4,052.5 | 3.44× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 301.7 | 87.8 | 3.44× faster |
| full | 1,024 elements | 1,042.1 | 303.1 | 3.44× faster |
| Arguments: searchsorted right | 512 elements | 1,028.1 | 298.9 | 3.44× faster |
| array equiv | 1,024 elements | 2,059.9 | 598.8 | 3.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,346.5 | 1,844.5 | 3.44× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 13,989.8 | 4,065.6 | 3.44× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 945.4 | 274.5 | 3.44× faster |
| hstack | 1,024 elements | 1,768.6 | 513.2 | 3.45× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 30,793.7 | 8,921.9 | 3.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,437.5 | 1,285.0 | 3.45× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 555,550.7 | 160,848.5 | 3.45× faster |
| broadcast arrays | 3 elements | 1,227.0 | 355.1 | 3.46× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 946.3 | 273.6 | 3.46× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,040.0 | 3,768.5 | 3.46× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,930.7 | 557.2 | 3.46× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,509.5 | 1,299.1 | 3.47× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,413.6 | 406.9 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,837.0 | 3,117.4 | 3.48× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,233.7 | 5,242.3 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,317.5 | 3,252.5 | 3.48× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 949.2 | 272.5 | 3.48× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,737.4 | 1,071.8 | 3.49× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,905.1 | 1,119.7 | 3.49× faster |
| Arguments: take clip | 8 × 3, float64 | 965.7 | 276.6 | 3.49× faster |
| Array method: prod | 3 elements | 696.4 | 199.4 | 3.49× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,539.5 | 1,297.0 | 3.50× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,981.2 | 2,275.6 | 3.51× faster |
| Output reuse: isinf | 8 × 3, float64 | 362.0 | 103.2 | 3.51× faster |
| operator.left shift | 1,024 elements | 753.3 | 214.7 | 3.51× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,810.3 | 2,225.0 | 3.51× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 76,353.2 | 21,749.1 | 3.51× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 555,872.8 | 158,336.7 | 3.51× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 305.9 | 87.0 | 3.51× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,726.0 | 1,912.8 | 3.52× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,361.0 | 387.0 | 3.52× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 308.9 | 87.8 | 3.52× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,258.1 | 2,629.4 | 3.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,784.3 | 1,357.8 | 3.52× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,404.5 | 965.7 | 3.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,838.5 | 1,372.3 | 3.53× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 4,017.4 | 1,138.4 | 3.53× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 77,118.3 | 21,838.7 | 3.53× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,049.1 | 2,277.5 | 3.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,634.0 | 3,287.5 | 3.54× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,985.0 | 560.8 | 3.54× faster |
| Output reuse: isfinite | 8 × 3, float64 | 365.4 | 103.1 | 3.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,787.5 | 1,350.5 | 3.55× faster |
| Array method: min | 3 elements | 537.0 | 151.3 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,531.5 | 1,275.4 | 3.55× faster |
| Output reuse: fabs | 8 × 3, float64 | 362.1 | 101.9 | 3.55× faster |
| Array method: max | 3 elements | 538.7 | 151.6 | 3.55× faster |
| Array method: prod | 1,024 elements | 1,793.6 | 504.5 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,850.5 | 3,052.0 | 3.56× faster |
| Output reuse: invert | 8 × 3, int64 | 340.2 | 95.6 | 3.56× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,204.3 | 2,024.0 | 3.56× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,988.0 | 4,207.5 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 10,985.0 | 3,082.0 | 3.56× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 433,859.1 | 121,540.1 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,836.0 | 3,035.0 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,063.5 | 3,657.5 | 3.57× faster |
| copy | 1,024 elements | 736.4 | 206.1 | 3.57× faster |
| Array protocol: iter | 1,024 int64 elements | 29,118.2 | 8,148.6 | 3.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,879.1 | 1,084.7 | 3.58× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,321.1 | 369.3 | 3.58× faster |
| Array method: sum | 1,024 elements | 759.2 | 212.2 | 3.58× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,481.1 | 972.5 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,667.5 | 3,256.0 | 3.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,689.0 | 1,307.5 | 3.59× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,256.7 | 8,714.4 | 3.59× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 45,781.6 | 12,763.6 | 3.59× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,209.5 | 337.0 | 3.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,127.5 | 3,654.5 | 3.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,768.5 | 1,326.5 | 3.59× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,843.2 | 1,068.9 | 3.60× faster |
| isposinf | 1,024 elements | 2,274.5 | 631.1 | 3.60× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,146.7 | 318.1 | 3.60× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,133.7 | 2,532.3 | 3.61× faster |
| int64 | scalar 3 | 293.8 | 81.4 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,323.0 | 3,687.0 | 3.61× faster |
| intp | scalar 1,024 | 293.8 | 81.3 | 3.62× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,718.0 | 4,346.0 | 3.62× faster |
| int64 | scalar 1,024 | 293.8 | 81.2 | 3.62× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 29,793.1 | 8,227.4 | 3.62× faster |
| intp | scalar 3 | 293.8 | 81.0 | 3.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,093.5 | 3,334.5 | 3.63× faster |
| integer operator.less | 3 elements, int64 | 393.8 | 108.6 | 3.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,440.0 | 1,498.5 | 3.63× faster |
| count nonzero | 128 values, packed bool | 245.3 | 67.5 | 3.64× faster |
| vstack | 3 elements | 1,906.0 | 524.2 | 3.64× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,238.7 | 1,714.0 | 3.64× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,527.2 | 968.9 | 3.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,443.3 | 1,494.2 | 3.64× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,883.3 | 1,065.0 | 3.65× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,459.5 | 1,496.1 | 3.65× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,463.0 | 1,222.9 | 3.65× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 60,640.1 | 16,612.5 | 3.65× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,945.6 | 532.7 | 3.65× faster |
| integer operator.less equal | 3 elements, int64 | 394.3 | 107.9 | 3.66× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 840.1 | 229.6 | 3.66× faster |
| Arguments: full dtype | 8 × 3, int64 | 945.5 | 258.4 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,921.1 | 1,344.5 | 3.66× faster |
| cross | 1,024 × 3 | 23,229.3 | 6,341.7 | 3.66× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,192.4 | 325.4 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,413.9 | 1,204.5 | 3.66× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,056.0 | 1,379.4 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,890.5 | 1,334.0 | 3.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,508.2 | 1,502.4 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,043.0 | 3,280.1 | 3.67× faster |
| integer operator.greater equal | 3 elements, int64 | 395.0 | 107.6 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,580.0 | 1,247.0 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 853.3 | 232.0 | 3.68× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 201,461.2 | 54,759.9 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,721.0 | 2,912.0 | 3.68× faster |
| linalg.norm | 1,024 elements | 1,185.6 | 322.0 | 3.68× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,151.7 | 1,399.0 | 3.68× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,970.5 | 1,077.9 | 3.68× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,036.7 | 1,638.6 | 3.68× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,408.0 | 382.0 | 3.69× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 199,215.7 | 54,043.0 | 3.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,421.5 | 1,198.0 | 3.69× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,052.5 | 1,639.5 | 3.69× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,272.2 | 1,969.7 | 3.69× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,138.5 | 578.3 | 3.70× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 16,635.1 | 4,487.3 | 3.71× faster |
| argwhere | 1,024 elements | 5,121.9 | 1,380.2 | 3.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,544.4 | 1,224.5 | 3.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 949.9 | 255.9 | 3.71× faster |
| eye | 32 × 32 | 1,607.8 | 432.8 | 3.71× faster |
| integer operator.not equal | 3 elements, int64 | 398.3 | 107.1 | 3.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,309.1 | 1,427.1 | 3.72× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 373,517.9 | 100,398.4 | 3.72× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,982.3 | 1,069.4 | 3.72× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,300.4 | 72,780.7 | 3.73× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,880.1 | 503.8 | 3.73× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 8,014.6 | 2,144.6 | 3.74× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,402.3 | 375.1 | 3.74× faster |
| operator.xor | 3 elements | 398.5 | 106.5 | 3.74× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,374.1 | 1,168.5 | 3.74× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,555.8 | 5,219.3 | 3.75× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,867.2 | 498.1 | 3.75× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,142.7 | 2,439.2 | 3.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,352.5 | 1,159.7 | 3.75× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 272,208.3 | 72,456.6 | 3.76× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,374.8 | 1,163.8 | 3.76× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 787.0 | 209.0 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,374.4 | 1,160.6 | 3.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,941.9 | 5,025.3 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,385.4 | 1,163.3 | 3.77× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,165.0 | 308.8 | 3.77× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,660.1 | 968.8 | 3.78× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,137.5 | 1,623.5 | 3.78× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,476.5 | 390.0 | 3.79× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 62,589.9 | 16,527.7 | 3.79× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.4 | 104.1 | 3.79× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,998.5 | 1,582.9 | 3.79× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,148.3 | 830.4 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,528.0 | 2,773.0 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,598.0 | 3,318.0 | 3.80× faster |
| rollaxis | 1 × 3 | 655.5 | 172.5 | 3.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,434.3 | 1,166.6 | 3.80× faster |
| rollaxis | 16 × 64 | 656.3 | 172.6 | 3.80× faster |
| stack | 1,024 elements | 2,616.9 | 688.1 | 3.80× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,537.0 | 404.0 | 3.80× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 63,174.0 | 16,582.0 | 3.81× faster |
| integer operator.bitwise or | 3 elements, int64 | 394.3 | 103.5 | 3.81× faster |
| trace | 32 × 32 | 1,127.3 | 295.7 | 3.81× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,107.7 | 2,387.0 | 3.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,370.3 | 1,405.5 | 3.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,561.4 | 1,193.3 | 3.82× faster |
| operator.right shift | 3 elements | 395.4 | 103.4 | 3.82× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,128.0 | 294.8 | 3.83× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,287.0 | 1,640.2 | 3.83× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,049.3 | 2,099.3 | 3.83× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,133.7 | 816.7 | 3.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,321.0 | 1,647.0 | 3.84× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,652.6 | 1,733.0 | 3.84× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,510.8 | 393.5 | 3.84× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,619.8 | 1,460.7 | 3.85× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,217.5 | 316.4 | 3.85× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,053.7 | 2,091.3 | 3.85× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,960.0 | 1,027.8 | 3.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 20,781.5 | 5,392.5 | 3.85× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,180.9 | 1,344.3 | 3.85× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,149.3 | 298.2 | 3.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,352.8 | 1,388.5 | 3.86× faster |
| integer operator.add | 3 elements, int64 | 395.2 | 102.4 | 3.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,953.5 | 1,801.1 | 3.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,379.4 | 1,652.0 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,626.0 | 3,268.0 | 3.86× faster |
| integer operator.multiply | 3 elements, int64 | 393.2 | 101.7 | 3.87× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,123.4 | 2,357.9 | 3.87× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 34,748.6 | 8,980.4 | 3.87× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 20,002.8 | 5,167.4 | 3.87× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 958.0 | 247.4 | 3.87× faster |
| around | 1,024 elements | 1,444.7 | 373.1 | 3.87× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,043.4 | 1,301.5 | 3.88× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,100.1 | 2,347.9 | 3.88× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,134.3 | 1,581.5 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,551.0 | 3,235.0 | 3.88× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,159.1 | 2,100.7 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,257.5 | 579.5 | 3.90× faster |
| in-place bitwise or | 1,024 elements | 1,083.0 | 278.0 | 3.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 20,714.5 | 5,315.5 | 3.90× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,417.0 | 875.5 | 3.90× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 786.7 | 201.4 | 3.91× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,249.5 | 575.4 | 3.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,264.0 | 1,856.9 | 3.91× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 496.0 | 126.8 | 3.91× faster |
| array equal | 3 elements | 1,331.6 | 340.3 | 3.91× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,323.5 | 1,360.0 | 3.91× faster |
| Output reuse: fmin | 8 × 3, float64 | 617.1 | 157.6 | 3.92× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,360.9 | 347.5 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,593.0 | 3,212.5 | 3.92× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,647.6 | 929.9 | 3.92× faster |
| Output reuse: sum | 512 × 3, float64 | 8,933.8 | 2,276.8 | 3.92× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,190.7 | 2,341.0 | 3.93× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,697.8 | 1,450.5 | 3.93× faster |
| 2D vector addition | indexed row, tuple as left operand | 834.3 | 212.4 | 3.93× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,200.0 | 559.6 | 3.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,318.1 | 589.5 | 3.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,369.3 | 348.1 | 3.93× faster |
| operator.left shift | 3 elements | 401.0 | 101.9 | 3.93× faster |
| ravel multi index | 3 elements | 1,027.7 | 261.1 | 3.94× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,364.7 | 346.0 | 3.94× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,368.5 | 346.6 | 3.95× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 925.5 | 234.4 | 3.95× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,916.7 | 738.5 | 3.95× faster |
| array equiv | 3 elements | 1,628.6 | 412.3 | 3.95× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,546.2 | 1,147.8 | 3.96× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,778.6 | 1,205.1 | 3.97× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,903.7 | 479.9 | 3.97× faster |
| 2D vector addition | indexed row, tuple as right operand | 859.0 | 216.4 | 3.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 20,594.0 | 5,186.0 | 3.97× faster |
| squared length | 128 values, stepped bool | 279.3 | 70.3 | 3.97× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,195.1 | 300.6 | 3.98× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,304.0 | 1,082.3 | 3.98× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,847.9 | 464.6 | 3.98× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,294.4 | 827.5 | 3.98× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,055.0 | 264.7 | 3.99× faster |
| Array method: any | 3 elements | 1,222.7 | 306.3 | 3.99× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 169,183.3 | 42,361.9 | 3.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,909.0 | 1,228.5 | 4.00× faster |
| 3D vector addition | indexed row, tuple as right operand | 869.4 | 217.5 | 4.00× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,386.3 | 1,097.3 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,983.4 | 1,246.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,219.7 | 304.2 | 4.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,238.4 | 558.0 | 4.01× faster |
| integer operator.subtract | 3 elements, int64 | 408.0 | 101.6 | 4.02× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,247.5 | 808.0 | 4.02× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 49,617.6 | 12,331.9 | 4.02× faster |
| trace | 1 × 3 | 1,092.1 | 271.3 | 4.03× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 843.8 | 209.6 | 4.03× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 944.7 | 234.3 | 4.03× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,476.4 | 613.6 | 4.04× faster |
| integer operator.equal | 3 elements, int64 | 438.0 | 108.5 | 4.04× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,165.9 | 288.7 | 4.04× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,892.0 | 962.8 | 4.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 20,956.0 | 5,179.0 | 4.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 4,039.8 | 998.3 | 4.05× faster |
| Output reuse: argmax | 8 × 3, float64 | 876.2 | 216.5 | 4.05× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,041.4 | 257.3 | 4.05× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,988.0 | 1,232.0 | 4.05× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,680.0 | 908.5 | 4.05× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,300.9 | 568.0 | 4.05× faster |
| amin | 1,024 elements | 1,420.2 | 350.3 | 4.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,112.3 | 767.5 | 4.06× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 856.7 | 211.2 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,202.5 | 542.9 | 4.06× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,050.8 | 258.9 | 4.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,701.0 | 911.5 | 4.06× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 169,007.1 | 41,622.9 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,317.0 | 570.5 | 4.06× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 854.3 | 210.4 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 867.3 | 213.5 | 4.06× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,680.6 | 1,643.4 | 4.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,354.4 | 1,070.9 | 4.07× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 858.2 | 210.8 | 4.07× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 7,955.0 | 1,953.5 | 4.07× faster |
| Output reuse: argmin | 8 × 3, float64 | 871.0 | 213.9 | 4.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 4,108.6 | 1,008.6 | 4.07× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,135.0 | 1,996.0 | 4.08× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,116.7 | 273.7 | 4.08× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,006.8 | 1,961.4 | 4.08× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 631,886.4 | 154,671.3 | 4.09× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,653.1 | 404.4 | 4.09× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 652.1 | 159.5 | 4.09× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,702.7 | 905.0 | 4.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,911.0 | 1,198.0 | 4.10× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,216.5 | 296.7 | 4.10× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,790.7 | 1,412.0 | 4.10× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,216.5 | 540.5 | 4.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,791.0 | 5,307.0 | 4.11× faster |
| rad2deg | 1,024 elements | 1,757.2 | 427.9 | 4.11× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 874.2 | 212.8 | 4.11× faster |
| Arguments: searchsorted right | 8 elements | 936.7 | 228.0 | 4.11× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,138.2 | 276.9 | 4.11× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,636.5 | 1,614.2 | 4.11× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,125.0 | 1,972.9 | 4.12× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,121.3 | 1,241.5 | 4.13× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,205.0 | 534.5 | 4.13× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,305.5 | 2,013.3 | 4.13× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,637.7 | 396.0 | 4.14× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,625.9 | 392.9 | 4.14× faster |
| Arguments: fromiter count | 512 Python integers | 10,283.9 | 2,485.1 | 4.14× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,198.7 | 289.6 | 4.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,206.0 | 1,980.1 | 4.14× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 202,543.6 | 48,819.9 | 4.15× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,344.2 | 49,010.7 | 4.15× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 202,916.9 | 48,864.0 | 4.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,257.5 | 2,950.0 | 4.16× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 844.0 | 203.1 | 4.16× faster |
| full like | 3 elements | 876.9 | 211.0 | 4.16× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 198,623.1 | 47,774.1 | 4.16× faster |
| round | 1,024 elements | 1,334.8 | 321.0 | 4.16× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,218.5 | 293.0 | 4.16× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,098.0 | 1,225.5 | 4.16× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,804.6 | 48,971.6 | 4.16× faster |
| 3D vector addition | indexed row, tuple as left operand | 892.9 | 214.5 | 4.16× faster |
| Output reuse: fmax | 8 × 3, float64 | 635.0 | 152.5 | 4.16× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,416.9 | 4,662.4 | 4.16× faster |
| degrees | 1,024 elements | 1,766.4 | 423.2 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,166.5 | 279.4 | 4.17× faster |
| Array protocol: iter | 3 int64 elements | 570.3 | 136.6 | 4.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,274.0 | 5,333.0 | 4.18× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,119.8 | 745.9 | 4.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,459.3 | 1,066.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,137.0 | 1,942.0 | 4.19× faster |
| logical or | 1,024 elements | 1,616.6 | 385.8 | 4.19× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,028.5 | 484.0 | 4.19× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 884.9 | 211.1 | 4.19× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,209.0 | 288.3 | 4.19× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,324.5 | 554.0 | 4.20× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,164.1 | 277.4 | 4.20× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,086.5 | 1,211.9 | 4.20× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,042.5 | 1,200.5 | 4.20× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,963.1 | 1,419.6 | 4.20× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 892.8 | 212.5 | 4.20× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,948.3 | 1,415.0 | 4.20× faster |
| amax | 1,024 elements | 1,422.1 | 337.5 | 4.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,254.0 | 4,806.0 | 4.21× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,166.4 | 276.1 | 4.22× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 928.0 | 219.4 | 4.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,158.0 | 4,764.0 | 4.23× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,001.5 | 5,198.5 | 4.23× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,794.5 | 896.0 | 4.23× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 65,383.4 | 15,429.3 | 4.24× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,483.4 | 1,057.2 | 4.24× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,943.0 | 1,165.5 | 4.24× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,406.8 | 567.3 | 4.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,036.5 | 5,194.5 | 4.24× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,393.0 | 563.9 | 4.24× faster |
| divmod | 3 elements | 950.1 | 223.7 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,389.0 | 562.5 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 929.3 | 218.7 | 4.25× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,793.9 | 657.1 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,222.5 | 522.1 | 4.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,164.0 | 4,736.0 | 4.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,151.4 | 1,209.9 | 4.26× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,289.0 | 537.5 | 4.26× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,099.5 | 492.6 | 4.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,071.5 | 4,708.0 | 4.26× faster |
| identity | 2 × 2 | 1,540.5 | 361.3 | 4.26× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 877.4 | 205.7 | 4.27× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,220.5 | 519.5 | 4.27× faster |
| identity | 32 × 32 | 2,016.5 | 471.4 | 4.28× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 935.0 | 218.5 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,515.4 | 1,519.8 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,369.6 | 552.5 | 4.29× faster |
| full | 3 elements | 716.8 | 167.1 | 4.29× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,186.5 | 1,674.7 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,905.9 | 443.9 | 4.29× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 422,981.5 | 98,229.2 | 4.31× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,959.0 | 1,383.2 | 4.31× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,185.0 | 274.7 | 4.31× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,364.9 | 1,243.7 | 4.31× faster |
| positive | 1,024 elements | 825.7 | 191.3 | 4.32× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,426.5 | 562.0 | 4.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,662.5 | 4,784.6 | 4.32× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,379.2 | 1,244.6 | 4.32× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,775.5 | 1,797.1 | 4.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,117.5 | 2,106.7 | 4.33× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 381,976.9 | 88,201.4 | 4.33× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,165.8 | 499.9 | 4.33× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 383,860.1 | 88,546.7 | 4.34× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,028.0 | 1,159.5 | 4.34× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,403.5 | 554.1 | 4.34× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,817.4 | 649.3 | 4.34× faster |
| interp | 1,024 elements | 7,376.5 | 1,698.6 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 4,934.4 | 1,135.5 | 4.35× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 197,575.0 | 45,460.7 | 4.35× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,217.6 | 510.0 | 4.35× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,062.6 | 2,083.6 | 4.35× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,249.2 | 1,433.2 | 4.36× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,809.5 | 14,634.3 | 4.36× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,672.7 | 839.7 | 4.37× faster |
| Arguments: ones dtype | 8 × 3, int64 | 897.4 | 205.2 | 4.37× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,938.5 | 4,786.0 | 4.37× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,103.4 | 1,166.4 | 4.38× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 7,118.0 | 1,626.0 | 4.38× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,678.7 | 839.9 | 4.38× faster |
| fromiter | 1,024 elements | 20,141.7 | 4,585.4 | 4.39× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,151.0 | 717.2 | 4.39× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 896.0 | 203.9 | 4.39× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,540.9 | 805.0 | 4.40× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,760.8 | 1,309.2 | 4.40× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,601.2 | 818.1 | 4.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 920.5 | 208.9 | 4.41× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 520,789.2 | 118,081.8 | 4.41× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,182.6 | 268.1 | 4.41× faster |
| right shift | 1,024 elements | 1,359.0 | 307.8 | 4.41× faster |
| in-place bitwise xor | 1,024 elements | 1,084.5 | 245.5 | 4.42× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 76,615.9 | 17,334.9 | 4.42× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,234.8 | 1,636.9 | 4.42× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,811.6 | 1,088.4 | 4.42× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,449.5 | 554.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,185.5 | 1,172.5 | 4.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,847.4 | 1,095.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,774.0 | 852.5 | 4.43× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 524,672.5 | 118,279.2 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,160.3 | 486.9 | 4.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,576.6 | 806.0 | 4.44× faster |
| Arguments: index range | 512 × 3, float64 | 26,968.2 | 6,076.7 | 4.44× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,718.6 | 1,288.3 | 4.44× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 525,041.6 | 118,225.9 | 4.44× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,878.6 | 873.1 | 4.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 525,456.4 | 118,246.4 | 4.44× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,354.8 | 753.3 | 4.45× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,225.3 | 1,397.7 | 4.45× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,255.2 | 730.6 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,170.5 | 1,160.5 | 4.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,598.5 | 807.5 | 4.46× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 716.0 | 160.5 | 4.46× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,182.9 | 265.0 | 4.46× faster |
| integer operator.power | 1,024 elements, int64 | 2,431.6 | 544.5 | 4.47× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,188.5 | 489.5 | 4.47× faster |
| repeat | 3 elements | 850.0 | 189.8 | 4.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,651.4 | 1,261.5 | 4.48× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,949.4 | 1,773.2 | 4.48× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,945.9 | 433.9 | 4.49× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 77,202.3 | 17,212.5 | 4.49× faster |
| vecdot | 3 elements | 702.9 | 156.6 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,151.7 | 256.4 | 4.49× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 479,006.1 | 106,514.6 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,328.0 | 517.1 | 4.50× faster |
| in-place bitwise and | 1,024 elements | 1,104.0 | 245.0 | 4.51× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,193.6 | 264.7 | 4.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,922.6 | 868.8 | 4.52× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 946.6 | 209.6 | 4.52× faster |
| Output reuse: mean | 512 × 3, float64 | 11,470.4 | 2,539.7 | 4.52× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,513.2 | 1,220.6 | 4.52× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,804.5 | 842.0 | 4.52× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,157.3 | 256.0 | 4.52× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.4 | 210.2 | 4.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,830.4 | 4,826.5 | 4.52× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 482,481.4 | 106,643.5 | 4.52× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,544.5 | 1,224.5 | 4.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,834.0 | 4,821.0 | 4.53× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,694.8 | 1,477.3 | 4.53× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,184.9 | 261.4 | 4.53× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 434,104.4 | 95,655.0 | 4.54× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 193,876.8 | 42,579.4 | 4.55× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,053.4 | 231.0 | 4.56× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 844.6 | 185.2 | 4.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,130.0 | 1,124.5 | 4.56× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 195,061.2 | 42,754.6 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,047.7 | 229.5 | 4.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,759.5 | 1,700.0 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,053.6 | 230.8 | 4.57× faster |
| take | 1,024 elements | 2,401.2 | 525.0 | 4.57× faster |
| Output reuse: copysign | 8 × 3, float64 | 615.6 | 134.5 | 4.58× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,537.2 | 773.0 | 4.58× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,285.8 | 718.1 | 4.58× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,268.0 | 277.0 | 4.58× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 198,158.8 | 43,183.2 | 4.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 620.7 | 135.2 | 4.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,047.5 | 1,752.0 | 4.59× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,517.9 | 548.1 | 4.59× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 198,514.6 | 43,173.5 | 4.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,016.5 | 1,090.5 | 4.60× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,389.5 | 519.0 | 4.60× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 195,575.7 | 42,461.4 | 4.61× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,696.8 | 802.6 | 4.61× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,496.0 | 541.5 | 4.61× faster |
| Output reuse: positive | 512 × 3, float64 | 993.1 | 215.3 | 4.61× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,002.0 | 1,084.7 | 4.61× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,761.7 | 1,463.0 | 4.62× faster |
| 2D vector addition | existing row, tuple as right operand | 670.6 | 145.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,421.4 | 523.5 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,488.5 | 538.0 | 4.63× faster |
| Output reuse: minimum | 8 × 3, float64 | 630.8 | 136.3 | 4.63× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,312.0 | 715.3 | 4.63× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,200.5 | 475.0 | 4.63× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 202,716.5 | 43,751.8 | 4.63× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 202,919.0 | 43,791.9 | 4.63× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 202,573.1 | 43,696.7 | 4.64× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,462.5 | 531.0 | 4.64× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 203,023.8 | 43,727.4 | 4.64× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,227.5 | 479.6 | 4.64× faster |
| coplanar: integer points | 10,000 elements | 126,428.4 | 27,196.8 | 4.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,805.8 | 1,463.8 | 4.65× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 993.3 | 213.6 | 4.65× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 941.5 | 202.5 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,068.1 | 229.4 | 4.66× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 523,334.3 | 112,355.1 | 4.66× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,308.3 | 924.3 | 4.66× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 524,415.4 | 112,384.2 | 4.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,548.9 | 546.0 | 4.67× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,093.4 | 2,803.1 | 4.67× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,711.2 | 1,436.7 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,045.1 | 223.6 | 4.67× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 524,862.2 | 112,296.1 | 4.67× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 523,570.7 | 111,917.8 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 4,964.5 | 1,060.5 | 4.68× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,436.6 | 520.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,484.5 | 530.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,506.5 | 534.5 | 4.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,588.2 | 338.5 | 4.69× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,868.6 | 5,506.7 | 4.70× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,379.5 | 506.5 | 4.70× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,365.5 | 503.0 | 4.70× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,247.0 | 477.5 | 4.71× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,071.4 | 227.7 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,388.5 | 507.5 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,431.0 | 516.0 | 4.71× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,716.4 | 1,212.8 | 4.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,946.7 | 837.3 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 4,973.0 | 1,054.5 | 4.72× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,812.4 | 1,444.4 | 4.72× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,052.9 | 223.2 | 4.72× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,054.2 | 223.4 | 4.72× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,214.5 | 469.0 | 4.72× faster |
| matmul | 3 elements | 765.5 | 162.0 | 4.73× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,052.0 | 1,704.1 | 4.73× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,484.5 | 525.5 | 4.73× faster |
| 2D vector addition | existing row, tuple as left operand | 672.3 | 141.9 | 4.74× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,339.5 | 493.5 | 4.74× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,311.5 | 487.5 | 4.74× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,714.9 | 1,414.9 | 4.75× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,019.0 | 5,472.9 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,185.5 | 1,090.0 | 4.76× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 470,861.1 | 98,921.8 | 4.76× faster |
| linalg.det | 32 × 32 | 9,650.6 | 2,026.4 | 4.76× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,083.9 | 227.4 | 4.77× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,374.0 | 498.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,277.6 | 1,104.5 | 4.78× faster |
| determinant | 32 × 32 | 9,629.5 | 2,014.5 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,097.0 | 1,066.0 | 4.78× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,023.5 | 2,095.7 | 4.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,303.0 | 1,108.5 | 4.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,516.6 | 943.0 | 4.79× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,807.1 | 794.6 | 4.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,494.5 | 936.0 | 4.80× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 326,679.6 | 67,966.3 | 4.81× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,119.4 | 440.8 | 4.81× faster |
| interp.unordered | 1,024 elements | 61,198.5 | 12,721.5 | 4.81× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,775.0 | 1,200.3 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,267.0 | 1,093.4 | 4.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,209.4 | 872.0 | 4.83× faster |
| count nonzero | 1,024 elements | 789.5 | 163.5 | 4.83× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,095.3 | 2,504.3 | 4.83× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,747.0 | 1,810.6 | 4.83× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 492,315.5 | 101,884.3 | 4.83× faster |
| 3D vector addition | existing row, tuple as right operand | 705.2 | 145.9 | 4.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,043.0 | 1,043.0 | 4.84× faster |
| bincount | 1,024 elements | 1,310.4 | 270.8 | 4.84× faster |
| meshgrid | two 32-element vectors | 12,268.0 | 2,534.8 | 4.84× faster |
| clip | 1,024 elements | 2,230.3 | 460.6 | 4.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,528.6 | 1,141.2 | 4.84× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,999.1 | 1,031.7 | 4.85× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,130.8 | 233.3 | 4.85× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,204.4 | 55,920.0 | 4.85× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 329,641.0 | 67,938.8 | 4.85× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,556.0 | 1,144.9 | 4.85× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,743.8 | 2,418.6 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,336.5 | 480.5 | 4.86× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,138.1 | 234.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,396.0 | 492.0 | 4.87× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 670.3 | 137.6 | 4.87× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,141.3 | 233.8 | 4.88× faster |
| integer power | 1,024 elements, int64 | 2,355.7 | 482.4 | 4.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,178.4 | 854.8 | 4.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,698.5 | 1,165.5 | 4.89× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,225.0 | 454.5 | 4.90× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,306.5 | 471.0 | 4.90× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 499,158.4 | 101,850.8 | 4.90× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,360.0 | 481.5 | 4.90× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 272,468.1 | 55,540.2 | 4.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,601.2 | 1,140.4 | 4.91× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,374.5 | 1,093.8 | 4.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,204.0 | 1,057.4 | 4.92× faster |
| moveaxis | 1 × 3 | 2,246.1 | 456.0 | 4.93× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,389.9 | 484.5 | 4.93× faster |
| nonzero | 1,024 elements | 2,988.1 | 605.6 | 4.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,969.7 | 1,209.8 | 4.93× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 336,189.8 | 68,052.0 | 4.94× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,423.5 | 490.5 | 4.94× faster |
| Array method: any | 1,024 elements | 1,539.8 | 311.6 | 4.94× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,473.0 | 1,107.1 | 4.94× faster |
| moveaxis | 16 × 64 | 2,265.9 | 458.1 | 4.95× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 336,892.2 | 68,078.8 | 4.95× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,347.0 | 1,080.0 | 4.95× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,150.1 | 1,443.7 | 4.95× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 180,623.3 | 36,445.1 | 4.96× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,287.4 | 461.5 | 4.96× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 348,966.3 | 70,361.2 | 4.96× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,381.5 | 480.0 | 4.96× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,502.9 | 907.5 | 4.96× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 349,153.5 | 70,352.1 | 4.96× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,799.2 | 2,371.8 | 4.97× faster |
| where | 3 elements | 846.8 | 170.2 | 4.98× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,921.6 | 1,190.0 | 4.98× faster |
| integer pow | 1,024 elements, int64 | 2,354.5 | 472.7 | 4.98× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,338.5 | 1,470.9 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,367.5 | 474.5 | 4.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 705.9 | 141.4 | 4.99× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,483.6 | 1,498.6 | 4.99× faster |
| random.randint | 1,024 elements | 12,094.7 | 2,419.4 | 5.00× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 180,622.6 | 36,069.3 | 5.01× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 671.3 | 134.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,335.0 | 466.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,331.4 | 465.0 | 5.01× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,298.0 | 657.4 | 5.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,858.2 | 5,353.2 | 5.02× faster |
| Arguments: unravel index order | 512 coordinates, F order | 13,165.5 | 2,623.0 | 5.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 705.0 | 140.5 | 5.02× faster |
| 2D vector subtraction | existing row, tuple as left operand | 699.3 | 139.2 | 5.02× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 7,737.6 | 1,540.1 | 5.02× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,471.5 | 890.0 | 5.02× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,641.7 | 1,319.2 | 5.03× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,462.5 | 489.0 | 5.04× faster |
| 2D vector subtraction | existing row, tuple as right operand | 693.5 | 137.7 | 5.04× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,124.2 | 420.6 | 5.05× faster |
| 3D vector addition | existing row, tuple as left operand | 723.4 | 143.2 | 5.05× faster |
| stack | 3 elements | 1,850.5 | 366.4 | 5.05× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,184.7 | 234.4 | 5.05× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,621.7 | 5,461.9 | 5.06× faster |
| Output reuse: greater | 8 × 3, float64 | 598.7 | 118.3 | 5.06× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,366.0 | 466.5 | 5.07× faster |
| Output reuse: equal | 8 × 3, float64 | 593.4 | 116.9 | 5.08× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 705.5 | 139.0 | 5.08× faster |
| flatnonzero | 1,024 elements | 3,433.2 | 676.1 | 5.08× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 74,123.9 | 14,587.8 | 5.08× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,247.3 | 5,361.6 | 5.08× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,158.7 | 1,015.0 | 5.08× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,992.9 | 1,768.0 | 5.09× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 501,486.8 | 98,514.0 | 5.09× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,969.0 | 1,171.6 | 5.09× faster |
| broadcast shapes | 3 elements | 1,259.7 | 247.3 | 5.09× faster |
| broadcast shapes | 1,024 elements | 1,261.4 | 247.4 | 5.10× faster |
| Array protocol: repr | 1,024 int64 elements | 29,331.8 | 5,728.5 | 5.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,185.9 | 231.3 | 5.13× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,204.1 | 234.5 | 5.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,759.5 | 1,703.0 | 5.14× faster |
| Output reuse: less | 8 × 3, float64 | 616.5 | 119.8 | 5.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,952.4 | 1,543.1 | 5.15× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,997.3 | 774.9 | 5.16× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,398.9 | 52,605.5 | 5.16× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,723.4 | 915.0 | 5.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 521.8 | 101.0 | 5.17× faster |
| Output reuse: not equal | 8 × 3, float64 | 610.0 | 118.0 | 5.17× faster |
| repeat | 1,024 elements | 2,995.5 | 579.4 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,410.0 | 465.5 | 5.18× faster |
| 3D vector subtraction | existing row, tuple as left operand | 733.7 | 141.6 | 5.18× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,298.0 | 442.5 | 5.19× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 43,439.5 | 8,361.9 | 5.19× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,579.9 | 2,228.4 | 5.20× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 272,536.4 | 52,434.5 | 5.20× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,690.0 | 1,094.7 | 5.20× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 469,556.3 | 90,295.3 | 5.20× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,922.2 | 1,330.6 | 5.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 723.8 | 139.1 | 5.20× faster |
| Output reuse: less equal | 8 × 3, float64 | 612.4 | 117.4 | 5.21× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 261,573.2 | 50,129.3 | 5.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,782.0 | 1,107.5 | 5.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,475.4 | 665.3 | 5.22× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 184,965.5 | 35,373.9 | 5.23× faster |
| 3D vector subtraction | existing row, tuple as right operand | 725.7 | 138.7 | 5.23× faster |
| linspace: dtype=bool | 512 samples | 6,201.2 | 1,183.9 | 5.24× faster |
| take | 3 elements | 902.3 | 172.0 | 5.25× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,425.3 | 652.4 | 5.25× faster |
| Output reuse: stack | 8 × 3, float64 | 2,288.6 | 435.6 | 5.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,379.8 | 1,213.3 | 5.26× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,426.0 | 461.0 | 5.26× faster |
| outer | 3 elements | 1,795.0 | 340.2 | 5.28× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,222.2 | 231.4 | 5.28× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 485,637.1 | 91,928.0 | 5.28× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 380,489.8 | 72,012.5 | 5.28× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 381,075.6 | 72,032.9 | 5.29× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,347.0 | 443.5 | 5.29× faster |
| Output reuse: greater equal | 8 × 3, float64 | 624.2 | 117.9 | 5.29× faster |
| searchsorted | 3 elements | 895.5 | 169.0 | 5.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,468.9 | 465.4 | 5.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,728.0 | 1,078.5 | 5.31× faster |
| logical and: int64 / int scalar first | 576 elements | 1,897.3 | 357.2 | 5.31× faster |
| prod | 1,024 elements | 2,412.5 | 454.2 | 5.31× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,218.2 | 1,169.6 | 5.32× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,138.8 | 1,153.5 | 5.32× faster |
| integer operator.matmul | 3 elements, int64 | 745.0 | 140.0 | 5.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,619.0 | 867.5 | 5.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,257.5 | 424.0 | 5.32× faster |
| linspace: dtype=int64 | 512 samples | 7,070.1 | 1,327.7 | 5.33× faster |
| broadcast to | 1,024 elements | 2,176.1 | 408.5 | 5.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,364.5 | 443.0 | 5.34× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 722.4 | 135.3 | 5.34× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,877.6 | 1,100.9 | 5.34× faster |
| indices | 32 × 32 | 3,328.8 | 623.3 | 5.34× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,433.0 | 455.0 | 5.35× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,433.0 | 455.0 | 5.35× faster |
| logical and: int64 / int scalar | 576 elements | 1,908.8 | 356.8 | 5.35× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 315,797.9 | 58,967.2 | 5.36× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 185,633.8 | 34,634.3 | 5.36× faster |
| zeros like: dtype=bool | 8 elements | 1,051.9 | 196.2 | 5.36× faster |
| broadcast to | 3 elements | 2,188.7 | 408.2 | 5.36× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 316,022.6 | 58,908.7 | 5.36× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,247.5 | 418.5 | 5.37× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,709.6 | 1,613.3 | 5.40× faster |
| operator.matmul | 3 elements | 763.9 | 141.2 | 5.41× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,194.1 | 1,145.0 | 5.41× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 706.0 | 130.0 | 5.43× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,239.6 | 1,332.3 | 5.43× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,794.5 | 514.2 | 5.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,242.6 | 412.5 | 5.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,273.5 | 418.0 | 5.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,091.5 | 936.0 | 5.44× faster |
| Arguments: index range | 8 × 3, float64 | 2,180.6 | 399.8 | 5.45× faster |
| in-place bitwise xor | 3 elements | 807.0 | 148.0 | 5.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,697.0 | 860.9 | 5.46× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,766.4 | 1,056.8 | 5.46× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,490.8 | 456.2 | 5.46× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,682.1 | 2,138.5 | 5.46× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,846.6 | 2,166.9 | 5.47× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,825.5 | 699.5 | 5.47× faster |
| Arguments: interp period | 8 elements | 8,863.1 | 1,618.7 | 5.48× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,232.5 | 407.5 | 5.48× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,325.1 | 1,518.4 | 5.48× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,861.0 | 886.5 | 5.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,555.5 | 830.4 | 5.49× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,903.6 | 346.9 | 5.49× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,247.0 | 227.2 | 5.49× faster |
| zeros like: dtype=float | 8 elements | 1,024.8 | 186.5 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,250.5 | 409.0 | 5.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,041.4 | 915.5 | 5.51× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,538.5 | 2,275.0 | 5.51× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,807.0 | 872.0 | 5.51× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 23,088.2 | 4,187.5 | 5.51× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,346.5 | 425.6 | 5.51× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,812.7 | 872.1 | 5.52× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,492.2 | 1,536.8 | 5.53× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,934.5 | 711.5 | 5.53× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,081.4 | 1,099.3 | 5.53× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,943.1 | 1,073.9 | 5.53× faster |
| zeros like: dtype=int | 8 elements | 1,041.6 | 188.1 | 5.54× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,215.4 | 400.0 | 5.54× faster |
| array | 1,024 elements | 29,754.6 | 5,363.3 | 5.55× faster |
| in-place right shift | 3 elements | 869.4 | 156.5 | 5.56× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,249.1 | 1,661.3 | 5.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,226.0 | 399.5 | 5.57× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,469.0 | 1,160.2 | 5.58× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,348.5 | 421.0 | 5.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,903.2 | 340.8 | 5.59× faster |
| Output reuse: radians | 512 × 3, float64 | 2,422.7 | 433.5 | 5.59× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,376.0 | 425.0 | 5.59× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 160,681.4 | 28,675.4 | 5.60× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,900.9 | 2,122.8 | 5.61× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,806.8 | 1,032.8 | 5.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,567.0 | 811.5 | 5.63× faster |
| left shift | 1,024 elements | 1,253.1 | 222.2 | 5.64× faster |
| radians | 1,024 elements | 1,768.3 | 313.4 | 5.64× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,624.3 | 994.5 | 5.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,294.5 | 405.5 | 5.66× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,729.0 | 835.6 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,274.0 | 401.6 | 5.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,333.5 | 412.0 | 5.66× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,702.4 | 476.7 | 5.67× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 2,004.8 | 353.2 | 5.68× faster |
| zeros like: dtype=bool | 512 elements | 1,137.2 | 199.8 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,677.9 | 821.0 | 5.70× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 160,137.3 | 28,066.7 | 5.71× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 2,003.4 | 351.0 | 5.71× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,304.8 | 1,279.2 | 5.71× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,764.9 | 484.0 | 5.71× faster |
| around | 3 elements | 1,011.1 | 177.0 | 5.71× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 740,213.3 | 129,392.4 | 5.72× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,113.9 | 194.7 | 5.72× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 57,702.3 | 10,068.5 | 5.73× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 740,749.0 | 129,215.2 | 5.73× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,137.0 | 372.5 | 5.74× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,175.5 | 379.0 | 5.74× faster |
| deg2rad | 1,024 elements | 1,778.4 | 309.8 | 5.74× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,741.0 | 999.6 | 5.74× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,616.7 | 1,150.4 | 5.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,587.2 | 797.3 | 5.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,589.1 | 1,144.7 | 5.76× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,401.0 | 417.0 | 5.76× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,401.5 | 417.0 | 5.76× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,494.4 | 432.1 | 5.77× faster |
| expand dims | 3 elements | 1,320.8 | 228.2 | 5.79× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,639.3 | 1,146.8 | 5.79× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,401.0 | 414.4 | 5.79× faster |
| in-place left shift | 3 elements | 834.5 | 144.0 | 5.79× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,255.0 | 388.5 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,223.5 | 382.9 | 5.81× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 40,111.5 | 6,902.7 | 5.81× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,267.5 | 389.9 | 5.82× faster |
| Array method: mean | 1,024 elements | 2,480.6 | 426.6 | 5.82× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 750.0 | 128.5 | 5.84× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,879.9 | 1,007.4 | 5.84× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 648.9 | 111.1 | 5.84× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,400.4 | 410.5 | 5.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,276.0 | 389.0 | 5.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,294.5 | 392.0 | 5.85× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,778.3 | 986.8 | 5.86× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 700.5 | 119.5 | 5.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,172.5 | 370.5 | 5.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,416.0 | 412.0 | 5.86× faster |
| fabs | 1,024 elements | 1,850.5 | 315.4 | 5.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,421.0 | 412.5 | 5.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,341.5 | 398.0 | 5.88× faster |
| in-place bitwise and | 3 elements | 830.0 | 141.0 | 5.89× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 707.4 | 119.8 | 5.90× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,180.7 | 1,046.3 | 5.91× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,205.7 | 204.0 | 5.91× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 647.2 | 109.5 | 5.91× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,567.3 | 433.8 | 5.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,295.0 | 387.5 | 5.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,238.1 | 1,052.5 | 5.93× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,202.5 | 1,046.1 | 5.93× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,602.0 | 775.5 | 5.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,342.3 | 731.5 | 5.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,329.6 | 729.0 | 5.94× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 315,083.4 | 53,042.8 | 5.94× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 698.2 | 117.5 | 5.94× faster |
| array split | 1,024 elements | 5,628.1 | 947.1 | 5.94× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,392.0 | 402.0 | 5.95× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 315,421.3 | 53,007.2 | 5.95× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,323.1 | 390.0 | 5.96× faster |
| expand dims | 1,024 elements | 1,381.6 | 231.6 | 5.97× faster |
| zeros like: dtype=int | 512 elements | 1,308.3 | 218.9 | 5.98× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,205.0 | 201.6 | 5.98× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,947.4 | 991.4 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,320.5 | 386.5 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,384.4 | 397.0 | 6.01× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,147.5 | 357.5 | 6.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,616.1 | 768.0 | 6.01× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,422.5 | 568.6 | 6.02× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,297.0 | 381.5 | 6.02× faster |
| interp.periodic | 3 elements | 8,915.6 | 1,480.1 | 6.02× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,282.0 | 378.5 | 6.03× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,617.3 | 599.7 | 6.03× faster |
| split | 1,024 elements | 6,195.4 | 1,027.1 | 6.03× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,147.5 | 356.0 | 6.03× faster |
| Array method: sum | 3 elements | 532.9 | 88.1 | 6.05× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,289.5 | 378.0 | 6.06× faster |
| zeros like: dtype=float | 512 elements | 1,322.8 | 218.2 | 6.06× faster |
| in-place bitwise or | 3 elements | 862.5 | 142.0 | 6.07× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,056.0 | 1,320.5 | 6.10× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,580.6 | 911.8 | 6.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,671.4 | 597.0 | 6.15× faster |
| array split | 3 elements | 4,838.3 | 785.0 | 6.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,666.1 | 594.5 | 6.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,383.5 | 386.5 | 6.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,027.5 | 1,301.5 | 6.17× faster |
| inner | 3 elements | 735.4 | 119.2 | 6.17× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,112.7 | 342.3 | 6.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,376.0 | 384.5 | 6.18× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,678.7 | 1,080.6 | 6.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,402.5 | 550.0 | 6.19× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,408.0 | 1,355.5 | 6.20× faster |
| in-place mod | 3 elements | 868.0 | 139.9 | 6.20× faster |
| meshgrid | two 3-element vectors | 10,928.4 | 1,761.4 | 6.20× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,937.5 | 1,278.4 | 6.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,275.0 | 1,010.0 | 6.21× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,161.1 | 508.0 | 6.22× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,244.4 | 3,250.4 | 6.23× faster |
| argsort | 3 elements, non-monotonic | 1,260.3 | 201.8 | 6.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,396.0 | 383.5 | 6.25× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,184.7 | 1,149.5 | 6.25× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,386.3 | 221.7 | 6.25× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,025.1 | 803.6 | 6.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,474.9 | 394.5 | 6.27× faster |
| Output reuse: stack | 512 × 3, float64 | 7,293.0 | 1,162.0 | 6.28× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 330,566.8 | 52,640.9 | 6.28× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,943.8 | 309.5 | 6.28× faster |
| Output reuse: right shift | 8 × 3, int64 | 700.9 | 111.6 | 6.28× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 330,687.3 | 52,547.1 | 6.29× faster |
| split | 3 elements | 5,517.2 | 874.1 | 6.31× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,643.5 | 893.7 | 6.31× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,525.6 | 2,932.6 | 6.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,341.0 | 1,319.0 | 6.32× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,653.1 | 893.9 | 6.32× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,362.5 | 373.1 | 6.33× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,897.5 | 773.3 | 6.33× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,383.9 | 534.2 | 6.33× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,227.2 | 825.1 | 6.34× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 467,255.7 | 73,326.7 | 6.37× faster |
| unique: return index | 512 elements | 14,882.5 | 2,333.8 | 6.38× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,949.0 | 1,245.1 | 6.38× faster |
| hstack | 3 elements | 1,177.9 | 184.0 | 6.40× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,022.3 | 1,251.0 | 6.41× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 485,497.8 | 75,703.1 | 6.41× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,786.5 | 590.0 | 6.42× faster |
| argmin | 3 elements | 932.0 | 145.0 | 6.43× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 348,537.2 | 54,217.4 | 6.43× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 348,368.2 | 54,146.6 | 6.43× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,209.0 | 342.6 | 6.45× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,700.0 | 263.4 | 6.45× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,898.6 | 1,222.8 | 6.46× faster |
| Output reuse: left shift | 8 × 3, int64 | 698.7 | 108.1 | 6.46× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,444.3 | 1,920.7 | 6.48× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,653.2 | 1,488.8 | 6.48× faster |
| 2D vector cross product | pre-existing rows | 444.0 | 68.4 | 6.49× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,351.2 | 670.4 | 6.49× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,214.7 | 956.8 | 6.50× faster |
| mod | 1,024 elements | 8,091.4 | 1,244.3 | 6.50× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 161,014.3 | 24,755.0 | 6.50× faster |
| remainder | 1,024 elements | 8,099.8 | 1,244.3 | 6.51× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,718.6 | 263.8 | 6.51× faster |
| ones like | 3 elements | 1,121.1 | 172.0 | 6.52× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,741.1 | 420.5 | 6.52× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,091.4 | 932.5 | 6.53× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,093.4 | 930.8 | 6.55× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,968.0 | 605.0 | 6.56× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,830.4 | 431.2 | 6.56× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,813.8 | 1,799.7 | 6.56× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,101.1 | 928.6 | 6.57× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,816.1 | 428.3 | 6.58× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,635.4 | 704.7 | 6.58× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,796.6 | 424.3 | 6.59× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,574.8 | 390.2 | 6.60× faster |
| argmax | 3 elements | 944.7 | 143.1 | 6.60× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 4,924.2 | 744.3 | 6.62× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,242.2 | 1,093.3 | 6.62× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,819.8 | 1,626.1 | 6.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,727.5 | 1,011.0 | 6.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,834.5 | 1,025.0 | 6.67× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,904.2 | 1,634.6 | 6.67× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,557.8 | 10,116.8 | 6.68× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,624.8 | 541.6 | 6.69× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,946.8 | 1,186.3 | 6.70× faster |
| zeros like | 1,024 elements | 1,212.0 | 180.5 | 6.71× faster |
| sum | 1,024 elements | 1,533.2 | 227.9 | 6.73× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 691.8 | 102.8 | 6.73× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,093.0 | 310.5 | 6.74× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,811.2 | 1,602.6 | 6.75× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,739.4 | 1,590.7 | 6.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,535.9 | 523.0 | 6.76× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,554.9 | 525.7 | 6.76× faster |
| ptp | 3 elements | 2,075.2 | 306.4 | 6.77× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 7,653.8 | 1,129.8 | 6.77× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,631.3 | 978.6 | 6.78× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,921.2 | 1,165.4 | 6.80× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,144.0 | 9,937.1 | 6.86× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,639.2 | 964.7 | 6.88× faster |
| Output reuse: amin | 512 × 3, float64 | 18,834.0 | 2,736.5 | 6.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,763.4 | 399.5 | 6.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,441.1 | 352.6 | 6.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,195.0 | 317.0 | 6.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,456.2 | 498.9 | 6.93× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,286.5 | 329.5 | 6.94× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,818.7 | 1,703.1 | 6.94× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,106.0 | 303.4 | 6.94× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,257.0 | 325.0 | 6.94× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 741,899.3 | 106,803.2 | 6.95× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 742,545.8 | 106,757.7 | 6.96× faster |
| linspace | 1,024 elements | 5,234.1 | 752.3 | 6.96× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,145.6 | 880.3 | 6.98× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,820.0 | 547.0 | 6.98× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,639.2 | 950.6 | 6.98× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,408.4 | 201.0 | 7.01× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,872.7 | 837.8 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,124.5 | 731.0 | 7.01× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,879.9 | 837.2 | 7.02× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,875.0 | 834.5 | 7.04× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,166.9 | 1,015.2 | 7.06× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 172,133.2 | 24,361.1 | 7.07× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,117.8 | 582.7 | 7.07× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,262.5 | 319.1 | 7.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,118.5 | 1,561.0 | 7.12× faster |
| Output reuse: all | 512 × 3, float64 | 8,439.7 | 1,184.1 | 7.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,906.5 | 686.0 | 7.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,838.5 | 536.0 | 7.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,545.0 | 354.5 | 7.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,848.5 | 396.5 | 7.18× faster |
| round | 3 elements | 901.0 | 125.2 | 7.20× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,966.9 | 272.9 | 7.21× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 178,992.6 | 24,833.7 | 7.21× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 178,794.4 | 24,805.3 | 7.21× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,260.5 | 313.5 | 7.21× faster |
| linspace: endpoint=False | 512 samples | 4,598.6 | 637.7 | 7.21× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,677.0 | 2,450.5 | 7.21× faster |
| indices | 2 × 2 | 2,285.5 | 316.8 | 7.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,861.0 | 396.5 | 7.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,698.0 | 373.5 | 7.22× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 171,857.0 | 23,768.7 | 7.23× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,626.6 | 916.0 | 7.23× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 14,704.6 | 2,031.3 | 7.24× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,695.1 | 233.8 | 7.25× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 179,871.3 | 24,771.9 | 7.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,984.2 | 2,749.5 | 7.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,769.5 | 380.6 | 7.28× faster |
| ravel multi index | 1,024 elements | 5,984.7 | 822.3 | 7.28× faster |
| tile | 1,024 elements | 3,048.2 | 418.8 | 7.28× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 179,710.7 | 24,685.1 | 7.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,704.0 | 371.1 | 7.29× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,570.3 | 897.7 | 7.32× faster |
| Array method: mean | 3 elements | 2,118.6 | 288.8 | 7.33× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,498.0 | 204.2 | 7.34× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,508.0 | 614.5 | 7.34× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,892.2 | 801.4 | 7.35× faster |
| Output reuse: take | 512 × 3, float64 | 3,654.8 | 496.4 | 7.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,908.1 | 666.5 | 7.36× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,046.0 | 277.5 | 7.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,202.9 | 297.5 | 7.40× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 14,306.6 | 1,926.3 | 7.43× faster |
| cumsum | 3 elements | 1,357.5 | 182.5 | 7.44× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 724.2 | 97.1 | 7.46× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,527.5 | 8,370.8 | 7.47× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 717.0 | 96.0 | 7.47× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,547.5 | 473.5 | 7.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,335.0 | 311.5 | 7.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 722.2 | 96.2 | 7.51× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 718.7 | 95.6 | 7.52× faster |
| Output reuse: round | 8 × 3, float64 | 883.4 | 117.5 | 7.52× faster |
| clip | 3 elements | 1,673.0 | 222.1 | 7.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,743.7 | 1,028.0 | 7.53× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,279.3 | 964.4 | 7.55× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,103.5 | 278.5 | 7.55× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,121.0 | 280.5 | 7.56× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 726.7 | 96.1 | 7.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,168.0 | 286.5 | 7.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,099.6 | 277.4 | 7.57× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,788.0 | 368.0 | 7.58× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,078.5 | 8,456.1 | 7.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,876.0 | 379.5 | 7.58× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 728.2 | 95.9 | 7.60× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,834.9 | 1,029.2 | 7.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,529.0 | 592.5 | 7.64× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,970.3 | 257.7 | 7.65× faster |
| allclose | 1,024 elements | 19,973.0 | 2,610.8 | 7.65× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 405,988.8 | 52,914.8 | 7.67× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 412,673.5 | 53,746.7 | 7.68× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,610.0 | 2,813.5 | 7.68× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,620.5 | 341.0 | 7.69× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,384.5 | 309.5 | 7.70× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 416,107.5 | 54,002.9 | 7.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,076.0 | 657.5 | 7.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,977.5 | 385.5 | 7.72× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,391.0 | 309.5 | 7.72× faster |
| ones | 3 elements | 795.5 | 102.9 | 7.73× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,270.0 | 3,654.3 | 7.74× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,094.1 | 1,175.2 | 7.74× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,645.2 | 212.4 | 7.74× faster |
| 3D vector dot product | pre-existing rows | 538.0 | 69.2 | 7.78× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,349.2 | 555.8 | 7.83× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,052.8 | 1,666.4 | 7.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,782.0 | 354.5 | 7.85× faster |
| linspace: retstep=True | 512 samples | 5,221.0 | 663.7 | 7.87× faster |
| isneginf | 3 elements | 1,257.0 | 159.7 | 7.87× faster |
| Output reuse: amax | 512 × 3, float64 | 18,860.5 | 2,390.5 | 7.89× faster |
| dot | 3 elements | 536.5 | 67.6 | 7.94× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,224.9 | 531.9 | 7.94× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 307,458.1 | 38,586.4 | 7.97× faster |
| 2D vector dot product | pre-existing rows | 538.2 | 67.5 | 7.98× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,054.7 | 382.3 | 7.99× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,188.0 | 273.5 | 8.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,144.0 | 268.0 | 8.00× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 307,621.9 | 38,433.0 | 8.00× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 308,295.9 | 38,509.2 | 8.01× faster |
| squared length | 16,384 values, stepped bool | 5,885.1 | 734.6 | 8.01× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,471.0 | 557.5 | 8.02× faster |
| Output reuse: std | 512 × 3, float64 | 29,796.3 | 3,714.5 | 8.02× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,253.0 | 280.5 | 8.03× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,338.0 | 291.0 | 8.03× faster |
| random.uniform | 3 elements | 1,810.5 | 225.1 | 8.04× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 311,555.4 | 38,507.0 | 8.09× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,210.0 | 272.0 | 8.12× faster |
| var | 1,024 elements | 10,647.9 | 1,310.5 | 8.13× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,316.3 | 284.6 | 8.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,877.0 | 353.0 | 8.15× faster |
| Output reuse: sum | 8 × 3, float64 | 1,818.6 | 222.6 | 8.17× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 292,922.9 | 35,830.1 | 8.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,601.0 | 561.9 | 8.19× faster |
| zeros like | 3 elements | 897.2 | 109.4 | 8.20× faster |
| diagflat | 32 elements | 4,371.2 | 531.5 | 8.22× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,991.5 | 361.5 | 8.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,264.0 | 273.5 | 8.28× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,917.8 | 231.7 | 8.28× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,984.5 | 2,410.1 | 8.29× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 867.3 | 104.3 | 8.31× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,075.5 | 730.9 | 8.31× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,432.7 | 172.3 | 8.32× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,783.5 | 695.3 | 8.32× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,758.5 | 570.5 | 8.34× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 26,048.5 | 3,120.9 | 8.35× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,839.8 | 699.3 | 8.35× faster |
| std | 1,024 elements | 11,365.6 | 1,360.7 | 8.35× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,329.5 | 397.2 | 8.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,394.5 | 285.5 | 8.39× faster |
| linspace: dtype=int64 | 8 samples | 5,473.0 | 651.9 | 8.40× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,120.0 | 727.5 | 8.41× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,937.0 | 348.5 | 8.43× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,507.3 | 3,490.3 | 8.45× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,374.0 | 280.6 | 8.46× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,315.0 | 508.7 | 8.48× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,650.6 | 3,489.0 | 8.50× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,188.4 | 3,198.6 | 8.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,810.0 | 330.5 | 8.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,617.4 | 542.6 | 8.51× faster |
| integer divmod | 1,024 elements, int64 | 10,138.8 | 1,184.8 | 8.56× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,332.5 | 272.1 | 8.57× faster |
| Arguments: std correction | 512 × 3, float64 | 29,742.4 | 3,457.2 | 8.60× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,221.0 | 257.0 | 8.64× faster |
| operator.divmod | 1,024 elements | 10,156.6 | 1,172.9 | 8.66× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,133.5 | 246.0 | 8.67× faster |
| cumprod | 3 elements | 1,201.2 | 138.4 | 8.68× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,552.0 | 984.9 | 8.68× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 358,411.0 | 41,275.5 | 8.68× faster |
| isclose | 1,024 elements | 17,779.0 | 2,043.4 | 8.70× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 665,770.4 | 76,507.9 | 8.70× faster |
| linspace: dtype=float64 | 512 samples | 5,606.7 | 643.8 | 8.71× faster |
| diagflat | 3 elements | 3,817.2 | 438.1 | 8.71× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 356,821.5 | 40,944.8 | 8.71× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 358,496.3 | 41,079.2 | 8.73× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 670,889.6 | 76,658.2 | 8.75× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 356,708.2 | 40,756.2 | 8.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,060.0 | 235.0 | 8.77× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,807.5 | 1,230.5 | 8.78× faster |
| determinant | 3 × 3 | 2,317.7 | 263.7 | 8.79× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,249.0 | 255.4 | 8.81× faster |
| prod | 3 elements | 1,285.9 | 146.0 | 8.81× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,414.5 | 273.5 | 8.83× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,472.2 | 166.3 | 8.85× faster |
| squared length | 3 elements | 577.7 | 65.3 | 8.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,546.5 | 512.5 | 8.87× faster |
| linalg.det | 3 × 3 | 2,342.0 | 263.6 | 8.88× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,270.9 | 255.2 | 8.90× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,239.5 | 251.5 | 8.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,982.8 | 221.8 | 8.94× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 476,122.6 | 53,232.3 | 8.94× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 732,326.2 | 81,685.1 | 8.97× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,004.9 | 2,896.2 | 8.98× faster |
| 3D vector squared length | pre-existing rows | 592.1 | 65.9 | 8.99× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 329,609.4 | 36,608.9 | 9.00× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,475.4 | 163.7 | 9.01× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 731,054.5 | 80,917.6 | 9.03× faster |
| 2D vector squared length | pre-existing rows | 588.4 | 65.1 | 9.04× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 329,635.8 | 36,476.4 | 9.04× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 328,965.4 | 36,371.2 | 9.04× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 329,128.0 | 36,348.1 | 9.05× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,760.0 | 304.5 | 9.06× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,207.0 | 243.1 | 9.08× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 649,500.6 | 71,501.3 | 9.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,139.5 | 235.5 | 9.08× faster |
| Output reuse: var | 512 × 3, float64 | 28,765.9 | 3,166.1 | 9.09× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 483,767.9 | 53,057.4 | 9.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,247.5 | 571.0 | 9.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,861.0 | 310.9 | 9.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,293.5 | 249.0 | 9.21× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,115.6 | 229.5 | 9.22× faster |
| Output reuse: prod | 8 × 3, float64 | 1,763.3 | 190.3 | 9.27× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 328,357.0 | 35,393.7 | 9.28× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 664,428.2 | 71,582.6 | 9.28× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 328,370.4 | 35,295.1 | 9.30× faster |
| Output reuse: amin | 8 × 3, float64 | 2,048.6 | 219.4 | 9.34× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,793.3 | 192.0 | 9.34× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,806.6 | 513.8 | 9.36× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,633.4 | 601.2 | 9.37× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,099.0 | 2,999.0 | 9.37× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 358,280.3 | 38,214.5 | 9.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,629.2 | 280.2 | 9.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,012.6 | 1,596.0 | 9.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,394.8 | 1,634.9 | 9.42× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,672.0 | 600.3 | 9.45× faster |
| mean | 1,024 elements | 2,799.0 | 296.0 | 9.45× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,517.1 | 900.8 | 9.46× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 357,102.1 | 37,766.0 | 9.46× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 462,072.5 | 48,794.6 | 9.47× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 483,906.7 | 51,084.1 | 9.47× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,885.6 | 1,149.0 | 9.47× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,638.2 | 172.9 | 9.48× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,608.9 | 275.2 | 9.48× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 484,405.6 | 51,013.0 | 9.50× faster |
| unique: return index | 8 elements | 4,833.8 | 508.4 | 9.51× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,131.1 | 1,588.8 | 9.52× faster |
| Output reuse: all | 8 × 3, float64 | 1,844.9 | 192.6 | 9.58× faster |
| Output reuse: amax | 8 × 3, float64 | 2,048.4 | 213.6 | 9.59× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,418.0 | 3,063.1 | 9.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,026.8 | 1,563.2 | 9.61× faster |
| Arguments: var correction | 512 × 3, float64 | 28,641.7 | 2,976.5 | 9.62× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,102.4 | 3,023.2 | 9.63× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 468,336.1 | 48,588.3 | 9.64× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,067.6 | 1,561.5 | 9.65× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,778.3 | 183.9 | 9.67× faster |
| any | 3 elements | 1,812.1 | 187.3 | 9.68× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,913.3 | 300.5 | 9.69× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 369,592.6 | 38,086.3 | 9.70× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,557.4 | 2,935.9 | 9.73× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,787.8 | 490.9 | 9.75× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,492.0 | 255.4 | 9.76× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 370,723.1 | 37,970.9 | 9.76× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,569.6 | 263.1 | 9.77× faster |
| linspace: dtype=bool | 8 samples | 5,234.6 | 534.6 | 9.79× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 370,153.0 | 37,797.6 | 9.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,122.0 | 521.0 | 9.83× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,739.4 | 176.1 | 9.87× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,315.4 | 234.4 | 9.88× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 412,413.6 | 41,374.2 | 9.97× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 651.4 | 65.3 | 9.98× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 415,447.8 | 41,561.4 | 10.00× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 654.1 | 65.4 | 10.00× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 382,841.2 | 38,249.4 | 10.01× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 383,095.7 | 38,123.4 | 10.05× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 384,800.5 | 38,260.5 | 10.06× faster |
| Output reuse: take | 8 × 3, float64 | 1,468.7 | 145.5 | 10.10× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,652.2 | 559.8 | 10.10× faster |
| isposinf | 3 elements | 1,634.1 | 160.6 | 10.17× faster |
| Output reuse: any | 8 × 3, float64 | 1,875.3 | 184.3 | 10.18× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,464.6 | 143.2 | 10.22× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,293.5 | 223.7 | 10.25× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,571.2 | 348.0 | 10.26× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,979.5 | 192.7 | 10.27× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 375,458.3 | 36,538.0 | 10.28× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,534.3 | 36,227.1 | 10.28× faster |
| linspace: endpoint=False | 8 samples | 3,915.4 | 379.0 | 10.33× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,827.7 | 464.9 | 10.38× faster |
| Output reuse: prod | 512 × 3, float64 | 8,537.9 | 821.2 | 10.40× faster |
| Array method: all | 3 elements | 975.8 | 92.9 | 10.50× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,620.3 | 343.0 | 10.55× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,306.2 | 215.4 | 10.71× faster |
| unravel index | 1,024 elements | 15,547.9 | 1,443.3 | 10.77× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 417,137.7 | 38,631.5 | 10.80× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 419,913.4 | 38,698.6 | 10.85× faster |
| Output reuse: clip | 8 × 3, float64 | 1,796.8 | 165.5 | 10.86× faster |
| linspace: retstep=True | 8 samples | 4,475.8 | 405.9 | 11.03× faster |
| Output reuse: any | 512 × 3, float64 | 7,523.4 | 682.0 | 11.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,127.2 | 1,357.7 | 11.14× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,177.8 | 105.0 | 11.21× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,778.7 | 247.4 | 11.23× faster |
| Arguments: unique options | 512 elements | 30,797.7 | 2,727.3 | 11.29× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,040.6 | 32,790.0 | 11.35× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 374,740.2 | 33,015.5 | 11.35× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,117.0 | 1,067.5 | 11.35× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 316,450.5 | 27,735.8 | 11.41× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,028.1 | 2,806.0 | 11.41× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 316,196.9 | 27,673.7 | 11.43× faster |
| any | 1,024 elements | 2,193.0 | 191.9 | 11.43× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,490.8 | 5,288.7 | 11.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,956.0 | 1,028.0 | 11.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,133.0 | 1,040.0 | 11.67× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,508.4 | 5,253.0 | 11.71× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,007.5 | 5,374.7 | 11.72× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,602.3 | 1,499.2 | 11.74× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 315,932.9 | 26,829.4 | 11.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,268.5 | 1,041.5 | 11.78× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 315,688.1 | 26,790.1 | 11.78× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,310.3 | 5,337.6 | 11.86× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,481.5 | 377.0 | 11.89× faster |
| Arguments: randint dtype | 8 Boolean elements | 4,691.0 | 393.9 | 11.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,586.0 | 5,318.2 | 11.96× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,021.8 | 5,332.1 | 12.01× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,812.2 | 233.4 | 12.05× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 64,155.1 | 5,321.2 | 12.06× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,768.9 | 5,284.1 | 12.07× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,209.2 | 514.0 | 12.08× faster |
| linspace: dtype=float64 | 8 samples | 4,714.2 | 388.9 | 12.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,647.5 | 383.0 | 12.13× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 343,898.3 | 28,135.8 | 12.22× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,456.7 | 28,005.0 | 12.23× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,646.4 | 28,009.9 | 12.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,088.9 | 1,063.5 | 12.31× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 346,820.2 | 28,152.9 | 12.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 342,319.9 | 27,611.4 | 12.40× faster |
| sum | 3 elements | 1,222.7 | 98.6 | 12.40× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 341,119.6 | 27,457.6 | 12.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,868.0 | 1,035.0 | 12.43× faster |
| linalg.norm | 3 elements | 1,051.9 | 84.5 | 12.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 341,195.6 | 27,413.0 | 12.45× faster |
| integer remainder | 1,024 elements, int64 | 8,398.5 | 674.2 | 12.46× faster |
| argwhere | 3 elements | 1,869.0 | 149.2 | 12.53× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 345,841.9 | 27,596.9 | 12.53× faster |
| amax | 3 elements | 1,210.0 | 96.5 | 12.54× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,994.0 | 1,032.5 | 12.59× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,826.5 | 224.3 | 12.60× faster |
| integer mod | 1,024 elements, int64 | 8,485.1 | 670.3 | 12.66× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 8,105.3 | 638.1 | 12.70× faster |
| amin | 3 elements | 1,205.1 | 94.5 | 12.75× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,862.5 | 224.4 | 12.75× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,302.5 | 2,061.9 | 12.76× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,435.1 | 661.2 | 12.76× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,511.6 | 353.6 | 12.76× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,586.5 | 2,229.6 | 12.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,105.5 | 1,021.0 | 12.84× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,389.6 | 340.5 | 12.89× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,546.6 | 28,828.8 | 12.92× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 378,145.2 | 28,975.7 | 13.05× faster |
| tile | 3 elements | 2,402.9 | 183.6 | 13.09× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,513.0 | 20,621.4 | 13.22× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,865.3 | 213.9 | 13.40× faster |
| operator.floordiv | 1,024 elements | 8,319.4 | 620.5 | 13.41× faster |
| 3D vector length (norm) | pre-existing rows | 1,082.7 | 80.7 | 13.41× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,824.5 | 135.9 | 13.43× faster |
| integer floor divide | 1,024 elements, int64 | 8,309.4 | 617.9 | 13.45× faster |
| distance | 3 elements | 1,537.0 | 113.6 | 13.53× faster |
| unique: axis=0, return counts | 512 × 2 | 195,099.6 | 14,420.1 | 13.53× faster |
| squared distance | 3 elements | 994.2 | 73.4 | 13.54× faster |
| 2D vector length (norm) | pre-existing rows | 1,080.2 | 79.6 | 13.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,841.6 | 1,159.9 | 13.66× faster |
| 2D vector distance | pre-existing rows | 1,553.2 | 113.6 | 13.68× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,934.2 | 2,699.6 | 13.68× faster |
| 3D vector distance | pre-existing rows | 1,547.6 | 113.0 | 13.69× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,948.8 | 1,525.0 | 13.74× faster |
| random.seed | seed value | 1,392.4 | 101.3 | 13.74× faster |
| mean | 3 elements | 2,361.3 | 170.3 | 13.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,802.5 | 346.0 | 13.88× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,427.9 | 1,467.5 | 13.92× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,078.4 | 220.7 | 13.95× faster |
| 2D vector squared distance | pre-existing rows | 1,022.5 | 73.2 | 13.97× faster |
| 3D vector squared distance | pre-existing rows | 1,018.4 | 72.4 | 14.06× faster |
| roll | 1,024 elements | 6,818.9 | 480.4 | 14.20× faster |
| unique: axis=0, return index | 512 × 2 | 204,560.2 | 14,403.1 | 14.20× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 650,594.3 | 45,527.6 | 14.29× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 650,738.8 | 45,521.5 | 14.30× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,546.7 | 108.1 | 14.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,773.7 | 1,434.5 | 14.48× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,398.4 | 165.6 | 14.49× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,642.5 | 871.3 | 14.51× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,571.0 | 315.0 | 14.51× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,970.1 | 1,559.3 | 14.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,801.0 | 798.5 | 14.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,618.5 | 783.9 | 14.82× faster |
| all | 3 elements | 1,644.3 | 110.1 | 14.93× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,295.2 | 4,266.0 | 15.07× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 65,562.4 | 4,329.6 | 15.14× faster |
| random.randint | 3 elements | 4,132.4 | 272.7 | 15.15× faster |
| normalize | 3 elements | 1,710.5 | 112.8 | 15.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,586.5 | 757.0 | 15.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 315,912.3 | 20,474.2 | 15.43× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 314,934.5 | 20,402.0 | 15.44× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,343.5 | 14,736.4 | 15.50× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 179,481.0 | 11,579.8 | 15.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,830.5 | 374.0 | 15.59× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 315,014.4 | 20,168.6 | 15.62× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,330.7 | 20,286.5 | 15.69× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,451.1 | 4,336.6 | 15.78× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,664.5 | 357.5 | 15.85× faster |
| 3D vector normalization | pre-existing rows | 1,760.2 | 111.1 | 15.85× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 328,344.7 | 20,610.7 | 15.93× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 326,329.1 | 20,480.3 | 15.93× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 326,090.7 | 20,422.9 | 15.97× faster |
| sum | 128 values, packed bool | 2,031.3 | 126.9 | 16.00× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 327,272.6 | 20,449.8 | 16.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,536.5 | 720.5 | 16.01× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,029.8 | 188.1 | 16.11× faster |
| 2D vector normalization | pre-existing rows | 1,778.8 | 109.9 | 16.18× faster |
| linspace | 3 elements | 3,993.9 | 246.3 | 16.22× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,363.6 | 4,277.2 | 16.22× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,872.5 | 1,767.0 | 16.34× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,910.0 | 1,760.1 | 16.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,398.5 | 746.0 | 16.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,419.5 | 747.0 | 16.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,331.0 | 735.0 | 16.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,465.5 | 735.5 | 16.95× faster |
| roll | 3 elements | 6,063.9 | 344.9 | 17.58× faster |
| Output reuse: mean | 8 × 3, float64 | 4,005.9 | 227.0 | 17.65× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,181.1 | 291.6 | 17.77× faster |
| nansum | 1,024 elements, finite/NaN | 7,534.3 | 423.1 | 17.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,662.0 | 317.5 | 17.83× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,276.8 | 295.3 | 17.87× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,596.5 | 310.5 | 18.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,594.8 | 198.0 | 18.16× faster |
| nanmin | 3 elements, finite/NaN | 2,481.2 | 135.3 | 18.34× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,628.6 | 197.3 | 18.39× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,235.5 | 773.0 | 18.42× faster |
| nanmax | 3 elements, finite/NaN | 2,530.8 | 135.5 | 18.67× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,068.8 | 266.7 | 19.00× faster |
| unique | 1,024 elements | 10,163.5 | 534.8 | 19.01× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,812.3 | 147.5 | 19.07× faster |
| unique: return counts | 8 elements | 8,896.5 | 466.2 | 19.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,629.5 | 557.0 | 19.08× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,898.7 | 197.1 | 19.78× faster |
| Output reuse: var | 8 × 3, float64 | 10,024.9 | 499.1 | 20.09× faster |
| Arguments: unique equal nan | 8 elements | 8,157.5 | 400.5 | 20.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,605.5 | 519.6 | 20.41× faster |
| allclose | 16 × 16, strided float64, broadcast column | 22,459.3 | 1,076.7 | 20.86× faster |
| Array protocol: contains | 3 int64 elements | 1,410.1 | 67.6 | 20.87× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,287.5 | 1,150.0 | 21.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,354.0 | 533.5 | 21.28× faster |
| Output reuse: std | 8 × 3, float64 | 10,455.9 | 485.7 | 21.53× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,861.0 | 1,144.9 | 21.71× faster |
| coplanar: integer points | 576 elements | 35,716.3 | 1,623.0 | 22.01× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,148.6 | 2,771.9 | 22.06× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,717.8 | 213.4 | 22.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,175.5 | 502.4 | 22.24× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,707.5 | 2,755.8 | 22.39× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,670.9 | 431.0 | 22.44× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,662.1 | 2,738.3 | 22.52× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,953.0 | 219.5 | 22.57× faster |
| sum | 16,384 values, packed bool | 10,112.0 | 447.3 | 22.61× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,152.3 | 2,694.5 | 23.07× faster |
| isclose | 16 × 16, strided float64, broadcast column | 20,450.9 | 884.2 | 23.13× faster |
| Arguments: var correction | 8 × 3, float64 | 9,514.1 | 395.9 | 24.03× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,246.9 | 753.3 | 24.22× faster |
| Arguments: unique options | 8 elements | 17,007.8 | 674.4 | 25.22× faster |
| isclose | 16 × 16, strided int64, broadcast column | 21,010.1 | 823.4 | 25.52× faster |
| in-place mod | 1,024 elements | 9,025.6 | 352.0 | 25.64× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,243.6 | 392.5 | 26.10× faster |
| nansum | 3 elements, finite/NaN | 3,656.6 | 139.0 | 26.31× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,469.9 | 457.5 | 27.26× faster |
| Arguments: std correction | 8 × 3, float64 | 10,050.6 | 366.7 | 27.41× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,667.1 | 351.3 | 27.52× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,538.5 | 454.0 | 27.62× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 34,188.4 | 1,203.1 | 28.42× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,235.7 | 352.4 | 29.05× faster |
| isclose | 3 elements | 13,939.7 | 477.3 | 29.21× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,869.0 | 470.0 | 29.51× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,964.5 | 472.5 | 29.56× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,535.6 | 1,969.1 | 29.73× faster |
| unique: return counts | 512 elements | 12,289.8 | 397.2 | 30.94× faster |
| sum method: out | 512 × 4 × 3, float64 | 61,340.8 | 1,978.9 | 31.00× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,861.5 | 1,898.7 | 31.00× faster |
| unique | 3 elements | 7,038.0 | 226.4 | 31.09× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 61,472.6 | 1,967.8 | 31.24× faster |
| allclose | 3 elements | 15,769.4 | 347.8 | 45.34× faster |
| std | 3 elements | 9,572.5 | 202.0 | 47.40× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 122,510.0 | 2,426.2 | 50.50× faster |
| unique: axis=0, return index | 8 × 2 | 32,279.3 | 625.5 | 51.61× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,274.2 | 753.3 | 54.79× faster |
| var | 3 elements | 9,037.2 | 156.7 | 57.67× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,054.8 | 864.7 | 59.05× faster |
| unique: axis=0, return counts | 8 × 2 | 38,578.4 | 641.3 | 60.16× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 32,013.0 | 270.7 | 118.26× faster |
| cross | 3 elements | 14,977.8 | 118.8 | 126.06× faster |
| 3D vector cross product | pre-existing rows | 15,238.4 | 116.8 | 130.46× faster |
| Array protocol: repr | 3 int64 elements | 19,122.5 | 101.8 | 187.78× faster |
| coplanar | 4 points | 21,981.6 | 68.6 | 320.64× faster |
| coplanar | 1,024 points | 1,145,223.8 | 2,326.9 | 492.18× faster |
| get vector math | Python setting | — | 58.1 | — |
| set vector math | Python setting | — | 58.1 | — |
| vector math | Python setting | — | 1,071.8 | — |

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
