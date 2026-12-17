# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-16 17:30 MST on **fluffy**

**4250 benchmark measurements** · **2125 NumPy comparisons**

nvarray faster than NumPy: **2102/2125**
Median nvarray vs NumPy: **2.75× faster** · Average nvarray vs NumPy: **4.38× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 372.0 | 574.5 | 1.54× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 433.5 | 581.0 | 1.34× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 430.0 | 566.5 | 1.32× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,051.5 | 6,607.1 | 1.31× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,092.0 | 6,532.6 | 1.28× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 419.5 | 532.0 | 1.27× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 342.5 | 402.5 | 1.18× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 343.5 | 403.5 | 1.17× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 349.5 | 395.0 | 1.13× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 347.5 | 391.0 | 1.13× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 343.5 | 382.5 | 1.11× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 347.5 | 371.5 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 70.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.0 | 71.0 | 1.04× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,002.5 | 5,142.0 | 1.03× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 6,379.1 | 6,537.1 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 67.0 | 68.5 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 68.0 | 69.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 56.4 | 57.1 | 1.01× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,701.1 | 5,732.1 | 1.01× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 6,390.6 | 6,404.6 | 1.00× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 8,682.6 | 8,699.1 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Column-major output: floor | 128 × 256, float64, transposed | 5,703.1 | 5,700.5 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 56.4 | 56.3 | 1.00× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,705.1 | 5,692.6 | 1.00× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,794.6 | 10,692.6 | 1.01× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,724.1 | 8,624.6 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,912.6 | 73,048.1 | 1.01× faster |
| Array method: tolist | 3 elements | 135.0 | 133.2 | 1.01× faster |
| Array method: tolist | 1,024 elements | 17,270.1 | 16,945.1 | 1.02× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,816.0 | 5,695.0 | 1.02× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,836.1 | 8,615.6 | 1.03× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,538.1 | 6,349.6 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 222.7 | 215.5 | 1.03× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,923.1 | 8,634.1 | 1.03× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,355.1 | 6,127.1 | 1.04× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,682.6 | 8,363.6 | 1.04× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,673.6 | 8,335.1 | 1.04× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,417.1 | 6,149.1 | 1.04× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,720.1 | 8,318.6 | 1.05× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,431.1 | 6,132.1 | 1.05× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,942.5 | 5,636.5 | 1.05× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,881.6 | 8,354.1 | 1.06× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,809.1 | 11,089.6 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,434.8 | 82,696.7 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,213.0 | 1,098.7 | 1.10× faster |
| Array method: reshape | 1,024 elements | 173.2 | 156.8 | 1.10× faster |
| Array method: tobytes | 3 elements | 103.1 | 91.8 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 284.1 | 251.6 | 1.13× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,756.5 | 3,289.5 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| isnan | 3 elements | 258.0 | 220.5 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 77,936.7 | 66,518.6 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 239.5 | 203.0 | 1.18× faster |
| Array method: transpose | 3 elements | 198.5 | 168.0 | 1.18× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,984.0 | 4,113.0 | 1.21× faster |
| Array method: transpose | 1,024 elements | 200.0 | 165.0 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.0 | 116.5 | 1.22× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 66,030.6 | 53,804.5 | 1.23× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 650.0 | 1.23× faster |
| Array method: ravel | 1,024 elements | 119.3 | 96.8 | 1.23× faster |
| Array method: ravel | 3 elements | 119.9 | 96.4 | 1.24× faster |
| empty | 1,024 elements | 153.0 | 120.9 | 1.27× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 13,859.6 | 10,906.1 | 1.27× faster |
| zeros | 1,024 elements | 214.8 | 169.0 | 1.27× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,231.0 | 4,102.5 | 1.28× faster |
| nvarray | 3 elements | 134.7 | 105.1 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,443.9 | 1,120.4 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 830.0 | 640.0 | 1.30× faster |
| Array method: reshape | 3 elements | 175.8 | 134.4 | 1.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 400.0 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,090.5 | 10,225.4 | 1.38× faster |
| array | 3 elements | 218.6 | 158.3 | 1.38× faster |
| nvarray | 1,024 elements | 214.3 | 155.0 | 1.38× faster |
| empty | 3 elements | 132.3 | 95.6 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,870.5 | 10,020.3 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,795.5 | 9,895.4 | 1.39× faster |
| zeros | 3 elements | 135.8 | 97.2 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 374.0 | 267.0 | 1.40× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,385.5 | 1,697.5 | 1.41× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Column-major output: add | 16 × 8, float64, transposed | 376.5 | 262.0 | 1.44× faster |
| random.seed | seed value | 1,458.5 | 1,002.5 | 1.45× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 11,129.6 | 7,643.6 | 1.46× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 380.5 | 261.0 | 1.46× faster |
| sqrt | 1,024 elements | 601.6 | 412.0 | 1.46× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 387.0 | 264.5 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,859.4 | 1,950.3 | 1.47× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 230.0 | 1.48× faster |
| Array method: all | 1,024 elements | 840.9 | 568.3 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.1 | 310.0 | 1.48× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 376.0 | 253.0 | 1.49× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 361.0 | 242.0 | 1.49× faster |
| in-place power | 3 elements | 599.9 | 400.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 599.9 | 1.50× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 16,044.6 | 10,657.1 | 1.51× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,610.0 | 1,067.0 | 1.51× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,024.5 | 3,318.5 | 1.51× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 365.0 | 240.0 | 1.52× faster |
| integer less equal | 1,024 elements, int64 | 420.1 | 276.0 | 1.52× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 364.0 | 238.5 | 1.53× faster |
| multiply | 1,024 elements | 458.3 | 300.1 | 1.53× faster |
| Column-major output: less | 16 × 8, float64, transposed | 365.0 | 238.5 | 1.53× faster |
| integer less | 1,024 elements, int64 | 417.4 | 272.2 | 1.53× faster |
| mod | 3 elements | 268.8 | 175.2 | 1.53× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 215.0 | 1.53× faster |
| Column-major output: add | 16 × 8, int64, transposed | 374.0 | 243.0 | 1.54× faster |
| remainder | 3 elements | 270.0 | 175.0 | 1.54× faster |
| less equal | 1,024 elements | 424.9 | 275.0 | 1.55× faster |
| integer operator.less | 1,024 elements, int64 | 424.9 | 275.0 | 1.55× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 850.0 | 550.0 | 1.55× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 440.0 | 1.55× faster |
| integer greater | 1,024 elements, int64 | 423.1 | 273.7 | 1.55× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 373.0 | 241.0 | 1.55× faster |
| radians | 3 elements | 226.7 | 146.4 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| equal | 1,024 elements | 428.9 | 275.5 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 430.1 | 1.56× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 372.5 | 239.0 | 1.56× faster |
| iterable | 1,024 elements | 113.0 | 72.5 | 1.56× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 379.0 | 243.0 | 1.56× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 428.3 | 274.3 | 1.56× faster |
| iterable | 3 elements | 112.5 | 72.0 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 428.5 | 274.2 | 1.56× faster |
| exp | 1,024 elements | 3,207.5 | 2,048.5 | 1.57× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 382.0 | 243.5 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,105.2 | 3,880.1 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.2 | 3,320.1 | 1.58× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,115.3 | 3,880.1 | 1.58× faster |
| greater | 1,024 elements | 411.1 | 260.5 | 1.58× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| Array protocol: unpickle | 3 int64 elements | 2,543.2 | 1,605.1 | 1.58× faster |
| deg2rad | 3 elements | 233.4 | 147.1 | 1.59× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,468.1 | 8,486.1 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 9,700.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 800.5 | 500.0 | 1.60× faster |
| integer subtract | 1,024 elements, int64 | 509.5 | 318.2 | 1.60× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,114.1 | 3,813.0 | 1.60× faster |
| Output reuse: subtract | 512 × 3, float64 | 690.0 | 430.0 | 1.60× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 536.0 | 333.5 | 1.61× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,943.1 | 9,886.1 | 1.61× faster |
| arctan | 1,024 elements | 3,493.0 | 2,165.5 | 1.61× faster |
| integer operator.equal | 1,024 elements, int64 | 444.1 | 274.3 | 1.62× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 680.1 | 420.0 | 1.62× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,762.6 | 7,881.1 | 1.62× faster |
| Arguments: bincount weights | 512 elements | 940.1 | 580.0 | 1.62× faster |
| floor divide | 1,024 elements | 4,891.7 | 3,016.4 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| float64 | scalar 3 | 140.0 | 86.0 | 1.63× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 350.0 | 1.63× faster |
| Arguments: empty like shape | 512 × 3, float64 | 375.0 | 230.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,000.0 | 1.63× faster |
| Output reuse: square | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| integer operator.greater | 1,024 elements, int64 | 443.7 | 271.6 | 1.63× faster |
| integer multiply | 1,024 elements, int64 | 641.5 | 392.4 | 1.63× faster |
| Array method: copy | 3 elements | 183.1 | 111.9 | 1.64× faster |
| float64 | scalar 1,024 | 140.0 | 85.5 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,701.0 | 5,900.0 | 1.64× faster |
| integer operator.greater equal | 1,024 elements, int64 | 449.3 | 273.2 | 1.64× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 170.0 | 1.65× faster |
| integer operator.subtract | 1,024 elements, int64 | 513.8 | 311.5 | 1.65× faster |
| greater equal | 1,024 elements | 428.2 | 259.6 | 1.65× faster |
| integer operator.less equal | 1,024 elements, int64 | 445.8 | 270.2 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,950.0 | 3,000.0 | 1.65× faster |
| sin out | 8 elements | 330.0 | 200.0 | 1.65× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: abs | 512 × 3, float64 | 495.0 | 300.0 | 1.65× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.1 | 230.0 | 1.65× faster |
| bitwise and | 1,024 elements | 489.6 | 295.9 | 1.65× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 999.9 | 600.0 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 450.0 | 1.67× faster |
| Output reuse: divmod | 8 × 3, float64 | 850.0 | 510.0 | 1.67× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,850.5 | 5,900.0 | 1.67× faster |
| less | 1,024 elements | 434.2 | 260.0 | 1.67× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,474.6 | 7,443.6 | 1.68× faster |
| bitwise or | 1,024 elements | 512.6 | 305.7 | 1.68× faster |
| concatenate | 1,024 elements | 871.5 | 519.5 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 890.0 | 530.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 740.1 | 440.0 | 1.68× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,435.6 | 7,390.1 | 1.68× faster |
| not equal | 1,024 elements | 441.9 | 261.9 | 1.69× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,300.0 | 770.0 | 1.69× faster |
| operator.xor | 1,024 elements | 511.0 | 302.6 | 1.69× faster |
| Array method: flatten | 3 elements | 188.4 | 111.2 | 1.69× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| logical and | 1,024 elements | 758.8 | 447.0 | 1.70× faster |
| Array method: copy | 1,024 elements | 348.5 | 205.1 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| arcsinh | 1,024 elements | 6,928.6 | 4,063.0 | 1.71× faster |
| Output reuse: maximum | 512 × 3, float64 | 890.0 | 520.1 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 699.9 | 1.71× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.1 | 280.0 | 1.71× faster |
| floor divide | 3 elements | 269.3 | 156.8 | 1.72× faster |
| integer operator.multiply | 1,024 elements, int64 | 661.2 | 383.9 | 1.72× faster |
| fabs | 3 elements | 254.5 | 147.0 | 1.73× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 485.0 | 280.0 | 1.73× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 225.0 | 1.73× faster |
| bitwise xor | 1,024 elements | 510.6 | 294.4 | 1.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,550.0 | 5,500.0 | 1.74× faster |
| rad2deg | 3 elements | 217.9 | 125.3 | 1.74× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 501.5 | 287.9 | 1.74× faster |
| integer operator.not equal | 1,024 elements, int64 | 480.8 | 275.5 | 1.75× faster |
| divide | 3 elements | 249.5 | 142.8 | 1.75× faster |
| trunc | 3 elements | 256.0 | 146.5 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.1 | 360.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.5 | 1,200.0 | 1.75× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,050.1 | 1,170.1 | 1.75× faster |
| integer add | 3 elements, int64 | 244.2 | 139.3 | 1.75× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.1 | 1,060.1 | 1.75× faster |
| true divide | 3 elements | 252.4 | 143.7 | 1.76× faster |
| Output reuse: concatenate | 8 × 3, float64 | 615.0 | 350.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.4 | 6,290.2 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,500.0 | 1.76× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,360.1 | 770.0 | 1.77× faster |
| integer not equal | 1,024 elements, int64 | 460.8 | 260.7 | 1.77× faster |
| degrees | 3 elements | 231.9 | 130.8 | 1.77× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 509.9 | 287.4 | 1.77× faster |
| where(condition): 1d | 8 elements | 320.0 | 180.0 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| true divide | 1,024 elements | 478.7 | 268.9 | 1.78× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 695.1 | 390.0 | 1.78× faster |
| integer minimum | 1,024 elements, int64 | 448.4 | 251.3 | 1.78× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 280.1 | 1.79× faster |
| logical or | 1,024 elements | 790.8 | 443.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,250.0 | 700.0 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.5 | 700.0 | 1.79× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,873.0 | 2,167.0 | 1.79× faster |
| divide | 1,024 elements | 454.9 | 254.4 | 1.79× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,929.7 | 13,929.1 | 1.79× faster |
| Output reuse: square | 8 × 3, float64 | 305.0 | 170.0 | 1.79× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 395.0 | 220.0 | 1.80× faster |
| Array method: flatten | 1,024 elements | 351.3 | 195.6 | 1.80× faster |
| subtract | 1,024 elements | 461.6 | 257.0 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 6,115.3 | 3,400.2 | 1.80× faster |
| isnan | 1,024 elements | 433.5 | 241.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.1 | 150.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.5 | 500.0 | 1.80× faster |
| random.rand | 1,024 elements | 4,533.5 | 2,505.0 | 1.81× faster |
| integer multiply | 3 elements, int64 | 258.6 | 142.7 | 1.81× faster |
| integer pow | 3 elements, int64 | 241.6 | 133.3 | 1.81× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 763.5 | 421.0 | 1.81× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 490.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.5 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 550.0 | 1.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.5 | 5,500.0 | 1.82× faster |
| integer divmod | 3 elements, int64 | 561.1 | 307.7 | 1.82× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 620.0 | 340.0 | 1.82× faster |
| Output reuse: log1p | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| Output reuse: negative | 512 × 3, float64 | 530.0 | 290.0 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,609.3 | 2,520.5 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,850.2 | 2,650.1 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: signbit | 512 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.5 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.5 | 600.0 | 1.83× faster |
| integer subtract | 3 elements, int64 | 262.3 | 143.0 | 1.83× faster |
| Output reuse: clip | 512 × 3, float64 | 1,890.1 | 1,030.1 | 1.83× faster |
| Output reuse: less equal | 512 × 3, float64 | 625.1 | 340.0 | 1.84× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,093.6 | 4,398.5 | 1.84× faster |
| ndim | 1,024 elements | 164.0 | 89.0 | 1.84× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| ndim | 3 elements | 163.5 | 88.5 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 5,400.0 | 1.85× faster |
| isinf | 1,024 elements | 419.5 | 226.5 | 1.85× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,201.0 | 5,500.0 | 1.85× faster |
| operator.divmod | 3 elements | 595.7 | 320.9 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: arctan | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| fromiter | 3 elements | 465.5 | 250.0 | 1.86× faster |
| logical not | 1,024 elements | 673.4 | 360.4 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.1 | 460.0 | 1.87× faster |
| left shift | 3 elements | 247.8 | 132.5 | 1.87× faster |
| logical or | 3 elements | 262.9 | 140.3 | 1.87× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 620.1 | 330.1 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 620.1 | 330.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 335.0 | 1.88× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,030.5 | 2,674.0 | 1.88× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,390.1 | 1,270.1 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,620.1 | 860.0 | 1.88× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 260.0 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 191.5 | 101.5 | 1.89× faster |
| Output reuse: sign | 512 × 3, float64 | 1,000.0 | 530.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| arctan2 | 3 elements | 275.7 | 145.9 | 1.89× faster |
| random.uniform | 1,024 elements | 5,111.0 | 2,704.5 | 1.89× faster |
| 3D vector component-wise division | pre-existing rows | 258.8 | 136.8 | 1.89× faster |
| integer maximum | 1,024 elements, int64 | 473.0 | 250.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| Array method: astype | 3 elements | 236.7 | 124.8 | 1.90× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.1 | 295.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| hypot | 3 elements | 244.5 | 128.6 | 1.90× faster |
| Array method: min | 1,024 elements | 471.7 | 247.8 | 1.90× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 470.0 | 1.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,150.5 | 600.0 | 1.92× faster |
| right shift | 3 elements | 258.3 | 134.7 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,250.0 | 1.92× faster |
| arcsinh | 3 elements | 271.0 | 141.0 | 1.92× faster |
| logical xor | 3 elements | 262.8 | 136.7 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.1 | 665.1 | 1.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 8,300.5 | 1.93× faster |
| maximum | 1,024 elements | 452.8 | 234.9 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| frombuffer.writable | 3 elements | 194.0 | 100.5 | 1.93× faster |
| 2D vector component-wise division | pre-existing rows | 259.1 | 134.2 | 1.93× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 305.0 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 890.0 | 460.0 | 1.93× faster |
| Output reuse: fmin | 512 × 3, float64 | 890.0 | 460.0 | 1.93× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 160.0 | 1.94× faster |
| bitwise or | 3 elements | 252.9 | 130.5 | 1.94× faster |
| minimum | 1,024 elements | 454.3 | 234.3 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,301.0 | 1,700.0 | 1.94× faster |
| concatenate | 3 elements | 424.0 | 218.0 | 1.94× faster |
| sinh | 3 elements | 270.5 | 139.0 | 1.95× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,520.1 | 780.0 | 1.95× faster |
| Output reuse: cos | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| empty like | 3 elements | 223.5 | 114.0 | 1.96× faster |
| bitwise and | 3 elements | 244.6 | 124.4 | 1.97× faster |
| tan | 3 elements | 221.6 | 112.7 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 1,500.0 | 1.97× faster |
| unique: return counts | 512 elements | 7,595.2 | 3,860.1 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| Output reuse: sign | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| bitwise xor | 3 elements | 257.2 | 130.4 | 1.97× faster |
| add | 1,024 elements | 441.7 | 223.9 | 1.97× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 820.0 | 415.0 | 1.98× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 420.0 | 1.98× faster |
| arcsin | 3 elements | 259.0 | 131.0 | 1.98× faster |
| Array protocol: pickle | 3 int64 elements | 4,084.6 | 2,064.1 | 1.98× faster |
| Output reuse: floor divide | 8 × 3, float64 | 545.1 | 275.0 | 1.98× faster |
| integer floor divide | 3 elements, int64 | 258.6 | 130.3 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,725.3 | 3,890.1 | 1.99× faster |
| sin | 3 elements | 233.0 | 117.2 | 1.99× faster |
| integer operator.add | 3 elements, int64 | 284.5 | 143.1 | 1.99× faster |
| integer power | 3 elements, int64 | 252.8 | 126.9 | 1.99× faster |
| greater equal | 3 elements | 255.3 | 128.0 | 1.99× faster |
| not equal | 3 elements | 249.4 | 125.0 | 2.00× faster |
| log1p | 3 elements | 260.5 | 130.5 | 2.00× faster |
| fmin | 1,024 elements | 507.5 | 254.0 | 2.00× faster |
| integer equal | 3 elements, int64 | 257.0 | 128.6 | 2.00× faster |
| integer operator.negative | 1,024 elements, int64 | 395.6 | 197.9 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 999.9 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 999.9 | 500.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 155.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 155.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 840.0 | 420.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 699.9 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.5 | 1,500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.5 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.5 | 500.0 | 2.00× faster |
| integer less equal | 3 elements, int64 | 244.2 | 121.9 | 2.00× faster |
| integer not equal | 3 elements, int64 | 256.8 | 128.0 | 2.01× faster |
| expm1 | 3 elements | 259.0 | 129.0 | 2.01× faster |
| integer greater | 3 elements, int64 | 259.1 | 129.0 | 2.01× faster |
| less | 3 elements | 258.7 | 128.7 | 2.01× faster |
| log1p | 1,024 elements | 5,036.5 | 2,504.5 | 2.01× faster |
| log10 | 3 elements | 263.5 | 131.0 | 2.01× faster |
| abs | 1,024 elements | 379.3 | 188.0 | 2.02× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,410.0 | 1,194.0 | 2.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,300.0 | 2.02× faster |
| absolute | 1,024 elements | 374.9 | 185.3 | 2.02× faster |
| Output reuse: arcsin | 8 × 3, float64 | 405.0 | 200.0 | 2.02× faster |
| integer less | 3 elements, int64 | 244.1 | 120.5 | 2.03× faster |
| expm1 | 1,024 elements | 3,895.0 | 1,921.0 | 2.03× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.0 | 720.0 | 2.03× faster |
| sign | 1,024 elements | 734.9 | 361.5 | 2.03× faster |
| squeeze | 1 × 16 × 64 | 241.0 | 118.5 | 2.03× faster |
| less equal | 3 elements | 262.0 | 128.7 | 2.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,801.0 | 10,700.0 | 2.04× faster |
| column stack | 1,024 elements | 1,715.0 | 840.5 | 2.04× faster |
| Array method: max | 1,024 elements | 508.5 | 249.2 | 2.04× faster |
| integer minimum | 3 elements, int64 | 255.8 | 125.3 | 2.04× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.1 | 220.0 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| arccos | 3 elements | 222.1 | 108.3 | 2.05× faster |
| integer negative | 1,024 elements, int64 | 410.0 | 199.7 | 2.05× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,515.0 | 1,710.0 | 2.06× faster |
| negative | 1,024 elements | 389.0 | 189.2 | 2.06× faster |
| Output reuse: remainder | 8 × 3, float64 | 535.1 | 260.0 | 2.06× faster |
| Output reuse: not equal | 512 × 3, float64 | 680.0 | 330.0 | 2.06× faster |
| integer greater equal | 3 elements, int64 | 256.9 | 124.6 | 2.06× faster |
| integer maximum | 3 elements, int64 | 255.1 | 123.7 | 2.06× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,105.1 | 535.1 | 2.07× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| exp | 3 elements | 259.0 | 125.0 | 2.07× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,450.0 | 2.07× faster |
| arctan | 3 elements | 260.5 | 125.5 | 2.08× faster |
| integer operator.multiply | 3 elements, int64 | 281.7 | 135.7 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.5 | 1,300.0 | 2.08× faster |
| floor | 1,024 elements | 386.9 | 186.0 | 2.08× faster |
| integer mod | 3 elements, int64 | 257.9 | 123.9 | 2.08× faster |
| cos | 3 elements | 223.4 | 107.3 | 2.08× faster |
| Output reuse: power | 512 × 3, float64 | 10,660.4 | 5,120.2 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| log | 3 elements | 259.5 | 124.5 | 2.08× faster |
| log2 | 3 elements | 257.5 | 123.5 | 2.09× faster |
| equal | 3 elements | 265.6 | 127.2 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,150.2 | 2,940.1 | 2.09× faster |
| greater | 3 elements | 265.7 | 126.8 | 2.10× faster |
| trunc | 1,024 elements | 452.0 | 215.5 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,201.0 | 6,750.5 | 2.10× faster |
| invert | 3 elements | 222.0 | 105.4 | 2.11× faster |
| Array method: astype | 1,024 elements | 476.3 | 226.0 | 2.11× faster |
| integer remainder | 3 elements, int64 | 264.6 | 125.4 | 2.11× faster |
| maximum | 3 elements | 259.2 | 122.7 | 2.11× faster |
| integer add | 1,024 elements, int64 | 457.4 | 216.5 | 2.11× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,250.1 | 1,065.0 | 2.11× faster |
| integer operator.less | 3 elements, int64 | 266.5 | 125.7 | 2.12× faster |
| 3D vector absolute value | pre-existing rows | 217.7 | 102.6 | 2.12× faster |
| logical not | 3 elements | 221.4 | 104.3 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| minimum | 3 elements | 255.5 | 120.0 | 2.13× faster |
| isscalar | 1,024 elements | 558.0 | 262.0 | 2.13× faster |
| ceil | 1,024 elements | 391.6 | 183.8 | 2.13× faster |
| Output reuse: positive | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| logical and | 3 elements | 265.0 | 124.0 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 273.6 | 128.0 | 2.14× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 405.5 | 189.5 | 2.14× faster |
| isscalar | 3 elements | 556.0 | 259.5 | 2.14× faster |
| Output reuse: invert | 512 × 3, int64 | 600.0 | 280.0 | 2.14× faster |
| integer negative | 3 elements, int64 | 230.5 | 107.5 | 2.14× faster |
| isinf | 3 elements | 274.0 | 127.5 | 2.15× faster |
| 2D vector absolute value | pre-existing rows | 216.7 | 100.8 | 2.15× faster |
| Output reuse: arccos | 8 × 3, float64 | 430.1 | 200.0 | 2.15× faster |
| left shift | 1,024 elements | 506.8 | 235.5 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,120.1 | 520.0 | 2.15× faster |
| copy | 3 elements | 319.0 | 148.0 | 2.16× faster |
| bitwise invert | 3 elements | 230.1 | 106.7 | 2.16× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| integer operator.subtract | 3 elements, int64 | 281.5 | 130.3 | 2.16× faster |
| integer abs | 3 elements, int64 | 226.6 | 104.6 | 2.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| size | 3 elements | 201.5 | 93.0 | 2.17× faster |
| right shift | 1,024 elements | 582.0 | 268.5 | 2.17× faster |
| bitwise not | 3 elements | 229.5 | 105.8 | 2.17× faster |
| sqrt | 3 elements | 222.9 | 102.7 | 2.17× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 712.0 | 327.5 | 2.17× faster |
| operator.floordiv | 3 elements | 278.8 | 128.1 | 2.18× faster |
| size | 1,024 elements | 200.5 | 92.0 | 2.18× faster |
| integer operator.bitwise or | 3 elements, int64 | 266.1 | 122.0 | 2.18× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 550.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.5 | 1,100.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,501.0 | 4,800.0 | 2.19× faster |
| copy | 1,024 elements | 511.0 | 233.5 | 2.19× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 219.0 | 100.0 | 2.19× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| operator.right shift | 3 elements | 283.9 | 129.6 | 2.19× faster |
| integer positive | 3 elements, int64 | 227.8 | 103.9 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,850.5 | 1,300.0 | 2.19× faster |
| sign | 3 elements | 231.8 | 105.6 | 2.20× faster |
| square | 3 elements | 257.0 | 117.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.5 | 2.20× faster |
| positive | 3 elements | 228.5 | 103.9 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,001.0 | 5,000.5 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 5,000.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 499.9 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.5 | 500.0 | 2.20× faster |
| square | 1,024 elements | 451.0 | 204.5 | 2.21× faster |
| rint | 3 elements | 257.0 | 116.5 | 2.21× faster |
| isfinite | 3 elements | 266.0 | 120.5 | 2.21× faster |
| operator.left shift | 3 elements | 284.6 | 128.8 | 2.21× faster |
| integer absolute | 3 elements, int64 | 231.4 | 104.7 | 2.21× faster |
| signbit | 3 elements | 261.0 | 118.0 | 2.21× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.0 | 122.0 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.5 | 1,400.0 | 2.21× faster |
| Output reuse: cos | 512 × 3, float64 | 5,825.2 | 2,625.1 | 2.22× faster |
| integer operator.greater equal | 3 elements, int64 | 280.3 | 125.9 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| operator.right shift | 1,024 elements | 597.2 | 267.1 | 2.24× faster |
| operator.xor | 3 elements | 284.1 | 126.6 | 2.24× faster |
| abs | 3 elements | 228.9 | 102.0 | 2.24× faster |
| empty like | 1,024 elements | 256.0 | 114.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,201.0 | 9,850.5 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 4,701.0 | 2.25× faster |
| operator.left shift | 1,024 elements | 558.3 | 247.3 | 2.26× faster |
| integer operator.greater | 3 elements, int64 | 282.2 | 124.9 | 2.26× faster |
| integer operator.remainder | 3 elements, int64 | 277.8 | 122.9 | 2.26× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,050.5 | 6,200.0 | 2.27× faster |
| absolute | 3 elements | 231.6 | 102.1 | 2.27× faster |
| fmax | 1,024 elements | 573.0 | 252.5 | 2.27× faster |
| integer operator.not equal | 3 elements, int64 | 282.1 | 124.3 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.5 | 1,300.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| negative | 3 elements | 231.8 | 101.9 | 2.27× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,070.0 | 470.0 | 2.28× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 546.5 | 240.0 | 2.28× faster |
| integer operator.add | 1,024 elements, int64 | 513.5 | 225.5 | 2.28× faster |
| floor | 3 elements | 222.8 | 97.8 | 2.28× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,095.0 | 480.0 | 2.28× faster |
| Output reuse: hypot | 8 × 3, float64 | 525.1 | 230.0 | 2.28× faster |
| in-place bitwise and | 3 elements | 800.0 | 350.0 | 2.29× faster |
| integer operator.equal | 3 elements, int64 | 289.1 | 126.2 | 2.29× faster |
| arcsin | 1,024 elements | 4,157.0 | 1,812.0 | 2.29× faster |
| 3D vector unary plus | pre-existing rows | 235.9 | 102.7 | 2.30× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,265.5 | 986.0 | 2.30× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,920.1 | 1,270.1 | 2.30× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,150.5 | 500.0 | 2.30× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 443.0 | 192.5 | 2.30× faster |
| Arguments: tobytes order | 512 × 3, float64 | 830.0 | 360.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 195.0 | 2.31× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 442.0 | 191.5 | 2.31× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,340.0 | 580.0 | 2.31× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| copysign | 1,024 elements | 777.0 | 335.0 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,301.0 | 8,751.0 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,250.0 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,250.0 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,250.0 | 2.32× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 445.5 | 192.0 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,200.0 | 3,100.0 | 2.32× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,535.1 | 660.0 | 2.33× faster |
| atleast 1d | 1,024 elements | 209.5 | 90.0 | 2.33× faster |
| result type | 1,024 elements | 166.5 | 71.5 | 2.33× faster |
| integer positive | 1,024 elements, int64 | 464.4 | 199.3 | 2.33× faster |
| 2D vector unary plus | pre-existing rows | 242.5 | 104.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| integer operator.absolute | 1,024 elements, int64 | 453.8 | 194.4 | 2.33× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 423.5 | 181.0 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,630.5 | 4,970.2 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,300.0 | 4,400.0 | 2.34× faster |
| divmod | 1,024 elements | 5,458.8 | 2,330.0 | 2.34× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 425.5 | 181.5 | 2.34× faster |
| integer operator.less equal | 3 elements, int64 | 283.2 | 120.6 | 2.35× faster |
| arange | 3 elements | 284.9 | 121.1 | 2.35× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 730.1 | 310.0 | 2.36× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,650.1 | 700.0 | 2.36× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 330.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.5 | 4,400.0 | 2.36× faster |
| rint | 1,024 elements | 451.0 | 190.5 | 2.37× faster |
| Output reuse: add | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,570.2 | 2,770.1 | 2.37× faster |
| isfinite | 1,024 elements | 413.0 | 174.0 | 2.37× faster |
| add | 3 elements | 250.2 | 105.4 | 2.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,850.0 | 1,200.0 | 2.38× faster |
| result type | 3 elements | 165.6 | 69.7 | 2.38× faster |
| vstack | 1,024 elements | 1,683.0 | 708.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,050.0 | 2.38× faster |
| power | 1,024 elements | 6,795.0 | 2,852.4 | 2.38× faster |
| column stack | 3 elements | 1,177.5 | 494.0 | 2.38× faster |
| integer operator.positive | 3 elements, int64 | 245.8 | 103.1 | 2.38× faster |
| pow | 3 elements | 274.2 | 115.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| integer floor divide | 1,024 elements, int64 | 1,244.2 | 521.0 | 2.39× faster |
| integer absolute | 1,024 elements, int64 | 472.4 | 197.7 | 2.39× faster |
| atleast 2d | 1,024 elements | 389.5 | 163.0 | 2.39× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,800.2 | 2,845.1 | 2.39× faster |
| atleast 2d | 3 elements | 391.0 | 163.5 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,501.0 | 4,800.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| pow | 1,024 elements | 7,168.0 | 2,985.9 | 2.40× faster |
| reshape | 1,024 elements | 527.0 | 219.5 | 2.40× faster |
| integer abs | 1,024 elements, int64 | 474.6 | 197.0 | 2.41× faster |
| fmin.different | 1,024 elements | 513.5 | 213.0 | 2.41× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 24,265.7 | 10,064.1 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.5 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.5 | 1,200.0 | 2.42× faster |
| integer operator.absolute | 3 elements, int64 | 244.9 | 101.3 | 2.42× faster |
| Array method: min | 3 elements | 377.4 | 156.0 | 2.42× faster |
| Array method: max | 3 elements | 378.7 | 156.5 | 2.42× faster |
| Output reuse: power | 8 × 3, float64 | 630.0 | 260.0 | 2.42× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,236.1 | 4,637.0 | 2.42× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,022.0 | 421.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| signbit | 1,024 elements | 399.5 | 164.5 | 2.43× faster |
| operator.divmod | 1,024 elements | 1,992.4 | 819.9 | 2.43× faster |
| integer operator.negative | 3 elements, int64 | 249.5 | 102.6 | 2.43× faster |
| integer operator.positive | 1,024 elements, int64 | 476.7 | 195.8 | 2.43× faster |
| ceil | 3 elements | 235.4 | 96.6 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,001.0 | 8,200.5 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,100.0 | 2.44× faster |
| searchsorted | 1,024 elements | 9,205.6 | 3,771.5 | 2.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,820.2 | 1,155.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,501.0 | 4,700.5 | 2.45× faster |
| Output reuse: divide | 8 × 3, float64 | 465.0 | 190.0 | 2.45× faster |
| frombuffer | 3 elements | 226.5 | 92.5 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.5 | 4,200.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,301.0 | 4,200.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.5 | 1,200.5 | 2.46× faster |
| atleast 1d | 3 elements | 220.0 | 89.5 | 2.46× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,950.0 | 1,200.0 | 2.46× faster |
| arccos | 1,024 elements | 4,517.2 | 1,829.1 | 2.47× faster |
| frombuffer | 1,024 elements | 226.0 | 91.5 | 2.47× faster |
| subtract | 3 elements | 247.3 | 100.1 | 2.47× faster |
| invert | 1,024 elements | 445.1 | 180.1 | 2.47× faster |
| Output reuse: multiply | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,901.0 | 4,000.0 | 2.48× faster |
| fmin | 3 elements | 302.5 | 122.0 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,250.0 | 2.48× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,250.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,450.0 | 3,000.0 | 2.48× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 822.0 | 331.0 | 2.48× faster |
| bitwise invert | 1,024 elements | 469.7 | 189.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.5 | 4,500.0 | 2.49× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,170.1 | 470.0 | 2.49× faster |
| 2D vector negation | pre-existing rows | 246.2 | 98.7 | 2.49× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 610.0 | 244.5 | 2.49× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,745.1 | 1,500.1 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.5 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,250.5 | 4,500.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 999.9 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.5 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,001.0 | 1,200.0 | 2.50× faster |
| operator.floordiv | 1,024 elements | 1,282.4 | 512.3 | 2.50× faster |
| integer divmod | 1,024 elements, int64 | 2,021.6 | 806.8 | 2.51× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,050.5 | 4,400.0 | 2.51× faster |
| integer operator.invert | 3 elements, int64 | 246.9 | 98.3 | 2.51× faster |
| bincount | 3 elements | 268.5 | 106.5 | 2.52× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,110.0 | 440.0 | 2.52× faster |
| power | 3 elements | 276.4 | 109.4 | 2.53× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,890.3 | 3,120.2 | 2.53× faster |
| where(condition): 1d | 512 elements | 1,190.0 | 470.1 | 2.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,300.0 | 2.54× faster |
| 3D vector negation | pre-existing rows | 252.9 | 99.5 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.5 | 1,100.0 | 2.55× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 792.5 | 311.0 | 2.55× faster |
| copysign | 3 elements | 290.5 | 114.0 | 2.55× faster |
| fmax | 3 elements | 293.0 | 114.5 | 2.56× faster |
| 3D vector addition | pre-existing rows | 264.5 | 103.3 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.5 | 3,900.0 | 2.56× faster |
| integer operator.invert | 1,024 elements, int64 | 474.4 | 184.8 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| unravel index | 3 elements | 556.0 | 215.5 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.5 | 1,200.0 | 2.58× faster |
| log2 | 1,024 elements | 3,711.0 | 1,431.5 | 2.59× faster |
| log | 1,024 elements | 3,721.0 | 1,431.5 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,701.0 | 4,500.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 999.9 | 2.60× faster |
| where(condition): 2d | 512 × 2 | 4,330.1 | 1,660.0 | 2.61× faster |
| Output reuse: log | 512 × 3, float64 | 5,560.2 | 2,130.1 | 2.61× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,560.2 | 2,130.1 | 2.61× faster |
| Output reuse: maximum | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,783.1 | 4,508.5 | 2.61× faster |
| diag | 32 elements | 1,030.0 | 394.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| bitwise not | 1,024 elements | 469.8 | 179.6 | 2.62× faster |
| divmod | 3 elements | 550.6 | 210.4 | 2.62× faster |
| Arguments: unique equal nan | 512 elements | 7,310.3 | 2,790.1 | 2.62× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,180.0 | 450.0 | 2.62× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,540.3 | 2,870.1 | 2.63× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,170.1 | 445.0 | 2.63× faster |
| 2D vector addition | pre-existing rows | 268.5 | 102.1 | 2.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 950.0 | 2.63× faster |
| unravel index | 1,024 elements | 1,867.5 | 709.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,100.0 | 2.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,295.1 | 870.1 | 2.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,320.0 | 500.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.1 | 1,050.0 | 2.65× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 102,690.4 | 38,764.3 | 2.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.5 | 1,000.0 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,400.0 | 4,301.0 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.5 | 4,300.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,450.5 | 1,300.0 | 2.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.1 | 730.0 | 2.66× faster |
| shape | 3 elements | 187.5 | 70.5 | 2.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,250.5 | 4,600.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,050.5 | 4,900.0 | 2.66× faster |
| around.decimals | 3 elements | 1,674.5 | 628.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,050.0 | 2.67× faster |
| in-place right shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,280.0 | 480.0 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,480.1 | 930.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,801.0 | 4,800.0 | 2.67× faster |
| reshape | 3 elements | 530.0 | 198.5 | 2.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,380.1 | 890.0 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 4,300.0 | 2.67× faster |
| around.decimals | 1,024 elements | 2,309.5 | 862.5 | 2.68× faster |
| Output reuse: sin | 512 × 3, float64 | 6,305.2 | 2,350.1 | 2.68× faster |
| diag | 3 elements | 787.0 | 293.0 | 2.69× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 160.0 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.5 | 1,300.0 | 2.69× faster |
| 3D vector subtraction | pre-existing rows | 265.5 | 98.6 | 2.69× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,185.0 | 440.0 | 2.69× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.1 | 720.1 | 2.69× faster |
| sinh | 1,024 elements | 6,501.1 | 2,410.5 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,350.5 | 500.0 | 2.70× faster |
| round.decimals | 1,024 elements | 2,345.0 | 868.0 | 2.70× faster |
| multiply | 3 elements | 258.1 | 95.5 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,901.0 | 4,400.0 | 2.70× faster |
| shape | 1,024 elements | 188.0 | 69.5 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 4,250.5 | 2.71× faster |
| Output reuse: greater | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,260.3 | 3,780.2 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,090.0 | 770.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,900.0 | 4,750.5 | 2.72× faster |
| bool | scalar 1,024 | 201.0 | 74.0 | 2.72× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,950.5 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,501.0 | 4,600.0 | 2.72× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.5 | 2.72× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,285.0 | 840.0 | 2.72× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,135.1 | 1,520.1 | 2.72× faster |
| nanmax | 1,024 elements, finite/NaN | 2,132.5 | 783.5 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,800.0 | 4,700.5 | 2.72× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,550.5 | 4,600.5 | 2.73× faster |
| nanmin | 1,024 elements, finite/NaN | 2,093.0 | 765.5 | 2.73× faster |
| sin out | 512 elements | 2,360.1 | 860.0 | 2.74× faster |
| round.decimals | 3 elements | 1,702.0 | 620.0 | 2.75× faster |
| ones | 1,024 elements | 823.7 | 300.0 | 2.75× faster |
| diagonal | 32 × 32 | 516.5 | 188.0 | 2.75× faster |
| Array method: prod | 3 elements | 481.0 | 175.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.5 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.5 | 1,200.0 | 2.75× faster |
| vstack | 3 elements | 1,365.0 | 494.5 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| outer | 1,024 elements | 6,468.6 | 2,339.5 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,450.5 | 4,500.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,900.0 | 4,300.0 | 2.77× faster |
| 2D vector subtraction | pre-existing rows | 264.6 | 95.6 | 2.77× faster |
| transpose | 16 × 64 | 317.0 | 114.5 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D vector component-wise multiplication | pre-existing rows | 266.2 | 96.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.5 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,501.0 | 4,500.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| Arguments: interp period | 512 elements | 9,645.3 | 3,460.1 | 2.79× faster |
| Output reuse: equal | 8 × 3, float64 | 460.0 | 165.0 | 2.79× faster |
| Output reuse: greater equal | 8 × 3, float64 | 460.0 | 165.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| bool | scalar 3 | 211.0 | 75.5 | 2.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,001.0 | 2,500.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.5 | 1,000.0 | 2.80× faster |
| transpose | 1 × 3 | 321.0 | 114.5 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,801.0 | 4,201.0 | 2.81× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,848.7 | 6,706.1 | 2.81× faster |
| arctan2 | 1,024 elements | 8,852.6 | 3,149.1 | 2.81× faster |
| array equiv | 1,024 elements | 1,428.5 | 508.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| all | 1,024 elements | 1,323.1 | 468.6 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,550.0 | 2.82× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 408.4 | 144.6 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,250.5 | 1,150.5 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.5 | 4,350.5 | 2.83× faster |
| diagonal | 1 × 3 | 529.5 | 187.0 | 2.83× faster |
| Output reuse: right shift | 512 × 3, int64 | 850.0 | 300.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,550.5 | 900.0 | 2.83× faster |
| Output reuse: sum | 512 × 3, float64 | 5,130.1 | 1,810.1 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,501.0 | 4,401.0 | 2.84× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,230.1 | 785.0 | 2.84× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| Arguments: index range | 512 × 3, float64 | 19,245.7 | 6,755.2 | 2.85× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,000.0 | 2.85× faster |
| nonzero | 3 elements | 442.0 | 155.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 699.9 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.5 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.5 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.5 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.5 | 700.0 | 2.86× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.8 | 97.8 | 2.86× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 290.0 | 2.86× faster |
| logical xor | 1,024 elements | 907.6 | 316.8 | 2.86× faster |
| Array method: any | 3 elements | 761.0 | 265.5 | 2.87× faster |
| Array protocol: iter | 3 int64 elements | 453.9 | 158.2 | 2.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| Output reuse: less | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: less equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,429.1 | 497.0 | 2.88× faster |
| flip | 1,024 elements | 351.0 | 122.0 | 2.88× faster |
| Output reuse: positive | 512 × 3, float64 | 865.1 | 300.0 | 2.88× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,750.0 | 1,300.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,600.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 900.5 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.1 | 810.0 | 2.89× faster |
| array equal | 1,024 elements | 1,193.5 | 412.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,750.5 | 4,400.0 | 2.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 5,226.0 | 1,801.0 | 2.90× faster |
| flip | 3 elements | 357.0 | 123.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 4,200.5 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,201.0 | 4,200.0 | 2.91× faster |
| normalize | 1,024 elements | 1,968.9 | 677.4 | 2.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,501.0 | 4,300.0 | 2.91× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 330.0 | 113.5 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.1 | 340.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,701.0 | 2,300.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.5 | 1,300.0 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,900.0 | 2,700.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| eye | 32 × 32 | 1,076.5 | 367.5 | 2.93× faster |
| stack | 1,024 elements | 1,806.1 | 616.1 | 2.93× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 730.0 | 2.93× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.1 | 490.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 1,000.0 | 2.95× faster |
| count nonzero | 3 elements | 236.0 | 80.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,150.0 | 1,400.0 | 2.96× faster |
| integer power | 1,024 elements, int64 | 1,489.6 | 502.2 | 2.97× faster |
| Array method: sum | 1,024 elements | 535.3 | 180.4 | 2.97× faster |
| integer pow | 1,024 elements, int64 | 1,494.3 | 502.4 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,801.0 | 4,300.0 | 2.98× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.2 | 2,330.1 | 2.99× faster |
| array equiv | 3 elements | 1,115.0 | 373.0 | 2.99× faster |
| Output reuse: clip | 8 × 3, float64 | 1,495.0 | 500.1 | 2.99× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,120.5 | 5,045.2 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.5 | 3.00× faster |
| full | 1,024 elements | 841.0 | 280.5 | 3.00× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 950.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| Output reuse: not equal | 8 × 3, float64 | 480.0 | 160.0 | 3.00× faster |
| eye | 2 × 2 | 822.0 | 274.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 999.9 | 3.00× faster |
| arange | 1,024 elements | 645.8 | 214.6 | 3.01× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,150.0 | 3,700.0 | 3.01× faster |
| Output reuse: std | 512 × 3, float64 | 15,705.6 | 5,210.2 | 3.01× faster |
| full like | 1,024 elements | 927.5 | 306.5 | 3.03× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.1 | 340.0 | 3.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,301.0 | 5,700.0 | 3.04× faster |
| squeeze | 1 × 3 | 237.0 | 78.0 | 3.04× faster |
| fliplr | 3 elements | 278.5 | 91.5 | 3.04× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,350.0 | 1,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.5 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,150.0 | 5,300.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.5 | 2,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,401.0 | 2,100.0 | 3.05× faster |
| interp.periodic | 1,024 elements | 26,379.7 | 8,647.1 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,750.5 | 2,200.0 | 3.07× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,750.0 | 3,500.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.5 | 3.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 650.5 | 3.07× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,940.1 | 630.0 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,250.1 | 730.0 | 3.08× faster |
| in-place floor divide | 1,024 elements | 1,850.0 | 600.0 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,500.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.5 | 2,200.0 | 3.09× faster |
| fliplr | 1,024 elements | 284.5 | 92.0 | 3.09× faster |
| Arguments: take clip | 8 × 3, float64 | 835.1 | 270.0 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,101.0 | 5,200.5 | 3.10× faster |
| intp | scalar 3 | 240.5 | 77.5 | 3.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.5 | 900.5 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 450.0 | 3.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.5 | 2,200.0 | 3.11× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| sort | 3 elements, non-monotonic | 645.0 | 206.5 | 3.12× faster |
| fmin.different | 3 elements | 264.0 | 84.5 | 3.12× faster |
| Arguments: take wrap | 8 × 3, float64 | 845.0 | 270.0 | 3.13× faster |
| trace | 32 × 32 | 795.5 | 254.0 | 3.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,701.0 | 5,000.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,882.0 | 598.0 | 3.15× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.5 | 650.0 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,100.0 | 5,100.0 | 3.16× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,865.6 | 5,025.2 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 950.0 | 3.16× faster |
| frombuffer.offset | 1,024 elements | 423.5 | 134.0 | 3.16× faster |
| integer operator.power | 1,024 elements, int64 | 1,584.3 | 501.2 | 3.16× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 600.5 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 900.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 599.9 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,850.5 | 900.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 4,950.5 | 3.17× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 540.0 | 170.0 | 3.18× faster |
| intp | scalar 1,024 | 243.0 | 76.5 | 3.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| random.randint | 1,024 elements | 9,422.6 | 2,958.0 | 3.19× faster |
| Arguments: std correction | 512 × 3, float64 | 15,875.6 | 4,980.2 | 3.19× faster |
| int64 | scalar 3 | 245.5 | 77.0 | 3.19× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 310.0 | 3.19× faster |
| positive | 1,024 elements | 608.4 | 190.3 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,250.0 | 3.20× faster |
| count nonzero | 1,024 elements | 520.0 | 162.0 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,100.0 | 5,000.0 | 3.22× faster |
| stack | 3 elements | 1,386.7 | 430.5 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,250.5 | 2,250.0 | 3.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 840.1 | 260.0 | 3.23× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 600.1 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.5 | 2,100.5 | 3.24× faster |
| ix  | 1,024 elements | 1,764.5 | 545.0 | 3.24× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,295.1 | 400.0 | 3.24× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,560.1 | 790.0 | 3.24× faster |
| int64 | scalar 1,024 | 238.5 | 73.5 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 4,801.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,601.0 | 4,801.0 | 3.25× faster |
| linspace: dtype=float64 | 512 samples | 3,250.1 | 1,000.1 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.1 | 660.0 | 3.26× faster |
| frombuffer.offset | 3 elements | 434.0 | 133.0 | 3.26× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 517.7 | 158.4 | 3.27× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 260.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,250.0 | 3.28× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,250.0 | 3.28× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,450.5 | 1,050.0 | 3.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,235.1 | 680.0 | 3.29× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 510.4 | 154.8 | 3.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 518.9 | 156.9 | 3.31× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 260.0 | 3.31× faster |
| trace | 1 × 3 | 801.0 | 242.0 | 3.31× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,260.1 | 380.0 | 3.32× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,605.2 | 1,690.1 | 3.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| matmul | 3 elements | 491.0 | 147.5 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,501.0 | 3.33× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,100.0 | 330.1 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.5 | 1,050.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,001.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,001.0 | 600.0 | 3.33× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 526.1 | 157.6 | 3.34× faster |
| 2D vector addition | indexed row, tuple as left operand | 533.7 | 159.7 | 3.34× faster |
| 2D vector addition | indexed row, tuple as right operand | 518.9 | 155.0 | 3.35× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,470.3 | 2,230.1 | 3.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,350.0 | 1,000.0 | 3.35× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,040.0 | 310.0 | 3.35× faster |
| cumprod | 1,024 elements | 4,679.4 | 1,393.2 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.5 | 1,900.0 | 3.37× faster |
| Array protocol: repr | 1,024 int64 elements | 18,464.6 | 5,476.6 | 3.37× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 536.4 | 159.0 | 3.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: right shift | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,970.3 | 2,360.1 | 3.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,145.1 | 635.0 | 3.38× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 538.7 | 159.4 | 3.38× faster |
| integer mod | 1,024 elements, int64 | 1,709.2 | 505.0 | 3.38× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 541.8 | 159.9 | 3.39× faster |
| Array method: prod | 1,024 elements | 1,716.5 | 506.5 | 3.39× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 230.0 | 3.39× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 512.9 | 151.1 | 3.39× faster |
| integer remainder | 1,024 elements, int64 | 1,708.2 | 503.2 | 3.39× faster |
| ix  | 3 elements | 1,690.7 | 497.5 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 999.9 | 3.40× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 525.1 | 154.0 | 3.41× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,910.1 | 560.0 | 3.41× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,910.1 | 560.0 | 3.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,050.5 | 600.0 | 3.42× faster |
| moveaxis | 16 × 64 | 2,041.5 | 596.5 | 3.42× faster |
| 3D vector addition | indexed row, tuple as left operand | 549.7 | 160.6 | 3.42× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,780.1 | 520.0 | 3.42× faster |
| Array method: sum | 3 elements | 380.8 | 111.2 | 3.42× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,720.8 | 502.5 | 3.42× faster |
| 3D vector addition | indexed row, tuple as right operand | 537.2 | 156.8 | 3.43× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,715.0 | 500.0 | 3.43× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 550.0 | 160.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 555.8 | 160.5 | 3.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,301.0 | 950.5 | 3.47× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| Output reuse: mean | 512 × 3, float64 | 6,320.3 | 1,810.1 | 3.49× faster |
| broadcast arrays | 1,024 elements | 953.0 | 272.5 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| broadcast arrays | 3 elements | 961.5 | 274.5 | 3.50× faster |
| remainder | 1,024 elements | 5,127.0 | 1,462.2 | 3.51× faster |
| mod | 1,024 elements | 5,138.9 | 1,463.0 | 3.51× faster |
| argmax | 1,024 elements | 1,090.5 | 309.5 | 3.52× faster |
| Output reuse: left shift | 8 × 3, int64 | 565.0 | 160.1 | 3.53× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 531.9 | 150.4 | 3.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: round | 512 × 3, float64 | 1,030.0 | 290.1 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 900.0 | 3.56× faster |
| diff | 3 elements | 1,429.5 | 402.0 | 3.56× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 800.0 | 3.56× faster |
| Output reuse: argmax | 8 × 3, float64 | 820.0 | 230.0 | 3.57× faster |
| moveaxis | 1 × 3 | 2,070.0 | 580.0 | 3.57× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 210.0 | 3.57× faster |
| Array method: any | 1,024 elements | 936.5 | 262.0 | 3.57× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,260.2 | 1,470.1 | 3.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| array equal | 3 elements | 986.0 | 275.0 | 3.59× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| diff | 1,024 elements | 1,699.0 | 473.0 | 3.59× faster |
| log10 | 1,024 elements | 5,315.0 | 1,478.5 | 3.59× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,201.0 | 4,500.0 | 3.60× faster |
| Output reuse: argmin | 8 × 3, float64 | 830.0 | 230.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,240.1 | 620.0 | 3.61× faster |
| isneginf | 1,024 elements | 1,270.5 | 351.5 | 3.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| linspace: retstep=True | 512 samples | 3,005.1 | 830.0 | 3.62× faster |
| integer true divide | 3 elements, int64 | 556.7 | 153.6 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| integer divide | 3 elements, int64 | 557.3 | 153.6 | 3.63× faster |
| 2D vector addition | existing row, tuple as right operand | 436.6 | 120.1 | 3.64× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,001.0 | 550.0 | 3.64× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 550.3 | 151.2 | 3.64× faster |
| flatnonzero | 3 elements | 793.5 | 218.0 | 3.64× faster |
| take | 1,024 elements | 1,461.5 | 401.5 | 3.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,495.3 | 2,605.1 | 3.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 1,000.0 | 3.65× faster |
| integer operator.matmul | 3 elements, int64 | 481.8 | 131.9 | 3.65× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.5 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.5 | 600.0 | 3.67× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 52,388.0 | 14,217.1 | 3.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,850.0 | 500.0 | 3.70× faster |
| linspace: dtype=bool | 512 samples | 3,775.1 | 1,020.0 | 3.70× faster |
| random.rand | 3 elements | 500.0 | 135.0 | 3.70× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,150.0 | 850.0 | 3.71× faster |
| where | 3 elements | 512.6 | 138.1 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,596.0 | 1,231.5 | 3.73× faster |
| identity | 32 × 32 | 1,448.5 | 387.5 | 3.74× faster |
| meshgrid | two 32-element vectors | 9,075.6 | 2,426.5 | 3.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,250.0 | 600.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.5 | 800.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,250.5 | 600.0 | 3.75× faster |
| 3D vector addition | existing row, tuple as right operand | 453.9 | 121.0 | 3.75× faster |
| 2D vector subtraction | existing row, tuple as right operand | 448.3 | 119.5 | 3.75× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.1 | 590.0 | 3.76× faster |
| 2D vector addition | existing row, tuple as left operand | 432.6 | 114.9 | 3.77× faster |
| where | 1,024 elements | 1,117.4 | 296.1 | 3.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| deg2rad | 1,024 elements | 1,239.3 | 328.0 | 3.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.5 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.5 | 500.0 | 3.80× faster |
| squared distance | 1,024 elements | 1,307.0 | 343.8 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 550.0 | 3.82× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 447.6 | 116.9 | 3.83× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,430.3 | 1,940.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.1 | 460.0 | 3.85× faster |
| vecdot | 3 elements | 457.0 | 118.0 | 3.87× faster |
| Output reuse: stack | 8 × 3, float64 | 2,285.1 | 590.0 | 3.87× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 445.1 | 114.9 | 3.87× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 620.0 | 160.0 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 799.9 | 3.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 799.9 | 3.88× faster |
| linspace: dtype=int64 | 512 samples | 4,150.1 | 1,070.0 | 3.88× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,005.2 | 1,290.1 | 3.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.5 | 900.0 | 3.89× faster |
| 2D vector subtraction | existing row, tuple as left operand | 461.2 | 118.5 | 3.89× faster |
| radians | 1,024 elements | 1,194.0 | 306.7 | 3.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 950.0 | 3.89× faster |
| hstack | 1,024 elements | 1,436.5 | 368.6 | 3.90× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.1 | 390.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,755.1 | 450.0 | 3.90× faster |
| rad2deg | 1,024 elements | 1,197.5 | 306.9 | 3.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 467.8 | 119.6 | 3.91× faster |
| ones like | 1,024 elements | 1,122.0 | 286.5 | 3.92× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| integer operator.true divide | 3 elements, int64 | 567.0 | 144.6 | 3.92× faster |
| Array method: all | 3 elements | 637.2 | 162.5 | 3.92× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 982.0 | 250.0 | 3.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 472.2 | 120.2 | 3.93× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.5 | 1,400.0 | 3.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 452.4 | 115.1 | 3.93× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 450.0 | 3.93× faster |
| fromiter | 1,024 elements | 14,550.6 | 3,693.5 | 3.94× faster |
| degrees | 1,024 elements | 1,210.2 | 307.0 | 3.94× faster |
| matmul | 1,024 elements | 910.2 | 230.8 | 3.94× faster |
| linalg.norm | 1,024 elements | 1,304.8 | 329.8 | 3.96× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,690.2 | 930.1 | 3.97× faster |
| integer true divide | 1,024 elements, int64 | 1,257.5 | 315.9 | 3.98× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 452.0 | 113.4 | 3.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,800.0 | 1,200.0 | 4.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,000.0 | 1,000.0 | 4.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.5 | 1,100.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.5 | 600.0 | 4.00× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 930.5 | 232.0 | 4.01× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,279.5 | 318.9 | 4.01× faster |
| 3D vector subtraction | existing row, tuple as left operand | 480.9 | 119.8 | 4.01× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,415.5 | 3,590.1 | 4.02× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 457.0 | 113.8 | 4.02× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,365.2 | 1,335.1 | 4.02× faster |
| Output reuse: var | 512 × 3, float64 | 15,135.5 | 3,765.2 | 4.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,850.0 | 1,200.0 | 4.04× faster |
| 3D vector subtraction | existing row, tuple as right operand | 477.4 | 118.1 | 4.04× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 472.8 | 116.9 | 4.04× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,620.1 | 895.0 | 4.04× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 943.0 | 233.0 | 4.05× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,015.2 | 990.1 | 4.06× faster |
| 3D vector addition | existing row, tuple as left operand | 488.7 | 120.5 | 4.06× faster |
| broadcast shapes | 3 elements | 945.0 | 233.0 | 4.06× faster |
| ravel multi index | 3 elements | 696.0 | 171.5 | 4.06× faster |
| integer divide | 1,024 elements, int64 | 1,281.3 | 315.6 | 4.06× faster |
| broadcast shapes | 1,024 elements | 946.0 | 232.5 | 4.07× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,054.6 | 4,188.5 | 4.07× faster |
| rollaxis | 1 × 3 | 523.5 | 128.5 | 4.07× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,120.6 | 2,969.5 | 4.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,250.5 | 3,000.0 | 4.08× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,100.0 | 4.09× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 516.0 | 126.0 | 4.10× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 205.0 | 4.10× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,846.5 | 450.0 | 4.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,350.5 | 3,000.0 | 4.12× faster |
| identity | 2 × 2 | 1,234.5 | 299.5 | 4.12× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.1 | 410.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,301.1 | 7,340.2 | 4.13× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,201.0 | 2,450.5 | 4.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,501.0 | 3,000.0 | 4.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 550.0 | 4.18× faster |
| rollaxis | 16 × 64 | 539.5 | 129.0 | 4.18× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,297.5 | 14,641.1 | 4.19× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,355.1 | 1,040.1 | 4.19× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,980.1 | 710.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| expand dims | 3 elements | 1,185.0 | 281.5 | 4.21× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,400.1 | 570.0 | 4.21× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,520.0 | 360.0 | 4.22× faster |
| expand dims | 1,024 elements | 1,193.5 | 282.5 | 4.22× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,300.0 | 4.23× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,001.1 | 7,315.3 | 4.24× faster |
| Output reuse: amax | 512 × 3, float64 | 8,995.4 | 2,120.0 | 4.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,750.5 | 3,000.0 | 4.25× faster |
| unique: return index | 512 elements | 9,070.3 | 2,130.1 | 4.26× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,260.2 | 1,000.0 | 4.26× faster |
| repeat | 1,024 elements | 1,948.0 | 457.0 | 4.26× faster |
| Arguments: var correction | 512 × 3, float64 | 15,180.6 | 3,555.2 | 4.27× faster |
| broadcast to | 3 elements | 1,634.5 | 381.5 | 4.28× faster |
| linspace: endpoint=False | 512 samples | 2,810.1 | 650.0 | 4.32× faster |
| array split | 1,024 elements | 4,625.5 | 1,068.5 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,640.2 | 1,070.0 | 4.34× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.5 | 2,300.0 | 4.35× faster |
| Array protocol: reversed | 1,024 int64 elements | 23,127.8 | 5,309.8 | 4.36× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| zeros like: dtype=int | 8 elements | 830.0 | 190.0 | 4.37× faster |
| zeros like: dtype=float | 8 elements | 830.0 | 190.0 | 4.37× faster |
| broadcast to | 1,024 elements | 1,666.0 | 381.0 | 4.37× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,530.6 | 3,550.1 | 4.37× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 750.0 | 4.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| vecdot | 1,024 elements | 882.5 | 200.5 | 4.40× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,810.1 | 410.1 | 4.41× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,650.0 | 600.0 | 4.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,780.9 | 6,280.2 | 4.42× faster |
| Array protocol: iter | 1,024 int64 elements | 23,203.8 | 5,239.0 | 4.43× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,330.1 | 300.0 | 4.43× faster |
| hypot | 1,024 elements | 4,278.4 | 961.8 | 4.45× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 6,020.2 | 1,350.1 | 4.46× faster |
| meshgrid | two 3-element vectors | 7,481.6 | 1,677.5 | 4.46× faster |
| zeros like: dtype=bool | 512 elements | 895.1 | 200.0 | 4.48× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,970.0 | 440.0 | 4.48× faster |
| Output reuse: stack | 512 × 3, float64 | 4,990.2 | 1,110.1 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| Output reuse: prod | 512 × 3, float64 | 4,590.2 | 1,020.0 | 4.50× faster |
| clip | 1,024 elements | 1,693.8 | 376.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 750.0 | 4.53× faster |
| distance | 1,024 elements | 1,763.5 | 388.9 | 4.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 550.0 | 4.55× faster |
| cumsum | 1,024 elements | 4,882.0 | 1,074.0 | 4.55× faster |
| isposinf | 1,024 elements | 1,603.0 | 351.5 | 4.56× faster |
| 2D vector cross product | pre-existing rows | 349.3 | 76.0 | 4.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| full like | 3 elements | 665.0 | 144.5 | 4.60× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| indices | 32 × 32 | 2,514.5 | 543.5 | 4.63× faster |
| 3D vector dot product | pre-existing rows | 348.4 | 75.3 | 4.63× faster |
| split | 1,024 elements | 5,091.5 | 1,097.0 | 4.64× faster |
| repeat | 3 elements | 669.0 | 143.5 | 4.66× faster |
| split | 3 elements | 4,552.5 | 976.0 | 4.66× faster |
| dot | 3 elements | 355.1 | 76.1 | 4.67× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,730.1 | 370.0 | 4.68× faster |
| around | 1,024 elements | 941.5 | 200.5 | 4.70× faster |
| interp | 1,024 elements | 3,327.0 | 708.0 | 4.70× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,720.1 | 365.0 | 4.71× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,400.3 | 1,570.0 | 4.71× faster |
| full | 3 elements | 536.0 | 113.5 | 4.72× faster |
| ptp | 1,024 elements | 1,770.0 | 374.5 | 4.73× faster |
| 2D vector dot product | pre-existing rows | 347.7 | 73.5 | 4.73× faster |
| argwhere | 1,024 elements | 3,641.5 | 769.4 | 4.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,100.0 | 1,500.0 | 4.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 800.0 | 4.75× faster |
| array split | 3 elements | 4,014.5 | 844.5 | 4.75× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,570.1 | 540.0 | 4.76× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,587.5 | 333.0 | 4.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,300.0 | 4.77× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,975.1 | 620.0 | 4.80× faster |
| round | 1,024 elements | 858.8 | 178.8 | 4.80× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,300.0 | 4.83× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,800.0 | 1,200.0 | 4.83× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,420.1 | 500.0 | 4.84× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,470.1 | 510.0 | 4.84× faster |
| Output reuse: take | 512 × 3, float64 | 2,180.0 | 450.0 | 4.84× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 1,020.0 | 210.0 | 4.86× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,955.2 | 1,020.0 | 4.86× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,020.1 | 1,030.0 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,050.0 | 4.88× faster |
| interp.unordered | 3 elements | 583.0 | 119.5 | 4.88× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,656.0 | 5,660.2 | 4.89× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,920.0 | 390.0 | 4.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 2,000.0 | 4.95× faster |
| amin | 1,024 elements | 1,028.1 | 207.5 | 4.95× faster |
| Output reuse: round | 8 × 3, float64 | 795.0 | 160.0 | 4.97× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,586.3 | 6,546.6 | 4.98× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 799.9 | 5.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,080.0 | 215.0 | 5.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,250.0 | 5.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 750.0 | 5.07× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,150.0 | 2,200.0 | 5.07× faster |
| dot | 1,024 elements | 834.5 | 164.3 | 5.08× faster |
| Array method: mean | 1,024 elements | 1,657.0 | 326.0 | 5.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,201.0 | 2,400.0 | 5.08× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,985.2 | 980.0 | 5.09× faster |
| prod | 1,024 elements | 2,276.0 | 447.0 | 5.09× faster |
| operator.matmul | 3 elements | 479.0 | 94.0 | 5.10× faster |
| zeros like: dtype=int | 512 elements | 1,020.0 | 200.0 | 5.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,430.1 | 670.0 | 5.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| operator.matmul | 1,024 elements | 915.0 | 178.0 | 5.14× faster |
| amax | 1,024 elements | 1,051.1 | 204.2 | 5.15× faster |
| take | 3 elements | 698.5 | 135.5 | 5.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 1,900.0 | 5.16× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,700.1 | 520.0 | 5.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,780.1 | 340.0 | 5.24× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,485.4 | 1,810.1 | 5.24× faster |
| bincount | 1,024 elements | 1,270.0 | 242.0 | 5.25× faster |
| determinant | 32 × 32 | 6,227.7 | 1,185.9 | 5.25× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,785.1 | 530.0 | 5.25× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,300.0 | 5.26× faster |
| squared length | 1,024 elements | 855.2 | 162.3 | 5.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 850.0 | 5.29× faster |
| nonzero | 1,024 elements | 2,338.5 | 435.0 | 5.38× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,265.1 | 235.0 | 5.38× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,050.0 | 195.0 | 5.38× faster |
| linalg.det | 32 × 32 | 6,519.6 | 1,210.1 | 5.39× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,350.1 | 250.0 | 5.40× faster |
| flatnonzero | 1,024 elements | 2,683.5 | 495.5 | 5.42× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.1 | 300.0 | 5.47× faster |
| inner | 1,024 elements | 963.5 | 176.0 | 5.47× faster |
| 3D vector squared length | pre-existing rows | 403.0 | 73.2 | 5.51× faster |
| hstack | 3 elements | 955.9 | 173.1 | 5.52× faster |
| squared length | 3 elements | 402.7 | 72.8 | 5.53× faster |
| 2D vector squared length | pre-existing rows | 402.4 | 72.7 | 5.54× faster |
| interp | 3 elements | 650.5 | 117.5 | 5.54× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,092.8 | 6,337.0 | 5.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,001.0 | 1,800.0 | 5.56× faster |
| Arguments: unique options | 512 elements | 16,595.6 | 2,975.1 | 5.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,070.0 | 190.0 | 5.63× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,070.0 | 190.0 | 5.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 550.0 | 5.64× faster |
| Output reuse: sum | 8 × 3, float64 | 1,410.1 | 250.0 | 5.64× faster |
| inner | 3 elements | 520.0 | 91.5 | 5.68× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,779.1 | 1,179.5 | 5.75× faster |
| Output reuse: isneginf | 8 × 3, float64 | 920.0 | 160.0 | 5.75× faster |
| argmin | 1,024 elements | 1,106.5 | 192.0 | 5.76× faster |
| ones | 3 elements | 574.2 | 99.5 | 5.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,750.3 | 1,340.0 | 5.78× faster |
| Array protocol: contains | 1,024 int64 elements | 1,241.5 | 213.7 | 5.81× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,175.2 | 890.0 | 5.81× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,105.0 | 190.0 | 5.82× faster |
| Array method: mean | 3 elements | 1,469.0 | 252.5 | 5.82× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,460.1 | 250.0 | 5.84× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,980.1 | 510.0 | 5.84× faster |
| ravel multi index | 1,024 elements | 3,985.0 | 679.5 | 5.86× faster |
| Output reuse: prod | 8 × 3, float64 | 1,350.1 | 230.1 | 5.87× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,430.6 | 2,970.1 | 5.87× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,925.4 | 1,860.0 | 5.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 800.0 | 5.88× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,070.1 | 180.0 | 5.95× faster |
| Output reuse: amax | 8 × 3, float64 | 1,490.1 | 250.0 | 5.96× faster |
| Output reuse: amin | 512 × 3, float64 | 8,970.3 | 1,500.1 | 5.98× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,050.1 | 510.0 | 5.98× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,035.1 | 340.0 | 5.99× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,720.4 | 1,790.0 | 5.99× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,830.1 | 470.0 | 6.02× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,700.4 | 1,770.1 | 6.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,000.0 | 6.05× faster |
| linspace: dtype=int64 | 8 samples | 3,290.1 | 540.0 | 6.09× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,465.1 | 240.0 | 6.10× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,710.1 | 280.0 | 6.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,900.0 | 800.0 | 6.13× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,880.1 | 470.0 | 6.13× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,443.8 | 4,792.0 | 6.14× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,701.0 | 1,900.5 | 6.16× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,290.3 | 1,180.1 | 6.18× faster |
| Output reuse: all | 8 × 3, float64 | 1,390.0 | 225.0 | 6.18× faster |
| Output reuse: any | 8 × 3, float64 | 1,425.1 | 230.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,390.3 | 1,190.0 | 6.21× faster |
| isclose | 1,024 elements | 11,016.6 | 1,770.5 | 6.22× faster |
| Output reuse: amin | 8 × 3, float64 | 1,500.1 | 240.0 | 6.25× faster |
| unique: return index | 8 elements | 2,940.1 | 470.0 | 6.26× faster |
| diagflat | 32 elements | 2,838.5 | 453.5 | 6.26× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,301.0 | 1,800.0 | 6.28× faster |
| linspace: dtype=float64 | 8 samples | 2,840.1 | 450.0 | 6.31× faster |
| argmax | 3 elements | 809.5 | 128.0 | 6.32× faster |
| argmin | 3 elements | 819.0 | 129.5 | 6.32× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,282.0 | 202.5 | 6.33× faster |
| around | 3 elements | 768.0 | 120.5 | 6.37× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,340.0 | 210.0 | 6.38× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.5 | 1,900.0 | 6.42× faster |
| sum | 1,024 elements | 1,178.7 | 182.5 | 6.46× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,800.0 | 6.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,150.5 | 1,100.0 | 6.50× faster |
| linspace: dtype=bool | 8 samples | 3,060.1 | 470.0 | 6.51× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| zeros like | 1,024 elements | 977.0 | 149.2 | 6.55× faster |
| array | 1,024 elements | 25,150.1 | 3,819.9 | 6.58× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,385.0 | 210.1 | 6.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 8,049.1 | 1,213.0 | 6.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,100.0 | 6.64× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.5 | 600.0 | 6.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,400.0 | 1,100.0 | 6.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,050.5 | 600.0 | 6.75× faster |
| round | 3 elements | 666.3 | 97.8 | 6.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.5 | 1,100.0 | 6.82× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,601.0 | 1,700.0 | 6.82× faster |
| outer | 3 elements | 1,158.5 | 169.5 | 6.83× faster |
| Output reuse: take | 8 × 3, float64 | 1,370.1 | 200.0 | 6.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,550.5 | 1,100.0 | 6.86× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,860.1 | 270.0 | 6.89× faster |
| ones like | 3 elements | 840.5 | 122.0 | 6.89× faster |
| linspace | 1,024 elements | 3,325.0 | 482.3 | 6.89× faster |
| argsort | 3 elements, non-monotonic | 933.5 | 135.0 | 6.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,150.5 | 600.0 | 6.92× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,215.5 | 175.0 | 6.95× faster |
| Arguments: interp period | 8 elements | 5,780.2 | 830.0 | 6.96× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 17,505.7 | 2,510.1 | 6.97× faster |
| searchsorted | 3 elements | 679.0 | 97.0 | 7.00× faster |
| interp.unordered | 1,024 elements | 43,942.9 | 6,241.6 | 7.04× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 160.0 | 7.06× faster |
| linspace: retstep=True | 8 samples | 2,615.1 | 370.0 | 7.07× faster |
| linspace: endpoint=False | 8 samples | 2,405.1 | 340.0 | 7.07× faster |
| any | 3 elements | 1,227.0 | 173.0 | 7.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.5 | 1,000.0 | 7.10× faster |
| diagflat | 3 elements | 2,520.0 | 354.5 | 7.11× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,360.0 | 190.0 | 7.16× faster |
| zeros like | 3 elements | 719.9 | 100.1 | 7.19× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,811.5 | 251.0 | 7.22× faster |
| tile | 1,024 elements | 2,329.0 | 321.5 | 7.24× faster |
| random.uniform | 3 elements | 1,348.0 | 185.5 | 7.27× faster |
| cumsum | 3 elements | 1,060.5 | 144.5 | 7.34× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,600.0 | 1,700.0 | 7.41× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,145.9 | 3,660.2 | 7.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,450.0 | 600.0 | 7.42× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,860.0 | 250.0 | 7.44× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,795.0 | 240.0 | 7.48× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,245.9 | 3,640.1 | 7.48× faster |
| allclose | 1,024 elements | 12,470.1 | 1,659.0 | 7.52× faster |
| isneginf | 3 elements | 887.0 | 117.5 | 7.55× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,480.1 | 460.1 | 7.56× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,500.0 | 1,650.0 | 7.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,601.0 | 1,000.5 | 7.60× faster |
| ptp | 3 elements | 1,523.0 | 199.0 | 7.65× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,380.0 | 180.0 | 7.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,915.9 | 3,620.1 | 7.71× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,843.5 | 239.0 | 7.71× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,521.0 | 3,690.1 | 7.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,535.9 | 3,430.1 | 7.74× faster |
| cumprod | 3 elements | 1,002.9 | 129.1 | 7.77× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,641.0 | 3,670.1 | 7.80× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,641.7 | 2,497.0 | 7.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,941.0 | 3,660.2 | 7.91× faster |
| prod | 3 elements | 996.5 | 125.0 | 7.97× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 500.5 | 7.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,211.0 | 3,640.1 | 8.02× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,456.5 | 181.0 | 8.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.5 | 900.0 | 8.11× faster |
| sum | 3 elements | 954.2 | 116.2 | 8.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 800.0 | 8.25× faster |
| 3D vector squared distance | pre-existing rows | 639.9 | 76.7 | 8.34× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,591.0 | 190.5 | 8.35× faster |
| 2D vector squared distance | pre-existing rows | 643.8 | 77.0 | 8.36× faster |
| indices | 2 × 2 | 1,876.5 | 223.5 | 8.40× faster |
| any | 1,024 elements | 1,442.0 | 171.0 | 8.43× faster |
| squared distance | 3 elements | 641.2 | 75.9 | 8.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 850.0 | 8.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.5 | 850.0 | 8.47× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,950.1 | 230.0 | 8.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| amax | 3 elements | 971.3 | 114.0 | 8.52× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,980.1 | 230.0 | 8.61× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,928.0 | 221.5 | 8.70× faster |
| amin | 3 elements | 952.3 | 108.7 | 8.76× faster |
| 2D vector length (norm) | pre-existing rows | 744.6 | 84.5 | 8.81× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,125.5 | 1,590.0 | 8.88× faster |
| interp.periodic | 3 elements | 6,231.6 | 698.5 | 8.92× faster |
| 3D vector length (norm) | pre-existing rows | 749.7 | 83.9 | 8.94× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,533.5 | 171.5 | 8.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,250.5 | 800.0 | 9.06× faster |
| cross | 1,024 × 3 | 17,051.5 | 1,880.6 | 9.07× faster |
| mean | 1,024 elements | 2,012.0 | 217.5 | 9.25× faster |
| clip | 3 elements | 1,392.5 | 150.3 | 9.26× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,206.5 | 130.0 | 9.28× faster |
| isposinf | 3 elements | 1,114.5 | 119.0 | 9.37× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,435.1 | 260.0 | 9.37× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,541.5 | 164.5 | 9.37× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,450.1 | 260.0 | 9.42× faster |
| Output reuse: any | 512 × 3, float64 | 5,200.2 | 550.0 | 9.45× faster |
| var | 1,024 elements | 6,013.0 | 629.0 | 9.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.5 | 700.0 | 9.57× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,920.0 | 200.0 | 9.60× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,730.0 | 180.0 | 9.61× faster |
| 3D vector distance | pre-existing rows | 1,036.2 | 107.6 | 9.63× faster |
| std | 1,024 elements | 6,425.1 | 665.0 | 9.66× faster |
| sin | 1,024 elements | 4,143.6 | 428.4 | 9.67× faster |
| roll | 1,024 elements | 4,754.5 | 490.0 | 9.70× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 700.0 | 9.71× faster |
| cos | 1,024 elements | 4,235.8 | 431.2 | 9.82× faster |
| linalg.norm | 3 elements | 821.7 | 83.0 | 9.90× faster |
| Output reuse: mean | 8 × 3, float64 | 2,485.1 | 250.0 | 9.94× faster |
| 2D vector distance | pre-existing rows | 1,085.9 | 108.8 | 9.98× faster |
| all | 3 elements | 1,146.0 | 114.8 | 9.98× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,950.3 | 890.0 | 10.06× faster |
| fabs | 1,024 elements | 2,246.0 | 222.0 | 10.12× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,150.0 | 700.0 | 10.21× faster |
| tan | 1,024 elements | 4,597.3 | 449.2 | 10.23× faster |
| random.randint | 3 elements | 3,038.5 | 293.5 | 10.35× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,250.0 | 600.0 | 10.42× faster |
| distance | 3 elements | 1,086.7 | 103.7 | 10.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 600.5 | 10.49× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,317.1 | 595.5 | 10.61× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,578.5 | 240.0 | 10.74× faster |
| 2D vector normalization | pre-existing rows | 1,170.3 | 107.4 | 10.90× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,080.1 | 190.0 | 10.95× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,700.0 | 600.0 | 11.17× faster |
| linalg.det | 3 × 3 | 1,473.5 | 131.7 | 11.19× faster |
| determinant | 3 × 3 | 1,471.5 | 131.0 | 11.23× faster |
| mean | 3 elements | 1,743.5 | 153.0 | 11.40× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,240.1 | 280.1 | 11.57× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,848.5 | 159.5 | 11.59× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,945.1 | 250.0 | 11.78× faster |
| Output reuse: std | 8 × 3, float64 | 5,895.2 | 500.0 | 11.79× faster |
| Output reuse: var | 8 × 3, float64 | 5,565.2 | 470.0 | 11.84× faster |
| linspace | 3 elements | 2,547.4 | 213.9 | 11.91× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,843.2 | 1,665.5 | 11.91× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,728.5 | 145.0 | 11.92× faster |
| Arguments: unique equal nan | 8 elements | 5,000.2 | 410.0 | 12.20× faster |
| normalize | 3 elements | 1,201.4 | 98.2 | 12.23× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 94,798.3 | 7,674.1 | 12.35× faster |
| unique: return counts | 8 elements | 5,325.2 | 430.0 | 12.38× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,840.4 | 1,020.0 | 12.59× faster |
| argwhere | 3 elements | 1,545.4 | 122.0 | 12.67× faster |
| Output reuse: all | 512 × 3, float64 | 6,460.2 | 500.0 | 12.92× faster |
| nansum | 1,024 elements, finite/NaN | 4,581.0 | 354.5 | 12.92× faster |
| 3D vector normalization | pre-existing rows | 1,288.9 | 99.3 | 12.98× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,069.0 | 158.0 | 13.09× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,675.3 | 580.0 | 13.23× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,051.0 | 2,260.1 | 13.30× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,200.3 | 600.0 | 13.67× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,841.0 | 2,085.1 | 13.83× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,376.0 | 2,115.1 | 13.89× faster |
| roll | 3 elements | 4,474.0 | 321.5 | 13.92× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,001.0 | 2,070.1 | 14.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,346.1 | 2,270.1 | 14.25× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,840.3 | 620.0 | 14.26× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,705.2 | 400.1 | 14.26× faster |
| tile | 3 elements | 2,003.0 | 140.0 | 14.31× faster |
| Arguments: unique options | 8 elements | 8,890.3 | 620.0 | 14.34× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,311.0 | 2,020.1 | 14.51× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,311.0 | 2,020.1 | 14.51× faster |
| Arguments: var correction | 8 × 3, float64 | 5,370.2 | 370.0 | 14.51× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,486.1 | 2,230.0 | 14.57× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,027.0 | 3,832.0 | 14.62× faster |
| Array protocol: contains | 3 int64 elements | 1,006.9 | 68.1 | 14.79× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,000.3 | 400.0 | 15.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,605.2 | 360.1 | 15.57× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,310.2 | 340.0 | 15.62× faster |
| Arguments: std correction | 8 × 3, float64 | 5,680.2 | 360.0 | 15.78× faster |
| nanmin | 3 elements, finite/NaN | 1,905.0 | 112.5 | 16.93× faster |
| nanmax | 3 elements, finite/NaN | 1,955.5 | 114.5 | 17.08× faster |
| unique | 1,024 elements | 8,413.0 | 482.2 | 17.45× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,205.9 | 1,530.1 | 17.78× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,255.9 | 1,520.0 | 17.93× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,800.0 | 211.0 | 18.01× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,954.5 | 163.5 | 18.07× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,234.2 | 1,339.0 | 18.10× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,135.7 | 920.0 | 18.63× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,530.9 | 1,420.0 | 18.68× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,989.5 | 208.5 | 19.13× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,025.9 | 1,410.0 | 19.17× faster |
| unique | 3 elements | 4,901.0 | 233.5 | 20.99× faster |
| nansum | 3 elements, finite/NaN | 2,412.5 | 109.5 | 22.03× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,425.7 | 720.0 | 26.98× faster |
| unique: axis=0, return index | 8 × 2 | 16,060.6 | 520.0 | 30.89× faster |
| unique: axis=0, return counts | 512 × 2 | 136,029.7 | 4,365.2 | 31.16× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,895.7 | 690.0 | 31.73× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 150,115.2 | 4,630.1 | 32.42× faster |
| isclose | 3 elements | 8,874.1 | 267.0 | 33.24× faster |
| unique: axis=0, return counts | 8 × 2 | 18,275.6 | 530.0 | 34.48× faster |
| std | 3 elements | 5,476.0 | 157.0 | 34.88× faster |
| unique: axis=0, return index | 512 × 2 | 141,029.8 | 3,890.2 | 36.25× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 201,552.5 | 5,340.2 | 37.74× faster |
| var | 3 elements | 5,096.5 | 120.0 | 42.47× faster |
| allclose | 3 elements | 10,002.1 | 147.5 | 67.81× faster |
| 3D vector cross product | pre-existing rows | 11,460.1 | 101.8 | 112.57× faster |
| cross | 3 elements | 12,030.5 | 101.5 | 118.53× faster |
| Array protocol: repr | 3 int64 elements | 13,590.5 | 113.2 | 120.06× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,280.2 | 167.0 | 127.43× faster |
| coplanar | 4 points | 14,848.1 | 53.0 | 280.15× faster |
| coplanar | 1,024 points | 819,110.1 | 974.5 | 840.54× faster |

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
