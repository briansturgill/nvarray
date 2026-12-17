# nvarray full benchmark (aarch64, linux)

**2026-12-16 17:10 MST** · **4226 benchmark measurements** · **2113 NumPy comparisons**

nvarray faster than NumPy: **2087/2113**
Median nvarray vs NumPy: **2.69× faster** · Average nvarray vs NumPy: **4.14× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 373.0 | 608.0 | 1.63× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 392.0 | 558.5 | 1.42× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 393.0 | 540.0 | 1.37× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 403.0 | 542.0 | 1.34× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,075.5 | 6,560.5 | 1.29× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,121.5 | 6,535.5 | 1.28× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 328.0 | 402.5 | 1.23× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 320.0 | 385.5 | 1.20× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 323.5 | 382.5 | 1.18× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 338.5 | 398.5 | 1.18× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 338.5 | 397.5 | 1.17× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 336.0 | 369.5 | 1.10× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 8,735.0 | 9,260.0 | 1.06× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,682.0 | 9,203.0 | 1.06× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.5 | 56.2 | 1.05× slower |
| Strided predicates: signbit **NumPy wins** | 256 × 128, float64, fully reversed | 4,941.5 | 5,130.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 70.5 | 72.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 71.0 | 72.5 | 1.02× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,979.0 | 5,068.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 71.0 | 72.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 71.0 | 72.0 | 1.01× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,701.5 | 5,719.0 | 1.00× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,696.5 | 5,713.0 | 1.00× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 9,118.5 | 9,142.5 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.5 | 53.6 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,683.0 | 5,680.5 | 1.00× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,722.5 | 10,687.5 | 1.00× faster |
| Array method: tolist | 3 elements | 134.7 | 133.6 | 1.01× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,832.5 | 5,705.5 | 1.02× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,348.5 | 6,193.0 | 1.03× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,382.5 | 6,221.0 | 1.03× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,775.5 | 5,629.0 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,067.0 | 82,878.5 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,025.0 | 69,834.5 | 1.03× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,673.0 | 8,405.5 | 1.03× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,377.0 | 6,171.0 | 1.03× faster |
| Arguments: asarray copy | 8 × 3, float64 | 145.0 | 140.0 | 1.04× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,358.0 | 6,137.5 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 211.6 | 203.6 | 1.04× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,715.0 | 8,345.0 | 1.04× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,413.0 | 6,139.5 | 1.04× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,748.5 | 8,358.0 | 1.05× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,729.5 | 8,336.0 | 1.05× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,439.0 | 6,146.0 | 1.05× faster |
| Column-major output: add | 128 × 256, float64, transposed | 9,209.5 | 8,670.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,444.5 | 15,404.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,653.0 | 10,478.5 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 269.9 | 242.1 | 1.11× faster |
| Array method: reshape | 1,024 elements | 168.3 | 150.9 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,021.5 | 63,499.5 | 1.12× faster |
| Array method: transpose | 3 elements | 188.5 | 166.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 246.0 | 215.5 | 1.14× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.0 | 123.0 | 1.15× faster |
| Array method: tobytes | 3 elements | 101.5 | 88.4 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,283.7 | 1,097.6 | 1.17× faster |
| Array method: transpose | 1,024 elements | 194.0 | 165.5 | 1.17× faster |
| remainder | 3 elements | 264.2 | 224.2 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,661.0 | 50,424.0 | 1.18× faster |
| zeros | 1,024 elements | 209.7 | 176.9 | 1.19× faster |
| Array method: ravel | 1,024 elements | 115.6 | 96.5 | 1.20× faster |
| mod | 3 elements | 261.4 | 216.9 | 1.21× faster |
| Array method: ravel | 3 elements | 114.3 | 94.7 | 1.21× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,974.0 | 4,062.5 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,525.5 | 10,170.0 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,382.2 | 1,121.7 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| empty | 1,024 elements | 147.7 | 117.4 | 1.26× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| nvarray | 3 elements | 135.8 | 102.6 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 850.0 | 640.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 600.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Column-major output: add | 16 × 8, float64, transposed | 369.0 | 272.0 | 1.36× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 353.5 | 259.5 | 1.36× faster |
| Array method: reshape | 3 elements | 176.3 | 128.7 | 1.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,040.0 | 9,500.0 | 1.37× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 355.5 | 258.5 | 1.38× faster |
| sqrt | 1,024 elements | 576.1 | 418.3 | 1.38× faster |
| empty | 3 elements | 124.1 | 89.6 | 1.39× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 350.5 | 252.5 | 1.39× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,773.5 | 1,982.4 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| zeros | 3 elements | 134.1 | 95.7 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,790.0 | 9,840.0 | 1.40× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,287.5 | 1,630.5 | 1.40× faster |
| nvarray | 1,024 elements | 203.6 | 145.0 | 1.40× faster |
| integer less equal | 1,024 elements, int64 | 394.4 | 280.4 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,010.0 | 9,955.0 | 1.41× faster |
| multiply | 1,024 elements | 452.6 | 321.5 | 1.41× faster |
| less equal | 1,024 elements | 414.8 | 294.1 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| integer equal | 1,024 elements, int64 | 393.6 | 278.4 | 1.41× faster |
| integer operator.greater equal | 1,024 elements, int64 | 420.2 | 296.5 | 1.42× faster |
| integer less | 1,024 elements, int64 | 395.5 | 278.9 | 1.42× faster |
| less | 1,024 elements | 414.1 | 291.9 | 1.42× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 310.0 | 1.42× faster |
| integer greater equal | 1,024 elements, int64 | 395.6 | 277.4 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 360.0 | 252.0 | 1.43× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 345.5 | 240.5 | 1.44× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,485.0 | 7,298.0 | 1.44× faster |
| greater equal | 1,024 elements | 403.0 | 280.2 | 1.44× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 348.0 | 240.5 | 1.45× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 351.0 | 241.5 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 550.0 | 1.45× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 352.5 | 241.5 | 1.46× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 350.5 | 239.0 | 1.47× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| Output reuse: isnan | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,665.0 | 10,643.5 | 1.47× faster |
| equal | 1,024 elements | 408.7 | 277.6 | 1.47× faster |
| Column-major output: less | 16 × 8, float64, transposed | 360.0 | 243.5 | 1.48× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 353.5 | 238.5 | 1.48× faster |
| greater | 1,024 elements | 410.1 | 276.6 | 1.48× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| integer greater | 1,024 elements, int64 | 415.7 | 279.5 | 1.49× faster |
| bitwise or | 1,024 elements | 512.4 | 344.1 | 1.49× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 363.0 | 243.0 | 1.49× faster |
| float64 | scalar 3 | 130.0 | 87.0 | 1.49× faster |
| integer operator.less equal | 1,024 elements, int64 | 436.0 | 291.4 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| integer operator.greater | 1,024 elements, int64 | 419.3 | 279.1 | 1.50× faster |
| integer operator.equal | 1,024 elements, int64 | 416.4 | 276.5 | 1.51× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 479.0 | 318.0 | 1.51× faster |
| integer subtract | 1,024 elements, int64 | 459.9 | 304.9 | 1.51× faster |
| float64 | scalar 1,024 | 130.5 | 86.5 | 1.51× faster |
| random.seed | seed value | 1,437.5 | 951.5 | 1.51× faster |
| array | 3 elements | 218.3 | 144.4 | 1.51× faster |
| Output reuse: add | 512 × 3, float64 | 635.0 | 420.0 | 1.51× faster |
| Column-major output: add | 16 × 8, int64, transposed | 365.5 | 241.5 | 1.51× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,973.5 | 3,279.0 | 1.52× faster |
| integer operator.less | 1,024 elements, int64 | 424.3 | 279.1 | 1.52× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 230.0 | 1.52× faster |
| Output reuse: radians | 8 × 3, float64 | 305.0 | 200.0 | 1.53× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,615.0 | 1,058.5 | 1.53× faster |
| sqrt out | 512 elements | 490.0 | 320.0 | 1.53× faster |
| Output reuse: multiply | 512 × 3, float64 | 630.0 | 410.0 | 1.54× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,205.5 | 9,883.0 | 1.54× faster |
| integer operator.subtract | 1,024 elements, int64 | 482.3 | 312.8 | 1.54× faster |
| integer not equal | 1,024 elements, int64 | 457.0 | 294.5 | 1.55× faster |
| deg2rad | 3 elements | 216.1 | 139.2 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| not equal | 1,024 elements | 441.5 | 283.7 | 1.56× faster |
| log1p | 3 elements | 246.5 | 158.0 | 1.56× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,790.0 | 3,710.0 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,770.0 | 3,690.0 | 1.56× faster |
| true divide | 3 elements | 237.9 | 151.7 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| bitwise and | 1,024 elements | 486.7 | 309.6 | 1.57× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,030.0 | 1,290.0 | 1.57× faster |
| random.rand | 1,024 elements | 3,864.0 | 2,454.5 | 1.57× faster |
| bitwise xor | 1,024 elements | 518.3 | 329.1 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,320.0 | 1.58× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 590.0 | 1.58× faster |
| Array method: copy | 1,024 elements | 319.2 | 202.4 | 1.58× faster |
| iterable | 3 elements | 113.0 | 71.5 | 1.58× faster |
| integer power | 3 elements, int64 | 243.4 | 153.9 | 1.58× faster |
| iterable | 1,024 elements | 111.5 | 70.5 | 1.58× faster |
| radians | 3 elements | 219.2 | 138.1 | 1.59× faster |
| Array method: all | 1,024 elements | 786.0 | 495.0 | 1.59× faster |
| Array method: flatten | 1,024 elements | 328.4 | 206.3 | 1.59× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,047.5 | 3,794.0 | 1.59× faster |
| floor divide | 3 elements | 256.8 | 161.0 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 9,700.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| integer multiply | 1,024 elements, int64 | 603.1 | 375.8 | 1.60× faster |
| Array method: flatten | 3 elements | 177.5 | 110.6 | 1.60× faster |
| divide | 3 elements | 243.8 | 151.9 | 1.61× faster |
| arctan | 1,024 elements | 3,476.5 | 2,162.5 | 1.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: divmod | 8 × 3, float64 | 840.0 | 520.0 | 1.62× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,342.5 | 7,008.5 | 1.62× faster |
| integer subtract | 3 elements, int64 | 241.3 | 149.0 | 1.62× faster |
| floor divide | 1,024 elements | 4,905.4 | 3,028.3 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| right shift | 3 elements | 245.4 | 151.0 | 1.63× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 430.0 | 1.63× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| integer pow | 3 elements, int64 | 240.8 | 147.5 | 1.63× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| integer add | 3 elements, int64 | 242.0 | 147.7 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| Output reuse: divide | 512 × 3, float64 | 690.0 | 420.0 | 1.64× faster |
| operator.xor | 1,024 elements | 509.6 | 309.8 | 1.64× faster |
| sin out | 8 elements | 330.0 | 200.0 | 1.65× faster |
| Arguments: empty like shape | 512 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 499.2 | 302.1 | 1.65× faster |
| Array method: copy | 3 elements | 172.5 | 104.1 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,650.0 | 1.66× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 530.8 | 318.8 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| logical and | 1,024 elements | 753.7 | 451.5 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,350.0 | 5,600.0 | 1.67× faster |
| integer greater | 3 elements, int64 | 249.9 | 149.2 | 1.67× faster |
| logical or | 1,024 elements | 745.8 | 445.2 | 1.68× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| integer mod | 3 elements, int64 | 253.8 | 151.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| Output reuse: trunc | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 2,540.1 | 1,499.7 | 1.69× faster |
| Output reuse: ceil | 512 × 3, float64 | 475.0 | 280.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 850.0 | 500.0 | 1.70× faster |
| Output reuse: negative | 512 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 500.0 | 1.70× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,492.0 | 7,924.5 | 1.70× faster |
| integer operator.multiply | 1,024 elements, int64 | 660.1 | 386.9 | 1.71× faster |
| trunc | 3 elements | 245.0 | 143.5 | 1.71× faster |
| integer floor divide | 3 elements, int64 | 239.4 | 140.2 | 1.71× faster |
| bitwise and | 3 elements | 255.5 | 149.4 | 1.71× faster |
| bitwise xor | 3 elements | 252.1 | 147.3 | 1.71× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,003.0 | 7,004.5 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: concatenate | 8 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,516.5 | 7,284.5 | 1.72× faster |
| Array method: max | 1,024 elements | 471.8 | 273.7 | 1.72× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| divide | 1,024 elements | 460.4 | 266.8 | 1.73× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 220.0 | 1.73× faster |
| integer operator.remainder | 3 elements, int64 | 273.1 | 157.9 | 1.73× faster |
| integer operator.power | 3 elements, int64 | 273.2 | 157.4 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,285.0 | 740.0 | 1.74× faster |
| less | 3 elements | 251.8 | 145.0 | 1.74× faster |
| integer maximum | 1,024 elements, int64 | 426.2 | 245.3 | 1.74× faster |
| bitwise or | 3 elements | 242.7 | 139.6 | 1.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 870.0 | 500.0 | 1.74× faster |
| arcsinh | 3 elements | 252.0 | 144.5 | 1.74× faster |
| integer operator.not equal | 1,024 elements, int64 | 496.1 | 284.0 | 1.75× faster |
| integer equal | 3 elements, int64 | 249.0 | 142.5 | 1.75× faster |
| integer multiply | 3 elements, int64 | 239.9 | 137.1 | 1.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: fromiter count | 8 Python integers | 580.0 | 330.0 | 1.76× faster |
| not equal | 3 elements | 249.7 | 141.9 | 1.76× faster |
| integer less | 3 elements, int64 | 242.5 | 137.7 | 1.76× faster |
| isnan | 1,024 elements | 399.0 | 226.5 | 1.76× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.0 | 6,280.0 | 1.77× faster |
| integer less equal | 3 elements, int64 | 241.4 | 136.6 | 1.77× faster |
| fromiter | 3 elements | 431.5 | 244.0 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.5 | 151.1 | 1.77× faster |
| fabs | 3 elements | 244.5 | 138.0 | 1.77× faster |
| degrees | 3 elements | 227.0 | 128.1 | 1.77× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| integer remainder | 3 elements, int64 | 269.8 | 152.1 | 1.77× faster |
| isinf | 1,024 elements | 400.5 | 225.5 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| concatenate | 3 elements | 405.5 | 227.5 | 1.78× faster |
| logical xor | 3 elements | 256.1 | 143.6 | 1.78× faster |
| arcsinh | 1,024 elements | 7,250.0 | 4,061.5 | 1.79× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| true divide | 1,024 elements | 472.2 | 264.1 | 1.79× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 465.0 | 260.0 | 1.79× faster |
| greater equal | 3 elements | 248.8 | 139.1 | 1.79× faster |
| integer divmod | 3 elements, int64 | 540.6 | 302.2 | 1.79× faster |
| Array method: min | 1,024 elements | 447.8 | 250.2 | 1.79× faster |
| rad2deg | 3 elements | 218.8 | 122.2 | 1.79× faster |
| subtract | 1,024 elements | 428.9 | 239.5 | 1.79× faster |
| equal | 3 elements | 259.5 | 144.7 | 1.79× faster |
| where(condition): 1d | 8 elements | 305.0 | 170.0 | 1.79× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| left shift | 3 elements | 254.8 | 142.0 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 405.0 | 225.0 | 1.80× faster |
| Output reuse: sign | 512 × 3, float64 | 965.0 | 535.0 | 1.80× faster |
| empty like | 3 elements | 213.0 | 118.0 | 1.81× faster |
| add | 1,024 elements | 432.2 | 239.4 | 1.81× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,285.0 | 710.0 | 1.81× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: isnan | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| integer minimum | 1,024 elements, int64 | 423.5 | 232.8 | 1.82× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,263.3 | 2,341.7 | 1.82× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,850.0 | 8,700.0 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 420.0 | 230.0 | 1.83× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,903.5 | 13,637.0 | 1.83× faster |
| integer not equal | 3 elements, int64 | 256.8 | 140.6 | 1.83× faster |
| sinh | 3 elements | 251.5 | 137.5 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 880.0 | 480.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,050.0 | 2,750.0 | 1.84× faster |
| greater | 3 elements | 262.5 | 142.9 | 1.84× faster |
| integer greater equal | 3 elements, int64 | 256.5 | 139.3 | 1.84× faster |
| 2D vector component-wise division | pre-existing rows | 263.1 | 142.7 | 1.84× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,200.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Array protocol: pickle | 3 int64 elements | 3,823.2 | 2,070.1 | 1.85× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| frombuffer.writable | 1,024 elements | 184.5 | 99.0 | 1.86× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,510.0 | 810.0 | 1.86× faster |
| unique: return counts | 512 elements | 7,140.0 | 3,830.0 | 1.86× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 370.0 | 1.86× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 820.0 | 1.87× faster |
| integer operator.greater | 3 elements, int64 | 264.9 | 141.9 | 1.87× faster |
| ndim | 1,024 elements | 160.0 | 85.5 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 5,200.0 | 1.88× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: clip | 512 × 3, float64 | 1,800.0 | 960.0 | 1.88× faster |
| log10 | 3 elements | 244.0 | 130.0 | 1.88× faster |
| ndim | 3 elements | 160.5 | 85.5 | 1.88× faster |
| arcsin | 3 elements | 260.0 | 138.5 | 1.88× faster |
| operator.divmod | 3 elements | 566.7 | 301.6 | 1.88× faster |
| logical or | 3 elements | 246.9 | 131.3 | 1.88× faster |
| expm1 | 3 elements | 244.5 | 130.0 | 1.88× faster |
| Output reuse: exp | 512 × 3, float64 | 4,855.0 | 2,580.0 | 1.88× faster |
| random.uniform | 1,024 elements | 4,832.0 | 2,564.5 | 1.88× faster |
| frombuffer.writable | 3 elements | 186.0 | 98.5 | 1.89× faster |
| operator.xor | 3 elements | 267.4 | 141.6 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,700.0 | 1.89× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 270.0 | 1.89× faster |
| Output reuse: log | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| Array method: astype | 3 elements | 222.3 | 117.3 | 1.90× faster |
| sin | 3 elements | 223.8 | 118.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Arguments: take clip | 512 × 3, float64 | 1,900.0 | 1,000.0 | 1.90× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| exp | 1,024 elements | 3,196.5 | 1,680.5 | 1.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| 3D vector component-wise division | pre-existing rows | 277.9 | 145.6 | 1.91× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 550.0 | 1.91× faster |
| concatenate | 1,024 elements | 792.0 | 414.5 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| arctan | 3 elements | 241.5 | 126.0 | 1.92× faster |
| less equal | 3 elements | 261.4 | 136.3 | 1.92× faster |
| expm1 | 1,024 elements | 3,905.0 | 2,035.5 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| Output reuse: log2 | 8 × 3, float64 | 365.0 | 190.0 | 1.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 640.0 | 1.92× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 364.5 | 189.5 | 1.92× faster |
| Output reuse: less equal | 512 × 3, float64 | 635.0 | 330.0 | 1.92× faster |
| operator.left shift | 3 elements | 269.7 | 139.8 | 1.93× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,850.0 | 5,100.0 | 1.93× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.1 | 136.7 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 890.0 | 460.0 | 1.93× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 890.0 | 460.0 | 1.93× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| integer operator.multiply | 3 elements, int64 | 262.7 | 135.6 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: equal | 512 × 3, float64 | 620.0 | 320.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| operator.right shift | 3 elements | 265.8 | 136.8 | 1.94× faster |
| ceil | 1,024 elements | 358.4 | 184.3 | 1.94× faster |
| integer operator.add | 3 elements, int64 | 278.0 | 142.9 | 1.95× faster |
| arctan2 | 3 elements | 269.5 | 138.5 | 1.95× faster |
| integer operator.greater equal | 3 elements, int64 | 278.7 | 143.2 | 1.95× faster |
| arccos | 3 elements | 219.4 | 112.6 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 232.0 | 119.0 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: fmin | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| log2 | 3 elements | 243.5 | 124.5 | 1.96× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 460.0 | 1.96× faster |
| column stack | 1,024 elements | 1,822.0 | 930.5 | 1.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,250.0 | 1.96× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| Output reuse: arcsin | 8 × 3, float64 | 375.0 | 190.0 | 1.97× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 400.0 | 1.97× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 400.0 | 1.97× faster |
| integer operator.less | 3 elements, int64 | 264.2 | 133.5 | 1.98× faster |
| where(condition): 2d | 8 × 2 | 495.0 | 250.0 | 1.98× faster |
| minimum | 1,024 elements | 445.9 | 225.0 | 1.98× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,800.0 | 1.99× faster |
| operator.floordiv | 3 elements | 265.9 | 133.8 | 1.99× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 795.0 | 400.0 | 1.99× faster |
| absolute | 1,024 elements | 369.2 | 185.7 | 1.99× faster |
| exp | 3 elements | 244.0 | 122.5 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,730.0 | 3,880.0 | 1.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 520.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| log | 3 elements | 246.0 | 123.0 | 2.00× faster |
| maximum | 1,024 elements | 444.0 | 221.0 | 2.01× faster |
| integer operator.less equal | 3 elements, int64 | 279.5 | 139.1 | 2.01× faster |
| integer negative | 1,024 elements, int64 | 380.1 | 189.1 | 2.01× faster |
| logical not | 1,024 elements | 710.4 | 352.8 | 2.01× faster |
| log1p | 1,024 elements | 5,017.5 | 2,490.5 | 2.01× faster |
| fmin | 1,024 elements | 514.0 | 255.0 | 2.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,600.0 | 2.02× faster |
| hypot | 3 elements | 246.5 | 121.8 | 2.02× faster |
| integer operator.subtract | 3 elements, int64 | 267.0 | 131.9 | 2.02× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,895.5 | 4,394.0 | 2.02× faster |
| sign | 1,024 elements | 699.5 | 345.4 | 2.03× faster |
| integer operator.not equal | 3 elements, int64 | 277.5 | 136.9 | 2.03× faster |
| tan | 3 elements | 230.6 | 113.7 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| right shift | 1,024 elements | 551.2 | 271.6 | 2.03× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 320.0 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,400.0 | 2.04× faster |
| logical and | 3 elements | 258.2 | 126.8 | 2.04× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,310.0 | 1,129.0 | 2.05× faster |
| isfinite | 3 elements | 243.5 | 119.0 | 2.05× faster |
| Output reuse: fmax | 512 × 3, float64 | 880.0 | 430.0 | 2.05× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| trunc | 1,024 elements | 438.5 | 214.0 | 2.05× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 402.5 | 195.0 | 2.06× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| isnan | 3 elements | 243.0 | 117.5 | 2.07× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 145.0 | 2.07× faster |
| integer operator.equal | 3 elements, int64 | 279.0 | 134.8 | 2.07× faster |
| signbit | 3 elements | 237.0 | 114.5 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| isinf | 3 elements | 243.5 | 117.5 | 2.07× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 4,880.0 | 2.08× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 510.0 | 2.08× faster |
| copy | 3 elements | 302.0 | 145.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| floor | 1,024 elements | 387.8 | 186.1 | 2.08× faster |
| fmax | 1,024 elements | 522.0 | 250.5 | 2.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,335.0 | 1,120.0 | 2.08× faster |
| copy | 1,024 elements | 481.0 | 230.5 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,150.0 | 2.09× faster |
| empty like | 1,024 elements | 249.5 | 119.5 | 2.09× faster |
| integer maximum | 3 elements, int64 | 239.0 | 114.4 | 2.09× faster |
| integer minimum | 3 elements, int64 | 240.0 | 114.8 | 2.09× faster |
| Array method: max | 3 elements | 355.0 | 169.8 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,140.0 | 2,930.0 | 2.10× faster |
| square | 3 elements | 239.0 | 114.0 | 2.10× faster |
| integer add | 1,024 elements, int64 | 458.0 | 218.3 | 2.10× faster |
| Array method: astype | 1,024 elements | 450.2 | 214.5 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 409.5 | 195.0 | 2.10× faster |
| negative | 1,024 elements | 394.5 | 187.8 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 1,450.0 | 2.10× faster |
| rint | 3 elements | 232.5 | 110.5 | 2.10× faster |
| left shift | 1,024 elements | 509.0 | 241.2 | 2.11× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 270.0 | 2.11× faster |
| square | 1,024 elements | 428.0 | 202.5 | 2.11× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 580.5 | 274.5 | 2.11× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 693.0 | 327.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,900.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 415.5 | 195.5 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,700.0 | 2.13× faster |
| abs | 3 elements | 230.0 | 108.1 | 2.13× faster |
| invert | 3 elements | 214.0 | 100.5 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| logical not | 3 elements | 223.1 | 104.5 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,100.0 | 2.14× faster |
| integer operator.negative | 1,024 elements, int64 | 421.1 | 197.0 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,050.0 | 4,700.0 | 2.14× faster |
| isscalar | 1,024 elements | 561.5 | 262.0 | 2.14× faster |
| integer positive | 3 elements, int64 | 224.0 | 104.4 | 2.15× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| cos | 3 elements | 229.5 | 106.8 | 2.15× faster |
| positive | 3 elements | 218.0 | 101.4 | 2.15× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,290.0 | 600.0 | 2.15× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,989.5 | 1,853.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| abs | 1,024 elements | 384.7 | 178.6 | 2.15× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,490.0 | 690.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| sign | 3 elements | 220.6 | 101.8 | 2.17× faster |
| isscalar | 3 elements | 559.5 | 258.0 | 2.17× faster |
| Output reuse: add | 8 × 3, float64 | 435.0 | 200.0 | 2.17× faster |
| Output reuse: tan | 512 × 3, float64 | 7,380.0 | 3,390.0 | 2.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 218.8 | 100.5 | 2.18× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 383.5 | 176.0 | 2.18× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 400.0 | 183.5 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| minimum | 3 elements | 249.9 | 114.5 | 2.18× faster |
| log | 1,024 elements | 3,694.0 | 1,692.0 | 2.18× faster |
| fmin.different | 1,024 elements | 488.0 | 222.5 | 2.19× faster |
| sqrt | 3 elements | 211.5 | 96.4 | 2.19× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,108.0 | 960.0 | 2.20× faster |
| Output reuse: cos | 512 × 3, float64 | 5,800.0 | 2,640.0 | 2.20× faster |
| bitwise not | 3 elements | 224.1 | 101.9 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| size | 3 elements | 198.0 | 90.0 | 2.20× faster |
| operator.left shift | 1,024 elements | 525.8 | 238.9 | 2.20× faster |
| integer negative | 3 elements, int64 | 225.9 | 102.5 | 2.20× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,080.0 | 490.0 | 2.20× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 195.0 | 2.21× faster |
| maximum | 3 elements | 249.6 | 112.8 | 2.21× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,360.0 | 1,065.0 | 2.22× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,860.0 | 1,290.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| bitwise invert | 3 elements | 226.2 | 101.7 | 2.22× faster |
| integer abs | 3 elements, int64 | 232.8 | 104.6 | 2.23× faster |
| size | 1,024 elements | 200.5 | 90.0 | 2.23× faster |
| pow | 3 elements | 257.6 | 115.6 | 2.23× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| integer absolute | 3 elements, int64 | 231.6 | 103.8 | 2.23× faster |
| isfinite | 1,024 elements | 388.5 | 174.0 | 2.23× faster |
| power | 3 elements | 271.2 | 121.4 | 2.23× faster |
| 3D vector absolute value | pre-existing rows | 216.6 | 96.9 | 2.24× faster |
| Output reuse: subtract | 8 × 3, float64 | 425.0 | 190.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,200.0 | 5,000.0 | 2.24× faster |
| operator.right shift | 1,024 elements | 575.4 | 256.6 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| negative | 3 elements | 218.0 | 96.9 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 3 elements | 900.0 | 400.0 | 2.25× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 22,704.5 | 10,042.0 | 2.26× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| operator.floordiv | 1,024 elements | 1,213.7 | 535.3 | 2.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,900.0 | 2.27× faster |
| integer operator.add | 1,024 elements, int64 | 520.0 | 228.8 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| arange | 3 elements | 285.4 | 125.3 | 2.28× faster |
| integer absolute | 1,024 elements, int64 | 453.5 | 199.0 | 2.28× faster |
| add | 3 elements | 243.6 | 106.7 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,200.0 | 2.29× faster |
| reshape | 1,024 elements | 503.0 | 219.0 | 2.30× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,000.0 | 2.30× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,300.0 | 2.30× faster |
| atleast 1d | 3 elements | 219.0 | 95.0 | 2.31× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 538.5 | 233.5 | 2.31× faster |
| atleast 1d | 1,024 elements | 218.0 | 94.5 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,700.0 | 2.32× faster |
| arccos | 1,024 elements | 4,424.3 | 1,906.0 | 2.32× faster |
| rint | 1,024 elements | 433.5 | 186.5 | 2.32× faster |
| atleast 2d | 3 elements | 397.5 | 171.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,250.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,010.0 | 4,720.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,500.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,200.0 | 2.33× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,050.0 | 450.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.5 | 1,200.0 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,400.0 | 8,300.0 | 2.34× faster |
| Array method: min | 3 elements | 382.9 | 163.1 | 2.35× faster |
| copysign | 3 elements | 273.5 | 116.5 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,400.0 | 4,000.0 | 2.35× faster |
| power | 1,024 elements | 6,833.2 | 2,906.5 | 2.35× faster |
| divmod | 1,024 elements | 5,178.2 | 2,202.5 | 2.35× faster |
| integer operator.invert | 3 elements, int64 | 232.4 | 98.8 | 2.35× faster |
| arcsin | 1,024 elements | 4,540.0 | 1,928.5 | 2.35× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 10,985.5 | 4,666.0 | 2.35× faster |
| atleast 2d | 1,024 elements | 401.5 | 170.5 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| fmin | 3 elements | 280.5 | 119.0 | 2.36× faster |
| absolute | 3 elements | 226.1 | 95.9 | 2.36× faster |
| bitwise invert | 1,024 elements | 443.1 | 187.7 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,150.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| integer positive | 1,024 elements, int64 | 468.0 | 197.8 | 2.37× faster |
| integer operator.negative | 3 elements, int64 | 248.0 | 104.8 | 2.37× faster |
| bincount | 3 elements | 254.5 | 107.5 | 2.37× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| fmax | 3 elements | 279.5 | 118.0 | 2.37× faster |
| signbit | 1,024 elements | 381.5 | 161.0 | 2.37× faster |
| 3D vector negation | pre-existing rows | 235.4 | 99.3 | 2.37× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,550.0 | 2,760.0 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 4,000.0 | 2.38× faster |
| 2D vector absolute value | pre-existing rows | 227.8 | 95.9 | 2.38× faster |
| copysign | 1,024 elements | 792.0 | 332.5 | 2.38× faster |
| integer operator.positive | 3 elements, int64 | 229.0 | 96.1 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,780.0 | 2,840.0 | 2.39× faster |
| result type | 1,024 elements | 165.7 | 69.4 | 2.39× faster |
| pow | 1,024 elements | 6,847.9 | 2,867.4 | 2.39× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 4,600.0 | 2.39× faster |
| column stack | 3 elements | 1,242.5 | 519.5 | 2.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 330.0 | 2.39× faster |
| Array method: prod | 3 elements | 467.0 | 195.0 | 2.39× faster |
| integer abs | 1,024 elements, int64 | 476.6 | 199.0 | 2.39× faster |
| 2D vector unary plus | pre-existing rows | 234.1 | 97.6 | 2.40× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| operator.divmod | 1,024 elements | 1,885.6 | 785.5 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,850.0 | 4,100.0 | 2.40× faster |
| 2D vector negation | pre-existing rows | 236.5 | 98.4 | 2.40× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,670.0 | 1,110.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 4,400.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,400.0 | 2.41× faster |
| vstack | 1,024 elements | 1,772.5 | 735.5 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,900.0 | 2.41× faster |
| integer floor divide | 1,024 elements, int64 | 1,258.2 | 521.1 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| vstack | 3 elements | 1,319.5 | 546.0 | 2.42× faster |
| floor | 3 elements | 222.9 | 92.2 | 2.42× faster |
| 3D vector unary plus | pre-existing rows | 235.0 | 97.2 | 2.42× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,620.0 | 670.0 | 2.42× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 310.0 | 2.42× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 470.0 | 2.43× faster |
| nanmax | 1,024 elements, finite/NaN | 1,903.0 | 784.0 | 2.43× faster |
| result type | 3 elements | 177.1 | 72.9 | 2.43× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,005.5 | 413.5 | 2.43× faster |
| ceil | 3 elements | 233.8 | 96.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 3,900.0 | 2.44× faster |
| bitwise not | 1,024 elements | 464.6 | 190.2 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 450.0 | 2.44× faster |
| integer operator.positive | 1,024 elements, int64 | 457.3 | 187.0 | 2.45× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,900.0 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,450.0 | 1,000.0 | 2.45× faster |
| frombuffer | 3 elements | 220.5 | 90.0 | 2.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.5 | 1,000.0 | 2.45× faster |
| invert | 1,024 elements | 439.9 | 179.3 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 790.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,200.0 | 2.46× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 42,451.5 | 17,263.5 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| frombuffer | 1,024 elements | 222.0 | 90.0 | 2.47× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 620.0 | 2.47× faster |
| unravel index | 3 elements | 536.5 | 217.0 | 2.47× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 740.0 | 2.47× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 795.5 | 321.0 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,950.0 | 4,800.0 | 2.49× faster |
| subtract | 3 elements | 242.9 | 97.3 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,750.0 | 1,100.0 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,420.0 | 2.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,305.0 | 920.0 | 2.51× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,230.0 | 490.0 | 2.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,800.0 | 4,300.0 | 2.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,800.0 | 4,300.0 | 2.51× faster |
| nanmin | 1,024 elements, finite/NaN | 1,899.0 | 755.5 | 2.51× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 950.0 | 2.52× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 910.0 | 2.52× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,024.5 | 4,379.0 | 2.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| bool | scalar 3 | 193.0 | 76.5 | 2.52× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 950.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 950.0 | 2.53× faster |
| multiply | 3 elements | 246.1 | 97.3 | 2.53× faster |
| Output reuse: log | 512 × 3, float64 | 5,565.0 | 2,200.0 | 2.53× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,415.0 | 2,925.0 | 2.54× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,580.0 | 2,200.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,800.0 | 2.54× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,170.0 | 460.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,960.0 | 770.0 | 2.55× faster |
| diag | 32 elements | 996.0 | 391.0 | 2.55× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 310.0 | 2.55× faster |
| full | 1,024 elements | 760.5 | 298.0 | 2.55× faster |
| array equiv | 1,024 elements | 1,314.0 | 514.0 | 2.56× faster |
| shape | 1,024 elements | 183.0 | 71.5 | 2.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,800.0 | 2.56× faster |
| Output reuse: sin | 512 × 3, float64 | 6,170.0 | 2,400.0 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,200.0 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 4,200.0 | 2.57× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,260.0 | 490.0 | 2.57× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,530.0 | 2.58× faster |
| around.decimals | 3 elements | 1,600.0 | 621.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 1,300.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| diagonal | 1 × 3 | 496.5 | 192.0 | 2.59× faster |
| integer operator.absolute | 1,024 elements, int64 | 478.8 | 185.0 | 2.59× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| where(condition): 2d | 512 × 2 | 4,090.0 | 1,580.0 | 2.59× faster |
| integer operator.absolute | 3 elements, int64 | 250.7 | 96.8 | 2.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,100.0 | 2.59× faster |
| bool | scalar 1,024 | 197.0 | 76.0 | 2.59× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,090.0 | 420.0 | 2.60× faster |
| round.decimals | 1,024 elements | 2,224.0 | 856.5 | 2.60× faster |
| nonzero | 3 elements | 413.0 | 159.0 | 2.60× faster |
| log2 | 1,024 elements | 3,684.0 | 1,418.0 | 2.60× faster |
| around.decimals | 1,024 elements | 2,199.5 | 846.5 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| diag | 3 elements | 754.0 | 289.0 | 2.61× faster |
| unravel index | 1,024 elements | 1,844.0 | 704.5 | 2.62× faster |
| shape | 3 elements | 183.5 | 70.0 | 2.62× faster |
| transpose | 16 × 64 | 309.5 | 118.0 | 2.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,400.0 | 2.62× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 160.0 | 2.62× faster |
| integer divmod | 1,024 elements, int64 | 1,994.6 | 759.6 | 2.63× faster |
| reshape | 3 elements | 523.5 | 199.0 | 2.63× faster |
| diagonal | 32 × 32 | 500.0 | 190.0 | 2.63× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 425.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| Arguments: unique equal nan | 512 elements | 7,060.0 | 2,670.0 | 2.64× faster |
| normalize | 1,024 elements | 1,898.0 | 717.2 | 2.65× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| transpose | 1 × 3 | 312.5 | 118.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,600.0 | 2.65× faster |
| Array method: sum | 1,024 elements | 498.8 | 188.0 | 2.65× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 845.0 | 2.66× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,370.0 | 890.0 | 2.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,350.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,500.0 | 2.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,055.0 | 6,380.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 4,600.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,500.0 | 2.68× faster |
| sin out | 512 elements | 2,360.0 | 880.0 | 2.68× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.3 | 99.1 | 2.69× faster |
| 3D vector subtraction | pre-existing rows | 266.8 | 99.2 | 2.69× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 290.0 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,300.0 | 4,200.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.0 | 2,650.0 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,150.0 | 2.70× faster |
| sinh | 1,024 elements | 6,519.5 | 2,417.5 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,550.0 | 2.71× faster |
| searchsorted | 1,024 elements | 10,107.0 | 3,731.5 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| array equal | 1,024 elements | 1,120.5 | 412.0 | 2.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 4,300.0 | 2.72× faster |
| Arguments: interp period | 512 elements | 9,560.0 | 3,510.0 | 2.72× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 291.5 | 107.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 4,400.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 4,400.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| array equiv | 3 elements | 1,023.0 | 375.0 | 2.73× faster |
| divmod | 3 elements | 544.8 | 199.6 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,265.0 | 3,760.0 | 2.73× faster |
| integer operator.invert | 1,024 elements, int64 | 484.6 | 177.5 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 4,100.0 | 2.73× faster |
| arctan2 | 1,024 elements | 8,373.6 | 3,060.4 | 2.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,500.0 | 2.74× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,180.0 | 430.0 | 2.74× faster |
| Output reuse: sum | 512 × 3, float64 | 4,720.0 | 1,720.0 | 2.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,910.0 | 695.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| ones | 1,024 elements | 836.3 | 303.5 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 4,200.0 | 2.76× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 340.0 | 2.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| Array method: any | 3 elements | 731.5 | 263.0 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,300.0 | 2.78× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,300.0 | 3,700.0 | 2.78× faster |
| 3D vector addition | pre-existing rows | 267.1 | 95.9 | 2.79× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 4,200.0 | 2.79× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 3,800.0 | 2.79× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 3,800.0 | 2.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,150.0 | 2.79× faster |
| eye | 2 × 2 | 791.5 | 283.5 | 2.79× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,650.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 4,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: left shift | 512 × 3, int64 | 785.0 | 280.0 | 2.80× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,781.5 | 6,698.5 | 2.80× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,050.0 | 1,800.0 | 2.81× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 990.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 388.9 | 138.4 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,350.0 | 1,900.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D vector addition | pre-existing rows | 265.4 | 93.7 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| count nonzero | 3 elements | 221.0 | 78.0 | 2.83× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,850.0 | 650.0 | 2.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,850.0 | 650.0 | 2.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 4,250.0 | 2.85× faster |
| 2D vector component-wise multiplication | pre-existing rows | 265.6 | 93.2 | 2.85× faster |
| 2D vector subtraction | pre-existing rows | 265.4 | 93.1 | 2.85× faster |
| outer | 1,024 elements | 6,487.0 | 2,275.5 | 2.85× faster |
| flip | 3 elements | 348.0 | 122.0 | 2.85× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,140.0 | 750.0 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 4,100.0 | 2.85× faster |
| flip | 1,024 elements | 348.5 | 122.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,750.0 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,800.0 | 2,700.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| stack | 1,024 elements | 1,886.8 | 652.5 | 2.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| full like | 1,024 elements | 918.5 | 316.5 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| all | 1,024 elements | 1,394.1 | 479.8 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| fmin.different | 3 elements | 253.0 | 86.5 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: positive | 512 × 3, float64 | 880.0 | 300.0 | 2.93× faster |
| logical xor | 1,024 elements | 890.9 | 303.2 | 2.94× faster |
| interp.periodic | 1,024 elements | 25,340.5 | 8,608.5 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,120.0 | 720.0 | 2.94× faster |
| integer operator.power | 1,024 elements, int64 | 1,508.1 | 511.9 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,250.0 | 1,100.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 2,400.0 | 2.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,000.0 | 2.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,550.0 | 2,200.0 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 5,100.0 | 2.98× faster |
| Output reuse: clip | 8 × 3, float64 | 1,495.0 | 500.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 4,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,300.0 | 3.00× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 260.0 | 3.00× faster |
| Output reuse: stack | 8 × 3, float64 | 1,770.0 | 590.0 | 3.00× faster |
| eye | 32 × 32 | 1,140.0 | 379.5 | 3.00× faster |
| integer pow | 1,024 elements, int64 | 1,493.5 | 496.9 | 3.01× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 510.3 | 169.5 | 3.01× faster |
| Output reuse: std | 512 × 3, float64 | 14,760.0 | 4,900.0 | 3.01× faster |
| integer power | 1,024 elements, int64 | 1,577.3 | 523.4 | 3.01× faster |
| arange | 1,024 elements | 626.6 | 207.9 | 3.01× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 501.0 | 166.2 | 3.01× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 590.0 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 5,100.0 | 3.02× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 720.0 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,850.0 | 4,900.0 | 3.03× faster |
| intp | scalar 3 | 225.0 | 74.0 | 3.04× faster |
| fliplr | 1,024 elements | 281.5 | 92.5 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| fliplr | 3 elements | 280.0 | 92.0 | 3.04× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 493.5 | 162.0 | 3.05× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,255.0 | 740.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| round.decimals | 3 elements | 1,909.5 | 624.0 | 3.06× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 506.6 | 165.5 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,900.0 | 3.06× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 470.0 | 3.06× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.0 | 620.0 | 3.06× faster |
| squeeze | 1 × 3 | 236.0 | 77.0 | 3.06× faster |
| trace | 32 × 32 | 776.5 | 253.0 | 3.07× faster |
| sort | 3 elements, non-monotonic | 590.0 | 192.0 | 3.07× faster |
| take | 1,024 elements | 1,371.0 | 446.0 | 3.07× faster |
| matmul | 3 elements | 455.3 | 148.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| Array method: sum | 3 elements | 356.4 | 115.8 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 4,900.0 | 3.08× faster |
| intp | scalar 1,024 | 231.5 | 75.0 | 3.09× faster |
| positive | 1,024 elements | 607.5 | 196.6 | 3.09× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| int64 | scalar 1,024 | 232.0 | 75.0 | 3.09× faster |
| frombuffer.offset | 3 elements | 413.0 | 133.5 | 3.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| Array protocol: iter | 3 int64 elements | 480.0 | 154.8 | 3.10× faster |
| frombuffer.offset | 1,024 elements | 414.0 | 133.5 | 3.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,110.0 | 680.0 | 3.10× faster |
| array equal | 3 elements | 857.0 | 276.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,722.5 | 553.0 | 3.11× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 525.7 | 168.7 | 3.12× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 800.0 | 3.12× faster |
| int64 | scalar 3 | 231.5 | 74.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| integer remainder | 1,024 elements, int64 | 1,632.9 | 519.4 | 3.14× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,850.0 | 4,720.0 | 3.15× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 4,700.0 | 3.15× faster |
| Arguments: std correction | 512 × 3, float64 | 14,825.0 | 4,700.0 | 3.15× faster |
| trace | 1 × 3 | 770.0 | 244.0 | 3.16× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,965.0 | 4,740.0 | 3.16× faster |
| Arguments: take wrap | 8 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| integer true divide | 3 elements, int64 | 518.0 | 163.5 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 4,700.0 | 3.17× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,205.0 | 380.0 | 3.17× faster |
| random.randint | 1,024 elements | 8,851.5 | 2,787.5 | 3.18× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 540.0 | 170.0 | 3.18× faster |
| 2D vector addition | indexed row, tuple as right operand | 505.9 | 158.6 | 3.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| count nonzero | 1,024 elements | 512.0 | 160.0 | 3.20× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 523.9 | 163.7 | 3.20× faster |
| ix  | 1,024 elements | 1,741.6 | 543.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,055.0 | 640.0 | 3.21× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 320.0 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 5,000.0 | 3.22× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 270.0 | 3.22× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 750.0 | 3.23× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 508.9 | 157.6 | 3.23× faster |
| 3D vector addition | indexed row, tuple as left operand | 550.7 | 170.5 | 3.23× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 513.8 | 158.7 | 3.24× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,050.0 | 3.24× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 845.0 | 260.0 | 3.25× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 519.4 | 159.3 | 3.26× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 950.0 | 3.26× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,409.3 | 431.1 | 3.27× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 260.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| integer mod | 1,024 elements, int64 | 1,708.1 | 521.3 | 3.28× faster |
| vecdot | 3 elements | 437.5 | 133.5 | 3.28× faster |
| stack | 3 elements | 1,328.2 | 404.8 | 3.28× faster |
| mod | 1,024 elements | 4,906.7 | 1,495.0 | 3.28× faster |
| linspace: dtype=float64 | 512 samples | 3,320.0 | 1,010.0 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,950.0 | 1,200.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,728.1 | 523.6 | 3.30× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 545.9 | 165.0 | 3.31× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 510.0 | 3.31× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 526.7 | 158.8 | 3.32× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 310.0 | 3.32× faster |
| 2D vector addition | indexed row, tuple as left operand | 533.3 | 160.3 | 3.33× faster |
| 2D vector subtraction | existing row, tuple as left operand | 424.3 | 127.4 | 3.33× faster |
| ix  | 3 elements | 1,648.6 | 495.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 900.0 | 3.33× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,175.0 | 650.0 | 3.35× faster |
| Arguments: fromiter count | 512 Python integers | 7,100.0 | 2,120.0 | 3.35× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,970.0 | 2,370.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,010.0 | 300.0 | 3.37× faster |
| flatnonzero | 3 elements | 744.5 | 221.0 | 3.37× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 530.2 | 157.1 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Array method: prod | 1,024 elements | 1,834.0 | 543.0 | 3.38× faster |
| Array method: any | 1,024 elements | 882.0 | 261.0 | 3.38× faster |
| 3D vector addition | indexed row, tuple as right operand | 536.3 | 158.6 | 3.38× faster |
| isneginf | 1,024 elements | 1,194.5 | 352.5 | 3.39× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 900.0 | 3.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| integer divide | 3 elements, int64 | 543.7 | 159.8 | 3.40× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 434.4 | 127.3 | 3.41× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| broadcast arrays | 1,024 elements | 943.0 | 276.0 | 3.42× faster |
| Array protocol: repr | 1,024 int64 elements | 18,463.0 | 5,402.4 | 3.42× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 441.7 | 128.8 | 3.43× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 800.0 | 3.44× faster |
| Output reuse: mean | 512 × 3, float64 | 5,930.0 | 1,725.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| squared distance | 1,024 elements | 1,240.6 | 360.0 | 3.45× faster |
| moveaxis | 1 × 3 | 2,009.5 | 583.0 | 3.45× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 290.0 | 3.45× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 620.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,300.0 | 3.46× faster |
| cumprod | 1,024 elements | 4,538.9 | 1,310.8 | 3.46× faster |
| argmax | 1,024 elements | 1,077.5 | 311.0 | 3.46× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 225.0 | 3.47× faster |
| moveaxis | 16 × 64 | 2,025.5 | 584.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,220.0 | 350.0 | 3.49× faster |
| 3D vector subtraction | existing row, tuple as left operand | 440.6 | 126.3 | 3.49× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| Output reuse: argmin | 8 × 3, float64 | 840.0 | 240.0 | 3.50× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,425.0 | 2,115.0 | 3.51× faster |
| log10 | 1,024 elements | 5,294.0 | 1,505.0 | 3.52× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,830.0 | 520.0 | 3.52× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 850.0 | 3.53× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,580.0 | 1,580.0 | 3.53× faster |
| linalg.norm | 1,024 elements | 1,192.0 | 335.7 | 3.55× faster |
| 2D vector addition | existing row, tuple as left operand | 431.9 | 121.5 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| Output reuse: round | 512 × 3, float64 | 960.0 | 270.0 | 3.56× faster |
| remainder | 1,024 elements | 5,133.8 | 1,442.0 | 3.56× faster |
| meshgrid | two 32-element vectors | 8,640.5 | 2,425.0 | 3.56× faster |
| broadcast arrays | 3 elements | 980.0 | 275.0 | 3.56× faster |
| Output reuse: argmax | 8 × 3, float64 | 820.0 | 230.0 | 3.57× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 444.4 | 124.6 | 3.57× faster |
| where | 3 elements | 492.2 | 137.9 | 3.57× faster |
| linspace: retstep=True | 512 samples | 3,090.0 | 865.0 | 3.57× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 454.8 | 127.2 | 3.58× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 1,395.0 | 3.58× faster |
| random.rand | 3 elements | 445.5 | 124.5 | 3.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| Array method: all | 3 elements | 610.2 | 170.1 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 431.3 | 120.1 | 3.59× faster |
| ones like | 1,024 elements | 1,077.5 | 300.0 | 3.59× faster |
| diff | 3 elements | 1,412.5 | 393.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 750.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,250.0 | 900.0 | 3.61× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 815.0 | 225.5 | 3.61× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,120.0 | 585.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,980.0 | 2,470.0 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| linspace: dtype=int64 | 512 samples | 4,000.0 | 1,100.0 | 3.64× faster |
| integer divide | 1,024 elements, int64 | 1,195.9 | 328.3 | 3.64× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 460.0 | 3.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 900.0 | 3.67× faster |
| identity | 32 × 32 | 1,483.5 | 404.0 | 3.67× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,910.0 | 520.0 | 3.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,250.0 | 3.68× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 4,400.0 | 3.68× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 452.5 | 122.7 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| 3D vector addition | existing row, tuple as left operand | 450.1 | 121.6 | 3.70× faster |
| 3D vector subtraction | existing row, tuple as right operand | 447.9 | 120.9 | 3.70× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 467.8 | 126.2 | 3.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,450.0 | 1,200.0 | 3.71× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 879.0 | 237.0 | 3.71× faster |
| 2D vector subtraction | existing row, tuple as right operand | 447.0 | 120.4 | 3.71× faster |
| deg2rad | 1,024 elements | 1,183.6 | 318.7 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| diff | 1,024 elements | 1,754.0 | 471.0 | 3.72× faster |
| fromiter | 1,024 elements | 13,441.0 | 3,607.5 | 3.73× faster |
| linspace: dtype=bool | 512 samples | 3,615.0 | 970.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| integer operator.true divide | 3 elements, int64 | 571.8 | 152.9 | 3.74× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,604.0 | 1,229.5 | 3.74× faster |
| hstack | 1,024 elements | 1,382.1 | 368.8 | 3.75× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 456.0 | 121.6 | 3.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 600.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,700.0 | 1,250.0 | 3.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 850.0 | 3.76× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 950.0 | 3.79× faster |
| 2D vector addition | existing row, tuple as right operand | 458.2 | 120.9 | 3.79× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,860.0 | 490.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,673.0 | 439.5 | 3.81× faster |
| integer operator.matmul | 3 elements, int64 | 496.9 | 130.2 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| integer true divide | 1,024 elements, int64 | 1,211.0 | 317.0 | 3.82× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,450.0 | 900.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,450.0 | 900.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,200.0 | 3.83× faster |
| in-place mod | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,283.5 | 5,551.6 | 3.83× faster |
| rollaxis | 16 × 64 | 496.5 | 129.0 | 3.85× faster |
| identity | 2 × 2 | 1,187.5 | 308.5 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector addition | existing row, tuple as right operand | 468.5 | 121.4 | 3.86× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,470.0 | 380.0 | 3.87× faster |
| radians | 1,024 elements | 1,179.2 | 304.7 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 800.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,015.0 | 1,810.0 | 3.88× faster |
| ravel multi index | 3 elements | 649.5 | 167.5 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 190.0 | 3.89× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 853.0 | 219.0 | 3.89× faster |
| rollaxis | 1 × 3 | 504.5 | 129.5 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| broadcast shapes | 1,024 elements | 906.0 | 232.0 | 3.91× faster |
| broadcast shapes | 3 elements | 905.0 | 231.5 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,222.0 | 311.7 | 3.92× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,690.0 | 940.0 | 3.93× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 470.0 | 119.5 | 3.93× faster |
| where | 1,024 elements | 1,105.6 | 281.0 | 3.93× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 160.0 | 3.94× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,785.0 | 950.0 | 3.98× faster |
| take | 3 elements | 703.5 | 176.5 | 3.99× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,030.0 | 1,260.0 | 3.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 16,941.0 | 4,234.0 | 4.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 420.0 | 4.02× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,035.0 | 1,250.0 | 4.03× faster |
| Output reuse: var | 512 × 3, float64 | 14,295.0 | 3,535.0 | 4.04× faster |
| rad2deg | 1,024 elements | 1,186.7 | 292.6 | 4.06× faster |
| degrees | 1,024 elements | 1,184.3 | 291.2 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| expand dims | 3 elements | 1,180.5 | 288.5 | 4.09× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,020.0 | 980.0 | 4.10× faster |
| repeat | 1,024 elements | 1,879.0 | 458.0 | 4.10× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,835.0 | 690.0 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,267.0 | 14,641.5 | 4.12× faster |
| expand dims | 1,024 elements | 1,192.0 | 288.5 | 4.13× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,865.0 | 6,985.0 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,800.0 | 2,850.0 | 4.14× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,350.0 | 1,050.0 | 4.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,460.0 | 350.0 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 550.0 | 4.18× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,375.0 | 6,285.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,200.0 | 2,900.0 | 4.21× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 190.0 | 4.21× faster |
| matmul | 1,024 elements | 925.9 | 219.9 | 4.21× faster |
| linspace: endpoint=False | 512 samples | 2,865.0 | 680.0 | 4.21× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| Output reuse: amax | 512 × 3, float64 | 8,490.0 | 2,010.0 | 4.22× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,390.0 | 3,405.0 | 4.23× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,410.0 | 570.0 | 4.23× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,345.0 | 6,940.0 | 4.23× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,990.0 | 940.0 | 4.24× faster |
| full | 3 elements | 511.5 | 120.5 | 4.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,900.0 | 2,800.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| unique: return index | 512 elements | 9,070.0 | 2,120.0 | 4.28× faster |
| broadcast to | 1,024 elements | 1,607.5 | 375.5 | 4.28× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,275.0 | 3,330.0 | 4.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.0 | 1,200.0 | 4.29× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,890.0 | 440.0 | 4.30× faster |
| isposinf | 1,024 elements | 1,513.0 | 352.0 | 4.30× faster |
| cumsum | 1,024 elements | 4,463.0 | 1,034.5 | 4.31× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,100.0 | 2,800.0 | 4.32× faster |
| indices | 32 × 32 | 2,525.5 | 583.5 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 750.0 | 4.33× faster |
| zeros like: dtype=int | 8 elements | 780.0 | 180.0 | 4.33× faster |
| repeat | 3 elements | 626.5 | 144.0 | 4.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 550.0 | 4.36× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,055.0 | 470.0 | 4.37× faster |
| Array protocol: iter | 1,024 int64 elements | 22,662.0 | 5,172.7 | 4.38× faster |
| searchsorted | 3 elements | 670.5 | 153.0 | 4.38× faster |
| broadcast to | 3 elements | 1,657.0 | 377.5 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| ptp | 1,024 elements | 1,733.0 | 393.0 | 4.41× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,935.0 | 1,570.0 | 4.42× faster |
| dot | 3 elements | 362.1 | 81.8 | 4.43× faster |
| array split | 1,024 elements | 4,439.0 | 1,002.5 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: prod | 512 × 3, float64 | 4,300.0 | 970.0 | 4.43× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 180.0 | 4.44× faster |
| full like | 3 elements | 662.5 | 148.5 | 4.46× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,250.0 | 280.0 | 4.46× faster |
| 3D vector dot product | pre-existing rows | 347.0 | 77.6 | 4.47× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 190.0 | 4.47× faster |
| Arguments: var correction | 512 × 3, float64 | 15,095.0 | 3,365.0 | 4.49× faster |
| array split | 3 elements | 3,828.0 | 852.0 | 4.49× faster |
| 2D vector cross product | pre-existing rows | 351.5 | 78.2 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| Output reuse: stack | 512 × 3, float64 | 4,750.0 | 1,055.0 | 4.50× faster |
| clip | 1,024 elements | 1,624.1 | 360.6 | 4.50× faster |
| distance | 1,024 elements | 1,757.5 | 389.7 | 4.51× faster |
| split | 1,024 elements | 4,933.5 | 1,088.5 | 4.53× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,610.0 | 6,260.0 | 4.57× faster |
| 2D vector dot product | pre-existing rows | 358.1 | 78.0 | 4.59× faster |
| operator.matmul | 3 elements | 462.0 | 100.5 | 4.60× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,400.0 | 4.62× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| vecdot | 1,024 elements | 915.0 | 196.5 | 4.66× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,430.0 | 520.0 | 4.67× faster |
| split | 3 elements | 4,350.5 | 930.5 | 4.68× faster |
| meshgrid | two 3-element vectors | 7,584.5 | 1,618.5 | 4.69× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 1,300.0 | 4.69× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 2,000.0 | 4.70× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,620.0 | 980.0 | 4.71× faster |
| interp | 1,024 elements | 3,362.0 | 708.5 | 4.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 800.0 | 4.75× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,315.0 | 485.0 | 4.77× faster |
| round | 1,024 elements | 854.1 | 178.3 | 4.79× faster |
| argwhere | 1,024 elements | 3,537.1 | 736.3 | 4.80× faster |
| hypot | 1,024 elements | 4,425.8 | 919.6 | 4.81× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 2,300.0 | 4.83× faster |
| amin | 1,024 elements | 1,028.7 | 212.9 | 4.83× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,350.0 | 900.0 | 4.83× faster |
| interp.unordered | 3 elements | 573.0 | 118.5 | 4.84× faster |
| interp | 3 elements | 565.0 | 116.5 | 4.85× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 200.0 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 200.0 | 4.85× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,330.0 | 480.0 | 4.85× faster |
| amax | 1,024 elements | 1,019.6 | 209.9 | 4.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| Output reuse: round | 8 × 3, float64 | 780.0 | 160.0 | 4.88× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,730.0 | 970.0 | 4.88× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,855.0 | 380.0 | 4.88× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,740.0 | 970.0 | 4.89× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,900.0 | 4.89× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,600.0 | 530.0 | 4.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 1,200.0 | 4.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 1,400.0 | 4.93× faster |
| around | 1,024 elements | 979.0 | 198.0 | 4.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 1,900.0 | 4.95× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,516.5 | 6,554.0 | 4.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 210.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| prod | 1,024 elements | 2,343.5 | 468.0 | 5.01× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,648.0 | 329.0 | 5.01× faster |
| Output reuse: take | 512 × 3, float64 | 2,155.0 | 430.0 | 5.01× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,760.0 | 350.0 | 5.03× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,420.0 | 680.0 | 5.03× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,400.0 | 5.04× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,980.0 | 590.0 | 5.05× faster |
| Array method: mean | 1,024 elements | 1,701.0 | 336.5 | 5.05× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,750.0 | 345.0 | 5.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 2,300.0 | 5.09× faster |
| isclose | 1,024 elements | 10,420.5 | 2,044.0 | 5.10× faster |
| dot | 1,024 elements | 785.9 | 153.0 | 5.14× faster |
| bincount | 1,024 elements | 1,251.0 | 243.5 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| operator.matmul | 1,024 elements | 936.0 | 182.0 | 5.14× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,290.0 | 250.0 | 5.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| array | 1,024 elements | 19,517.5 | 3,747.8 | 5.21× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,710.0 | 520.0 | 5.21× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,975.0 | 1,720.0 | 5.22× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 320.0 | 5.22× faster |
| 2D vector squared length | pre-existing rows | 387.2 | 73.7 | 5.25× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 190.0 | 5.26× faster |
| inner | 1,024 elements | 931.0 | 176.5 | 5.27× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,960.0 | 940.0 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 15,829.0 | 2,982.5 | 5.31× faster |
| inner | 3 elements | 493.5 | 92.5 | 5.34× faster |
| Output reuse: prod | 8 × 3, float64 | 1,335.0 | 250.0 | 5.34× faster |
| squared length | 1,024 elements | 871.9 | 162.9 | 5.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| determinant | 32 × 32 | 6,740.0 | 1,249.8 | 5.39× faster |
| Arguments: unique options | 512 elements | 16,530.0 | 3,060.0 | 5.40× faster |
| hstack | 3 elements | 890.4 | 164.4 | 5.42× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,030.0 | 190.0 | 5.42× faster |
| nonzero | 1,024 elements | 2,315.0 | 425.5 | 5.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 550.0 | 5.45× faster |
| squared length | 3 elements | 402.7 | 73.7 | 5.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| Output reuse: sum | 8 × 3, float64 | 1,380.0 | 250.0 | 5.52× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,800.0 | 3,020.0 | 5.56× faster |
| flatnonzero | 1,024 elements | 2,715.5 | 488.0 | 5.56× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,618.5 | 6,391.5 | 5.57× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,005.0 | 180.0 | 5.58× faster |
| argmin | 1,024 elements | 1,070.0 | 191.5 | 5.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,570.0 | 280.0 | 5.61× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,290.0 | 230.0 | 5.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| Output reuse: isneginf | 8 × 3, float64 | 900.0 | 160.0 | 5.62× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 190.0 | 5.63× faster |
| Array protocol: contains | 1,024 int64 elements | 1,193.0 | 211.8 | 5.63× faster |
| Output reuse: amax | 8 × 3, float64 | 1,470.0 | 260.0 | 5.65× faster |
| diagflat | 32 elements | 2,564.0 | 450.0 | 5.70× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,840.0 | 1,900.0 | 5.71× faster |
| Output reuse: all | 8 × 3, float64 | 1,370.0 | 240.0 | 5.71× faster |
| 3D vector squared length | pre-existing rows | 404.6 | 70.4 | 5.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 1,650.0 | 5.76× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,670.0 | 1,850.0 | 5.77× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,835.0 | 1,182.0 | 5.78× faster |
| linalg.det | 32 × 32 | 6,868.8 | 1,187.6 | 5.78× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,070.0 | 1,725.0 | 5.84× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 500.0 | 5.84× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,695.0 | 290.0 | 5.84× faster |
| unique: return index | 8 elements | 2,935.0 | 500.0 | 5.87× faster |
| ravel multi index | 1,024 elements | 3,761.0 | 640.5 | 5.87× faster |
| Output reuse: any | 8 × 3, float64 | 1,410.0 | 240.0 | 5.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,885.0 | 320.0 | 5.89× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,835.0 | 480.0 | 5.91× faster |
| ones | 3 elements | 574.0 | 96.8 | 5.93× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,700.0 | 455.0 | 5.93× faster |
| Output reuse: amin | 512 × 3, float64 | 8,500.0 | 1,430.0 | 5.94× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,618.0 | 4,793.0 | 5.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,440.0 | 240.0 | 6.00× faster |
| Output reuse: take | 8 × 3, float64 | 1,140.0 | 190.0 | 6.00× faster |
| sum | 1,024 elements | 1,123.4 | 185.9 | 6.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| around | 3 elements | 725.5 | 119.0 | 6.10× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,475.0 | 240.0 | 6.15× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,965.0 | 1,130.0 | 6.16× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| Output reuse: amin | 8 × 3, float64 | 1,480.0 | 240.0 | 6.17× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,480.0 | 880.0 | 6.23× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,142.0 | 183.0 | 6.24× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 205.0 | 6.24× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,254.5 | 200.0 | 6.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,100.0 | 6.27× faster |
| argmax | 3 elements | 791.0 | 126.0 | 6.28× faster |
| zeros like | 1,024 elements | 913.3 | 145.2 | 6.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,680.0 | 4,080.0 | 6.29× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,070.0 | 170.0 | 6.29× faster |
| random.uniform | 3 elements | 1,121.0 | 178.0 | 6.30× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,835.0 | 450.0 | 6.30× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 1,900.0 | 6.32× faster |
| argmin | 3 elements | 800.5 | 126.5 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,800.0 | 6.33× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 1,900.0 | 6.37× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,295.0 | 1,140.0 | 6.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 600.0 | 6.42× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,410.0 | 2,385.0 | 6.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| ones like | 3 elements | 810.5 | 124.5 | 6.51× faster |
| diagflat | 3 elements | 2,291.0 | 351.5 | 6.52× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,700.0 | 6.53× faster |
| linspace | 1,024 elements | 3,174.5 | 484.3 | 6.55× faster |
| Arguments: interp period | 8 elements | 5,790.0 | 880.0 | 6.58× faster |
| linspace: dtype=float64 | 8 samples | 2,900.0 | 440.0 | 6.59× faster |
| linspace: dtype=int64 | 8 samples | 3,300.0 | 500.0 | 6.60× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,935.0 | 4,230.0 | 6.60× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,850.0 | 280.0 | 6.61× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| outer | 3 elements | 1,113.5 | 167.5 | 6.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 1,800.0 | 6.72× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 550.0 | 6.73× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 190.0 | 6.74× faster |
| argsort | 3 elements, non-monotonic | 897.5 | 130.5 | 6.88× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,860.0 | 270.0 | 6.89× faster |
| Array method: mean | 3 elements | 1,868.5 | 271.0 | 6.89× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| round | 3 elements | 676.1 | 97.9 | 6.91× faster |
| ptp | 3 elements | 1,462.5 | 210.0 | 6.96× faster |
| linspace: dtype=bool | 8 samples | 3,065.0 | 440.0 | 6.97× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,120.0 | 160.0 | 7.00× faster |
| cumsum | 3 elements | 1,017.5 | 144.5 | 7.04× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,555.0 | 4,050.0 | 7.05× faster |
| isneginf | 3 elements | 812.5 | 114.5 | 7.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,696.0 | 238.5 | 7.11× faster |
| tile | 1,024 elements | 2,287.0 | 320.0 | 7.15× faster |
| any | 3 elements | 1,256.0 | 175.5 | 7.16× faster |
| zeros like | 3 elements | 676.4 | 94.1 | 7.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,440.0 | 200.0 | 7.20× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,150.0 | 1,130.0 | 7.21× faster |
| allclose | 1,024 elements | 11,876.5 | 1,643.5 | 7.23× faster |
| 2D vector squared distance | pre-existing rows | 607.7 | 83.6 | 7.27× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,350.0 | 460.0 | 7.28× faster |
| linspace: retstep=True | 8 samples | 2,700.0 | 370.0 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| linspace: endpoint=False | 8 samples | 2,485.0 | 340.0 | 7.31× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,829.5 | 249.5 | 7.33× faster |
| squared distance | 3 elements | 606.7 | 82.7 | 7.34× faster |
| sum | 3 elements | 940.9 | 127.8 | 7.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,000.0 | 7.40× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,180.0 | 3,660.0 | 7.43× faster |
| amax | 3 elements | 963.6 | 129.4 | 7.45× faster |
| 3D vector squared distance | pre-existing rows | 601.3 | 80.7 | 7.45× faster |
| amin | 3 elements | 916.2 | 122.4 | 7.49× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,342.5 | 179.0 | 7.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,950.0 | 1,700.0 | 7.62× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,365.5 | 178.5 | 7.65× faster |
| prod | 3 elements | 1,012.5 | 132.0 | 7.67× faster |
| cumprod | 3 elements | 997.3 | 129.5 | 7.70× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,665.0 | 3,460.0 | 7.71× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,390.0 | 180.0 | 7.72× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,500.0 | 3,680.0 | 7.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 800.0 | 7.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,485.0 | 3,470.0 | 7.92× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,335.0 | 3,450.0 | 7.92× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,910.0 | 234.5 | 8.14× faster |
| indices | 2 × 2 | 1,863.0 | 227.0 | 8.21× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,810.0 | 220.0 | 8.23× faster |
| any | 1,024 elements | 1,458.5 | 176.5 | 8.26× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,995.0 | 240.0 | 8.31× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,920.0 | 230.0 | 8.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| all | 3 elements | 1,148.8 | 134.1 | 8.57× faster |
| interp.periodic | 3 elements | 5,535.0 | 643.0 | 8.61× faster |
| mean | 1,024 elements | 1,996.5 | 231.5 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,950.0 | 800.0 | 8.69× faster |
| interp.unordered | 1,024 elements | 46,846.0 | 5,368.0 | 8.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,149.5 | 130.5 | 8.81× faster |
| clip | 3 elements | 1,322.8 | 150.0 | 8.82× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,300.0 | 260.0 | 8.85× faster |
| 2D vector length (norm) | pre-existing rows | 746.4 | 84.3 | 8.85× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,390.0 | 1,500.0 | 8.93× faster |
| isposinf | 3 elements | 1,023.5 | 114.5 | 8.94× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,506.5 | 167.5 | 8.99× faster |
| 2D vector distance | pre-existing rows | 1,071.5 | 119.1 | 9.00× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,625.0 | 180.0 | 9.03× faster |
| linalg.norm | 3 elements | 758.8 | 83.9 | 9.04× faster |
| var | 1,024 elements | 5,670.0 | 624.0 | 9.09× faster |
| cross | 1,024 × 3 | 16,462.0 | 1,810.7 | 9.09× faster |
| Output reuse: mean | 8 × 3, float64 | 2,455.0 | 270.0 | 9.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,290.0 | 250.0 | 9.16× faster |
| distance | 3 elements | 1,028.9 | 111.1 | 9.26× faster |
| std | 1,024 elements | 6,063.0 | 654.5 | 9.26× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,493.5 | 159.5 | 9.36× faster |
| roll | 1,024 elements | 4,805.0 | 510.5 | 9.41× faster |
| 3D vector length (norm) | pre-existing rows | 787.9 | 83.6 | 9.42× faster |
| Output reuse: any | 512 × 3, float64 | 4,910.0 | 520.0 | 9.44× faster |
| 3D vector distance | pre-existing rows | 1,072.7 | 111.7 | 9.60× faster |
| sin | 1,024 elements | 4,114.8 | 425.6 | 9.67× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 700.0 | 9.71× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,167.0 | 625.5 | 9.86× faster |
| fabs | 1,024 elements | 2,175.0 | 220.5 | 9.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 600.0 | 10.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,420.0 | 830.0 | 10.14× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 600.0 | 10.17× faster |
| tan | 1,024 elements | 4,367.0 | 428.5 | 10.19× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,950.0 | 190.0 | 10.26× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,464.0 | 239.5 | 10.29× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| cos | 1,024 elements | 4,499.1 | 431.6 | 10.42× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,725.0 | 1,868.5 | 10.56× faster |
| mean | 3 elements | 1,745.5 | 164.5 | 10.61× faster |
| determinant | 3 × 3 | 1,470.8 | 138.2 | 10.64× faster |
| linalg.det | 3 × 3 | 1,469.9 | 138.1 | 10.64× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,970.0 | 185.0 | 10.65× faster |
| 3D vector normalization | pre-existing rows | 1,174.8 | 110.2 | 10.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| normalize | 3 elements | 1,167.7 | 107.1 | 10.90× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,758.5 | 161.0 | 10.92× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,100.0 | 650.0 | 10.92× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,740.0 | 1,656.5 | 11.31× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 270.0 | 11.37× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,674.5 | 146.5 | 11.43× faster |
| Output reuse: var | 8 × 3, float64 | 5,530.0 | 480.0 | 11.52× faster |
| Arguments: unique equal nan | 8 elements | 4,960.0 | 420.0 | 11.81× faster |
| Output reuse: std | 8 × 3, float64 | 5,835.0 | 490.0 | 11.91× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,940.0 | 245.0 | 12.00× faster |
| unique: return counts | 8 elements | 5,065.0 | 420.0 | 12.06× faster |
| Output reuse: all | 512 × 3, float64 | 5,835.0 | 480.0 | 12.16× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 93,331.0 | 7,629.0 | 12.23× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,640.0 | 620.0 | 12.32× faster |
| 2D vector normalization | pre-existing rows | 1,258.7 | 101.7 | 12.38× faster |
| random.randint | 3 elements | 2,745.5 | 219.0 | 12.54× faster |
| linspace | 3 elements | 2,563.1 | 203.7 | 12.58× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,210.0 | 965.0 | 12.65× faster |
| nansum | 1,024 elements, finite/NaN | 4,791.0 | 372.5 | 12.86× faster |
| argwhere | 3 elements | 1,578.1 | 120.3 | 13.12× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,985.0 | 2,285.0 | 13.12× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,995.5 | 152.0 | 13.13× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,390.0 | 405.0 | 13.31× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,490.0 | 2,060.0 | 13.34× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,820.0 | 660.0 | 13.36× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,060.0 | 2,130.0 | 13.64× faster |
| roll | 3 elements | 4,491.5 | 328.5 | 13.67× faster |
| tile | 3 elements | 1,954.0 | 141.0 | 13.86× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,835.0 | 560.0 | 13.99× faster |
| Arguments: unique options | 8 elements | 8,825.0 | 630.0 | 14.01× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,655.0 | 1,960.0 | 14.11× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,660.1 | 2,165.0 | 14.16× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,241.5 | 3,856.5 | 14.58× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,015.0 | 2,125.0 | 14.60× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,125.0 | 1,925.0 | 14.61× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,160.0 | 1,920.0 | 14.67× faster |
| Arguments: var correction | 8 × 3, float64 | 5,345.0 | 360.0 | 14.85× faster |
| nanmin | 3 elements, finite/NaN | 1,809.5 | 121.5 | 14.89× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,715.0 | 380.0 | 15.04× faster |
| Array protocol: contains | 3 int64 elements | 1,024.9 | 67.9 | 15.09× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,630.0 | 350.0 | 16.09× faster |
| nanmax | 3 elements, finite/NaN | 1,852.5 | 112.5 | 16.47× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,315.0 | 320.0 | 16.61× faster |
| Arguments: std correction | 8 × 3, float64 | 5,665.0 | 340.0 | 16.66× faster |
| unique | 1,024 elements | 8,266.7 | 488.6 | 16.92× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,755.0 | 1,470.0 | 17.52× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,836.5 | 161.5 | 17.56× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,215.0 | 880.0 | 18.43× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,880.0 | 1,440.0 | 18.67× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,390.0 | 1,500.0 | 18.93× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,165.0 | 1,480.0 | 19.03× faster |
| unique | 3 elements | 4,700.0 | 235.3 | 19.97× faster |
| nansum | 3 elements, finite/NaN | 2,431.0 | 116.5 | 20.87× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,405.0 | 770.0 | 25.20× faster |
| unique: axis=0, return index | 8 × 2 | 15,975.0 | 560.0 | 28.53× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,015.0 | 790.0 | 29.13× faster |
| unique: axis=0, return counts | 512 × 2 | 137,545.0 | 4,585.0 | 30.00× faster |
| unique: axis=0, return counts | 8 × 2 | 18,085.0 | 570.0 | 31.73× faster |
| std | 3 elements | 5,132.0 | 156.0 | 32.90× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,265.0 | 4,660.0 | 33.10× faster |
| isclose | 3 elements | 8,899.0 | 264.5 | 33.64× faster |
| unique: axis=0, return index | 512 × 2 | 139,225.0 | 3,930.0 | 35.43× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 196,480.1 | 5,370.0 | 36.59× faster |
| var | 3 elements | 4,767.5 | 116.5 | 40.92× faster |
| allclose | 3 elements | 9,451.0 | 146.0 | 64.73× faster |
| 3D vector cross product | pre-existing rows | 11,091.0 | 113.6 | 97.63× faster |
| cross | 3 elements | 11,143.5 | 112.1 | 99.41× faster |
| Array protocol: repr | 3 int64 elements | 13,015.5 | 106.1 | 122.67× faster |
| coplanar | 4 points | 13,460.5 | 50.0 | 269.21× faster |
| coplanar | 1,024 points | 732,646.1 | 1,035.5 | 707.53× faster |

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
