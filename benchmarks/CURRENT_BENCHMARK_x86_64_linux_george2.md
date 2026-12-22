# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-22 01:14 MST on **george2**

Transcendental math: **scalar default**

**5813 benchmark measurements** · **2905 NumPy comparisons**

nvarray faster than NumPy: **2886/2905**
Output reuse at or above 2.0× NumPy: **684/854**
Median nvarray vs NumPy: **3.35× faster** · Average nvarray vs NumPy: **5.30× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| mean: empty rows **NumPy wins** | 10,000 elements | 13,936.1 | 130,766.1 | 9.38× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,277.3 | 1,560.3 | 1.22× slower |
| mean: empty rows **NumPy wins** | 576 elements | 6,955.0 | 8,417.3 | 1.21× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,283.1 | 1,481.8 | 1.15× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 26,292.6 | 29,111.8 | 1.11× slower |
| Temporary arrays: add **NumPy wins** | 35,937 × 3, float64, matrix/matrix | 58,390.0 | 64,131.3 | 1.10× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 9,836.0 | 10,660.2 | 1.08× slower |
| Temporary arrays: add **NumPy wins** | 9,801 × 3, float64, matrix/matrix | 18,738.9 | 19,968.7 | 1.07× slower |
| asarray **NumPy wins** | 3 elements | 82.5 | 87.3 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 82.4 | 86.7 | 1.05× slower |
| Temporary arrays: multiply **NumPy wins** | 9,801 elements, float64, vector/vector | 6,102.9 | 6,412.6 | 1.05× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 22,163.7 | 23,187.1 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.1 | 86.7 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.4 | 86.3 | 1.04× slower |
| Temporary arrays: subtract **NumPy wins** | 35,937 elements, float64, vector/scalar | 16,220.8 | 16,704.4 | 1.03× slower |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,751.3 | 8,928.5 | 1.02× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 26,438.8 | 26,578.6 | 1.01× slower |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 16,081.2 | 16,116.1 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.8 | 46.8 | 1.00× slower |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,957.2 | 8,956.6 | 1.00× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 89,404.4 | 89,340.9 | 1.00× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,462.7 | 26,374.3 | 1.00× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 20,980.6 | 20,873.9 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 47.1 | 46.6 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,835.9 | 40,426.0 | 1.01× faster |
| arcsinh | 1,024 elements | 17,030.1 | 16,835.5 | 1.01× faster |
| power | 1,024 elements | 16,682.3 | 16,482.9 | 1.01× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,389.8 | 10,232.4 | 1.02× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,172.0 | 16,907.5 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,843.0 | 17,567.0 | 1.02× faster |
| sinh | 1,024 elements | 13,924.8 | 13,705.3 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 12,755.7 | 12,532.1 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,176.5 | 40,422.5 | 1.02× faster |
| log | 1,024 elements | 6,125.1 | 6,007.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,044.0 | 49,039.4 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 25,009.5 | 24,495.7 | 1.02× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 10,621.4 | 10,374.4 | 1.02× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 16,393.1 | 15,992.6 | 1.03× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 11,533.9 | 11,251.6 | 1.03× faster |
| pow | 1,024 elements | 16,915.2 | 16,495.1 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,462.5 | 49,173.9 | 1.03× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 393,963.5 | 383,058.7 | 1.03× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 392,318.6 | 380,788.1 | 1.03× faster |
| expm1 | 1,024 elements | 7,517.0 | 7,290.8 | 1.03× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,824.1 | 1,764.0 | 1.03× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 13,652.1 | 13,194.5 | 1.03× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,581.5 | 1,528.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,075.0 | 17,447.0 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,630.5 | 18,944.6 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,953.0 | 21,169.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,610.0 | 20,833.5 | 1.04× faster |
| arctan | 1,024 elements | 6,289.4 | 6,054.7 | 1.04× faster |
| log1p | 1,024 elements | 8,391.7 | 8,072.4 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,569.5 | 20,746.5 | 1.04× faster |
| minimum | 35,937 × 1, float64 | 14,143.1 | 13,597.5 | 1.04× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 904.5 | 869.5 | 1.04× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,075.5 | 1,033.5 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,524.1 | 20,671.1 | 1.04× faster |
| arctan2 | 1,024 elements | 16,648.0 | 15,949.8 | 1.04× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,157.6 | 10,670.1 | 1.05× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,328.0 | 24,178.5 | 1.05× faster |
| tan | 1,024 elements | 8,089.8 | 7,716.0 | 1.05× faster |
| sin | 1,024 elements | 6,781.8 | 6,467.8 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,934.5 | 18,982.4 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,592.3 | 21,504.4 | 1.05× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 25,730.0 | 24,444.7 | 1.05× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 723.5 | 686.9 | 1.05× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 4,604.5 | 4,364.2 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,803.0 | 20,636.5 | 1.06× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 966.5 | 912.0 | 1.06× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 13,641.4 | 12,843.7 | 1.06× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,604.5 | 9,041.4 | 1.06× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,180.5 | 8,638.7 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,066.0 | 17,890.9 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,569.0 | 17,420.0 | 1.07× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 10,846.2 | 10,164.5 | 1.07× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,758.0 | 26,012.9 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 13,586.1 | 12,720.7 | 1.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,273.0 | 19,911.0 | 1.07× faster |
| arccos | 1,024 elements | 6,340.2 | 5,926.6 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,082.0 | 17,834.0 | 1.07× faster |
| arange: integer step | 10,000 elements | 3,424.0 | 3,198.3 | 1.07× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,735.0 | 17,476.5 | 1.07× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 4,710.7 | 4,389.3 | 1.07× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 6,295.6 | 5,857.7 | 1.07× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,211.0 | 1,125.5 | 1.08× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,926.4 | 24,043.5 | 1.08× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,345.9 | 36,480.6 | 1.08× faster |
| log10 | 1,024 elements | 9,369.5 | 8,681.6 | 1.08× faster |
| log2 | 1,024 elements | 7,454.6 | 6,896.6 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,956.0 | 59,158.1 | 1.08× faster |
| Array method: tolist | 1,024 elements | 13,816.3 | 12,777.2 | 1.08× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 646.4 | 597.4 | 1.08× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 138.7 | 128.0 | 1.08× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 881.0 | 812.5 | 1.08× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 904.5 | 827.5 | 1.09× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,273.9 | 18,545.8 | 1.09× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,201.8 | 5,664.5 | 1.09× faster |
| arcsin | 1,024 elements | 6,251.3 | 5,705.9 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,025.5 | 19,164.5 | 1.10× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 2,244.2 | 2,044.1 | 1.10× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,328.8 | 5,759.4 | 1.10× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 17,069.1 | 15,513.2 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,432.3 | 63,962.2 | 1.10× faster |
| sin out **Below 2.0×** | 512 elements | 4,037.5 | 3,662.5 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 135.2 | 122.6 | 1.10× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,286.5 | 5,672.9 | 1.11× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 490.4 | 442.4 | 1.11× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,011.0 | 909.5 | 1.11× faster |
| Array method: tobytes | 1,024 elements | 222.0 | 199.6 | 1.11× faster |
| cos | 1,024 elements | 7,583.2 | 6,815.3 | 1.11× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 2,145.7 | 1,927.1 | 1.11× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 508.9 | 457.0 | 1.11× faster |
| Array method: tolist | 3 elements | 125.1 | 111.9 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 124.3 | 110.8 | 1.12× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,227.2 | 2,864.2 | 1.13× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 2,159.0 | 1,903.8 | 1.13× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 445.2 | 392.4 | 1.13× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 2,129.1 | 1,872.9 | 1.14× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 2,198.8 | 1,925.7 | 1.14× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 535.8 | 469.2 | 1.14× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 17,607.5 | 15,372.8 | 1.15× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 464.2 | 405.2 | 1.15× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 454.5 | 396.7 | 1.15× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 2,203.9 | 1,923.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,713.1 | 2,367.2 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 138.5 | 120.8 | 1.15× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,620.2 | 7,506.7 | 1.15× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 477.7 | 415.9 | 1.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,957.4 | 14,760.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 238.3 | 206.1 | 1.16× faster |
| Array method: transpose | 3 elements | 237.2 | 205.0 | 1.16× faster |
| Array method: reshape | 1,024 elements | 208.1 | 178.9 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 127.6 | 109.6 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 286.6 | 246.0 | 1.17× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,337.9 | 7,940.7 | 1.18× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,463.0 | 14,832.0 | 1.18× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 901.5 | 763.0 | 1.18× faster |
| exp | 1,024 elements | 6,069.0 | 5,129.5 | 1.18× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 442.2 | 373.3 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 176.9 | 147.9 | 1.20× faster |
| Array method: tobytes | 3 elements | 107.2 | 88.3 | 1.21× faster |
| divmod | 1,024 elements | 10,299.4 | 8,467.3 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,207.5 | 1,787.6 | 1.23× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,101.1 | 11,388.4 | 1.24× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,114.1 | 11,352.3 | 1.24× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,054.5 | 5,614.1 | 1.26× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,541.5 | 1,223.4 | 1.26× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,764.6 | 7,684.7 | 1.27× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 980.0 | 769.5 | 1.27× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,025.5 | 804.0 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,670.0 | 45,996.1 | 1.28× faster |
| floor | 1,024 elements | 579.1 | 453.9 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,132.1 | 2,452.9 | 1.28× faster |
| ceil | 1,024 elements | 577.3 | 451.7 | 1.28× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,001.0 | 1,562.5 | 1.28× faster |
| subtract | 1,024 elements | 684.9 | 534.7 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,488.6 | 51,020.7 | 1.28× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,332.1 | 1,808.7 | 1.29× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 961.0 | 743.5 | 1.29× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 928.5 | 716.0 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,493.1 | 9,595.4 | 1.30× faster |
| Column-major output: add | 16 × 8, float64, transposed | 509.9 | 390.1 | 1.31× faster |
| integer true divide | 1,024 elements, int64 | 2,361.4 | 1,803.7 | 1.31× faster |
| integer divide | 1,024 elements, int64 | 2,363.6 | 1,804.8 | 1.31× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 648.2 | 494.7 | 1.31× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 564.9 | 430.3 | 1.31× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 534,013.4 | 405,057.4 | 1.32× faster |
| Array method: reshape | 3 elements | 208.4 | 157.2 | 1.33× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 635.3 | 479.0 | 1.33× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 537,558.4 | 405,211.3 | 1.33× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,550.0 | 9,460.1 | 1.33× faster |
| sqrt | 1,024 elements | 1,144.8 | 859.3 | 1.33× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,175.0 | 1,620.4 | 1.34× faster |
| square | 3 elements | 380.2 | 282.8 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 527,658.7 | 391,135.0 | 1.35× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,396.9 | 1,774.4 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 159.2 | 117.2 | 1.36× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 330.2 | 242.2 | 1.36× faster |
| Arguments: astype copy | 8 × 3, float64 | 145.8 | 106.9 | 1.36× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 327.5 | 239.7 | 1.37× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 659,248.8 | 479,339.2 | 1.38× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 653,800.1 | 474,617.8 | 1.38× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 837,126.1 | 605,263.4 | 1.38× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 828,667.5 | 598,903.6 | 1.38× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 658,446.5 | 475,705.6 | 1.38× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,375.0 | 992.9 | 1.38× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 514.0 | 370.6 | 1.39× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 767.4 | 550.0 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,488.0 | 1,066.0 | 1.40× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 762.7 | 543.7 | 1.40× faster |
| Array method: ravel | 1,024 elements | 140.0 | 99.2 | 1.41× faster |
| arange: float stop | 10,000 elements | 5,509.6 | 3,902.5 | 1.41× faster |
| Array method: ravel | 3 elements | 140.5 | 99.1 | 1.42× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 89,970.0 | 63,468.5 | 1.42× faster |
| arange: integer step float dtype | 10,000 elements | 5,468.6 | 3,847.3 | 1.42× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 821,156.3 | 575,945.7 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,358.0 | 946.5 | 1.43× faster |
| arange: descending float | 10,000 elements | 5,567.7 | 3,875.1 | 1.44× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,487.7 | 3,121.8 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,647.0 | 1,144.0 | 1.44× faster |
| arange: fractional step | 10,000 elements | 5,583.9 | 3,872.1 | 1.44× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 841,399.8 | 583,355.8 | 1.44× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 665,840.5 | 461,285.5 | 1.44× faster |
| arange: float dtype | 10,000 elements | 5,460.0 | 3,767.8 | 1.45× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 462,567.2 | 318,857.8 | 1.45× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,255.5 | 856.5 | 1.47× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,410.5 | 956.5 | 1.47× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 958.1 | 648.7 | 1.48× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,252.3 | 846.4 | 1.48× faster |
| isfinite | 1,024 elements | 641.7 | 430.2 | 1.49× faster |
| sqrt out **Below 2.0×** | 512 elements | 784.9 | 522.1 | 1.50× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,591.8 | 5,710.5 | 1.50× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,621.1 | 5,720.6 | 1.51× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,643.2 | 5,721.3 | 1.51× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,489.3 | 5,619.4 | 1.51× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,872.4 | 3,225.1 | 1.51× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,454.8 | 5,589.2 | 1.51× faster |
| true divide | 1,024 elements | 944.0 | 623.9 | 1.51× faster |
| normalize | 1,024 elements | 2,597.3 | 1,716.0 | 1.51× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 13,664.0 | 9,009.1 | 1.52× faster |
| float64 | scalar 1,024 | 138.5 | 91.2 | 1.52× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,142.6 | 8,652.1 | 1.52× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 7,161.3 | 4,709.3 | 1.52× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,614.9 | 5,661.8 | 1.52× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 13,729.1 | 9,012.4 | 1.52× faster |
| float64 | scalar 3 | 138.1 | 90.5 | 1.52× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 35,937 × 1, float64/float64 | 386,635.5 | 252,343.9 | 1.53× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 949.5 | 619.6 | 1.53× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 443.3 | 289.2 | 1.53× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 769.6 | 501.9 | 1.53× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 387,449.6 | 252,562.6 | 1.53× faster |
| logical and: int64 / float scalar first | 10,000 elements | 13,804.2 | 8,978.9 | 1.54× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 375,882.8 | 244,422.5 | 1.54× faster |
| arange: integer step | 576 elements | 636.0 | 413.2 | 1.54× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,355.5 | 880.5 | 1.54× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,866.7 | 5,747.6 | 1.54× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,706.6 | 5,609.4 | 1.55× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,604.6 | 5,527.7 | 1.56× faster |
| logical and: int64 / float scalar | 10,000 elements | 13,944.5 | 8,956.5 | 1.56× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,350.0 | 867.0 | 1.56× faster |
| divide | 1,024 elements | 970.6 | 622.2 | 1.56× faster |
| Array method: astype | 1,024 elements | 787.0 | 504.0 | 1.56× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 538.4 | 344.2 | 1.56× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,836.1 | 5,637.9 | 1.57× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 535.7 | 341.2 | 1.57× faster |
| Array method: all | 1,024 elements | 1,305.0 | 830.6 | 1.57× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,922.4 | 5,676.2 | 1.57× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 395,543.2 | 250,269.9 | 1.58× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 535.0 | 338.1 | 1.58× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 562.3 | 355.1 | 1.58× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 457.6 | 289.0 | 1.58× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,228.2 | 4,561.8 | 1.58× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 567.3 | 357.1 | 1.59× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 950.5 | 596.7 | 1.59× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 595.0 | 373.5 | 1.59× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 493,511.0 | 308,831.0 | 1.60× faster |
| iterable | 3 elements | 132.3 | 82.7 | 1.60× faster |
| integer negative | 1,024 elements, int64 | 535.5 | 334.8 | 1.60× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 434,352.3 | 271,345.8 | 1.60× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 434,796.9 | 271,310.1 | 1.60× faster |
| random.rand | 1,024 elements | 6,240.5 | 3,891.5 | 1.60× faster |
| iterable | 1,024 elements | 131.6 | 82.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,366.5 | 851.0 | 1.61× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,373.3 | 855.1 | 1.61× faster |
| arange: integer step float dtype | 576 elements | 705.0 | 438.9 | 1.61× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 678.0 | 420.5 | 1.61× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,374.7 | 851.8 | 1.61× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 97,075.4 | 59,923.7 | 1.62× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,161.5 | 13,034.8 | 1.62× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,855.9 | 4,221.8 | 1.62× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 98,124.6 | 60,389.2 | 1.62× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,312.5 | 806.0 | 1.63× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,065.2 | 652.0 | 1.63× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 489.6 | 299.3 | 1.64× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,392.0 | 850.5 | 1.64× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,661.8 | 2,236.5 | 1.64× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,174.7 | 5,599.9 | 1.64× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 11,097.8 | 6,763.3 | 1.64× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,287.5 | 783.5 | 1.64× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,421.2 | 861.9 | 1.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,986.1 | 1,802.8 | 1.66× faster |
| arange: bool | 1 elements | 281.3 | 169.4 | 1.66× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 271,128.6 | 163,267.8 | 1.66× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,098.8 | 1,865.5 | 1.66× faster |
| empty | 3 elements | 167.4 | 100.5 | 1.67× faster |
| add | 3 elements | 369.4 | 221.7 | 1.67× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 467,954.5 | 280,788.3 | 1.67× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,301.0 | 1,380.0 | 1.67× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 467.7 | 280.3 | 1.67× faster |
| arcsinh | 3 elements | 410.3 | 245.7 | 1.67× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 512 × 1, float64/float64 | 6,845.3 | 4,096.3 | 1.67× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 272,721.3 | 163,122.4 | 1.67× faster |
| arange: bool | 2 elements | 283.5 | 169.5 | 1.67× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 427.9 | 255.8 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,967.7 | 1,770.7 | 1.68× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,773.3 | 8,207.9 | 1.68× faster |
| zeros | 1,024 elements | 307.2 | 182.9 | 1.68× faster |
| minimum | 512 × 1, float64 | 635.6 | 378.4 | 1.68× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,536.4 | 4,484.5 | 1.68× faster |
| less equal | 1,024 elements | 532.4 | 316.8 | 1.68× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,446.8 | 860.2 | 1.68× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,011.4 | 7,731.0 | 1.68× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,764.2 | 6,383.5 | 1.69× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 9,812.4 | 5,814.7 | 1.69× faster |
| in-place floor divide | 1,024 elements | 1,973.4 | 1,169.0 | 1.69× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,100.5 | 7,746.3 | 1.69× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,039.8 | 7,706.0 | 1.69× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 106,367.7 | 62,712.1 | 1.70× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 9,934.1 | 5,851.0 | 1.70× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,565.2 | 3,864.9 | 1.70× faster |
| equal | 1,024 elements | 537.5 | 315.9 | 1.70× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,051.4 | 7,665.8 | 1.70× faster |
| Output reuse: remainder **Below 2.0×** | 8 × 3, float64 | 744.8 | 437.1 | 1.70× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 483.7 | 283.6 | 1.71× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 373,913.0 | 218,885.9 | 1.71× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 7,467.7 | 4,369.0 | 1.71× faster |
| nvarray | 3 elements | 169.8 | 98.9 | 1.72× faster |
| nvarray | 1,024 elements | 290.5 | 169.0 | 1.72× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 555.9 | 323.5 | 1.72× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,769.7 | 6,836.6 | 1.72× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 106,440.4 | 61,787.4 | 1.72× faster |
| sinh | 3 elements | 402.7 | 232.1 | 1.73× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 812.0 | 467.5 | 1.74× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 35,027.5 | 20,164.0 | 1.74× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,341.5 | 19,182.8 | 1.74× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 155,407.0 | 89,367.0 | 1.74× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 383,360.7 | 220,448.1 | 1.74× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,163.5 | 21,339.4 | 1.74× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,306.0 | 748.0 | 1.75× faster |
| size | 3 elements | 216.0 | 123.6 | 1.75× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,131.7 | 1,218.8 | 1.75× faster |
| expm1 | 3 elements | 382.0 | 218.2 | 1.75× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 466.8 | 266.6 | 1.75× faster |
| subtract | 3 elements | 368.5 | 210.3 | 1.75× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,264.8 | 721.9 | 1.75× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,106.6 | 631.5 | 1.75× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 434,073.4 | 246,862.7 | 1.76× faster |
| multiply | 3 elements | 369.8 | 210.1 | 1.76× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,432.7 | 1,381.9 | 1.76× faster |
| zeros | 3 elements | 169.6 | 96.3 | 1.76× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 435,148.1 | 247,060.1 | 1.76× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,351.5 | 11,520.6 | 1.77× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,622.3 | 88,624.3 | 1.77× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 920.1 | 520.2 | 1.77× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 602.5 | 339.5 | 1.77× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,940.9 | 5,038.3 | 1.77× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 566.1 | 318.9 | 1.77× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 390,838.9 | 220,190.0 | 1.78× faster |
| Array method: min | 1,024 elements | 769.2 | 432.7 | 1.78× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 13,267.4 | 7,454.8 | 1.78× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 927.2 | 519.9 | 1.78× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 541.4 | 302.6 | 1.79× faster |
| Column-major output: add | 128 × 256, int64, transposed | 13,487.4 | 7,527.7 | 1.79× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 391,837.0 | 218,569.0 | 1.79× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 927.7 | 517.5 | 1.79× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,611.5 | 1,452.9 | 1.80× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 750.2 | 417.1 | 1.80× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 207,117.0 | 115,025.4 | 1.80× faster |
| size | 1,024 elements | 218.8 | 121.5 | 1.80× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 392,302.3 | 217,732.0 | 1.80× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 270,139.2 | 149,808.8 | 1.80× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 3, float64/float64 | 207,290.3 | 114,903.0 | 1.80× faster |
| isinf | 1,024 elements | 608.4 | 337.2 | 1.80× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 582.8 | 322.7 | 1.81× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 272,044.9 | 150,297.8 | 1.81× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 13,603.0 | 7,515.3 | 1.81× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,545.9 | 11,345.8 | 1.81× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,085.4 | 2,254.8 | 1.81× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 13,490.8 | 7,444.0 | 1.81× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 13,444.5 | 7,416.9 | 1.81× faster |
| integer subtract | 1,024 elements, int64 | 674.1 | 371.7 | 1.81× faster |
| integer operator.negative | 1,024 elements, int64 | 587.9 | 324.0 | 1.81× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,917.6 | 2,709.6 | 1.81× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 34,932.9 | 19,185.7 | 1.82× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 22,792.8 | 12,516.8 | 1.82× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,944.5 | 3,802.5 | 1.83× faster |
| greater equal | 1,024 elements | 526.0 | 287.8 | 1.83× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 13,844.9 | 7,573.9 | 1.83× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 13,744.0 | 7,518.5 | 1.83× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,675.5 | 4,178.0 | 1.84× faster |
| log10 | 3 elements | 389.3 | 211.4 | 1.84× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 875.5 | 475.0 | 1.84× faster |
| Arguments: empty like shape | 8 × 3, float64 | 377.9 | 204.6 | 1.85× faster |
| integer operator.subtract | 1,024 elements, int64 | 676.7 | 365.8 | 1.85× faster |
| frombuffer.writable | 3 elements | 243.8 | 131.5 | 1.85× faster |
| arctan | 3 elements | 381.8 | 205.9 | 1.85× faster |
| arctan2 | 3 elements | 401.6 | 216.4 | 1.86× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,426.4 | 3,462.6 | 1.86× faster |
| log1p | 3 elements | 385.9 | 207.7 | 1.86× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 593.1 | 319.1 | 1.86× faster |
| Arguments: tobytes order | 512 × 3, float64 | 933.1 | 501.8 | 1.86× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 102,544.5 | 55,144.1 | 1.86× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 729.5 | 392.3 | 1.86× faster |
| less | 1,024 elements | 532.6 | 286.0 | 1.86× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,225.2 | 657.4 | 1.86× faster |
| Column-major output: add | 128 × 256, float64, transposed | 13,667.3 | 7,333.3 | 1.86× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,270.2 | 681.3 | 1.86× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 3, float64/float64 | 4,051.9 | 2,172.6 | 1.86× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 490.2 | 262.1 | 1.87× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,495.7 | 1,867.2 | 1.87× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,230.3 | 656.9 | 1.87× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 543.4 | 290.1 | 1.87× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,642.0 | 6,214.9 | 1.87× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 426,484.7 | 227,431.1 | 1.88× faster |
| not equal | 1,024 elements | 537.2 | 286.3 | 1.88× faster |
| empty | 1,024 elements | 221.3 | 117.9 | 1.88× faster |
| greater | 1,024 elements | 535.1 | 285.1 | 1.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,553.4 | 1,892.1 | 1.88× faster |
| sin out **Below 2.0×** | 8 elements | 426.7 | 227.2 | 1.88× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,156.3 | 615.5 | 1.88× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 6,832.9 | 3,637.2 | 1.88× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,286.4 | 3,345.6 | 1.88× faster |
| multiply | 1,024 elements | 662.5 | 352.3 | 1.88× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 389,942.3 | 207,244.3 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 247.7 | 131.5 | 1.88× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 21,595.5 | 11,452.3 | 1.89× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 590.2 | 312.9 | 1.89× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,256.4 | 665.9 | 1.89× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,127.8 | 597.5 | 1.89× faster |
| log | 3 elements | 378.4 | 200.2 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,195.6 | 632.3 | 1.89× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,195.5 | 632.0 | 1.89× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,132.8 | 598.1 | 1.89× faster |
| negative | 1,024 elements | 582.1 | 306.8 | 1.90× faster |
| arcsin | 3 elements | 381.2 | 200.9 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,502.1 | 789.6 | 1.90× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,126.5 | 591.9 | 1.90× faster |
| log2 | 3 elements | 384.0 | 201.5 | 1.91× faster |
| exp | 3 elements | 382.2 | 200.4 | 1.91× faster |
| 3D vector addition | pre-existing rows | 399.9 | 209.6 | 1.91× faster |
| 2D vector addition | pre-existing rows | 398.8 | 208.8 | 1.91× faster |
| Array method: max | 1,024 elements | 740.7 | 387.6 | 1.91× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,163.5 | 608.8 | 1.91× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,130.3 | 591.2 | 1.91× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,278.5 | 13,214.0 | 1.91× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 364,482.9 | 190,390.9 | 1.91× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 25,010.0 | 13,035.2 | 1.92× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,295.3 | 675.1 | 1.92× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 7,684.5 | 4,003.5 | 1.92× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,215.6 | 632.5 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,148.7 | 597.6 | 1.92× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 365,627.9 | 190,124.1 | 1.92× faster |
| integer remainder | 3 elements, int64 | 383.7 | 199.2 | 1.93× faster |
| integer mod | 3 elements, int64 | 383.8 | 199.2 | 1.93× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 956.6 | 496.3 | 1.93× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,446.8 | 4,892.0 | 1.93× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,674.8 | 1,901.5 | 1.93× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,265.8 | 654.8 | 1.93× faster |
| Column-major output: add | 16 × 8, int64, transposed | 553.8 | 286.4 | 1.93× faster |
| integer maximum | 1,024 elements, int64 | 693.0 | 358.3 | 1.93× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 514.5 | 265.9 | 1.93× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 656.4 | 339.3 | 1.93× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 1,355.2 | 700.4 | 1.93× faster |
| cumprod | 1,024 elements | 5,152.4 | 2,662.2 | 1.94× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 37,011.7 | 19,119.4 | 1.94× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 722.7 | 373.1 | 1.94× faster |
| rint | 1,024 elements | 677.2 | 349.7 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 297.2 | 153.4 | 1.94× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 366,159.1 | 188,948.2 | 1.94× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 931.5 | 480.5 | 1.94× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 16,501.3 | 8,505.7 | 1.94× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,071.2 | 19,106.7 | 1.94× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 610.8 | 314.7 | 1.94× faster |
| integer operator.add | 1,024 elements, int64 | 703.5 | 361.9 | 1.94× faster |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 921.6 | 473.3 | 1.95× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 366,422.4 | 187,808.0 | 1.95× faster |
| concatenate | 1,024 elements | 1,075.8 | 551.2 | 1.95× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,360.6 | 5,306.4 | 1.95× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 10,463.1 | 5,355.6 | 1.95× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,237.4 | 1,656.4 | 1.95× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,963.9 | 5,088.7 | 1.96× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,398.8 | 712.5 | 1.96× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 564.7 | 286.5 | 1.97× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 462,512.1 | 234,637.9 | 1.97× faster |
| absolute | 1,024 elements | 588.7 | 297.9 | 1.98× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 562.7 | 284.7 | 1.98× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 516.4 | 260.9 | 1.98× faster |
| random.uniform | 1,024 elements | 7,922.8 | 3,999.4 | 1.98× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,273.8 | 642.7 | 1.98× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,733.8 | 1,882.8 | 1.98× faster |
| abs | 1,024 elements | 589.5 | 297.3 | 1.98× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,248.5 | 628.3 | 1.99× faster |
| signbit | 1,024 elements | 580.6 | 291.6 | 1.99× faster |
| 3D vector subtraction | pre-existing rows | 396.8 | 199.3 | 1.99× faster |
| empty like | 3 elements | 281.4 | 141.3 | 1.99× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,135.0 | 5,087.8 | 1.99× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,993.8 | 1,502.1 | 1.99× faster |
| 2D vector subtraction | pre-existing rows | 396.2 | 198.4 | 2.00× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.7 | 200.1 | 2.00× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,838.2 | 2,412.9 | 2.01× faster |
| column stack | 1,024 elements | 2,661.7 | 1,327.4 | 2.01× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,246.1 | 621.1 | 2.01× faster |
| 2D vector component-wise multiplication | pre-existing rows | 399.7 | 198.7 | 2.01× faster |
| Column-major output: square | 16 × 8, float64, transposed | 600.0 | 298.3 | 2.01× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,079.3 | 536.6 | 2.01× faster |
| Arguments: interp period | 512 elements | 16,172.7 | 8,039.9 | 2.01× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,936.9 | 2,454.0 | 2.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,549.6 | 769.6 | 2.01× faster |
| trunc | 1,024 elements | 682.0 | 338.7 | 2.01× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 930.8 | 461.6 | 2.02× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 527.8 | 261.0 | 2.02× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,221.3 | 603.9 | 2.02× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.0 | 648.5 | 2.02× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 670.9 | 331.5 | 2.02× faster |
| arange: fractional step | 576 elements | 782.2 | 386.2 | 2.03× faster |
| arange: descending float | 576 elements | 783.1 | 386.5 | 2.03× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,670.4 | 1,811.5 | 2.03× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,156.3 | 569.6 | 2.03× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,466.8 | 1,707.4 | 2.03× faster |
| Output reuse: isfinite | 512 × 3, float64 | 628.1 | 309.0 | 2.03× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,080.3 | 530.4 | 2.04× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 10,393.1 | 5,100.0 | 2.04× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,288.0 | 1,122.0 | 2.04× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,045.3 | 1,492.9 | 2.04× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 632.1 | 309.4 | 2.04× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 997.2 | 487.1 | 2.05× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,314.2 | 640.7 | 2.05× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 926.1 | 451.5 | 2.05× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 547.0 | 266.5 | 2.05× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 537.0 | 261.6 | 2.05× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 496.6 | 241.7 | 2.05× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,305.2 | 635.0 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,320.3 | 641.2 | 2.06× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 929.9 | 451.5 | 2.06× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 551.7 | 267.7 | 2.06× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,093.8 | 530.2 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,084.2 | 1,494.4 | 2.06× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 643.0 | 311.2 | 2.07× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,362.9 | 658.4 | 2.07× faster |
| tan | 3 elements | 341.3 | 164.9 | 2.07× faster |
| Arguments: empty like shape | 512 × 3, float64 | 442.3 | 213.3 | 2.07× faster |
| frombuffer | 3 elements | 253.9 | 122.3 | 2.08× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 22,135.1 | 10,633.7 | 2.08× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,214.0 | 583.1 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,213.7 | 582.8 | 2.08× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,015.8 | 486.9 | 2.09× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,533.9 | 7,438.5 | 2.09× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,116.2 | 1,491.1 | 2.09× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 555.8 | 265.5 | 2.09× faster |
| ndim | 3 elements | 185.2 | 88.4 | 2.09× faster |
| Output reuse: greater | 512 × 3, float64 | 736.6 | 351.3 | 2.10× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,039.0 | 972.0 | 2.10× faster |
| Column-major output: less | 16 × 8, float64, transposed | 548.8 | 261.6 | 2.10× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,676.6 | 5,087.2 | 2.10× faster |
| cos | 3 elements | 342.1 | 162.7 | 2.10× faster |
| integer floor divide | 3 elements, int64 | 385.3 | 183.2 | 2.10× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 20,216.7 | 9,609.7 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,365.2 | 648.7 | 2.10× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 660.4 | 313.7 | 2.11× faster |
| Output reuse: greater equal | 512 × 3, float64 | 738.5 | 350.5 | 2.11× faster |
| frombuffer | 1,024 elements | 254.1 | 120.5 | 2.11× faster |
| sin | 3 elements | 342.0 | 162.2 | 2.11× faster |
| Array method: flatten | 3 elements | 248.9 | 118.0 | 2.11× faster |
| fmin | 1,024 elements | 780.8 | 369.9 | 2.11× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,764.7 | 835.8 | 2.11× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 428.2 | 202.7 | 2.11× faster |
| integer operator.power | 3 elements, int64 | 385.1 | 182.2 | 2.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,221.7 | 8,141.4 | 2.12× faster |
| ndim | 1,024 elements | 183.9 | 86.8 | 2.12× faster |
| isclose | 128 × 128, strided int64, broadcast column | 72,127.4 | 34,021.3 | 2.12× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 10,394.0 | 4,901.2 | 2.12× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,379.7 | 2,536.3 | 2.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,267.0 | 8,135.4 | 2.12× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 569.0 | 267.7 | 2.13× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,472.4 | 1,631.5 | 2.13× faster |
| integer minimum | 1,024 elements, int64 | 708.8 | 332.5 | 2.13× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,931.4 | 3,251.8 | 2.13× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 451.6 | 211.6 | 2.13× faster |
| interp.periodic | 1,024 elements | 37,840.7 | 17,722.5 | 2.14× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,074.0 | 502.8 | 2.14× faster |
| fmax | 1,024 elements | 767.6 | 359.3 | 2.14× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 466.7 | 218.5 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,128.7 | 528.2 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 464.9 | 217.4 | 2.14× faster |
| power | 3 elements | 411.3 | 192.3 | 2.14× faster |
| pow | 3 elements | 411.5 | 192.3 | 2.14× faster |
| squared distance | 1,024 elements | 1,566.6 | 731.6 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,109.6 | 517.5 | 2.14× faster |
| arccos | 3 elements | 337.0 | 157.1 | 2.15× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 479.0 | 223.2 | 2.15× faster |
| integer greater | 1,024 elements, int64 | 649.6 | 302.8 | 2.15× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 515.5 | 239.9 | 2.15× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 555.1 | 258.0 | 2.15× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,761.3 | 817.7 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,090.0 | 1,434.5 | 2.15× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 937.0 | 433.9 | 2.16× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 10,319.9 | 4,775.0 | 2.16× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,009.8 | 467.1 | 2.16× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,258.2 | 1,044.4 | 2.16× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,129.8 | 4,684.9 | 2.16× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,026.2 | 474.6 | 2.16× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 584.8 | 270.0 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,034.0 | 477.0 | 2.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,060.1 | 488.5 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,436.3 | 1,581.8 | 2.17× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 470.0 | 216.3 | 2.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,113.1 | 511.9 | 2.17× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 589.1 | 270.5 | 2.18× faster |
| integer add | 1,024 elements, int64 | 689.9 | 316.8 | 2.18× faster |
| Arguments: transpose axes | 8 × 3, float64 | 454.9 | 208.8 | 2.18× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 636.7 | 292.1 | 2.18× faster |
| Array method: copy | 1,024 elements | 389.9 | 178.4 | 2.19× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 376.8 | 172.1 | 2.19× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,368.4 | 2,451.1 | 2.19× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,069.8 | 488.4 | 2.19× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 556.4 | 253.8 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,102.1 | 1,870.7 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,075.9 | 490.6 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,302.5 | 1,961.5 | 2.19× faster |
| Array method: copy | 3 elements | 243.7 | 110.7 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,842.9 | 1,291.1 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 938.1 | 425.9 | 2.20× faster |
| integer multiply | 1,024 elements, int64 | 732.2 | 332.3 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,112.3 | 504.4 | 2.21× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,103.8 | 9,564.3 | 2.21× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 553.4 | 250.4 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 585.5 | 264.4 | 2.21× faster |
| Array method: astype | 3 elements | 313.0 | 141.3 | 2.21× faster |
| integer less | 1,024 elements, int64 | 671.3 | 302.9 | 2.22× faster |
| where(condition): 1d | 8 elements | 370.8 | 167.3 | 2.22× faster |
| searchsorted | 1,024 elements | 13,633.1 | 6,150.6 | 2.22× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,813.8 | 1,719.2 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,942.2 | 1,325.9 | 2.22× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,605.5 | 2,075.3 | 2.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,231.3 | 554.5 | 2.22× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,145.7 | 4,117.0 | 2.22× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 16,973.6 | 7,640.4 | 2.22× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,731.6 | 4,376.6 | 2.22× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,981.2 | 12,583.0 | 2.22× faster |
| Arguments: astype dtype | 8 × 3, float64 | 339.3 | 151.8 | 2.24× faster |
| floor | 3 elements | 338.9 | 151.4 | 2.24× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,204.4 | 4,108.6 | 2.24× faster |
| integer less equal | 1,024 elements, int64 | 679.0 | 303.0 | 2.24× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 943.2 | 418.8 | 2.25× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 4,298.9 | 1,908.7 | 2.25× faster |
| hypot | 3 elements | 375.3 | 166.5 | 2.25× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 629.0 | 278.8 | 2.26× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,062.4 | 470.7 | 2.26× faster |
| integer greater equal | 1,024 elements, int64 | 677.4 | 300.0 | 2.26× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,691.7 | 4,287.6 | 2.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,223.4 | 1,868.0 | 2.26× faster |
| concatenate | 3 elements | 608.2 | 268.9 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,726.0 | 3,848.5 | 2.27× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 515.5 | 227.0 | 2.27× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 613.5 | 270.1 | 2.27× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,783.6 | 7,375.7 | 2.28× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 574.8 | 252.5 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.7 | 351.8 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 801.1 | 351.7 | 2.28× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 10,462.4 | 4,588.5 | 2.28× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,811.7 | 7,355.9 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,854.6 | 1,685.5 | 2.29× faster |
| operator.divmod | 3 elements | 1,017.5 | 444.2 | 2.29× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 489.1 | 213.4 | 2.29× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 650.5 | 283.7 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,575.1 | 1,990.7 | 2.30× faster |
| integer operator.remainder | 3 elements, int64 | 406.2 | 176.6 | 2.30× faster |
| floor divide | 1,024 elements | 9,575.1 | 4,160.6 | 2.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,809.1 | 2,089.1 | 2.30× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,829.0 | 2,095.6 | 2.30× faster |
| fromiter | 3 elements | 557.4 | 241.8 | 2.30× faster |
| fmin.different | 1,024 elements | 740.3 | 320.9 | 2.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,037.8 | 1,316.6 | 2.31× faster |
| Arguments: fromiter count | 8 Python integers | 674.5 | 292.3 | 2.31× faster |
| diff | 1,024 elements | 2,255.4 | 977.1 | 2.31× faster |
| ceil | 3 elements | 339.1 | 146.9 | 2.31× faster |
| Output reuse: divide | 8 × 3, float64 | 570.5 | 246.9 | 2.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,129.3 | 488.3 | 2.31× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 955.5 | 413.1 | 2.31× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,023.1 | 442.3 | 2.31× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,024.7 | 442.6 | 2.32× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.5 | 479.9 | 2.32× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.1 | 478.4 | 2.32× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,106,282.7 | 477,541.1 | 2.32× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 911.9 | 393.4 | 2.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 17,215.5 | 7,427.4 | 2.32× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 17,223.2 | 7,424.4 | 2.32× faster |
| degrees | 3 elements | 328.6 | 141.6 | 2.32× faster |
| integer absolute | 1,024 elements, int64 | 608.5 | 262.1 | 2.32× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 569.8 | 245.2 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,552.2 | 1,958.9 | 2.32× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,284.3 | 1,412.6 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.9 | 479.9 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,084.6 | 466.1 | 2.33× faster |
| Output reuse: multiply | 8 × 3, float64 | 553.6 | 237.8 | 2.33× faster |
| Array protocol: unpickle | 3 int64 elements | 2,687.6 | 1,153.0 | 2.33× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,263.7 | 3,973.8 | 2.33× faster |
| rad2deg | 3 elements | 328.9 | 140.9 | 2.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,081.0 | 462.7 | 2.34× faster |
| integer divmod | 3 elements, int64 | 985.1 | 421.3 | 2.34× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,403.6 | 2,307.3 | 2.34× faster |
| Array method: flatten | 1,024 elements | 428.7 | 183.0 | 2.34× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,003.1 | 3,838.0 | 2.35× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 519.4 | 221.4 | 2.35× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 18,742.7 | 7,983.7 | 2.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,873.0 | 1,649.5 | 2.35× faster |
| array | 3 elements | 319.2 | 135.9 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,549.0 | 7,894.5 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,849.5 | 3,766.0 | 2.35× faster |
| empty like | 1,024 elements | 340.5 | 144.8 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,695.3 | 1,993.8 | 2.35× faster |
| sqrt out | 8 elements | 375.5 | 159.0 | 2.36× faster |
| atleast 1d | 3 elements | 247.7 | 104.8 | 2.36× faster |
| right shift | 1,024 elements | 749.8 | 317.1 | 2.36× faster |
| radians | 3 elements | 328.6 | 138.9 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 726.9 | 307.1 | 2.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,046.2 | 1,286.7 | 2.37× faster |
| deg2rad | 3 elements | 329.3 | 139.0 | 2.37× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,365.4 | 1,418.4 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 712.2 | 300.0 | 2.37× faster |
| isnan | 1,024 elements | 581.9 | 245.1 | 2.37× faster |
| integer operator.greater | 1,024 elements, int64 | 699.6 | 294.3 | 2.38× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,890.9 | 7,102.6 | 2.38× faster |
| Arguments: bincount weights | 8 elements | 504.4 | 212.0 | 2.38× faster |
| argmax | 1,024 elements | 1,197.5 | 503.1 | 2.38× faster |
| integer operator.multiply | 1,024 elements, int64 | 767.6 | 322.3 | 2.38× faster |
| Output reuse: degrees | 8 × 3, float64 | 340.7 | 143.0 | 2.38× faster |
| Output reuse: not equal | 512 × 3, float64 | 738.0 | 309.7 | 2.38× faster |
| rint | 3 elements | 370.8 | 155.6 | 2.38× faster |
| logical and | 3 elements | 373.4 | 156.6 | 2.38× faster |
| transpose | 16 × 64 | 378.4 | 158.7 | 2.38× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,446.3 | 1,025.8 | 2.38× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 918.7 | 385.2 | 2.39× faster |
| integer operator.less | 1,024 elements, int64 | 705.5 | 295.8 | 2.39× faster |
| isnan | 3 elements | 385.8 | 161.6 | 2.39× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,925.3 | 7,089.1 | 2.39× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 620.9 | 260.0 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,821.2 | 1,600.0 | 2.39× faster |
| integer abs | 1,024 elements, int64 | 626.4 | 262.2 | 2.39× faster |
| integer operator.greater equal | 1,024 elements, int64 | 705.9 | 295.4 | 2.39× faster |
| Output reuse: add | 8 × 3, float64 | 582.5 | 243.7 | 2.39× faster |
| Output reuse: less | 512 × 3, float64 | 734.4 | 307.2 | 2.39× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,597.0 | 668.0 | 2.39× faster |
| atleast 1d | 1,024 elements | 248.0 | 103.6 | 2.39× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,692.5 | 1,124.5 | 2.39× faster |
| isscalar | 3 elements | 685.9 | 286.4 | 2.40× faster |
| trunc | 3 elements | 383.0 | 159.9 | 2.40× faster |
| arange: float stop | 576 elements | 725.5 | 302.7 | 2.40× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,392.4 | 1,414.6 | 2.40× faster |
| reshape | 1,024 elements | 680.3 | 283.6 | 2.40× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 562.4 | 234.3 | 2.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,110.2 | 461.9 | 2.40× faster |
| integer equal | 1,024 elements, int64 | 586.0 | 243.8 | 2.40× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 966.5 | 402.0 | 2.40× faster |
| 3D vector component-wise division | pre-existing rows | 386.4 | 160.7 | 2.40× faster |
| integer operator.less equal | 1,024 elements, int64 | 709.4 | 295.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,746.8 | 1,973.8 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,682.0 | 7,765.0 | 2.41× faster |
| isfinite | 3 elements | 409.0 | 170.0 | 2.41× faster |
| logical or | 3 elements | 373.9 | 155.2 | 2.41× faster |
| transpose | 1 × 3 | 378.1 | 157.0 | 2.41× faster |
| Output reuse: equal | 512 × 3, float64 | 737.8 | 306.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,648.0 | 7,731.0 | 2.41× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.5 | 460.2 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,184.9 | 490.2 | 2.42× faster |
| isscalar | 1,024 elements | 685.4 | 283.5 | 2.42× faster |
| shape | 3 elements | 203.4 | 83.8 | 2.43× faster |
| shape | 1,024 elements | 203.8 | 84.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,024.4 | 422.1 | 2.43× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 392,062.9 | 161,270.2 | 2.43× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 813.1 | 334.4 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 17,687.0 | 7,270.0 | 2.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,122.1 | 461.1 | 2.43× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,353.5 | 2,199.2 | 2.43× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,062.1 | 1,667.9 | 2.44× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,122.2 | 460.5 | 2.44× faster |
| copysign | 3 elements | 408.7 | 167.6 | 2.44× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,486.2 | 1,428.9 | 2.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 581.9 | 238.4 | 2.44× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,903.2 | 1,598.3 | 2.44× faster |
| 2D vector component-wise division | pre-existing rows | 385.9 | 158.0 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,113.5 | 455.4 | 2.45× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 874.7 | 357.7 | 2.45× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 775.2 | 317.0 | 2.45× faster |
| Output reuse: less equal | 512 × 3, float64 | 745.7 | 304.6 | 2.45× faster |
| interp.unordered | 3 elements | 812.5 | 331.5 | 2.45× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.9 | 455.4 | 2.45× faster |
| signbit | 3 elements | 393.1 | 160.2 | 2.45× faster |
| atleast 2d | 1,024 elements | 472.2 | 192.4 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,681.7 | 1,500.1 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,048.5 | 7,348.5 | 2.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,693.1 | 1,096.4 | 2.46× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,530.8 | 1,437.1 | 2.46× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 690.8 | 281.1 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 802.0 | 326.0 | 2.46× faster |
| operator.floordiv | 3 elements | 415.0 | 168.7 | 2.46× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 391,541.6 | 159,128.8 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 747.4 | 303.6 | 2.46× faster |
| logical and | 1,024 elements | 1,587.7 | 644.9 | 2.46× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,247.6 | 506.7 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 358.9 | 145.7 | 2.46× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,031.5 | 1,635.0 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,994.9 | 1,214.0 | 2.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,936.5 | 1,595.5 | 2.47× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,579.2 | 1,450.1 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 749.7 | 303.4 | 2.47× faster |
| atleast 2d | 3 elements | 474.2 | 191.4 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,153.1 | 465.3 | 2.48× faster |
| where(condition): 2d | 512 × 2 | 5,524.3 | 2,224.2 | 2.48× faster |
| logical xor | 3 elements | 370.2 | 149.0 | 2.48× faster |
| bitwise invert | 3 elements | 330.4 | 132.8 | 2.49× faster |
| bitwise not | 3 elements | 330.1 | 132.6 | 2.49× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,191.5 | 1,683.5 | 2.49× faster |
| invert | 3 elements | 330.2 | 132.5 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 729.4 | 292.6 | 2.49× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 656.8 | 263.2 | 2.50× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,529.1 | 1,412.8 | 2.50× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,469.3 | 8,992.3 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,005.6 | 1,598.6 | 2.51× faster |
| interp | 3 elements | 818.1 | 326.2 | 2.51× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,003.7 | 3,590.3 | 2.51× faster |
| Output reuse: add | 32,768 elements, packed float64 | 17,358.2 | 6,919.3 | 2.51× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,040.0 | 414.1 | 2.51× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,374.5 | 2,537.7 | 2.51× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,953.9 | 1,971.9 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,077.5 | 7,590.6 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,213.1 | 482.2 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,465.1 | 2,171.3 | 2.52× faster |
| diagonal | 32 × 32 | 622.1 | 247.2 | 2.52× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,040.9 | 413.2 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 800.0 | 317.4 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 800.5 | 317.3 | 2.52× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 36,952.8 | 14,646.1 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 821.8 | 325.4 | 2.53× faster |
| nanmax | 1,024 elements, finite/NaN | 2,839.3 | 1,123.8 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 738.8 | 292.2 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,157.3 | 457.7 | 2.53× faster |
| isinf | 3 elements | 409.2 | 161.8 | 2.53× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 919.7 | 363.6 | 2.53× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,393.7 | 4,501.7 | 2.53× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,004.5 | 1,977.0 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,483.9 | 2,165.5 | 2.53× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,718.6 | 8,962.1 | 2.53× faster |
| diagonal | 1 × 3 | 620.7 | 244.2 | 2.54× faster |
| where(condition): 1d | 512 elements | 1,467.1 | 577.1 | 2.54× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 18,753.1 | 7,372.8 | 2.54× faster |
| integer operator.absolute | 1,024 elements, int64 | 638.4 | 250.8 | 2.55× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.7 | 432.2 | 2.55× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 13,956.1 | 5,479.5 | 2.55× faster |
| Output reuse: isnan | 512 × 3, float64 | 577.2 | 226.6 | 2.55× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 808.4 | 317.2 | 2.55× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,102.7 | 432.6 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,660.5 | 651.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,189.5 | 7,128.1 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,153.5 | 2,019.5 | 2.55× faster |
| matmul | 1,024 elements | 839.8 | 328.8 | 2.55× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,282.8 | 2,459.5 | 2.55× faster |
| fabs | 3 elements | 369.4 | 144.5 | 2.56× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,014.8 | 1,569.8 | 2.56× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 422.3 | 165.1 | 2.56× faster |
| all | 1,024 elements | 2,170.5 | 848.1 | 2.56× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 925.7 | 361.4 | 2.56× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,225.3 | 868.5 | 2.56× faster |
| integer not equal | 1,024 elements, int64 | 629.4 | 245.4 | 2.57× faster |
| count nonzero | 16,384 values, packed bool | 1,028.8 | 400.2 | 2.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,973.7 | 1,156.7 | 2.57× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,061.8 | 413.0 | 2.57× faster |
| frombuffer.offset | 1,024 elements | 494.3 | 192.2 | 2.57× faster |
| frombuffer.offset | 3 elements | 494.4 | 192.2 | 2.57× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 584.1 | 227.0 | 2.57× faster |
| result type | 3 elements | 183.6 | 71.3 | 2.57× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,494.2 | 580.3 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,771.6 | 7,286.0 | 2.58× faster |
| reshape | 3 elements | 675.2 | 261.9 | 2.58× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,036.8 | 3,496.7 | 2.58× faster |
| Output reuse: square | 512 × 3, float64 | 773.5 | 299.3 | 2.58× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,404.0 | 2,090.9 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,371.5 | 1,690.5 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,778.7 | 687.6 | 2.59× faster |
| bincount | 3 elements | 375.0 | 145.0 | 2.59× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,632.6 | 1,403.6 | 2.59× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,171.5 | 452.6 | 2.59× faster |
| where(condition): 2d | 8 × 2 | 669.3 | 258.3 | 2.59× faster |
| arange | 3 elements | 354.5 | 136.8 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,485.6 | 6,745.0 | 2.59× faster |
| in-place right shift | 1,024 elements | 1,310.5 | 505.5 | 2.59× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,830.6 | 1,477.2 | 2.59× faster |
| result type | 1,024 elements | 183.4 | 70.7 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,670.0 | 7,196.5 | 2.59× faster |
| integer absolute | 3 elements, int64 | 331.2 | 127.6 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,992.5 | 1,538.0 | 2.60× faster |
| integer negative | 3 elements, int64 | 348.6 | 134.2 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,139.7 | 438.7 | 2.60× faster |
| copysign | 1,024 elements | 1,306.6 | 502.8 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,215.4 | 467.1 | 2.60× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 174,765.8 | 67,171.0 | 2.60× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,240.4 | 2,012.9 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,229.8 | 472.2 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,397.4 | 1,688.3 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 920.4 | 353.3 | 2.60× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 174,729.8 | 67,038.2 | 2.61× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,705.9 | 1,421.3 | 2.61× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,950.9 | 2,281.8 | 2.61× faster |
| outer | 1,024 elements | 12,202.0 | 4,677.0 | 2.61× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 589.2 | 225.8 | 2.61× faster |
| integer abs | 3 elements, int64 | 331.3 | 126.9 | 2.61× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 589.5 | 225.6 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,778.1 | 680.4 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,128.3 | 431.7 | 2.61× faster |
| squared length | 16,384 values, packed bool | 1,028.8 | 393.5 | 2.61× faster |
| Output reuse: radians | 8 × 3, float64 | 341.0 | 130.4 | 2.61× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 628.5 | 239.8 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,118.8 | 426.3 | 2.62× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 174,736.7 | 66,535.7 | 2.63× faster |
| where | 1,024 elements | 1,768.8 | 673.2 | 2.63× faster |
| operator.right shift | 1,024 elements | 791.9 | 301.3 | 2.63× faster |
| sign | 3 elements | 342.0 | 130.1 | 2.63× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,046.6 | 397.9 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 23,952.5 | 9,102.6 | 2.63× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 174,969.5 | 66,467.2 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,712.0 | 6,726.5 | 2.63× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,357.0 | 1,654.0 | 2.63× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,608.3 | 1,369.2 | 2.64× faster |
| squeeze | 1 × 3 | 290.2 | 110.1 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,545.0 | 9,686.5 | 2.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,940.0 | 1,872.8 | 2.64× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,124.9 | 426.1 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,668.1 | 1,386.6 | 2.65× faster |
| invert | 1,024 elements | 556.3 | 210.2 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,135.5 | 6,847.0 | 2.65× faster |
| unravel index | 3 elements | 818.5 | 309.0 | 2.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,422.0 | 1,291.8 | 2.65× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 392,668.6 | 148,182.1 | 2.65× faster |
| minimum | 1,024 elements | 699.5 | 263.7 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,978.0 | 1,499.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,410.0 | 2,038.5 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,072.0 | 2.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,167.3 | 439.1 | 2.66× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,134.7 | 426.3 | 2.66× faster |
| arange | 1,024 elements | 659.0 | 247.5 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 926.2 | 347.7 | 2.66× faster |
| nonzero | 3 elements | 520.3 | 195.3 | 2.66× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,135.6 | 2,675.5 | 2.67× faster |
| flip | 3 elements | 413.6 | 155.1 | 2.67× faster |
| count nonzero | 3 elements | 271.9 | 101.9 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,672.0 | 9,617.0 | 2.67× faster |
| bitwise not | 1,024 elements | 534.4 | 200.2 | 2.67× faster |
| maximum | 3 elements | 381.5 | 142.9 | 2.67× faster |
| integer positive | 3 elements, int64 | 328.7 | 123.1 | 2.67× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 36,987.3 | 13,812.1 | 2.68× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,201.5 | 3,061.2 | 2.68× faster |
| Array protocol: pickle | 3 int64 elements | 4,043.9 | 1,508.2 | 2.68× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 930.2 | 346.8 | 2.68× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 205,361.2 | 76,557.1 | 2.68× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 399.8 | 148.9 | 2.68× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,144.7 | 13,835.8 | 2.68× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,319.8 | 1,608.9 | 2.68× faster |
| minimum | 3 elements | 381.4 | 142.0 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,155.8 | 430.4 | 2.69× faster |
| fliplr | 1,024 elements | 356.1 | 132.5 | 2.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,145.3 | 426.1 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,608.9 | 1,714.3 | 2.69× faster |
| isclose | 128 × 128, strided float64, broadcast column | 69,391.3 | 25,803.2 | 2.69× faster |
| maximum | 1,024 elements | 707.8 | 263.0 | 2.69× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 392,208.9 | 145,625.7 | 2.69× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,332.0 | 1,607.6 | 2.69× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 932.5 | 346.0 | 2.70× faster |
| square | 1,024 elements | 679.6 | 252.0 | 2.70× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,014.7 | 375.8 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,307.5 | 6,780.0 | 2.70× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 878.0 | 325.1 | 2.70× faster |
| Output reuse: concatenate | 8 × 3, float64 | 730.9 | 270.6 | 2.70× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 205,671.8 | 76,143.4 | 2.70× faster |
| dot | 1,024 elements | 626.1 | 231.6 | 2.70× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 640.7 | 236.8 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,444.6 | 2,012.0 | 2.71× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 640.3 | 236.6 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,242.6 | 459.1 | 2.71× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,918.2 | 3,290.2 | 2.71× faster |
| Output reuse: vecdot | 8 × 3, float64 | 785.7 | 289.8 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,321.5 | 1,225.0 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,089.5 | 6,298.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,175.7 | 433.2 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,225.2 | 451.2 | 2.72× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,397.8 | 1,250.2 | 2.72× faster |
| nanmin | 1,024 elements, finite/NaN | 2,877.7 | 1,058.4 | 2.72× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 15,177.5 | 5,581.4 | 2.72× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 390,509.0 | 143,593.2 | 2.72× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 540,525.8 | 198,723.1 | 2.72× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,105.2 | 2,243.7 | 2.72× faster |
| positive | 3 elements | 334.8 | 123.0 | 2.72× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,914.2 | 702.3 | 2.73× faster |
| integer operator.equal | 1,024 elements, int64 | 646.9 | 237.2 | 2.73× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,278.5 | 2,300.7 | 2.73× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 937.9 | 343.5 | 2.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,506.1 | 1,650.2 | 2.73× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 558,272.4 | 204,326.9 | 2.73× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,248.1 | 1,920.3 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,216.4 | 1,176.9 | 2.73× faster |
| allclose | 128 × 128, strided float64, broadcast column | 71,164.5 | 26,032.0 | 2.73× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 926.6 | 338.8 | 2.74× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 541,514.7 | 197,860.8 | 2.74× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 32,416.4 | 11,836.9 | 2.74× faster |
| true divide | 3 elements | 357.1 | 130.4 | 2.74× faster |
| divide | 3 elements | 356.9 | 130.3 | 2.74× faster |
| fmin | 3 elements | 439.1 | 160.2 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,047.1 | 8,041.0 | 2.74× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 391,066.9 | 142,437.3 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,326.0 | 1,210.5 | 2.75× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 558,805.9 | 203,304.9 | 2.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,268.4 | 1,188.9 | 2.75× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,992.7 | 1,451.9 | 2.75× faster |
| sqrt | 3 elements | 327.3 | 119.0 | 2.75× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,327.2 | 482.4 | 2.75× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 32,502.6 | 11,811.4 | 2.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,855.2 | 1,400.9 | 2.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 978.7 | 355.6 | 2.75× faster |
| fmax | 3 elements | 440.5 | 160.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,821.5 | 9,011.5 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,323.5 | 1,569.3 | 2.76× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,209.8 | 2,978.4 | 2.76× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 948.6 | 344.0 | 2.76× faster |
| integer true divide | 3 elements, int64 | 839.6 | 304.4 | 2.76× faster |
| Output reuse: logical not | 8 × 3, float64 | 341.6 | 123.9 | 2.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,683.3 | 972.7 | 2.76× faster |
| flip | 1,024 elements | 427.2 | 154.8 | 2.76× faster |
| Output reuse: add | 1,024 elements, packed float64 | 804.0 | 291.4 | 2.76× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 943.5 | 341.6 | 2.76× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,477.5 | 534.8 | 2.76× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,136.6 | 1,496.9 | 2.76× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,146.5 | 414.6 | 2.77× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 393,284.5 | 142,196.5 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.5 | 1,566.5 | 2.77× faster |
| logical and: int64 / float scalar first | 576 elements | 1,790.3 | 646.8 | 2.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,746.5 | 2,798.1 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,115.3 | 402.7 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,173.9 | 1,506.1 | 2.77× faster |
| bitwise invert | 1,024 elements | 554.8 | 200.1 | 2.77× faster |
| logical and: int64 / float scalar | 576 elements | 1,787.9 | 644.8 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,160.1 | 1,499.9 | 2.77× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 207,283.4 | 74,724.6 | 2.77× faster |
| column stack | 3 elements | 1,574.9 | 567.7 | 2.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,071.7 | 1,466.8 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,156.1 | 416.4 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 23,479.5 | 8,455.5 | 2.78× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 897.8 | 323.2 | 2.78× faster |
| Output reuse: invert | 512 × 3, int64 | 682.1 | 245.5 | 2.78× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,707.6 | 2,052.5 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,236.0 | 9,072.4 | 2.78× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,123.3 | 403.8 | 2.78× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 943.8 | 339.3 | 2.78× faster |
| vecdot | 1,024 elements | 780.6 | 280.6 | 2.78× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,041.6 | 374.3 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,266.5 | 1,172.5 | 2.79× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,938.7 | 1,413.4 | 2.79× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 207,425.7 | 74,432.6 | 2.79× faster |
| integer divide | 3 elements, int64 | 840.6 | 301.2 | 2.79× faster |
| floor divide | 3 elements | 391.7 | 140.3 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,169.1 | 1,493.4 | 2.79× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,653.4 | 16,353.1 | 2.79× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 207,104.9 | 74,164.0 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,167.6 | 1,490.5 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,322.5 | 9,054.5 | 2.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,121.5 | 4,690.5 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 947.4 | 338.6 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,910.5 | 8,544.5 | 2.80× faster |
| bitwise xor | 1,024 elements | 646.9 | 231.2 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 937.0 | 334.8 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,210.2 | 1,504.2 | 2.80× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 206,727.9 | 73,830.0 | 2.80× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,277.9 | 813.4 | 2.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,047.9 | 374.1 | 2.80× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 975,889.2 | 348,358.9 | 2.80× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 8,020.7 | 2,861.6 | 2.80× faster |
| integer minimum | 3 elements, int64 | 370.9 | 132.3 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 940.1 | 335.2 | 2.80× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,812.7 | 646.2 | 2.81× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 744.0 | 265.0 | 2.81× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 942.7 | 335.3 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,013.3 | 1,427.5 | 2.81× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,674.5 | 6,276.5 | 2.82× faster |
| bitwise or | 1,024 elements | 676.8 | 240.3 | 2.82× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,080.2 | 1,446.8 | 2.82× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,293.1 | 1,521.5 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,352.0 | 1,541.9 | 2.82× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,051.1 | 3,205.9 | 2.82× faster |
| integer operator.not equal | 1,024 elements, int64 | 667.5 | 236.4 | 2.82× faster |
| fliplr | 3 elements | 359.6 | 127.3 | 2.82× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,180.2 | 417.5 | 2.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,643.0 | 2,703.5 | 2.83× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 66,008.8 | 23,323.1 | 2.83× faster |
| integer maximum | 3 elements, int64 | 372.2 | 131.5 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,094.0 | 8,510.0 | 2.83× faster |
| round.decimals | 3 elements | 2,380.2 | 840.5 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,238.6 | 1,496.5 | 2.83× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 392,503.2 | 138,579.2 | 2.83× faster |
| logical xor | 1,024 elements | 1,590.2 | 561.2 | 2.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,410.0 | 1,202.0 | 2.84× faster |
| integer operator.invert | 3 elements, int64 | 349.3 | 123.1 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 953.3 | 335.3 | 2.84× faster |
| Output reuse: sign | 8 × 3, float64 | 347.3 | 122.1 | 2.84× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,265.6 | 444.8 | 2.84× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,166.3 | 409.7 | 2.85× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 956.0 | 335.8 | 2.85× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 211,171.2 | 74,147.8 | 2.85× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,054.1 | 370.0 | 2.85× faster |
| ones | 1,024 elements | 1,079.7 | 379.0 | 2.85× faster |
| hypot | 1,024 elements | 9,076.1 | 3,185.2 | 2.85× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 210,508.9 | 73,852.7 | 2.85× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 15,195.9 | 5,330.7 | 2.85× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,125.5 | 7,058.0 | 2.85× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,002.9 | 351.6 | 2.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,351.0 | 1,874.0 | 2.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,095.1 | 383.3 | 2.86× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,840.0 | 7,991.7 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,651.0 | 1,277.0 | 2.86× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,462.4 | 2,257.5 | 2.86× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,129.5 | 394.5 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,533.0 | 2,281.0 | 2.86× faster |
| around.decimals | 3 elements | 2,406.9 | 840.4 | 2.86× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,845.4 | 644.1 | 2.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,700.8 | 942.6 | 2.87× faster |
| Output reuse: sqrt | 8 × 3, float64 | 316.5 | 110.3 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,241.0 | 8,447.0 | 2.87× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 701.9 | 244.5 | 2.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,182.1 | 411.7 | 2.87× faster |
| sort | 3 elements, non-monotonic | 819.5 | 285.3 | 2.87× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 926.1 | 322.4 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,212.5 | 8,065.1 | 2.88× faster |
| operator.matmul | 1,024 elements | 846.3 | 293.9 | 2.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,768.0 | 1,308.5 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,546.5 | 2,271.5 | 2.88× faster |
| Arguments: take clip | 512 × 3, float64 | 2,444.9 | 847.8 | 2.88× faster |
| negative | 3 elements | 344.1 | 119.3 | 2.88× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 676.1 | 234.3 | 2.89× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,941.5 | 2,058.6 | 2.89× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 676.2 | 234.2 | 2.89× faster |
| Output reuse: sign | 512 × 3, float64 | 1,687.4 | 584.3 | 2.89× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,256.4 | 2,165.4 | 2.89× faster |
| Output reuse: Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 22,417.5 | 7,757.1 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,486.5 | 2,242.5 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,456.5 | 1,194.5 | 2.89× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 477,979.7 | 165,127.6 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,231.5 | 425.0 | 2.90× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,374.1 | 1,508.7 | 2.90× faster |
| Output reuse: clip | 512 × 3, float64 | 2,365.5 | 815.6 | 2.90× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 687.5 | 237.0 | 2.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,355.5 | 7,016.5 | 2.90× faster |
| Output reuse: rint | 8 × 3, float64 | 317.5 | 109.4 | 2.90× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 676.7 | 233.0 | 2.90× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,054.7 | 363.2 | 2.90× faster |
| Output reuse: ceil | 8 × 3, float64 | 329.3 | 113.4 | 2.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,210.5 | 4,547.5 | 2.90× faster |
| argmin | 1,024 elements | 1,170.3 | 402.6 | 2.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,184.2 | 407.2 | 2.91× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 696.2 | 239.4 | 2.91× faster |
| Arguments: bincount weights | 512 elements | 1,029.9 | 354.1 | 2.91× faster |
| around.decimals | 1,024 elements | 3,610.3 | 1,241.2 | 2.91× faster |
| logical not | 3 elements | 340.0 | 116.9 | 2.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,296.1 | 1,132.6 | 2.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,098.1 | 6,215.9 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,201.2 | 411.9 | 2.92× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,074.1 | 368.3 | 2.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,894.7 | 992.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,191.8 | 1,093.6 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,053.9 | 360.9 | 2.92× faster |
| operator.xor | 1,024 elements | 710.8 | 243.3 | 2.92× faster |
| random.rand | 3 elements | 525.6 | 179.9 | 2.92× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 723.2 | 247.5 | 2.92× faster |
| Output reuse: floor | 8 × 3, float64 | 329.7 | 112.8 | 2.92× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,530.3 | 2,576.3 | 2.92× faster |
| Output reuse: hypot | 8 × 3, float64 | 742.2 | 253.9 | 2.92× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,775.3 | 607.0 | 2.92× faster |
| add | 1,024 elements | 743.9 | 254.3 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,292.0 | 2,150.0 | 2.93× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 477,489.8 | 163,147.5 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 21,787.1 | 7,435.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 21,810.5 | 7,443.0 | 2.93× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,137.8 | 6,188.3 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,403.6 | 7,977.0 | 2.93× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,029.5 | 350.8 | 2.93× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 709.3 | 241.5 | 2.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,435.0 | 1,168.5 | 2.94× faster |
| absolute | 3 elements | 343.6 | 116.8 | 2.94× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 914.1 | 310.6 | 2.94× faster |
| abs | 3 elements | 343.7 | 116.8 | 2.94× faster |
| bitwise and | 1,024 elements | 680.8 | 231.1 | 2.95× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 928.4 | 315.2 | 2.95× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,184.5 | 402.1 | 2.95× faster |
| 3D vector absolute value | pre-existing rows | 343.8 | 116.6 | 2.95× faster |
| sign | 1,024 elements | 1,190.9 | 403.9 | 2.95× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.6 | 373.2 | 2.95× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,058.4 | 358.8 | 2.95× faster |
| diag | 3 elements | 1,032.4 | 349.9 | 2.95× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,118.4 | 378.5 | 2.95× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,220.0 | 2,100.0 | 2.96× faster |
| operator.left shift | 1,024 elements | 709.7 | 239.4 | 2.97× faster |
| integer operator.negative | 3 elements, int64 | 368.6 | 124.2 | 2.97× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,176.1 | 1,744.1 | 2.97× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,039.9 | 350.4 | 2.97× faster |
| ptp | 1,024 elements | 2,455.6 | 826.9 | 2.97× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 254,201,067.8 | 85,597,619.7 | 2.97× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,201.1 | 404.4 | 2.97× faster |
| vstack | 1,024 elements | 2,431.7 | 818.4 | 2.97× faster |
| round.decimals | 1,024 elements | 3,706.0 | 1,246.6 | 2.97× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,666.0 | 1,569.5 | 2.97× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,332.5 | 1,457.0 | 2.97× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.7 | 353.2 | 2.97× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,427.4 | 1,151.2 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,575.5 | 7,918.0 | 2.98× faster |
| 2D vector absolute value | pre-existing rows | 344.5 | 115.7 | 2.98× faster |
| integer operator.invert | 1,024 elements, int64 | 559.8 | 187.9 | 2.98× faster |
| linspace: endpoint=False | 512 samples | 4,623.6 | 1,550.8 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 962.9 | 322.9 | 2.98× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,430.0 | 1,485.5 | 2.98× faster |
| Arguments: unique equal nan | 512 elements | 10,629.0 | 3,562.9 | 2.98× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,986.0 | 1,670.5 | 2.98× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 617.2 | 206.8 | 2.98× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 963.0 | 322.5 | 2.99× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,029.9 | 344.9 | 2.99× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 936.9 | 313.7 | 2.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,796.6 | 1,270.1 | 2.99× faster |
| logical not | 1,024 elements | 1,070.2 | 357.9 | 2.99× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,034.2 | 345.8 | 2.99× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,075.0 | 1,695.9 | 2.99× faster |
| Output reuse: signbit | 8 × 3, float64 | 321.6 | 107.5 | 2.99× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,238.9 | 2,082.3 | 3.00× faster |
| copy | 3 elements | 429.2 | 143.2 | 3.00× faster |
| remainder | 3 elements | 389.3 | 129.9 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 925.0 | 308.6 | 3.00× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,207.3 | 2,737.7 | 3.00× faster |
| linspace: dtype=bool | 512 samples | 6,019.6 | 2,006.6 | 3.00× faster |
| mod | 3 elements | 389.4 | 129.8 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 929.8 | 309.9 | 3.00× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,131.6 | 2,707.6 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,041.6 | 346.7 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,275.1 | 1,422.0 | 3.01× faster |
| integer operator.absolute | 3 elements, int64 | 350.5 | 116.5 | 3.01× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,802.5 | 1,264.0 | 3.01× faster |
| inner | 1,024 elements | 867.5 | 287.8 | 3.01× faster |
| integer power | 3 elements, int64 | 363.6 | 120.6 | 3.02× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,120.9 | 3,024.0 | 3.02× faster |
| array equal | 1,024 elements | 1,631.2 | 540.5 | 3.02× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 955.6 | 316.4 | 3.02× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,101.9 | 364.7 | 3.02× faster |
| integer operator.positive | 3 elements, int64 | 348.2 | 115.2 | 3.02× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,404.7 | 795.7 | 3.02× faster |
| integer pow | 3 elements, int64 | 364.3 | 120.5 | 3.02× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,455.5 | 1,141.5 | 3.03× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,185.8 | 7,652.9 | 3.03× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 961.5 | 317.2 | 3.03× faster |
| Output reuse: negative | 8 × 3, float64 | 332.7 | 109.6 | 3.04× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 543,069.1 | 178,851.9 | 3.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,948.1 | 970.6 | 3.04× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 477.0 | 157.0 | 3.04× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,881.8 | 619.4 | 3.04× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 477.1 | 157.0 | 3.04× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 495.3 | 162.8 | 3.04× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,732.1 | 5,822.7 | 3.05× faster |
| left shift | 1,024 elements | 668.0 | 219.3 | 3.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,512.9 | 496.6 | 3.05× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 895.9 | 294.1 | 3.05× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,043.1 | 342.3 | 3.05× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,699.9 | 5,805.1 | 3.05× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 360.9 | 118.3 | 3.05× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,340.3 | 8,635.6 | 3.05× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 961.0 | 315.0 | 3.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,996.6 | 982.0 | 3.05× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,283.6 | 2,058.1 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,584.9 | 1,173.6 | 3.05× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,067.6 | 1,656.4 | 3.06× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 543,479.2 | 177,566.6 | 3.06× faster |
| integer not equal | 3 elements, int64 | 364.2 | 118.9 | 3.06× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,175.5 | 383.5 | 3.06× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,106.9 | 361.0 | 3.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,211.1 | 1,699.1 | 3.07× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,127.8 | 1,995.9 | 3.07× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,105.2 | 1,010.6 | 3.07× faster |
| integer less equal | 3 elements, int64 | 365.0 | 118.8 | 3.07× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,596.0 | 1,170.0 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,717.4 | 1,534.5 | 3.07× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,098.7 | 357.1 | 3.08× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,123.0 | 364.7 | 3.08× faster |
| 3D vector unary plus | pre-existing rows | 354.7 | 115.1 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,541.1 | 1,473.0 | 3.08× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,760.8 | 4,786.4 | 3.08× faster |
| 2D vector unary plus | pre-existing rows | 354.6 | 115.0 | 3.08× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,163.5 | 377.0 | 3.09× faster |
| Output reuse: isnan | 8 × 3, float64 | 335.2 | 108.6 | 3.09× faster |
| integer less | 3 elements, int64 | 365.2 | 118.3 | 3.09× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 965.3 | 312.2 | 3.09× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,221.3 | 1,041.3 | 3.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,147.4 | 1,663.9 | 3.09× faster |
| bool | scalar 1,024 | 259.5 | 83.7 | 3.10× faster |
| distance | 1,024 elements | 2,337.0 | 753.4 | 3.10× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,994.2 | 2,254.1 | 3.10× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,340.1 | 1,075.6 | 3.11× faster |
| bool | scalar 3 | 259.5 | 83.5 | 3.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,106.2 | 356.0 | 3.11× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,055.9 | 339.6 | 3.11× faster |
| Arguments: searchsorted right | 512 elements | 915.8 | 294.4 | 3.11× faster |
| broadcast arrays | 3 elements | 1,108.9 | 356.3 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,840.5 | 1,233.9 | 3.11× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,916.5 | 615.5 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,231.3 | 1,358.8 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,230.3 | 395.0 | 3.11× faster |
| linspace: dtype=int64 | 512 samples | 6,745.2 | 2,165.1 | 3.12× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,691.5 | 1,184.8 | 3.12× faster |
| broadcast arrays | 1,024 elements | 1,112.7 | 357.1 | 3.12× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 64,527,340.7 | 20,705,798.0 | 3.12× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,574.7 | 1,146.9 | 3.12× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,573.8 | 1,146.4 | 3.12× faster |
| ix | 1,024 elements | 1,910.3 | 612.1 | 3.12× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,084.8 | 347.5 | 3.12× faster |
| flatnonzero | 3 elements | 885.7 | 283.7 | 3.12× faster |
| Output reuse: abs | 8 × 3, float64 | 331.5 | 106.1 | 3.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,576.8 | 1,145.0 | 3.12× faster |
| integer greater | 3 elements, int64 | 366.0 | 117.1 | 3.12× faster |
| integer equal | 3 elements, int64 | 369.6 | 118.2 | 3.13× faster |
| integer operator.true divide | 3 elements, int64 | 853.7 | 272.9 | 3.13× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,600.6 | 1,150.5 | 3.13× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,453.2 | 1,102.7 | 3.13× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,726.0 | 4,382.7 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,187.5 | 3,890.0 | 3.13× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.3 | 1,148.9 | 3.13× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,114.3 | 355.6 | 3.13× faster |
| less equal | 3 elements | 377.2 | 120.3 | 3.14× faster |
| integer greater equal | 3 elements, int64 | 365.9 | 116.6 | 3.14× faster |
| integer positive | 1,024 elements, int64 | 608.7 | 193.8 | 3.14× faster |
| bitwise xor | 3 elements | 364.5 | 116.1 | 3.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,099.9 | 350.1 | 3.14× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 6,281.3 | 1,999.3 | 3.14× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,608.4 | 1,148.4 | 3.14× faster |
| equal | 3 elements | 379.4 | 120.7 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,221.5 | 3,888.0 | 3.14× faster |
| not equal | 3 elements | 377.1 | 119.9 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,262.5 | 3,579.0 | 3.15× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 39,802.7 | 12,648.0 | 3.15× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,677.9 | 1,168.4 | 3.15× faster |
| bitwise or | 3 elements | 363.8 | 115.5 | 3.15× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,196.0 | 1,649.0 | 3.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,642.2 | 1,154.5 | 3.15× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,051.5 | 333.0 | 3.16× faster |
| Output reuse: positive | 8 × 3, float64 | 329.8 | 104.3 | 3.16× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,295.1 | 409.1 | 3.17× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,351.5 | 2,004.2 | 3.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,430.2 | 1,082.1 | 3.17× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,992.3 | 1,574.5 | 3.17× faster |
| eye | 2 × 2 | 1,041.3 | 328.1 | 3.17× faster |
| greater equal | 3 elements | 378.8 | 119.3 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,989.5 | 1,255.0 | 3.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,463.9 | 1,089.6 | 3.18× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,536.7 | 1,111.5 | 3.18× faster |
| diag | 32 elements | 1,407.4 | 442.3 | 3.18× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,062.3 | 2,846.9 | 3.18× faster |
| greater | 3 elements | 378.9 | 119.0 | 3.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,236.9 | 1,330.1 | 3.19× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,407.1 | 1,383.3 | 3.19× faster |
| array equiv | 1,024 elements | 1,968.0 | 617.1 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,362.0 | 3,875.1 | 3.19× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,023.1 | 2,514.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,301.5 | 3,540.9 | 3.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,775.9 | 1,182.7 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,143.5 | 3,803.0 | 3.19× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,117.4 | 349.5 | 3.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,053.0 | 1,580.0 | 3.20× faster |
| in-place power | 3 elements | 454.5 | 142.0 | 3.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,193.6 | 1,308.1 | 3.21× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,960.0 | 1,235.0 | 3.21× faster |
| less | 3 elements | 379.5 | 118.4 | 3.21× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,025.4 | 631.2 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,144.6 | 3,473.0 | 3.21× faster |
| Array method: prod | 3 elements | 626.6 | 195.2 | 3.21× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,155.2 | 982.5 | 3.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,501.4 | 467.5 | 3.21× faster |
| isneginf | 1,024 elements | 1,828.4 | 569.3 | 3.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,466.8 | 1,079.3 | 3.21× faster |
| squared length | 128 values, packed bool | 248.8 | 77.5 | 3.21× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,453.9 | 1,073.5 | 3.22× faster |
| bitwise and | 3 elements | 364.2 | 113.2 | 3.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,788.1 | 1,176.7 | 3.22× faster |
| diff | 3 elements | 1,670.1 | 518.7 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,243.5 | 386.2 | 3.22× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,295.6 | 1,022.2 | 3.22× faster |
| integer multiply | 3 elements, int64 | 363.2 | 112.6 | 3.23× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,135.7 | 972.0 | 3.23× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 964.3 | 298.8 | 3.23× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,009.0 | 1,242.0 | 3.23× faster |
| squared length | 1,024 elements | 731.9 | 226.5 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,007.6 | 3,406.5 | 3.23× faster |
| ix | 3 elements | 1,914.5 | 592.4 | 3.23× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,492.1 | 4,791.0 | 3.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,041.0 | 1,249.5 | 3.23× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,223.6 | 377.7 | 3.24× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,131.9 | 7,755.8 | 3.24× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,617.7 | 1,424.7 | 3.24× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 172,472.7 | 53,206.7 | 3.24× faster |
| in-place floor divide | 3 elements | 950.1 | 293.0 | 3.24× faster |
| Output reuse: isfinite | 8 × 3, float64 | 336.4 | 103.7 | 3.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,129.5 | 7,742.3 | 3.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,921.1 | 1,207.5 | 3.25× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,596.1 | 1,414.9 | 3.25× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,461.6 | 448.9 | 3.26× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,048.6 | 322.0 | 3.26× faster |
| cumsum | 1,024 elements | 3,886.7 | 1,191.8 | 3.26× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,143.6 | 1,270.5 | 3.26× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,337.5 | 410.0 | 3.26× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,929.9 | 1,204.7 | 3.26× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,120.6 | 343.4 | 3.26× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 25,771.1 | 7,887.5 | 3.27× faster |
| linspace: dtype=float64 | 512 samples | 5,467.5 | 1,673.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,078.0 | 1,247.5 | 3.27× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,475.5 | 451.2 | 3.27× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 917.1 | 280.3 | 3.27× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,835.4 | 1,171.8 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,862.5 | 1,180.0 | 3.27× faster |
| fmin.different | 3 elements | 412.6 | 126.0 | 3.28× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,014.8 | 309.7 | 3.28× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,428.4 | 1,046.2 | 3.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,902.5 | 1,495.5 | 3.28× faster |
| integer operator.positive | 1,024 elements, int64 | 594.3 | 181.3 | 3.28× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,918.5 | 1,194.5 | 3.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 303.7 | 92.6 | 3.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,233.3 | 375.7 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,334.5 | 3,452.5 | 3.28× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,419.8 | 1,041.2 | 3.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,361.6 | 1,632.1 | 3.29× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,990.0 | 4,562.1 | 3.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,282.1 | 1,302.4 | 3.29× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,897.5 | 1,184.7 | 3.29× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,637.0 | 2,016.8 | 3.29× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 172,704.1 | 52,436.0 | 3.29× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,766.0 | 4,786.5 | 3.29× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 558,767.2 | 169,634.9 | 3.29× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,177.5 | 2,785.0 | 3.30× faster |
| Output reuse: fabs | 8 × 3, float64 | 341.2 | 103.5 | 3.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,275.5 | 1,296.5 | 3.30× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,154.1 | 2,472.6 | 3.30× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,595.1 | 1,393.2 | 3.30× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,937.0 | 4,527.6 | 3.30× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 558,202.5 | 169,188.0 | 3.30× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,938.4 | 1,493.6 | 3.31× faster |
| Arguments: take wrap | 8 × 3, float64 | 949.6 | 287.1 | 3.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,602.9 | 1,391.2 | 3.31× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,609.8 | 82,068.6 | 3.31× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,899.0 | 573.4 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,375.1 | 3,432.0 | 3.31× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 307.1 | 92.6 | 3.32× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 189,481.5 | 57,005.5 | 3.32× faster |
| 2D vector negation | pre-existing rows | 363.8 | 109.4 | 3.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,071.5 | 1,525.0 | 3.33× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,539.0 | 1,064.0 | 3.33× faster |
| integer add | 3 elements, int64 | 367.9 | 110.4 | 3.33× faster |
| Output reuse: invert | 8 × 3, int64 | 319.4 | 95.8 | 3.34× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,324.5 | 397.0 | 3.34× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,593.6 | 1,076.5 | 3.34× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,037.2 | 310.6 | 3.34× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 189,653.6 | 56,787.6 | 3.34× faster |
| full | 1,024 elements | 1,032.9 | 309.0 | 3.34× faster |
| 3D vector negation | pre-existing rows | 364.0 | 108.8 | 3.34× faster |
| right shift | 3 elements | 362.5 | 108.4 | 3.35× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 481,628.1 | 143,973.5 | 3.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 670.2 | 200.3 | 3.35× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,497.0 | 447.4 | 3.35× faster |
| ones like | 1,024 elements | 1,400.5 | 418.2 | 3.35× faster |
| arange: float dtype | 576 elements | 699.0 | 208.7 | 3.35× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 802.0 | 239.3 | 3.35× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,773.1 | 1,123.5 | 3.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,274.3 | 1,272.2 | 3.36× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,033.1 | 901.8 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,152.5 | 1,234.5 | 3.36× faster |
| Output reuse: isinf | 8 × 3, float64 | 337.5 | 100.3 | 3.37× faster |
| Array protocol: contains | 1,024 int64 elements | 1,846.5 | 548.6 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,499.0 | 3,416.0 | 3.37× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 558,586.7 | 165,914.2 | 3.37× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 558,506.2 | 165,856.4 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,219.0 | 3,331.5 | 3.37× faster |
| integer subtract | 3 elements, int64 | 370.3 | 109.9 | 3.37× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 300.0 | 89.0 | 3.37× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 6,289.1 | 1,863.6 | 3.37× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,638.4 | 1,078.0 | 3.38× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 6,424.2 | 1,902.3 | 3.38× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,668.8 | 80,436.8 | 3.38× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,989.9 | 1,476.6 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,389.5 | 3,368.0 | 3.38× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 6,454.5 | 1,908.2 | 3.38× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 189,910.0 | 56,142.0 | 3.38× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,242.4 | 5,386.8 | 3.39× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 189,884.4 | 56,064.1 | 3.39× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,606.3 | 1,356.9 | 3.39× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,139.8 | 1,513.1 | 3.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 535.6 | 157.7 | 3.40× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 13,814.5 | 4,066.5 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,559.6 | 3,402.0 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,645.4 | 1,071.8 | 3.40× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,327.6 | 2,741.8 | 3.40× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 485,903.5 | 142,758.2 | 3.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 964.5 | 283.3 | 3.40× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 720.8 | 211.7 | 3.40× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,475.9 | 1,020.0 | 3.41× faster |
| Output reuse: round | 512 × 3, float64 | 1,360.2 | 398.9 | 3.41× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,893.2 | 2,607.1 | 3.41× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 13,894.6 | 4,061.7 | 3.42× faster |
| left shift | 3 elements | 368.4 | 107.6 | 3.42× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,476.5 | 1,014.5 | 3.43× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,258.0 | 367.1 | 3.43× faster |
| copy | 1,024 elements | 706.2 | 205.7 | 3.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,879.5 | 1,130.0 | 3.43× faster |
| in-place left shift | 1,024 elements | 1,172.0 | 341.0 | 3.44× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,533.3 | 1,028.0 | 3.44× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,938.9 | 2,308.5 | 3.44× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,046.5 | 3,792.0 | 3.44× faster |
| full like | 1,024 elements | 1,201.4 | 349.1 | 3.44× faster |
| Array method: prod | 1,024 elements | 1,731.4 | 502.4 | 3.45× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 523.9 | 151.9 | 3.45× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,494.4 | 1,013.0 | 3.45× faster |
| Array protocol: iter | 1,024 int64 elements | 29,026.4 | 8,412.1 | 3.45× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 75,254.2 | 21,789.0 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,747.5 | 3,108.0 | 3.46× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,296.4 | 2,109.0 | 3.46× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,164.4 | 2,359.4 | 3.46× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,929.3 | 557.5 | 3.46× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 303.5 | 87.7 | 3.46× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,075.9 | 2,621.9 | 3.46× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 308.0 | 88.9 | 3.46× faster |
| cross | 1,024 × 3 | 22,165.4 | 6,400.4 | 3.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,129.5 | 3,791.0 | 3.46× faster |
| rollaxis | 16 × 64 | 623.9 | 180.1 | 3.46× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 526.3 | 151.8 | 3.47× faster |
| hstack | 1,024 elements | 1,809.1 | 521.8 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,642.5 | 3,066.0 | 3.47× faster |
| logical and: int64 / int scalar first | 10,000 elements | 13,997.0 | 4,031.4 | 3.47× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,852.9 | 1,108.9 | 3.47× faster |
| Arguments: take clip | 8 × 3, float64 | 971.4 | 279.5 | 3.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,740.0 | 2,222.6 | 3.48× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 75,941.6 | 21,787.1 | 3.49× faster |
| logical and: int64 / int scalar | 10,000 elements | 14,041.1 | 4,027.8 | 3.49× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,708.1 | 1,063.3 | 3.49× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,500.1 | 1,003.4 | 3.49× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,653.3 | 12,780.4 | 3.49× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,167.5 | 3,768.5 | 3.49× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,300.3 | 1,227.8 | 3.50× faster |
| trace | 32 × 32 | 1,029.6 | 293.9 | 3.50× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,103.3 | 1,171.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,315.4 | 1,229.6 | 3.51× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,492.9 | 1,564.2 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,143.5 | 3,742.1 | 3.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,163.9 | 1,185.5 | 3.51× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 311.1 | 88.6 | 3.51× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,873.7 | 1,954.7 | 3.52× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,830.0 | 519.9 | 3.52× faster |
| stack | 1,024 elements | 2,444.6 | 693.2 | 3.53× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 31,127.8 | 8,820.4 | 3.53× faster |
| integer operator.less equal | 3 elements, int64 | 393.9 | 111.4 | 3.53× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,220.4 | 8,831.9 | 3.53× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,237.8 | 1,762.1 | 3.54× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,797.8 | 1,072.2 | 3.54× faster |
| integer operator.less | 3 elements, int64 | 393.7 | 111.1 | 3.54× faster |
| linspace: retstep=True | 512 samples | 5,129.5 | 1,448.0 | 3.54× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 29,784.9 | 8,390.2 | 3.55× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 970.5 | 273.3 | 3.55× faster |
| isposinf | 1,024 elements | 2,236.4 | 629.1 | 3.56× faster |
| rollaxis | 1 × 3 | 623.8 | 175.2 | 3.56× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,990.2 | 1,120.5 | 3.56× faster |
| integer operator.not equal | 3 elements, int64 | 394.6 | 110.8 | 3.56× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,297.8 | 364.2 | 3.56× faster |
| integer operator.greater | 3 elements, int64 | 395.0 | 110.8 | 3.56× faster |
| integer operator.equal | 3 elements, int64 | 397.1 | 111.3 | 3.57× faster |
| linalg.norm | 1,024 elements | 1,126.8 | 315.6 | 3.57× faster |
| integer operator.greater equal | 3 elements, int64 | 395.0 | 110.6 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,715.6 | 2,997.5 | 3.57× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,084.0 | 5,335.3 | 3.58× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 28,412.4 | 7,943.2 | 3.58× faster |
| eye | 32 × 32 | 1,517.6 | 424.0 | 3.58× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,463.4 | 966.9 | 3.58× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,044.9 | 570.7 | 3.58× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,088.9 | 2,536.3 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,801.5 | 3,013.5 | 3.58× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,891.3 | 1,085.0 | 3.59× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,878.0 | 1,078.4 | 3.60× faster |
| in-place power | 1,024 elements | 849.0 | 236.0 | 3.60× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,099.9 | 860.1 | 3.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,672.5 | 5,453.0 | 3.61× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,494.4 | 968.6 | 3.61× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,904.8 | 1,082.3 | 3.61× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,749.5 | 1,314.0 | 3.61× faster |
| Output reuse: fmin | 8 × 3, float64 | 576.4 | 159.3 | 3.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,425.4 | 1,499.2 | 3.62× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,596.4 | 2,373.4 | 3.62× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,425.6 | 393.6 | 3.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,431.9 | 1,499.3 | 3.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,467.5 | 1,508.4 | 3.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,467.7 | 1,507.9 | 3.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,192.9 | 1,707.0 | 3.63× faster |
| array equal | 3 elements | 1,223.0 | 336.7 | 3.63× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 198,145.8 | 54,522.4 | 3.63× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,199.5 | 330.0 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,633.5 | 2,922.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,516.1 | 1,787.0 | 3.65× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 369,861.3 | 101,191.1 | 3.66× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,615.0 | 1,261.0 | 3.66× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,580.6 | 1,795.7 | 3.66× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,249.6 | 1,977.7 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,620.5 | 1,260.0 | 3.67× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,359.0 | 370.6 | 3.67× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 198,154.8 | 54,002.9 | 3.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,709.9 | 1,011.0 | 3.67× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,947.6 | 1,617.6 | 3.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,719.1 | 1,281.0 | 3.68× faster |
| int64 | scalar 1,024 | 301.9 | 82.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,542.5 | 3,400.5 | 3.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,610.6 | 1,250.0 | 3.69× faster |
| Array method: sum | 1,024 elements | 800.1 | 216.7 | 3.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,766.5 | 1,291.0 | 3.69× faster |
| intp | scalar 1,024 | 300.8 | 81.4 | 3.69× faster |
| trace | 1 × 3 | 1,020.0 | 275.9 | 3.70× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,213.0 | 327.9 | 3.70× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,993.6 | 1,079.3 | 3.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,280.8 | 346.1 | 3.70× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,301.5 | 351.6 | 3.70× faster |
| intp | scalar 3 | 301.0 | 81.2 | 3.70× faster |
| Array method: any | 3 elements | 1,116.8 | 301.3 | 3.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,514.5 | 3,372.0 | 3.71× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,222.8 | 1,676.1 | 3.71× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,392.0 | 3,336.5 | 3.71× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,778.0 | 2,094.2 | 3.71× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,313.6 | 353.3 | 3.72× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,430.0 | 384.5 | 3.72× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,458.0 | 3,347.5 | 3.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,531.0 | 3,365.6 | 3.72× faster |
| array equiv | 3 elements | 1,527.2 | 409.9 | 3.73× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,206.4 | 1,397.3 | 3.73× faster |
| vstack | 3 elements | 1,814.9 | 486.7 | 3.73× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,631.2 | 973.7 | 3.73× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,549.9 | 414.6 | 3.74× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,861.0 | 1,299.5 | 3.74× faster |
| argwhere | 1,024 elements | 5,119.5 | 1,368.4 | 3.74× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,439.0 | 384.5 | 3.74× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 60,849.5 | 16,259.6 | 3.74× faster |
| Output reuse: fmax | 8 × 3, float64 | 586.4 | 156.7 | 3.74× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 999.9 | 267.1 | 3.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,813.0 | 1,283.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 976.1 | 259.6 | 3.76× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 33,893.6 | 9,012.7 | 3.76× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,127.4 | 299.6 | 3.76× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,188.5 | 315.9 | 3.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,347.9 | 1,420.8 | 3.76× faster |
| count nonzero | 128 values, packed bool | 249.3 | 66.2 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,362.9 | 1,158.5 | 3.77× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 798.2 | 211.8 | 3.77× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,414.6 | 16,529.9 | 3.78× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 62,439.0 | 16,518.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,765.5 | 1,260.4 | 3.78× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 968.4 | 255.9 | 3.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,391.3 | 1,158.6 | 3.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,392.8 | 1,158.1 | 3.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,393.1 | 1,158.1 | 3.79× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,547.9 | 1,725.7 | 3.79× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,772.6 | 467.1 | 3.79× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,016.8 | 1,583.4 | 3.80× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 40,836.3 | 10,731.0 | 3.81× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,066.6 | 1,331.0 | 3.81× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,319.7 | 346.3 | 3.81× faster |
| integer operator.bitwise or | 3 elements, int64 | 393.7 | 103.3 | 3.81× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 972.0 | 255.0 | 3.81× faster |
| operator.right shift | 3 elements | 394.3 | 103.4 | 3.81× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,001.0 | 1,572.8 | 3.82× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.3 | 103.3 | 3.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,383.7 | 1,409.9 | 3.82× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,228.5 | 844.9 | 3.82× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,549.5 | 71,029.3 | 3.82× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,596.9 | 1,461.7 | 3.83× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,153.0 | 2,129.3 | 3.83× faster |
| Array method: min | 3 elements | 576.4 | 150.4 | 3.83× faster |
| around | 1,024 elements | 1,395.4 | 364.0 | 3.83× faster |
| ravel multi index | 3 elements | 1,016.1 | 264.8 | 3.84× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,168.6 | 304.5 | 3.84× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,888.5 | 1,273.5 | 3.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,351.0 | 1,654.4 | 3.84× faster |
| logical or | 1,024 elements | 1,593.6 | 414.5 | 3.84× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,733.0 | 1,231.0 | 3.84× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,461.5 | 1,160.3 | 3.85× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,174.5 | 305.4 | 3.85× faster |
| operator.xor | 3 elements | 397.8 | 103.4 | 3.85× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,976.2 | 2,333.5 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,197.5 | 1,351.0 | 3.85× faster |
| Array method: max | 3 elements | 573.6 | 148.8 | 3.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,052.5 | 1,309.5 | 3.86× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,723.4 | 70,395.7 | 3.86× faster |
| amin | 1,024 elements | 1,473.1 | 381.5 | 3.86× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,762.0 | 1,233.0 | 3.86× faster |
| random.randint | 1,024 elements | 11,532.1 | 2,984.1 | 3.86× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,656.0 | 1,204.5 | 3.87× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,993.4 | 5,170.3 | 3.87× faster |
| 2D vector addition | indexed row, tuple as right operand | 849.3 | 219.6 | 3.87× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 915.7 | 236.5 | 3.87× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,599.2 | 929.4 | 3.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,414.7 | 1,395.5 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,169.0 | 1,332.0 | 3.88× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 910.1 | 234.5 | 3.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,227.6 | 1,347.0 | 3.88× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,892.3 | 2,033.3 | 3.88× faster |
| integer operator.multiply | 3 elements, int64 | 393.8 | 101.3 | 3.89× faster |
| Arguments: searchsorted right | 8 elements | 875.2 | 224.9 | 3.89× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,906.9 | 2,030.3 | 3.89× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 479,210.8 | 122,915.4 | 3.90× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,877.5 | 12,536.1 | 3.90× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,973.9 | 506.0 | 3.90× faster |
| 2D vector addition | indexed row, tuple as left operand | 826.6 | 211.8 | 3.90× faster |
| round | 1,024 elements | 1,254.6 | 321.3 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,751.5 | 1,215.0 | 3.91× faster |
| integer operator.add | 3 elements, int64 | 393.6 | 100.6 | 3.91× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 847.7 | 216.6 | 3.91× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,569.3 | 400.6 | 3.92× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 480,499.2 | 122,183.9 | 3.93× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,304.5 | 1,094.3 | 3.93× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,117.7 | 2,062.1 | 3.94× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,285.3 | 834.1 | 3.94× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,195.3 | 556.7 | 3.94× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,054.3 | 1,280.6 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,296.8 | 1,088.6 | 3.95× faster |
| Output reuse: sum | 512 × 3, float64 | 8,845.3 | 2,239.7 | 3.95× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 427,652.8 | 108,222.2 | 3.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,591.5 | 1,161.4 | 3.95× faster |
| operator.left shift | 3 elements | 399.6 | 100.9 | 3.96× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 832.6 | 210.1 | 3.96× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,174.5 | 1,557.5 | 3.96× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,575.9 | 4,936.3 | 3.97× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,944.9 | 1,498.7 | 3.97× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 836.5 | 210.9 | 3.97× faster |
| identity | 2 × 2 | 1,409.9 | 355.3 | 3.97× faster |
| int64 | scalar 3 | 319.1 | 80.4 | 3.97× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,137.0 | 1,546.0 | 3.97× faster |
| degrees | 1,024 elements | 1,751.4 | 441.0 | 3.97× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,995.7 | 2,260.9 | 3.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,328.5 | 3,096.4 | 3.98× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,942.7 | 738.7 | 3.98× faster |
| Output reuse: argmax | 8 × 3, float64 | 844.3 | 211.9 | 3.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 848.7 | 212.5 | 3.99× faster |
| Output reuse: argmin | 8 × 3, float64 | 846.3 | 211.8 | 4.00× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,591.1 | 1,147.3 | 4.00× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,067.6 | 266.7 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,507.5 | 376.5 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,861.7 | 962.6 | 4.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,555.2 | 2,131.0 | 4.01× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 849.6 | 211.6 | 4.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,331.0 | 1,825.5 | 4.02× faster |
| integer operator.subtract | 3 elements, int64 | 399.2 | 99.4 | 4.02× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,212.9 | 301.8 | 4.02× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,373.5 | 1,085.8 | 4.03× faster |
| rad2deg | 1,024 elements | 1,739.3 | 431.4 | 4.03× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 846.8 | 209.7 | 4.04× faster |
| in-place bitwise and | 1,024 elements | 1,110.0 | 274.5 | 4.04× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,700.4 | 1,655.1 | 4.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,049.1 | 5,198.5 | 4.05× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,965.1 | 484.9 | 4.05× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,955.7 | 482.3 | 4.06× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,824.9 | 449.5 | 4.06× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 421,527.9 | 103,626.5 | 4.07× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 859.4 | 211.2 | 4.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,096.5 | 1,743.0 | 4.07× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 629,873.1 | 154,682.4 | 4.07× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 835.9 | 205.1 | 4.08× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,200.0 | 2,010.1 | 4.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,167.9 | 776.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,355.5 | 1,555.5 | 4.09× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,267.9 | 1,777.1 | 4.09× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 377,050.6 | 92,111.7 | 4.09× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,115.3 | 271.9 | 4.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,172.8 | 529.3 | 4.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,557.4 | 5,250.5 | 4.11× faster |
| 3D vector addition | indexed row, tuple as right operand | 896.7 | 217.9 | 4.11× faster |
| determinant | 32 × 32 | 9,378.5 | 2,278.6 | 4.12× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,152.0 | 1,736.9 | 4.12× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,141.7 | 519.5 | 4.12× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 379,988.1 | 92,142.4 | 4.12× faster |
| squared length | 128 values, stepped bool | 283.8 | 68.7 | 4.13× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,203.9 | 291.1 | 4.14× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 876.8 | 211.8 | 4.14× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 879.8 | 212.5 | 4.14× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,996.3 | 1,689.8 | 4.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,183.0 | 5,355.5 | 4.14× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,497.2 | 1,567.0 | 4.15× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 166,376.9 | 40,057.9 | 4.15× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 7,774.0 | 1,869.3 | 4.16× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,147.7 | 275.7 | 4.16× faster |
| Array protocol: iter | 3 int64 elements | 575.0 | 138.0 | 4.17× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,638.4 | 1,353.2 | 4.17× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 888.8 | 213.2 | 4.17× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,066.0 | 734.5 | 4.17× faster |
| linalg.det | 32 × 32 | 9,442.3 | 2,262.0 | 4.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,226.9 | 5,323.6 | 4.18× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,961.1 | 1,427.5 | 4.18× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,276.7 | 1,981.4 | 4.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,599.9 | 861.8 | 4.18× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,539.4 | 2,040.3 | 4.19× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,180.7 | 281.6 | 4.19× faster |
| 3D vector addition | indexed row, tuple as left operand | 890.6 | 212.4 | 4.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,486.3 | 1,069.4 | 4.20× faster |
| Output reuse: copysign | 8 × 3, float64 | 567.4 | 135.2 | 4.20× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,949.2 | 1,417.3 | 4.20× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,144.1 | 272.5 | 4.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,182.1 | 281.5 | 4.20× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 870.4 | 207.1 | 4.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,216.0 | 289.1 | 4.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,280.0 | 1,254.0 | 4.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.4 | 285.1 | 4.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 944.4 | 224.2 | 4.21× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,055.9 | 48,197.0 | 4.21× faster |
| full | 3 elements | 707.4 | 167.9 | 4.21× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,589.9 | 614.6 | 4.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 958.4 | 227.1 | 4.22× faster |
| identity | 32 × 32 | 1,911.9 | 452.6 | 4.22× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,546.3 | 48,170.5 | 4.23× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 946.7 | 224.0 | 4.23× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,552.0 | 48,080.6 | 4.23× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,457.6 | 48,048.2 | 4.23× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,197.2 | 282.7 | 4.23× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,085.0 | 1,200.5 | 4.24× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,082.5 | 4,973.0 | 4.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,191.4 | 281.0 | 4.24× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,197.0 | 282.3 | 4.24× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,985.2 | 939.9 | 4.24× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.4 | 1,202.0 | 4.24× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,358.4 | 5,032.0 | 4.24× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,771.4 | 651.3 | 4.25× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 877.5 | 206.2 | 4.26× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,870.7 | 1,614.1 | 4.26× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,050.3 | 1,418.6 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,559.5 | 599.5 | 4.27× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 167,903.0 | 39,300.0 | 4.27× faster |
| Output reuse: minimum | 8 × 3, float64 | 590.9 | 138.3 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,071.5 | 1,186.0 | 4.28× faster |
| full like | 3 elements | 910.2 | 212.7 | 4.28× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,438.1 | 1,737.8 | 4.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,230.5 | 5,191.0 | 4.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,192.5 | 1,212.0 | 4.28× faster |
| positive | 1,024 elements | 827.7 | 193.1 | 4.29× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,474.2 | 576.7 | 4.29× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,643.6 | 1,314.7 | 4.29× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,474.7 | 808.2 | 4.30× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,410.4 | 560.4 | 4.30× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,520.5 | 1,050.3 | 4.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,799.9 | 880.4 | 4.32× faster |
| take | 1,024 elements | 2,321.0 | 537.7 | 4.32× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,180.6 | 273.5 | 4.32× faster |
| interp | 1,024 elements | 7,369.0 | 1,704.3 | 4.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 464,752.9 | 107,476.0 | 4.32× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,430.3 | 1,486.7 | 4.33× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,201.0 | 740.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,514.5 | 581.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,205.3 | 278.5 | 4.33× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 191,831.8 | 44,252.4 | 4.33× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 810.1 | 186.8 | 4.34× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,530.0 | 582.5 | 4.34× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 528.6 | 121.7 | 4.34× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,907.1 | 898.6 | 4.35× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,513.0 | 1,267.5 | 4.35× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 5,045.9 | 1,158.8 | 4.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,932.3 | 902.7 | 4.36× faster |
| Output reuse: maximum | 8 × 3, float64 | 593.4 | 136.2 | 4.36× faster |
| integer operator.power | 1,024 elements, int64 | 2,401.4 | 550.9 | 4.36× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,135.4 | 719.2 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,273.5 | 1,209.6 | 4.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,399.0 | 5,131.5 | 4.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,573.9 | 589.0 | 4.37× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,590.4 | 819.3 | 4.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 942.9 | 215.1 | 4.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,312.0 | 1,211.5 | 4.38× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,000.1 | 2,964.3 | 4.39× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 488,734.1 | 111,341.6 | 4.39× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,704.9 | 844.0 | 4.39× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 190,908.8 | 43,477.1 | 4.39× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,560.8 | 809.3 | 4.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,125.0 | 255.6 | 4.40× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,260.7 | 740.9 | 4.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.1 | 274.9 | 4.40× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,245.9 | 1,418.7 | 4.40× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,575.8 | 811.7 | 4.41× faster |
| Output reuse: positive | 512 × 3, float64 | 951.6 | 216.0 | 4.41× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,426.8 | 776.1 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,164.6 | 490.1 | 4.42× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,992.4 | 1,130.3 | 4.42× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,220.8 | 276.4 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,050.5 | 1,143.0 | 4.42× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,892.3 | 2,237.3 | 4.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,261.0 | 1,188.5 | 4.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,443.8 | 1,229.7 | 4.43× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.8 | 271.2 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 587.0 | 4.43× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,417.2 | 1,448.6 | 4.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,445.0 | 1,228.8 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,486.5 | 561.0 | 4.43× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,031.5 | 232.7 | 4.43× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,407.2 | 1,445.4 | 4.43× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,867.5 | 645.7 | 4.44× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 75,980.4 | 17,100.5 | 4.44× faster |
| in-place bitwise xor | 1,024 elements | 1,222.0 | 275.0 | 4.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,696.0 | 831.4 | 4.45× faster |
| amax | 1,024 elements | 1,476.5 | 332.1 | 4.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 525,193.6 | 118,079.2 | 4.45× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,657.5 | 597.0 | 4.45× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,926.0 | 1,780.0 | 4.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,892.5 | 1,772.0 | 4.45× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,992.4 | 447.2 | 4.45× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,236.4 | 1,399.2 | 4.46× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 76,395.8 | 17,120.3 | 4.46× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,452.0 | 549.1 | 4.47× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 910.6 | 203.9 | 4.47× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 959.0 | 214.7 | 4.47× faster |
| divmod | 3 elements | 992.6 | 222.0 | 4.47× faster |
| vecdot | 3 elements | 703.3 | 157.2 | 4.48× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,580.5 | 576.5 | 4.48× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,296.9 | 959.8 | 4.48× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,489.5 | 556.0 | 4.48× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 524,641.1 | 117,167.6 | 4.48× faster |
| meshgrid | two 32-element vectors | 11,895.0 | 2,654.5 | 4.48× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,518.5 | 561.5 | 4.49× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,437.0 | 1,210.7 | 4.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,939.7 | 877.0 | 4.49× faster |
| Output reuse: greater equal | 8 × 3, float64 | 562.3 | 124.8 | 4.51× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 428,068.7 | 94,952.3 | 4.51× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,006.6 | 223.3 | 4.51× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,241.3 | 718.6 | 4.51× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,463.4 | 546.0 | 4.51× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 480,413.7 | 106,398.3 | 4.52× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,228.0 | 1,157.1 | 4.52× faster |
| ravel multi index | 1,024 elements | 5,759.6 | 1,274.0 | 4.52× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,052.3 | 232.7 | 4.52× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,186.9 | 1,147.0 | 4.52× faster |
| repeat | 3 elements | 865.3 | 191.3 | 4.52× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,444.5 | 539.9 | 4.53× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 194,442.7 | 42,916.3 | 4.53× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 193,027.2 | 42,599.0 | 4.53× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,049.2 | 231.3 | 4.54× faster |
| matmul | 3 elements | 730.7 | 161.0 | 4.54× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,686.5 | 591.4 | 4.54× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,264.2 | 718.3 | 4.54× faster |
| broadcast shapes | 1,024 elements | 1,124.7 | 247.1 | 4.55× faster |
| Arguments: index range | 512 × 3, float64 | 26,841.4 | 5,893.4 | 4.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,450.0 | 537.5 | 4.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,219.0 | 486.7 | 4.56× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 192,707.2 | 42,225.2 | 4.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,421.9 | 968.3 | 4.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,455.5 | 4,477.6 | 4.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,542.9 | 337.7 | 4.57× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 479,792.3 | 104,705.4 | 4.58× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,334.0 | 725.8 | 4.59× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,279.9 | 1,584.4 | 4.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,690.5 | 4,498.0 | 4.60× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,854.7 | 1,055.0 | 4.60× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,487.5 | 540.1 | 4.61× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 65,310.3 | 14,176.7 | 4.61× faster |
| broadcast shapes | 3 elements | 1,154.0 | 250.3 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,075.5 | 1,101.0 | 4.61× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,479.1 | 537.5 | 4.61× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,864.8 | 5,819.1 | 4.62× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,179.9 | 255.5 | 4.62× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 194,703.2 | 42,158.2 | 4.62× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,067.8 | 231.2 | 4.62× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 194,446.6 | 42,083.5 | 4.62× faster |
| Output reuse: less | 8 × 3, float64 | 562.0 | 121.6 | 4.62× faster |
| in-place bitwise or | 1,024 elements | 1,130.0 | 244.5 | 4.62× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,637.8 | 1,219.1 | 4.62× faster |
| Output reuse: less equal | 8 × 3, float64 | 560.4 | 121.1 | 4.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,515.3 | 1,192.3 | 4.63× faster |
| Array method: any | 1,024 elements | 1,418.0 | 306.5 | 4.63× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,051.1 | 227.0 | 4.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,468.5 | 4,418.0 | 4.63× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,246.2 | 1,346.9 | 4.64× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,637.1 | 1,215.2 | 4.64× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,015.0 | 218.5 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,657.5 | 572.0 | 4.65× faster |
| Output reuse: equal | 8 × 3, float64 | 563.4 | 121.3 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,042.0 | 224.1 | 4.65× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,184.0 | 1,115.0 | 4.65× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,195.1 | 5,844.5 | 4.65× faster |
| Output reuse: not equal | 8 × 3, float64 | 564.7 | 121.3 | 4.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,890.0 | 1,693.0 | 4.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,848.5 | 609.5 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,071.0 | 1,084.5 | 4.68× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,097.5 | 234.5 | 4.68× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,045.2 | 223.2 | 4.68× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 203,695.8 | 43,456.7 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,351.5 | 1,141.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,704.4 | 576.1 | 4.69× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 351,236.9 | 74,761.4 | 4.70× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,941.0 | 1,051.3 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,257.5 | 1,118.5 | 4.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,968.6 | 1,269.5 | 4.70× faster |
| stack | 3 elements | 1,723.1 | 366.4 | 4.70× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,423.5 | 515.0 | 4.71× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 524,387.1 | 111,393.6 | 4.71× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,642.8 | 43,248.9 | 4.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,504.0 | 4,565.5 | 4.71× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 427,327.1 | 90,695.1 | 4.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,249.0 | 4,505.6 | 4.72× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 203,524.1 | 43,132.6 | 4.72× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,856.6 | 5,478.1 | 4.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,237.0 | 4,495.0 | 4.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,801.0 | 4,400.5 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,074.8 | 227.3 | 4.73× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,827.0 | 809.3 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,102.9 | 1,079.0 | 4.73× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 203,502.7 | 42,995.5 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,114.0 | 235.3 | 4.73× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 524,135.9 | 110,646.4 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,840.5 | 1,232.0 | 4.74× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,068.1 | 5,495.7 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,114.0 | 234.7 | 4.75× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 352,809.1 | 74,303.6 | 4.75× faster |
| moveaxis | 1 × 3 | 2,162.6 | 455.4 | 4.75× faster |
| 2D vector addition | existing row, tuple as left operand | 672.0 | 141.5 | 4.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,490.2 | 1,155.4 | 4.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,646.6 | 4,554.5 | 4.75× faster |
| moveaxis | 16 × 64 | 2,165.1 | 455.0 | 4.76× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,535.0 | 532.5 | 4.76× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,133.5 | 4.76× faster |
| 2D vector addition | existing row, tuple as right operand | 688.6 | 144.5 | 4.76× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,472.6 | 1,146.4 | 4.77× faster |
| 2D vector subtraction | existing row, tuple as left operand | 670.1 | 140.3 | 4.78× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,736.5 | 1,825.3 | 4.79× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 668.6 | 139.4 | 4.80× faster |
| count nonzero | 1,024 elements | 786.6 | 164.0 | 4.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 667.6 | 139.1 | 4.80× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,040.3 | 2,508.4 | 4.80× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,122.0 | 858.5 | 4.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,132.5 | 860.5 | 4.80× faster |
| bincount | 1,024 elements | 1,298.9 | 270.1 | 4.81× faster |
| 2D vector subtraction | existing row, tuple as right operand | 667.0 | 138.6 | 4.81× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,055.0 | 1,049.1 | 4.82× faster |
| where | 3 elements | 806.2 | 167.2 | 4.82× faster |
| 3D vector addition | existing row, tuple as right operand | 702.8 | 145.7 | 4.82× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,418.6 | 500.5 | 4.83× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,023.2 | 211.7 | 4.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,866.8 | 1,209.7 | 4.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,279.7 | 881.9 | 4.85× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 330,029.1 | 67,918.8 | 4.86× faster |
| interp.unordered | 1,024 elements | 61,476.2 | 12,624.0 | 4.87× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 330,694.3 | 67,789.0 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,728.6 | 968.3 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,709.2 | 964.3 | 4.88× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 654.3 | 133.8 | 4.89× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 331,260.4 | 67,743.8 | 4.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,035.0 | 823.5 | 4.90× faster |
| Output reuse: stack | 8 × 3, float64 | 2,146.7 | 438.1 | 4.90× faster |
| Output reuse: greater | 8 × 3, float64 | 573.4 | 117.0 | 4.90× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,388.3 | 1,506.6 | 4.90× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,624.0 | 1,957.4 | 4.92× faster |
| integer pow | 1,024 elements, int64 | 2,374.3 | 482.8 | 4.92× faster |
| integer power | 1,024 elements, int64 | 2,370.8 | 482.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,435.5 | 494.9 | 4.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,657.0 | 539.5 | 4.92× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 7,783.6 | 1,580.0 | 4.93× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 179,691.6 | 36,467.2 | 4.93× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,184.0 | 848.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,332.5 | 1,080.6 | 4.93× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 334,928.0 | 67,790.5 | 4.94× faster |
| Arguments: fromiter count | 512 Python integers | 10,359.0 | 2,096.4 | 4.94× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 41,152.5 | 8,309.1 | 4.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 693.8 | 140.1 | 4.95× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,154.3 | 12,750.0 | 4.95× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,245.0 | 1,058.4 | 4.96× faster |
| nonzero | 1,024 elements | 2,975.9 | 600.2 | 4.96× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,668.5 | 538.0 | 4.96× faster |
| 3D vector subtraction | existing row, tuple as left operand | 703.7 | 141.8 | 4.96× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,251.0 | 1,058.4 | 4.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 522,127.8 | 105,196.0 | 4.96× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,576.9 | 1,324.8 | 4.96× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 701.1 | 141.1 | 4.97× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 4,931.1 | 992.0 | 4.97× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 21,167.8 | 4,257.8 | 4.97× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,650.0 | 532.5 | 4.98× faster |
| Output reuse: mean | 512 × 3, float64 | 11,280.3 | 2,264.8 | 4.98× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,575.5 | 517.0 | 4.98× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 179,745.7 | 36,081.1 | 4.98× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,481.8 | 1,099.3 | 4.99× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 525,258.4 | 105,281.5 | 4.99× faster |
| 3D vector subtraction | existing row, tuple as right operand | 697.8 | 139.8 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,586.5 | 518.0 | 4.99× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,004.0 | 1,202.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,673.0 | 535.0 | 5.00× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 702.1 | 140.4 | 5.00× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,671.2 | 2,332.7 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,546.5 | 508.5 | 5.01× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,373.9 | 871.8 | 5.02× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,168.4 | 1,027.5 | 5.03× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,029.5 | 801.0 | 5.03× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 522,648.4 | 103,873.3 | 5.03× faster |
| Array protocol: repr | 1,024 int64 elements | 29,697.3 | 5,897.4 | 5.04× faster |
| flatnonzero | 1,024 elements | 3,412.6 | 677.0 | 5.04× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,179.4 | 234.0 | 5.04× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,214.6 | 437.8 | 5.06× faster |
| 3D vector addition | existing row, tuple as left operand | 723.7 | 143.0 | 5.06× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,658.4 | 5,461.5 | 5.06× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,631.5 | 519.5 | 5.07× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,186.2 | 234.2 | 5.07× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 688.7 | 135.8 | 5.07× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,121.7 | 1,206.5 | 5.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,881.0 | 1,750.1 | 5.07× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,939.9 | 1,169.7 | 5.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,491.0 | 490.0 | 5.08× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,181.0 | 232.3 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,662.5 | 523.5 | 5.09× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,328.0 | 261.0 | 5.09× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,691.5 | 528.9 | 5.09× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,182.4 | 232.3 | 5.09× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,703.5 | 531.0 | 5.09× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,591.5 | 508.4 | 5.10× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 525,190.8 | 102,943.2 | 5.10× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,511.5 | 492.0 | 5.10× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,839.0 | 1,924.9 | 5.11× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,722.5 | 532.5 | 5.11× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 483,132.4 | 94,471.6 | 5.11× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,370.3 | 659.0 | 5.11× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 521.8 | 101.9 | 5.12× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,779.5 | 933.5 | 5.12× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,473.5 | 483.0 | 5.12× faster |
| outer | 3 elements | 1,776.4 | 346.3 | 5.13× faster |
| indices | 32 × 32 | 3,269.2 | 637.2 | 5.13× faster |
| take | 3 elements | 894.1 | 174.2 | 5.13× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,134.4 | 1,195.0 | 5.13× faster |
| fromiter | 1,024 elements | 19,815.2 | 3,853.2 | 5.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 727.4 | 141.4 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,613.0 | 507.5 | 5.15× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,423.0 | 664.2 | 5.15× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 465,128.4 | 90,216.9 | 5.16× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 7,995.7 | 1,548.8 | 5.16× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,152.0 | 998.0 | 5.16× faster |
| repeat | 1,024 elements | 2,910.5 | 563.7 | 5.16× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,652.6 | 513.4 | 5.17× faster |
| integer operator.matmul | 3 elements, int64 | 722.7 | 139.9 | 5.17× faster |
| Arguments: index range | 8 × 3, float64 | 2,062.8 | 399.2 | 5.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,620.5 | 507.0 | 5.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,115.5 | 796.0 | 5.17× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,644.0 | 1,091.2 | 5.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,554.0 | 493.5 | 5.17× faster |
| deg2rad | 1,024 elements | 1,733.3 | 334.6 | 5.18× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 482.5 | 5.18× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,793.3 | 1,117.2 | 5.19× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,556.0 | 492.1 | 5.19× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 73,744.7 | 14,183.8 | 5.20× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,533.5 | 487.0 | 5.20× faster |
| clip | 1,024 elements | 2,288.4 | 439.7 | 5.21× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,703.0 | 519.0 | 5.21× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,165.2 | 415.2 | 5.21× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,612.5 | 500.0 | 5.23× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,294.1 | 247.6 | 5.23× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,659.5 | 891.0 | 5.23× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,090.1 | 1,546.4 | 5.23× faster |
| unique: return index | 512 elements | 14,552.2 | 2,781.2 | 5.23× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,101.2 | 1,166.0 | 5.23× faster |
| searchsorted | 3 elements | 866.2 | 165.5 | 5.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,812.5 | 919.0 | 5.24× faster |
| broadcast to | 3 elements | 2,123.2 | 405.4 | 5.24× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,544.0 | 485.0 | 5.24× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 377,731.6 | 71,947.4 | 5.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,877.5 | 1,689.5 | 5.25× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,045.2 | 1,150.4 | 5.25× faster |
| prod | 1,024 elements | 2,359.1 | 448.6 | 5.26× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,429.9 | 460.9 | 5.27× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,876.0 | 1,303.9 | 5.27× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,453.8 | 464.8 | 5.28× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,535.5 | 480.1 | 5.28× faster |
| logical and: int64 / int scalar | 576 elements | 1,876.5 | 355.2 | 5.28× faster |
| logical and: int64 / int scalar first | 576 elements | 1,886.9 | 356.7 | 5.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,565.7 | 674.0 | 5.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,401.4 | 1,209.4 | 5.29× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,113.2 | 1,151.7 | 5.31× faster |
| zeros like: dtype=bool | 8 elements | 1,045.7 | 196.8 | 5.31× faster |
| broadcast to | 1,024 elements | 2,168.6 | 407.8 | 5.32× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 182,146.5 | 34,250.7 | 5.32× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 382,055.2 | 71,821.3 | 5.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,212.8 | 978.6 | 5.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,512.0 | 471.5 | 5.33× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 259,552.9 | 48,570.7 | 5.34× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,996.0 | 934.5 | 5.35× faster |
| Array method: mean | 1,024 elements | 2,281.9 | 426.4 | 5.35× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,585.0 | 482.0 | 5.36× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,633.5 | 491.0 | 5.36× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,645.0 | 492.5 | 5.37× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,667.7 | 1,613.6 | 5.37× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 618.0 | 114.9 | 5.38× faster |
| array | 1,024 elements | 30,285.9 | 5,618.2 | 5.39× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,827.5 | 895.0 | 5.39× faster |
| zeros like: dtype=int | 8 elements | 1,019.0 | 188.8 | 5.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,052.5 | 1,121.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,550.5 | 472.0 | 5.40× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,483.7 | 2,300.9 | 5.43× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 40,466.8 | 7,456.2 | 5.43× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 660.7 | 121.6 | 5.43× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,968.3 | 1,098.2 | 5.43× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,620.9 | 2,135.9 | 5.44× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 643.0 | 118.1 | 5.44× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,641.5 | 485.0 | 5.45× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,093.2 | 1,301.6 | 5.45× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,924.9 | 352.8 | 5.46× faster |
| argsort | 3 elements, non-monotonic | 1,125.1 | 205.7 | 5.47× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,998.6 | 912.5 | 5.48× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,440.5 | 445.5 | 5.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,880.0 | 890.5 | 5.48× faster |
| radians | 1,024 elements | 1,749.1 | 318.8 | 5.49× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 161,121.9 | 29,319.9 | 5.50× faster |
| Output reuse: radians | 512 × 3, float64 | 2,405.6 | 437.7 | 5.50× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,881.0 | 523.8 | 5.50× faster |
| zeros like: dtype=bool | 512 elements | 1,113.1 | 202.3 | 5.50× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 660.6 | 120.0 | 5.50× faster |
| coplanar: integer points | 10,000 elements | 122,925.8 | 22,332.3 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,957.0 | 900.0 | 5.51× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,469.0 | 448.0 | 5.51× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 758.0 | 137.5 | 5.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,568.2 | 828.1 | 5.52× faster |
| Arguments: interp period | 8 elements | 9,083.0 | 1,642.3 | 5.53× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 480,555.4 | 86,304.0 | 5.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,437.5 | 437.5 | 5.57× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 187,012.8 | 33,547.5 | 5.57× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 640.0 | 114.7 | 5.58× faster |
| zeros like: dtype=float | 8 elements | 1,049.4 | 187.8 | 5.59× faster |
| around | 3 elements | 960.6 | 171.9 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,618.5 | 825.5 | 5.59× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,975.5 | 1,065.5 | 5.61× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,556.3 | 989.0 | 5.62× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,566.5 | 990.2 | 5.62× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,891.8 | 1,048.0 | 5.62× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,533.0 | 450.0 | 5.63× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,983.5 | 352.1 | 5.63× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,869.2 | 1,037.7 | 5.66× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,708.7 | 478.8 | 5.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,786.0 | 844.9 | 5.66× faster |
| fabs | 1,024 elements | 1,812.8 | 319.9 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,503.5 | 441.6 | 5.67× faster |
| Output reuse: right shift | 8 × 3, int64 | 645.2 | 113.8 | 5.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 754.5 | 133.0 | 5.67× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,274.5 | 929.0 | 5.68× faster |
| zeros like: dtype=float | 512 elements | 1,254.1 | 220.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,723.5 | 828.0 | 5.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,989.8 | 874.4 | 5.71× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 158,960.7 | 27,837.8 | 5.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,593.3 | 803.6 | 5.72× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,381.5 | 416.5 | 5.72× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,559.8 | 447.4 | 5.72× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,671.3 | 47,421.3 | 5.73× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,918.0 | 1,031.7 | 5.74× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 467,987.1 | 81,580.2 | 5.74× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,820.2 | 1,013.7 | 5.74× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,479.5 | 950.5 | 5.76× faster |
| expand dims | 3 elements | 1,361.0 | 235.9 | 5.77× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,371.2 | 46,978.1 | 5.78× faster |
| expand dims | 1,024 elements | 1,351.8 | 233.5 | 5.79× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,979.7 | 341.7 | 5.79× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,586.4 | 1,136.4 | 5.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,178.9 | 203.3 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,483.0 | 428.1 | 5.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,045.0 | 869.5 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,483.5 | 428.0 | 5.80× faster |
| Output reuse: left shift | 8 × 3, int64 | 640.3 | 110.3 | 5.80× faster |
| zeros like: dtype=int | 512 elements | 1,280.7 | 220.4 | 5.81× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,858.0 | 835.5 | 5.81× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,136.9 | 1,054.4 | 5.82× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,015.4 | 346.2 | 5.82× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,867.1 | 1,007.0 | 5.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,181.4 | 202.5 | 5.84× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,206.0 | 720.5 | 5.84× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 330,983.1 | 56,681.8 | 5.84× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 331,360.7 | 56,660.0 | 5.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,466.0 | 421.0 | 5.86× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,286.5 | 731.5 | 5.86× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 159,788.9 | 27,201.0 | 5.87× faster |
| interp.periodic | 3 elements | 8,626.5 | 1,468.4 | 5.87× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,346.0 | 1,590.5 | 5.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,339.4 | 906.5 | 5.89× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,520.8 | 427.9 | 5.89× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,466.0 | 418.5 | 5.89× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,556.0 | 433.0 | 5.90× faster |
| array split | 1,024 elements | 5,763.0 | 969.4 | 5.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,088.0 | 1,357.5 | 5.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,312.5 | 723.5 | 5.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,283.2 | 718.1 | 5.96× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,044.3 | 845.1 | 5.97× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 317,064.6 | 53,098.7 | 5.97× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,084.2 | 851.2 | 5.97× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 317,075.9 | 52,973.9 | 5.99× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,607.0 | 435.5 | 5.99× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,736.9 | 1,125.1 | 5.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,439.0 | 406.9 | 5.99× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,085.0 | 681.4 | 5.99× faster |
| operator.matmul | 3 elements | 774.1 | 129.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,531.5 | 421.0 | 6.01× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 317,868.6 | 52,857.9 | 6.01× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 317,711.0 | 52,755.0 | 6.02× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,459.0 | 408.0 | 6.03× faster |
| Output reuse: stack | 512 × 3, float64 | 7,094.7 | 1,177.1 | 6.03× faster |
| in-place bitwise xor | 3 elements | 851.5 | 141.1 | 6.03× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,740.0 | 1,116.3 | 6.04× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 782.0 | 129.5 | 6.04× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,651.5 | 438.5 | 6.05× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,442.3 | 569.3 | 6.05× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,541.0 | 420.0 | 6.05× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,643.9 | 437.0 | 6.05× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,655.0 | 438.5 | 6.06× faster |
| isclose | 1,024 elements | 16,987.7 | 2,805.2 | 6.06× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,415.0 | 398.5 | 6.06× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,691.7 | 1,103.3 | 6.07× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,136.0 | 1,341.0 | 6.07× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,431.5 | 400.5 | 6.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,712.3 | 1,105.0 | 6.07× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,699.6 | 937.6 | 6.08× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,669.4 | 602.9 | 6.09× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,724.5 | 446.5 | 6.10× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,552.1 | 3,039.2 | 6.10× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,678.5 | 438.5 | 6.11× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,333.2 | 1,035.9 | 6.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,501.5 | 409.0 | 6.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,788.5 | 781.6 | 6.13× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 471,106.0 | 76,809.3 | 6.13× faster |
| diagflat | 32 elements | 4,593.7 | 748.9 | 6.13× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,493.6 | 406.5 | 6.13× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,704.0 | 440.5 | 6.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,456.5 | 399.9 | 6.14× faster |
| inner | 3 elements | 756.9 | 123.2 | 6.14× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,663.1 | 921.7 | 6.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,677.5 | 435.5 | 6.15× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,656.5 | 431.6 | 6.16× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,144.0 | 3,270.6 | 6.16× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,400.5 | 389.5 | 6.16× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,542.0 | 412.0 | 6.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,675.0 | 433.5 | 6.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,398.0 | 388.5 | 6.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,406.6 | 550.7 | 6.19× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,604.5 | 421.0 | 6.19× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,416.5 | 390.5 | 6.19× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,512.5 | 1,531.5 | 6.21× faster |
| meshgrid | two 3-element vectors | 10,261.8 | 1,649.8 | 6.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,602.0 | 1,061.0 | 6.22× faster |
| split | 3 elements | 5,575.4 | 894.6 | 6.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,057.6 | 1,292.5 | 6.23× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,133.5 | 342.0 | 6.24× faster |
| Array method: sum | 3 elements | 567.7 | 90.9 | 6.24× faster |
| split | 1,024 elements | 6,404.5 | 1,025.6 | 6.24× faster |
| in-place bitwise or | 3 elements | 887.5 | 142.0 | 6.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,423.0 | 387.5 | 6.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,006.5 | 1,280.0 | 6.26× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,244.7 | 518.2 | 6.26× faster |
| in-place right shift | 3 elements | 893.5 | 142.5 | 6.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,434.5 | 1,345.1 | 6.27× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,464.5 | 391.5 | 6.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,628.5 | 417.1 | 6.30× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,623.0 | 257.3 | 6.31× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,487.5 | 1,028.5 | 6.31× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,826.0 | 764.0 | 6.32× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,764.5 | 437.5 | 6.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,277.0 | 1,309.0 | 6.32× faster |
| hstack | 3 elements | 1,172.0 | 185.3 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,433.9 | 1,332.5 | 6.33× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,905.8 | 774.6 | 6.33× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,963.5 | 1,256.9 | 6.34× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,974.5 | 942.7 | 6.34× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,680.8 | 422.9 | 6.34× faster |
| 2D vector cross product | pre-existing rows | 444.2 | 70.0 | 6.34× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 468,018.3 | 73,701.2 | 6.35× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,844.3 | 1,076.6 | 6.36× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,591.0 | 406.5 | 6.37× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,943.5 | 1,245.5 | 6.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,312.0 | 1,301.5 | 6.39× faster |
| remainder | 1,024 elements | 8,039.6 | 1,255.4 | 6.40× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,656.5 | 414.5 | 6.41× faster |
| in-place bitwise and | 3 elements | 905.5 | 141.0 | 6.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,598.5 | 404.4 | 6.43× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,116.6 | 640.3 | 6.43× faster |
| in-place left shift | 3 elements | 913.5 | 142.0 | 6.43× faster |
| mod | 1,024 elements | 8,083.2 | 1,255.1 | 6.44× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,380.4 | 1,921.4 | 6.44× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,717.1 | 420.3 | 6.47× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,001.4 | 309.3 | 6.47× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,021.1 | 930.0 | 6.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,007.9 | 926.4 | 6.49× faster |
| argmax | 3 elements | 927.7 | 143.0 | 6.49× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,389.9 | 522.5 | 6.49× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,123.8 | 943.9 | 6.49× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 4,925.8 | 758.8 | 6.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,790.0 | 583.5 | 6.50× faster |
| argmin | 3 elements | 931.7 | 143.4 | 6.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,622.5 | 403.4 | 6.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,850.5 | 592.0 | 6.50× faster |
| in-place mod | 3 elements | 912.0 | 140.0 | 6.51× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,245.5 | 1,111.5 | 6.52× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 351,933.6 | 53,978.7 | 6.52× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 353,576.1 | 54,230.6 | 6.52× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,385.0 | 365.5 | 6.53× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,067.0 | 1,234.8 | 6.53× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,920.9 | 1,210.4 | 6.54× faster |
| array split | 3 elements | 5,075.1 | 775.0 | 6.55× faster |
| ones like | 3 elements | 1,055.5 | 160.5 | 6.58× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,745.5 | 265.1 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,360.5 | 358.0 | 6.59× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,854.6 | 431.7 | 6.61× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,599.5 | 391.0 | 6.65× faster |
| Array method: mean | 3 elements | 1,936.1 | 290.6 | 6.66× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,373.5 | 355.5 | 6.68× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 5,980.7 | 895.4 | 6.68× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,623.0 | 392.5 | 6.68× faster |
| ptp | 3 elements | 2,031.7 | 303.9 | 6.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,123.0 | 1,065.0 | 6.69× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,525.1 | 227.5 | 6.70× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,955.7 | 440.9 | 6.70× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,135.9 | 1,809.3 | 6.71× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,963.2 | 1,185.7 | 6.72× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 57,424.0 | 8,524.9 | 6.74× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,639.0 | 391.0 | 6.75× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,787.3 | 1,890.7 | 6.76× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,980.1 | 1,178.2 | 6.77× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,521.0 | 370.5 | 6.80× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,399.0 | 499.3 | 6.81× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,563.7 | 670.0 | 6.81× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,342.0 | 490.4 | 6.81× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,071.7 | 1,770.6 | 6.82× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,201.8 | 1,055.3 | 6.82× faster |
| tile | 1,024 elements | 2,966.0 | 433.9 | 6.84× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,534.2 | 954.9 | 6.84× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 25,904.1 | 3,779.6 | 6.85× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,096.7 | 1,035.1 | 6.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,583.5 | 1,688.5 | 6.86× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,700.4 | 827.9 | 6.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,125.5 | 598.5 | 6.89× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,529.6 | 9,786.9 | 6.90× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,651.5 | 818.6 | 6.90× faster |
| zeros like | 1,024 elements | 1,228.3 | 177.8 | 6.91× faster |
| linspace | 1,024 elements | 5,197.9 | 751.7 | 6.91× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,081.5 | 1,743.9 | 6.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,616.0 | 521.5 | 6.93× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 167,940.5 | 24,209.0 | 6.94× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,071.5 | 441.0 | 6.97× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,010.5 | 575.6 | 6.97× faster |
| Output reuse: all | 512 × 3, float64 | 8,281.8 | 1,182.5 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,640.0 | 376.0 | 7.02× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,094.4 | 582.5 | 7.03× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 168,368.2 | 23,932.0 | 7.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,009.0 | 994.9 | 7.04× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,105.1 | 1,717.8 | 7.05× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,714.0 | 810.0 | 7.05× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,383.8 | 9,685.2 | 7.06× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 740.6 | 104.1 | 7.11× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,443.5 | 202.9 | 7.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,270.0 | 319.0 | 7.12× faster |
| Output reuse: take | 512 × 3, float64 | 3,555.0 | 497.9 | 7.14× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,658.3 | 930.4 | 7.16× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,951.8 | 272.5 | 7.16× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,274.5 | 317.5 | 7.16× faster |
| Output reuse: amin | 512 × 3, float64 | 18,809.2 | 2,624.8 | 7.17× faster |
| round | 3 elements | 916.4 | 127.6 | 7.18× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 173,238.9 | 24,110.1 | 7.19× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,853.0 | 813.5 | 7.20× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,512.2 | 209.6 | 7.22× faster |
| indices | 2 × 2 | 2,287.2 | 316.7 | 7.22× faster |
| sum | 1,024 elements | 1,589.5 | 220.0 | 7.22× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,397.5 | 331.5 | 7.23× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,219.7 | 997.6 | 7.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,544.0 | 349.9 | 7.27× faster |
| allclose | 1,024 elements | 19,091.8 | 2,617.8 | 7.29× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,680.6 | 914.4 | 7.31× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,512.5 | 480.5 | 7.31× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 178,335.0 | 24,383.3 | 7.31× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,489.0 | 473.4 | 7.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,763.0 | 2,408.5 | 7.38× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 715.3 | 96.9 | 7.38× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 178,833.8 | 24,218.5 | 7.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,349.5 | 722.5 | 7.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,060.0 | 413.0 | 7.41× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,185.6 | 968.4 | 7.42× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,674.3 | 1,032.4 | 7.43× faster |
| cumsum | 3 elements | 1,377.2 | 184.8 | 7.45× faster |
| ones | 3 elements | 764.4 | 102.5 | 7.46× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,691.1 | 1,030.9 | 7.46× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 2,882.9 | 386.2 | 7.47× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,323.5 | 311.0 | 7.47× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 724.9 | 97.0 | 7.47× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,365.8 | 584.0 | 7.48× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,121.3 | 1,618.4 | 7.49× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 718.6 | 95.7 | 7.51× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 721.9 | 96.0 | 7.52× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,685.7 | 887.5 | 7.53× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,758.7 | 233.1 | 7.54× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,678.5 | 355.0 | 7.55× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 733.0 | 97.1 | 7.55× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,876.8 | 8,196.2 | 7.55× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,174.6 | 551.5 | 7.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,201.5 | 686.5 | 7.58× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,403.0 | 317.0 | 7.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,042.0 | 533.0 | 7.58× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,547.5 | 861.3 | 7.60× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 172,646.0 | 22,685.9 | 7.61× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,647.1 | 873.1 | 7.61× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 25,319.7 | 3,325.2 | 7.61× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,070.9 | 1,582.1 | 7.63× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,477.6 | 324.4 | 7.64× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,149.4 | 936.0 | 7.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,525.0 | 330.5 | 7.64× faster |
| 3D vector dot product | pre-existing rows | 536.1 | 70.1 | 7.65× faster |
| dot | 3 elements | 533.3 | 69.7 | 7.65× faster |
| Output reuse: round | 8 × 3, float64 | 885.6 | 115.7 | 7.65× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,913.0 | 380.4 | 7.66× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,356.5 | 307.5 | 7.66× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,155.7 | 542.2 | 7.66× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,944.0 | 383.5 | 7.68× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,442.5 | 317.0 | 7.70× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 749.2 | 97.0 | 7.72× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,285.0 | 295.5 | 7.73× faster |
| 2D vector dot product | pre-existing rows | 535.0 | 69.2 | 7.73× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,023.5 | 391.0 | 7.73× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,416.0 | 312.0 | 7.74× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,326.5 | 429.3 | 7.75× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 63,174.0 | 8,146.5 | 7.75× faster |
| var | 1,024 elements | 10,206.3 | 1,314.9 | 7.76× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,726.7 | 222.1 | 7.77× faster |
| random.uniform | 3 elements | 1,753.4 | 225.2 | 7.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,923.1 | 1,012.3 | 7.83× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,732.5 | 2,770.5 | 7.84× faster |
| squared length | 16,384 values, stepped bool | 5,894.6 | 751.2 | 7.85× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,795.1 | 3,286.8 | 7.85× faster |
| std | 1,024 elements | 10,714.0 | 1,363.4 | 7.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,686.5 | 595.1 | 7.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,732.0 | 346.0 | 7.90× faster |
| isneginf | 3 elements | 1,271.1 | 160.8 | 7.91× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,265.0 | 286.5 | 7.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,288.0 | 668.5 | 7.91× faster |
| clip | 3 elements | 1,734.5 | 218.9 | 7.93× faster |
| Output reuse: std | 512 × 3, float64 | 29,283.3 | 3,693.0 | 7.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,394.0 | 1,940.0 | 7.94× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 404,991.9 | 50,876.0 | 7.96× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,993.3 | 250.2 | 7.97× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,952.0 | 369.4 | 7.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,562.0 | 320.5 | 7.99× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 308,466.9 | 38,280.0 | 8.06× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 308,526.8 | 38,280.8 | 8.06× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,470.9 | 306.5 | 8.06× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 308,450.8 | 38,225.6 | 8.07× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,633.8 | 1,068.4 | 8.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,843.0 | 351.0 | 8.10× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,071.0 | 255.5 | 8.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,846.0 | 596.5 | 8.12× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 312,281.3 | 38,342.3 | 8.14× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,421.2 | 174.4 | 8.15× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,309.5 | 404.1 | 8.19× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,190.0 | 630.6 | 8.23× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 293,161.3 | 35,590.5 | 8.24× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,910.1 | 231.8 | 8.24× faster |
| linalg.det | 3 × 3 | 2,178.5 | 264.3 | 8.24× faster |
| Arguments: std ddof | 512 × 3, float64 | 28,887.6 | 3,504.6 | 8.24× faster |
| diagflat | 3 elements | 3,558.6 | 431.7 | 8.24× faster |
| linspace: dtype=int64 | 8 samples | 5,457.7 | 661.9 | 8.24× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,871.6 | 226.5 | 8.26× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,380.1 | 166.5 | 8.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,918.5 | 352.0 | 8.29× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,539.0 | 3,437.5 | 8.30× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 860.8 | 103.4 | 8.33× faster |
| zeros like | 3 elements | 914.0 | 109.7 | 8.33× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,835.9 | 700.5 | 8.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,151.9 | 1,814.3 | 8.35× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,148.0 | 3,489.8 | 8.35× faster |
| Output reuse: sum | 8 × 3, float64 | 1,851.0 | 221.5 | 8.36× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,220.5 | 385.0 | 8.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,481.5 | 296.5 | 8.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,232.4 | 386.0 | 8.37× faster |
| Arguments: std correction | 512 × 3, float64 | 29,040.8 | 3,459.3 | 8.40× faster |
| Output reuse: amax | 512 × 3, float64 | 18,814.7 | 2,239.8 | 8.40× faster |
| determinant | 3 × 3 | 2,275.1 | 269.9 | 8.43× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,900.2 | 698.9 | 8.44× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,680.5 | 317.5 | 8.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,344.0 | 277.5 | 8.45× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,573.0 | 304.5 | 8.45× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,171.1 | 256.6 | 8.46× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,534.0 | 299.4 | 8.46× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,213.2 | 729.9 | 8.51× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,384.1 | 162.6 | 8.51× faster |
| operator.divmod | 1,024 elements | 10,201.8 | 1,195.9 | 8.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,745.0 | 554.5 | 8.56× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,324.5 | 3,076.4 | 8.56× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,360.0 | 275.6 | 8.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,197.0 | 256.2 | 8.57× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 733,523.9 | 85,425.0 | 8.59× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 731,919.6 | 85,152.2 | 8.60× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,619.4 | 1,233.9 | 8.61× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,807.4 | 558.5 | 8.61× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,934.9 | 2,314.3 | 8.61× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 351,371.0 | 40,714.7 | 8.63× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,399.0 | 277.9 | 8.63× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 351,384.8 | 40,703.0 | 8.63× faster |
| integer divmod | 1,024 elements, int64 | 10,179.6 | 1,178.1 | 8.64× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,309.9 | 728.3 | 8.66× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,393.4 | 275.5 | 8.69× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,056.5 | 351.5 | 8.70× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 348,121.4 | 40,020.0 | 8.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,871.5 | 560.0 | 8.70× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 461,942.7 | 53,080.8 | 8.70× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,980.5 | 342.0 | 8.72× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,355.0 | 270.0 | 8.72× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,973.2 | 2,277.2 | 8.77× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,601.0 | 296.5 | 8.77× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 465,208.2 | 53,020.7 | 8.77× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 351,506.7 | 40,052.5 | 8.78× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,598.5 | 295.5 | 8.79× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,816.8 | 546.9 | 8.81× faster |
| mean | 1,024 elements | 2,655.6 | 301.5 | 8.81× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,637.0 | 298.5 | 8.83× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,617.3 | 1,199.7 | 8.85× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,992.0 | 336.4 | 8.89× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,546.2 | 173.3 | 8.92× faster |
| cumprod | 3 elements | 1,234.4 | 138.2 | 8.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,262.5 | 587.5 | 8.96× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,740.5 | 529.0 | 8.96× faster |
| unique: return index | 8 elements | 4,571.6 | 510.1 | 8.96× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,762.2 | 1,199.2 | 8.97× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,379.5 | 265.0 | 8.98× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,340.5 | 260.5 | 8.98× faster |
| squared length | 3 elements | 578.6 | 64.3 | 9.00× faster |
| Output reuse: var | 512 × 3, float64 | 28,389.3 | 3,146.4 | 9.02× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 462,520.5 | 51,228.5 | 9.03× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,694.5 | 517.6 | 9.07× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,443.6 | 930.9 | 9.07× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 332,128.5 | 36,594.8 | 9.08× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,752.4 | 1,184.5 | 9.08× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,665.3 | 36,410.7 | 9.11× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 465,724.5 | 51,127.2 | 9.11× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,412.0 | 264.5 | 9.12× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,800.2 | 1,183.3 | 9.13× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,599.0 | 284.6 | 9.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,532.5 | 605.0 | 9.14× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 735,654.9 | 80,379.7 | 9.15× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 735,628.1 | 80,197.2 | 9.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,261.5 | 354.0 | 9.21× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,752.9 | 1,166.1 | 9.22× faster |
| Output reuse: prod | 8 × 3, float64 | 1,743.0 | 188.7 | 9.24× faster |
| 2D vector squared length | pre-existing rows | 593.5 | 64.3 | 9.24× faster |
| prod | 3 elements | 1,284.5 | 138.7 | 9.26× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,459.0 | 265.4 | 9.26× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,624.9 | 605.3 | 9.29× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 329,838.1 | 35,426.9 | 9.31× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 329,828.5 | 35,416.0 | 9.31× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 329,861.0 | 35,305.5 | 9.34× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 330,015.6 | 35,321.2 | 9.34× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,260.4 | 3,342.0 | 9.35× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,447.6 | 261.5 | 9.36× faster |
| Output reuse: amin | 8 × 3, float64 | 2,007.4 | 214.3 | 9.37× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,546.4 | 3,045.3 | 9.37× faster |
| linspace: dtype=float64 | 8 samples | 4,825.9 | 514.8 | 9.37× faster |
| Arguments: var correction | 512 × 3, float64 | 28,111.2 | 2,984.9 | 9.42× faster |
| Output reuse: amax | 8 × 3, float64 | 1,975.4 | 209.3 | 9.44× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,640.4 | 279.4 | 9.45× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 463,644.0 | 48,960.8 | 9.47× faster |
| linspace: dtype=bool | 8 samples | 5,111.3 | 539.5 | 9.48× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,641.6 | 278.5 | 9.48× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,484.1 | 576.0 | 9.52× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,472.0 | 259.5 | 9.52× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,721.8 | 600.3 | 9.53× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,352.9 | 561.2 | 9.54× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,070.1 | 2,940.8 | 9.54× faster |
| any | 3 elements | 1,787.0 | 186.8 | 9.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,251.2 | 235.2 | 9.57× faster |
| Output reuse: all | 8 × 3, float64 | 1,822.0 | 190.2 | 9.58× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,190.9 | 228.6 | 9.58× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,277.0 | 2,948.0 | 9.59× faster |
| 3D vector squared length | pre-existing rows | 616.2 | 64.1 | 9.61× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,309.0 | 240.0 | 9.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,313.5 | 240.0 | 9.64× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 466,982.0 | 48,232.0 | 9.68× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,876.6 | 297.1 | 9.68× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,854.2 | 191.4 | 9.69× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,394.7 | 143.7 | 9.71× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 368,576.3 | 37,720.6 | 9.77× faster |
| Arguments: unique options | 512 elements | 30,716.1 | 3,130.7 | 9.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 370,092.2 | 37,674.5 | 9.82× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,727.7 | 175.9 | 9.82× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 369,914.9 | 37,625.9 | 9.83× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,338.3 | 235.6 | 9.92× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,825.2 | 183.7 | 9.93× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 379,060.9 | 38,093.8 | 9.95× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,718.4 | 41,549.8 | 9.96× faster |
| linspace: endpoint=False | 8 samples | 3,885.9 | 389.9 | 9.97× faster |
| Output reuse: clip | 8 × 3, float64 | 1,712.7 | 171.8 | 9.97× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 381,145.1 | 38,183.7 | 9.98× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 672.2 | 67.3 | 9.98× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,808.3 | 41,384.9 | 10.00× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 381,459.5 | 38,112.7 | 10.01× faster |
| Output reuse: take | 8 × 3, float64 | 1,443.5 | 143.8 | 10.04× faster |
| Output reuse: any | 8 × 3, float64 | 1,831.9 | 182.2 | 10.05× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 382,211.6 | 37,979.0 | 10.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,899.6 | 288.0 | 10.07× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,781.3 | 474.3 | 10.08× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 732,204.0 | 72,373.0 | 10.12× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 382,272.0 | 37,658.3 | 10.15× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 733,811.5 | 72,277.6 | 10.15× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,947.7 | 191.7 | 10.16× faster |
| Output reuse: prod | 512 × 3, float64 | 8,562.5 | 841.8 | 10.17× faster |
| isposinf | 3 elements | 1,621.2 | 156.9 | 10.33× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 697.5 | 67.4 | 10.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,251.1 | 310.5 | 10.47× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,676.0 | 346.3 | 10.61× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,291.6 | 215.8 | 10.62× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,940.1 | 38,416.5 | 10.78× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,754.7 | 38,389.2 | 10.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,084.5 | 1,121.0 | 10.78× faster |
| linspace: retstep=True | 8 samples | 4,513.2 | 416.1 | 10.85× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,716.8 | 342.7 | 10.85× faster |
| any | 1,024 elements | 2,117.4 | 192.0 | 11.03× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,990.7 | 805.3 | 11.16× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,194.8 | 106.1 | 11.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,174.5 | 1,075.5 | 11.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,010.0 | 1,060.0 | 11.33× faster |
| Array method: all | 3 elements | 1,047.1 | 92.2 | 11.36× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,320.5 | 32,544.4 | 11.44× faster |
| linspace: array endpoints, axis=1 | 512 samples | 22,506.1 | 1,966.0 | 11.45× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 5,983.9 | 520.4 | 11.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,159.6 | 1,305.2 | 11.61× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 376,376.4 | 32,382.8 | 11.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,134.0 | 1,294.1 | 11.69× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,862.6 | 244.7 | 11.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,922.5 | 1,011.4 | 11.79× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,787.7 | 235.2 | 11.85× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,851.9 | 26,880.9 | 11.86× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,729.6 | 26,843.1 | 11.87× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,330.4 | 34,312.5 | 12.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,128.8 | 1,498.0 | 12.10× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,958.6 | 26,286.3 | 12.13× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,491.2 | 34,152.7 | 12.14× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,710.0 | 386.5 | 12.19× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 318,957.6 | 26,088.7 | 12.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,168.0 | 1,072.0 | 12.28× faster |
| integer mod | 1,024 elements, int64 | 8,358.1 | 678.0 | 12.33× faster |
| integer remainder | 1,024 elements, int64 | 8,362.7 | 678.2 | 12.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,161.5 | 1,067.0 | 12.33× faster |
| random.seed | seed value | 1,384.9 | 111.7 | 12.40× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,971.4 | 640.0 | 12.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 346,363.3 | 27,803.4 | 12.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,780.5 | 382.0 | 12.51× faster |
| argwhere | 3 elements | 1,823.5 | 145.4 | 12.54× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,704.7 | 215.3 | 12.56× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 345,437.5 | 27,490.4 | 12.57× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 346,139.8 | 27,446.2 | 12.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,251.0 | 1,050.0 | 12.62× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 347,042.3 | 27,478.9 | 12.63× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 346,906.4 | 27,454.1 | 12.64× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 346,537.1 | 27,352.1 | 12.67× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 348,078.8 | 27,419.7 | 12.69× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 347,715.5 | 27,362.7 | 12.71× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,686.3 | 132.4 | 12.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,129.0 | 1,029.0 | 12.76× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,493.4 | 661.7 | 12.84× faster |
| sum | 3 elements | 1,302.8 | 101.3 | 12.86× faster |
| tile | 3 elements | 2,363.3 | 183.7 | 12.86× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,591.3 | 28,937.2 | 12.88× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 650,162.6 | 50,272.0 | 12.93× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,391.1 | 4,664.5 | 12.95× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,815.2 | 217.3 | 12.95× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,805.7 | 215.7 | 13.01× faster |
| linalg.norm | 3 elements | 1,039.3 | 79.6 | 13.05× faster |
| amin | 3 elements | 1,282.8 | 98.3 | 13.05× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 376,394.7 | 28,829.8 | 13.06× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 656,408.3 | 50,277.3 | 13.06× faster |
| integer floor divide | 1,024 elements, int64 | 8,306.4 | 633.1 | 13.12× faster |
| 3D vector length (norm) | pre-existing rows | 1,053.4 | 80.0 | 13.17× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,507.0 | 4,589.5 | 13.18× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,747.9 | 1,192.6 | 13.20× faster |
| amax | 3 elements | 1,268.8 | 96.0 | 13.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,628.0 | 350.0 | 13.22× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 372,725.4 | 28,183.9 | 13.22× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,065.0 | 2,116.5 | 13.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,672.0 | 351.5 | 13.29× faster |
| mean | 3 elements | 2,308.3 | 173.6 | 13.30× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,402.7 | 4,598.1 | 13.35× faster |
| operator.floordiv | 1,024 elements | 8,297.1 | 620.5 | 13.37× faster |
| 2D vector length (norm) | pre-existing rows | 1,046.6 | 78.2 | 13.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,153.0 | 4,694.5 | 13.45× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 376,644.5 | 27,926.1 | 13.49× faster |
| distance | 3 elements | 1,536.9 | 113.7 | 13.51× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,566.5 | 4,555.4 | 13.52× faster |
| unique: axis=0, return counts | 512 × 2 | 194,590.4 | 14,312.6 | 13.60× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,483.2 | 1,505.2 | 13.61× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,812.8 | 2,704.9 | 13.61× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,285.1 | 4,636.5 | 13.65× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,706.0 | 344.0 | 13.68× faster |
| 3D vector squared distance | pre-existing rows | 1,019.2 | 74.3 | 13.73× faster |
| 2D vector distance | pre-existing rows | 1,554.4 | 113.2 | 13.73× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,996.2 | 218.2 | 13.73× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,129.0 | 4,669.8 | 13.73× faster |
| 3D vector distance | pre-existing rows | 1,570.1 | 113.7 | 13.81× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 178,528.1 | 12,914.7 | 13.82× faster |
| roll | 1,024 elements | 6,596.6 | 473.0 | 13.95× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,432.5 | 4,597.1 | 14.02× faster |
| squared distance | 3 elements | 1,022.0 | 72.9 | 14.03× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,234.2 | 866.5 | 14.12× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,162.5 | 1,847.0 | 14.16× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,837.2 | 19,247.8 | 14.17× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,542.1 | 108.5 | 14.21× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 649,910.5 | 45,588.4 | 14.26× faster |
| 2D vector squared distance | pre-existing rows | 1,030.2 | 72.0 | 14.30× faster |
| unravel index | 1,024 elements | 15,480.6 | 1,082.0 | 14.31× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,815.9 | 1,384.9 | 14.31× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 650,491.1 | 45,427.7 | 14.32× faster |
| unique: axis=0, return index | 512 × 2 | 205,884.1 | 14,307.8 | 14.39× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 652,177.8 | 45,090.0 | 14.46× faster |
| random.randint | 3 elements | 4,117.6 | 284.3 | 14.49× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 658,364.3 | 45,408.2 | 14.50× faster |
| Output reuse: any | 512 × 3, float64 | 7,465.9 | 512.3 | 14.57× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,933.7 | 1,364.4 | 14.61× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,825.8 | 4,348.7 | 14.68× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,183.3 | 4,312.5 | 14.88× faster |
| normalize | 3 elements | 1,699.0 | 114.0 | 14.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,318.0 | 756.5 | 14.96× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,495.7 | 166.3 | 15.01× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,473.0 | 763.0 | 15.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,637.0 | 773.5 | 15.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,621.5 | 770.0 | 15.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,580.0 | 300.5 | 15.24× faster |
| 3D vector normalization | pre-existing rows | 1,759.9 | 114.2 | 15.41× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 227,493.7 | 14,701.0 | 15.47× faster |
| all | 3 elements | 1,741.9 | 111.6 | 15.61× faster |
| 2D vector normalization | pre-existing rows | 1,764.4 | 112.8 | 15.64× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,457.8 | 4,339.7 | 15.77× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,338.0 | 780.0 | 15.82× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,860.5 | 1,816.5 | 15.89× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,836.0 | 1,811.5 | 15.92× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,281.4 | 4,323.8 | 16.02× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,020.8 | 188.1 | 16.06× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 327,636.6 | 20,355.2 | 16.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,342.0 | 764.5 | 16.14× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 328,305.4 | 20,298.5 | 16.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,109.5 | 933.9 | 16.18× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 328,413.2 | 20,235.7 | 16.23× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,703.6 | 165.8 | 16.31× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,924.8 | 300.2 | 16.41× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 331,337.1 | 20,178.2 | 16.42× faster |
| sum | 128 values, packed bool | 2,039.5 | 124.1 | 16.43× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,139.6 | 921.4 | 16.43× faster |
| linspace | 3 elements | 4,048.4 | 245.8 | 16.47× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,050.5 | 366.0 | 16.53× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,886.2 | 295.0 | 16.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,303.5 | 736.0 | 16.72× faster |
| nansum | 1,024 elements, finite/NaN | 7,210.8 | 428.0 | 16.85× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 333,510.8 | 19,732.1 | 16.90× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 332,860.4 | 19,649.2 | 16.94× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 332,654.1 | 19,636.7 | 16.94× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 333,428.5 | 19,590.6 | 17.02× faster |
| Output reuse: mean | 8 × 3, float64 | 3,782.7 | 221.6 | 17.07× faster |
| roll | 3 elements | 5,775.8 | 338.1 | 17.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,874.5 | 343.0 | 17.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,380.0 | 720.0 | 17.20× faster |
| nanmax | 3 elements, finite/NaN | 2,392.1 | 134.7 | 17.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,584.6 | 199.9 | 17.93× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.2 | 199.4 | 18.06× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,317.9 | 787.2 | 18.19× faster |
| unique: return counts | 8 elements | 8,432.3 | 462.7 | 18.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,903.5 | 322.5 | 18.31× faster |
| nanmin | 3 elements, finite/NaN | 2,446.9 | 133.1 | 18.38× faster |
| unique | 1,024 elements | 10,005.7 | 539.7 | 18.54× faster |
| Output reuse: var | 8 × 3, float64 | 9,453.5 | 509.3 | 18.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,809.5 | 200.4 | 19.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,762.4 | 302.6 | 19.05× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,071.8 | 264.5 | 19.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,546.0 | 543.5 | 19.40× faster |
| allclose | 16 × 16, strided float64, broadcast column | 21,339.6 | 1,080.2 | 19.75× faster |
| Output reuse: std | 8 × 3, float64 | 9,986.2 | 497.1 | 20.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,491.0 | 517.5 | 20.27× faster |
| Arguments: unique equal nan | 8 elements | 8,111.5 | 399.6 | 20.30× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,023.0 | 533.5 | 20.66× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,946.3 | 2,892.2 | 21.07× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,616.6 | 455.1 | 21.13× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,579.9 | 2,893.1 | 21.28× faster |
| sum | 16,384 values, packed bool | 9,582.6 | 444.1 | 21.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,815.4 | 222.8 | 21.61× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 32,138.0 | 1,483.2 | 21.67× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,720.8 | 2,843.3 | 21.71× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,611.3 | 212.3 | 21.72× faster |
| isclose | 16 × 16, strided int64, broadcast column | 20,231.0 | 927.0 | 21.82× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,304.5 | 1,113.0 | 21.84× faster |
| isclose | 16 × 16, strided float64, broadcast column | 19,504.0 | 884.7 | 22.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,963.5 | 494.5 | 22.17× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,273.9 | 2,805.6 | 22.20× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,986.5 | 1,104.0 | 22.63× faster |
| Array protocol: contains | 3 int64 elements | 1,491.9 | 65.9 | 22.64× faster |
| Arguments: var correction | 8 × 3, float64 | 9,485.3 | 403.3 | 23.52× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,701.1 | 746.7 | 23.70× faster |
| nansum | 3 elements, finite/NaN | 3,468.4 | 140.8 | 24.64× faster |
| coplanar: integer points | 576 elements | 33,268.6 | 1,342.0 | 24.79× faster |
| Arguments: unique options | 8 elements | 16,812.9 | 669.1 | 25.13× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,052.0 | 471.5 | 25.56× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,198.8 | 398.7 | 25.58× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,036.0 | 459.4 | 26.20× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,522.9 | 353.4 | 26.95× faster |
| Arguments: std correction | 8 × 3, float64 | 9,872.7 | 365.0 | 27.05× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,420.1 | 2,121.0 | 27.07× faster |
| in-place mod | 1,024 elements | 9,036.0 | 332.0 | 27.22× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,772.0 | 2,119.0 | 27.26× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,571.5 | 494.5 | 27.44× faster |
| isclose | 3 elements | 13,409.5 | 484.5 | 27.68× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,368.2 | 2,076.8 | 28.10× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,018.4 | 354.5 | 28.26× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,044.5 | 2,054.9 | 28.73× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,708.0 | 474.0 | 28.92× faster |
| unique: return counts | 512 elements | 12,118.5 | 394.3 | 30.74× faster |
| unique | 3 elements | 7,408.9 | 227.3 | 32.60× faster |
| allclose | 3 elements | 14,975.8 | 343.7 | 43.57× faster |
| std | 3 elements | 9,055.4 | 201.9 | 44.84× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 119,908.6 | 2,436.0 | 49.22× faster |
| unique: axis=0, return index | 8 × 2 | 31,883.1 | 624.2 | 51.08× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 40,674.3 | 754.4 | 53.92× faster |
| var | 3 elements | 8,539.8 | 157.7 | 54.17× faster |
| unique: axis=0, return counts | 8 × 2 | 38,518.9 | 644.8 | 59.74× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,184.6 | 853.1 | 60.00× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 30,064.7 | 250.0 | 120.28× faster |
| cross | 3 elements | 14,310.8 | 118.2 | 121.04× faster |
| 3D vector cross product | pre-existing rows | 14,587.8 | 118.3 | 123.32× faster |
| Array protocol: repr | 3 int64 elements | 19,614.1 | 99.7 | 196.81× faster |
| coplanar | 4 points | 20,583.9 | 69.5 | 296.11× faster |
| coplanar | 1,024 points | 1,118,304.6 | 1,700.8 | 657.53× faster |
| get vector math | Python setting | — | 57.5 | — |
| set vector math | Python setting | — | 54.7 | — |
| vector math | Python setting | — | 1,063.4 | — |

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
