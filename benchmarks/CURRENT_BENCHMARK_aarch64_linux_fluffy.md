# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-16 18:55 MST on **fluffy**

**4346 benchmark measurements** · **2173 NumPy comparisons**

nvarray faster than NumPy: **2142/2173**
Median nvarray vs NumPy: **2.78× faster** · Average nvarray vs NumPy: **4.42× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 366.5 | 604.0 | 1.65× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 409.5 | 584.5 | 1.43× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 417.5 | 566.5 | 1.36× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 424.5 | 566.0 | 1.33× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,073.5 | 6,664.0 | 1.31× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 342.0 | 430.0 | 1.26× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 343.0 | 422.0 | 1.23× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 327.0 | 400.5 | 1.22× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,397.5 | 6,473.0 | 1.20× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 346.5 | 409.5 | 1.18× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 350.0 | 398.5 | 1.14× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 6,396.5 | 7,254.5 | 1.13× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 352.5 | 394.5 | 1.12× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 6,083.5 | 6,500.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.0 | 68.5 | 1.04× slower |
| Column-major output: negative **NumPy wins** | 128 × 256, float64, transposed | 5,822.5 | 6,021.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.5 | 1.03× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,975.5 | 5,087.5 | 1.02× slower |
| Column-major output: greater equal **NumPy wins** | 128 × 256, float64, transposed | 6,391.0 | 6,506.5 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 68.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 68.0 | 1.01× slower |
| Column-major output: bitwise xor **NumPy wins** | 128 × 256, int64, transposed | 8,679.5 | 8,790.5 | 1.01× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 9,157.0 | 9,266.0 | 1.01× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,408.8 | 1,423.6 | 1.01× slower |
| Array method: tolist.rows.int **NumPy wins** | 1,024 × 3 int64 | 72,581.0 | 73,334.5 | 1.01× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 6,028.5 | 6,056.5 | 1.00× slower |
| Column-major output: add **NumPy wins** | 128 × 256, int64, transposed | 9,231.0 | 9,267.0 | 1.00× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 9,103.0 | 9,124.0 | 1.00× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 6,019.0 | 6,030.5 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 56.2 | 56.3 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 56.3 | 56.3 | same speed |
| Column-major output: multiply | 128 × 256, float64, transposed | 9,116.5 | 9,105.5 | 1.00× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,307.0 | 11,278.0 | 1.00× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,743.5 | 5,720.5 | 1.00× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,719.5 | 8,563.5 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,908.5 | 84,337.0 | 1.02× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,693.0 | 6,482.5 | 1.03× faster |
| Array method: tolist | 3 elements | 137.5 | 133.0 | 1.03× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,325.5 | 6,085.0 | 1.04× faster |
| Array method: tolist | 1,024 elements | 17,172.5 | 16,470.0 | 1.04× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,752.0 | 6,470.5 | 1.04× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,755.5 | 8,379.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 215.8 | 204.3 | 1.06× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,537.0 | 7,081.5 | 1.06× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,559.0 | 6,161.5 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Column-major output: add | 128 × 256, float64, transposed | 9,455.0 | 8,726.0 | 1.08× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,765.0 | 6,135.5 | 1.10× faster |
| Arguments: asarray copy | 8 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,718.5 | 3,320.5 | 1.12× faster |
| Array method: transpose | 1,024 elements | 185.0 | 164.5 | 1.12× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,945.5 | 4,387.5 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,964.5 | 63,838.5 | 1.13× faster |
| Array method: tobytes | 3 elements | 99.7 | 87.7 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 235.0 | 206.0 | 1.14× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,445.0 | 4,769.5 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,713.5 | 10,197.0 | 1.15× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,460.0 | 3,005.5 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.5 | 122.5 | 1.16× faster |
| Array method: reshape | 1,024 elements | 179.8 | 155.5 | 1.16× faster |
| Array method: transpose | 3 elements | 191.5 | 165.5 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,991.5 | 51,093.5 | 1.19× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,968.0 | 4,127.5 | 1.20× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 18,270.0 | 15,050.0 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,289.7 | 1,042.0 | 1.24× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,558.5 | 10,100.5 | 1.24× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| equal | 1,024 elements | 437.4 | 349.9 | 1.25× faster |
| Array method: ravel | 1,024 elements | 119.2 | 95.1 | 1.25× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,010.0 | 11,155.0 | 1.26× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,057.0 | 4,020.0 | 1.26× faster |
| Array method: ravel | 3 elements | 114.1 | 90.5 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 810.0 | 640.0 | 1.27× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 700.0 | 1.29× faster |
| Array protocol: reversed | 3 int64 elements | 309.3 | 240.5 | 1.29× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 46,934.5 | 36,370.0 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,870.0 | 10,520.0 | 1.32× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 346.5 | 260.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| zeros | 1,024 elements | 295.0 | 221.1 | 1.33× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 368.0 | 274.5 | 1.34× faster |
| integer operator.subtract | 1,024 elements, int64 | 545.7 | 405.5 | 1.35× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 457,348.1 | 339,283.6 | 1.35× faster |
| Column-major output: add | 16 × 8, float64, transposed | 373.0 | 274.0 | 1.36× faster |
| not equal | 1,024 elements | 485.6 | 354.2 | 1.37× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,339.5 | 1,704.0 | 1.37× faster |
| floor divide | 1,024 elements | 5,121.2 | 3,729.3 | 1.37× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,429.5 | 3,929.5 | 1.38× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,058.5 | 1,484.0 | 1.39× faster |
| empty | 1,024 elements | 167.5 | 119.9 | 1.40× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,417.5 | 6,018.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,837.6 | 2,022.5 | 1.40× faster |
| random.seed | seed value | 1,380.0 | 980.5 | 1.41× faster |
| true divide | 3 elements | 268.0 | 189.8 | 1.41× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 372.5 | 263.5 | 1.41× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 340.5 | 240.5 | 1.42× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 310.0 | 1.42× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 347.0 | 243.5 | 1.43× faster |
| multiply | 1,024 elements | 453.6 | 317.9 | 1.43× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 362.0 | 253.5 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Column-major output: less | 16 × 8, float64, transposed | 365.5 | 254.5 | 1.44× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 364.0 | 253.0 | 1.44× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 11,383.5 | 7,894.5 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 353.5 | 244.5 | 1.45× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 365.5 | 252.5 | 1.45× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 352.5 | 243.0 | 1.45× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 503.0 | 346.0 | 1.45× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,860.0 | 8,801.5 | 1.46× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,239.0 | 3,571.0 | 1.47× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 384,280.1 | 261,173.1 | 1.47× faster |
| Array method: reshape | 3 elements | 187.8 | 127.4 | 1.47× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 346,170.6 | 234,783.6 | 1.47× faster |
| nvarray | 3 elements | 144.3 | 97.7 | 1.48× faster |
| random.rand | 1,024 elements | 3,773.5 | 2,537.5 | 1.49× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 498,455.6 | 335,066.6 | 1.49× faster |
| nvarray | 1,024 elements | 229.0 | 153.9 | 1.49× faster |
| sqrt | 1,024 elements | 632.2 | 424.2 | 1.49× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,583.0 | 1,061.5 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 899.9 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 900.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,975.0 | 3,315.0 | 1.50× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 382.5 | 254.0 | 1.51× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 16,125.5 | 10,627.5 | 1.52× faster |
| Output reuse: add | 512 × 3, float64 | 670.0 | 440.0 | 1.52× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 440.0 | 1.52× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 210.0 | 1.52× faster |
| float64 | scalar 3 | 130.5 | 85.5 | 1.53× faster |
| float64 | scalar 1,024 | 130.5 | 85.5 | 1.53× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,930.5 | 10,437.0 | 1.53× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| right shift | 3 elements | 263.1 | 171.0 | 1.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 850.0 | 550.0 | 1.55× faster |
| empty | 3 elements | 145.3 | 94.0 | 1.55× faster |
| sqrt out | 512 elements | 480.0 | 310.0 | 1.55× faster |
| rad2deg | 3 elements | 248.0 | 159.7 | 1.55× faster |
| zeros | 3 elements | 150.3 | 96.7 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| Array protocol: unpickle | 3 int64 elements | 2,629.8 | 1,687.3 | 1.56× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 439.7 | 280.0 | 1.57× faster |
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
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,581.5 | 3,549.5 | 1.57× faster |
| mod | 3 elements | 274.7 | 174.6 | 1.57× faster |
| deg2rad | 3 elements | 234.3 | 148.8 | 1.57× faster |
| Output reuse: subtract | 512 × 3, float64 | 680.0 | 430.0 | 1.58× faster |
| integer equal | 1,024 elements, int64 | 418.0 | 264.1 | 1.58× faster |
| iterable | 1,024 elements | 111.0 | 70.0 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,400.0 | 5,900.0 | 1.59× faster |
| integer less | 1,024 elements, int64 | 425.8 | 267.0 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 441.4 | 276.7 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| Array method: all | 1,024 elements | 817.7 | 509.7 | 1.60× faster |
| arctan | 1,024 elements | 3,485.5 | 2,171.5 | 1.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 9,200.0 | 1.61× faster |
| integer greater equal | 1,024 elements, int64 | 447.4 | 278.1 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,100.0 | 1.61× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 887.5 | 549.5 | 1.62× faster |
| less equal | 1,024 elements | 448.3 | 277.0 | 1.62× faster |
| Column-major output: add | 16 × 8, int64, transposed | 416.0 | 257.0 | 1.62× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,300.0 | 3,890.0 | 1.62× faster |
| greater equal | 1,024 elements | 448.1 | 276.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,325.0 | 3,890.0 | 1.63× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 922.0 | 564.0 | 1.63× faster |
| integer operator.less | 1,024 elements, int64 | 441.8 | 270.1 | 1.64× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| Output reuse: divmod | 8 × 3, float64 | 855.0 | 520.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,100.0 | 1.65× faster |
| iterable | 3 elements | 115.0 | 69.5 | 1.65× faster |
| integer multiply | 1,024 elements, int64 | 671.8 | 404.9 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,900.0 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 497,855.6 | 298,481.1 | 1.67× faster |
| array | 3 elements | 249.6 | 149.5 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 720.0 | 430.0 | 1.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.0 | 6,290.0 | 1.68× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| logical xor | 3 elements | 284.9 | 169.6 | 1.68× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| true divide | 1,024 elements | 527.1 | 313.0 | 1.68× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| trunc | 3 elements | 245.5 | 145.5 | 1.69× faster |
| Output reuse: abs | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 447.4 | 264.2 | 1.69× faster |
| remainder | 3 elements | 284.8 | 168.0 | 1.70× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| fabs | 3 elements | 250.5 | 147.5 | 1.70× faster |
| integer operator.equal | 1,024 elements, int64 | 444.5 | 261.7 | 1.70× faster |
| radians | 3 elements | 246.0 | 144.8 | 1.70× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| bitwise or | 1,024 elements | 648.9 | 381.4 | 1.70× faster |
| floor | 1,024 elements | 417.4 | 245.3 | 1.70× faster |
| arcsinh | 1,024 elements | 6,907.0 | 4,056.0 | 1.70× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,550.0 | 5,600.0 | 1.71× faster |
| sqrt out | 8 elements | 290.0 | 170.0 | 1.71× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 14,228.0 | 8,340.5 | 1.71× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,800.0 | 1.71× faster |
| sin out | 8 elements | 325.0 | 190.0 | 1.71× faster |
| integer greater equal | 3 elements, int64 | 278.2 | 162.5 | 1.71× faster |
| bitwise xor | 1,024 elements | 661.8 | 386.3 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 699.9 | 1.71× faster |
| fromiter | 3 elements | 451.5 | 263.0 | 1.72× faster |
| Array method: copy | 1,024 elements | 341.3 | 198.1 | 1.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 471.8 | 273.7 | 1.72× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| Arguments: empty like shape | 512 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| integer not equal | 1,024 elements, int64 | 478.8 | 276.6 | 1.73× faster |
| Array method: flatten | 1,024 elements | 360.2 | 207.9 | 1.73× faster |
| Output reuse: maximum | 512 × 3, float64 | 920.0 | 530.0 | 1.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 920.0 | 530.0 | 1.74× faster |
| isinf | 1,024 elements | 394.5 | 227.0 | 1.74× faster |
| isnan | 1,024 elements | 396.0 | 227.5 | 1.74× faster |
| operator.xor | 1,024 elements | 534.3 | 306.5 | 1.74× faster |
| Array method: copy | 3 elements | 190.5 | 109.2 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,500.0 | 1.75× faster |
| Arguments: bincount weights | 512 elements | 960.0 | 550.0 | 1.75× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 719.0 | 411.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| bitwise and | 1,024 elements | 546.7 | 312.0 | 1.75× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,590.5 | 3,753.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,250.0 | 1.76× faster |
| integer operator.greater | 1,024 elements, int64 | 459.8 | 261.2 | 1.76× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,500.0 | 1.76× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 23,151.0 | 13,098.5 | 1.77× faster |
| less | 1,024 elements | 491.1 | 277.2 | 1.77× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,328.0 | 3,005.0 | 1.77× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,330.0 | 750.0 | 1.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,350.0 | 1.78× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 899.9 | 1.78× faster |
| allclose | 128 × 128, strided float64, broadcast column | 48,548.0 | 27,287.0 | 1.78× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,567.0 | 2,001.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 26,295.0 | 14,712.5 | 1.79× faster |
| integer operator.multiply | 1,024 elements, int64 | 900.9 | 503.7 | 1.79× faster |
| sinh | 3 elements | 252.0 | 140.5 | 1.79× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,400.0 | 1.80× faster |
| Output reuse: exp | 512 × 3, float64 | 4,620.0 | 2,570.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,350.0 | 750.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Array method: flatten | 3 elements | 198.6 | 110.3 | 1.80× faster |
| log10 | 3 elements | 255.5 | 141.0 | 1.81× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,140.0 | 1,180.0 | 1.81× faster |
| logical or | 1,024 elements | 814.7 | 448.4 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| Output reuse: tan | 512 × 3, float64 | 6,270.0 | 3,445.0 | 1.82× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,420.0 | 780.0 | 1.82× faster |
| random.uniform | 1,024 elements | 4,751.0 | 2,605.5 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| divide | 1,024 elements | 499.5 | 273.5 | 1.83× faster |
| arcsinh | 3 elements | 258.5 | 141.5 | 1.83× faster |
| Output reuse: negative | 512 × 3, float64 | 530.0 | 290.0 | 1.83× faster |
| logical and | 1,024 elements | 818.8 | 447.2 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 599.9 | 1.83× faster |
| where(condition): 1d | 8 elements | 340.0 | 185.0 | 1.84× faster |
| Output reuse: sign | 512 × 3, float64 | 975.0 | 530.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,250.0 | 1.84× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,103.0 | 4,397.0 | 1.84× faster |
| floor divide | 3 elements | 363.8 | 197.3 | 1.84× faster |
| frombuffer.writable | 3 elements | 184.5 | 100.0 | 1.85× faster |
| divide | 3 elements | 267.9 | 145.0 | 1.85× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,454.5 | 2,408.5 | 1.85× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 620.0 | 335.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: clip | 512 × 3, float64 | 1,860.0 | 1,000.0 | 1.86× faster |
| integer maximum | 1,024 elements, int64 | 472.3 | 253.8 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 220.0 | 1.86× faster |
| integer minimum | 1,024 elements, int64 | 448.0 | 240.0 | 1.87× faster |
| expm1 | 3 elements | 243.0 | 130.0 | 1.87× faster |
| isclose | 128 × 128, strided float64, broadcast column | 49,900.0 | 26,685.5 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| Arguments: take clip | 512 × 3, float64 | 1,890.0 | 1,010.0 | 1.87× faster |
| integer operator.not equal | 1,024 elements, int64 | 487.5 | 260.4 | 1.87× faster |
| concatenate | 1,024 elements | 742.5 | 396.5 | 1.87× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Array protocol: pickle | 3 int64 elements | 3,950.2 | 2,106.2 | 1.88× faster |
| log1p | 3 elements | 258.5 | 137.5 | 1.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| arcsin | 3 elements | 245.0 | 130.0 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 900.0 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 870.0 | 460.0 | 1.89× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,340.0 | 3,880.0 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 880.0 | 465.0 | 1.89× faster |
| Arguments: astype dtype | 8 × 3, float64 | 265.0 | 140.0 | 1.89× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 390.0 | 206.0 | 1.89× faster |
| integer operator.bitwise or | 3 elements, int64 | 312.1 | 164.7 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,900.0 | 1.90× faster |
| frombuffer.writable | 1,024 elements | 186.0 | 98.0 | 1.90× faster |
| exp | 1,024 elements | 3,189.5 | 1,679.0 | 1.90× faster |
| Arguments: tobytes order | 8 × 3, float64 | 295.0 | 155.0 | 1.90× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| integer add | 3 elements, int64 | 279.0 | 146.5 | 1.90× faster |
| integer operator.remainder | 3 elements, int64 | 298.2 | 156.5 | 1.91× faster |
| Output reuse: abs | 8 × 3, float64 | 305.0 | 160.0 | 1.91× faster |
| Output reuse: trunc | 8 × 3, float64 | 305.0 | 160.0 | 1.91× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 550.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 420.0 | 220.0 | 1.91× faster |
| arctan | 3 elements | 241.5 | 126.5 | 1.91× faster |
| integer multiply | 3 elements, int64 | 272.9 | 142.7 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| log2 | 3 elements | 252.5 | 131.5 | 1.92× faster |
| expm1 | 1,024 elements | 3,835.5 | 1,994.5 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: arcsin | 8 × 3, float64 | 385.0 | 200.0 | 1.93× faster |
| where(condition): 2d | 8 × 2 | 520.0 | 270.0 | 1.93× faster |
| integer absolute | 1,024 elements, int64 | 481.0 | 249.0 | 1.93× faster |
| empty like | 3 elements | 218.5 | 113.0 | 1.93× faster |
| log | 3 elements | 254.5 | 131.5 | 1.94× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,427.0 | 1,768.5 | 1.94× faster |
| Arguments: fromiter count | 8 Python integers | 640.0 | 330.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| degrees | 3 elements | 248.7 | 128.1 | 1.94× faster |
| Output reuse: exp | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| Output reuse: cos | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,680.0 | 860.0 | 1.95× faster |
| Arguments: bincount weights | 8 elements | 430.0 | 220.0 | 1.95× faster |
| maximum | 1,024 elements | 453.7 | 232.1 | 1.95× faster |
| Array method: min | 1,024 elements | 481.0 | 246.0 | 1.96× faster |
| minimum | 1,024 elements | 456.1 | 233.1 | 1.96× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,050.0 | 8,200.0 | 1.96× faster |
| integer subtract | 3 elements, int64 | 262.6 | 134.0 | 1.96× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 765.0 | 390.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| trunc | 1,024 elements | 425.5 | 216.5 | 1.97× faster |
| integer positive | 1,024 elements, int64 | 503.7 | 256.2 | 1.97× faster |
| Output reuse: equal | 512 × 3, float64 | 670.0 | 340.0 | 1.97× faster |
| Output reuse: greater | 512 × 3, float64 | 670.0 | 340.0 | 1.97× faster |
| logical not | 3 elements | 246.1 | 124.8 | 1.97× faster |
| logical not | 1,024 elements | 696.1 | 352.6 | 1.97× faster |
| operator.divmod | 3 elements | 643.5 | 325.8 | 1.98× faster |
| positive | 3 elements | 252.8 | 127.9 | 1.98× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 460.0 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,250.0 | 1.98× faster |
| exp | 3 elements | 246.5 | 124.0 | 1.99× faster |
| Output reuse: fmin | 512 × 3, float64 | 915.0 | 460.0 | 1.99× faster |
| concatenate | 3 elements | 419.0 | 210.5 | 1.99× faster |
| integer floor divide | 3 elements, int64 | 257.3 | 129.1 | 1.99× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,855.0 | 2,930.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 999.9 | 500.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.0 | 640.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 650.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 680.0 | 340.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: log | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: log2 | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 195.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: fmax | 512 × 3, float64 | 920.0 | 460.0 | 2.00× faster |
| Output reuse: less | 512 × 3, float64 | 680.0 | 340.0 | 2.00× faster |
| Output reuse: less equal | 512 × 3, float64 | 660.0 | 330.0 | 2.00× faster |
| sign | 1,024 elements | 725.3 | 361.7 | 2.01× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 693.6 | 345.7 | 2.01× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,397.0 | 1,190.5 | 2.01× faster |
| left shift | 3 elements | 279.0 | 138.5 | 2.01× faster |
| Output reuse: greater equal | 512 × 3, float64 | 665.0 | 330.0 | 2.02× faster |
| column stack | 1,024 elements | 1,701.0 | 843.5 | 2.02× faster |
| integer power | 3 elements, int64 | 262.2 | 130.0 | 2.02× faster |
| subtract | 1,024 elements | 488.1 | 241.9 | 2.02× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 710.0 | 350.0 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| integer subtract | 1,024 elements, int64 | 643.7 | 317.1 | 2.03× faster |
| Array method: astype | 3 elements | 243.2 | 119.8 | 2.03× faster |
| arctan2 | 3 elements | 294.7 | 145.0 | 2.03× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,468.5 | 722.5 | 2.03× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 1,500.0 | 2.03× faster |
| fmax | 1,024 elements | 517.5 | 254.5 | 2.03× faster |
| pow | 1,024 elements | 6,909.9 | 3,395.2 | 2.04× faster |
| ndim | 1,024 elements | 173.0 | 85.0 | 2.04× faster |
| greater | 1,024 elements | 573.5 | 281.4 | 2.04× faster |
| add | 1,024 elements | 477.5 | 234.1 | 2.04× faster |
| logical or | 3 elements | 283.1 | 138.7 | 2.04× faster |
| isinf | 3 elements | 241.0 | 118.0 | 2.04× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 820.0 | 400.0 | 2.05× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 820.0 | 400.0 | 2.05× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,500.0 | 730.0 | 2.05× faster |
| integer pow | 3 elements, int64 | 258.9 | 125.8 | 2.06× faster |
| fmin | 1,024 elements | 522.0 | 253.5 | 2.06× faster |
| ndim | 3 elements | 177.5 | 86.0 | 2.06× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 460.0 | 2.07× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,470.0 | 1,195.0 | 2.07× faster |
| squeeze | 1 × 16 × 64 | 245.0 | 118.5 | 2.07× faster |
| Array method: max | 1,024 elements | 495.6 | 239.5 | 2.07× faster |
| signbit | 3 elements | 242.5 | 117.0 | 2.07× faster |
| integer less equal | 3 elements, int64 | 263.2 | 126.9 | 2.07× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 400.0 | 2.08× faster |
| Output reuse: floor divide | 8 × 3, float64 | 540.0 | 260.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,250.0 | 2.08× faster |
| Output reuse: power | 512 × 3, float64 | 10,695.0 | 5,130.0 | 2.08× faster |
| integer negative | 1,024 elements, int64 | 400.2 | 191.8 | 2.09× faster |
| isnan | 3 elements | 244.5 | 117.0 | 2.09× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 550.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| integer operator.bitwise and | 3 elements, int64 | 357.6 | 170.8 | 2.09× faster |
| rint | 3 elements | 243.0 | 116.0 | 2.09× faster |
| Arguments: transpose axes | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| bitwise xor | 3 elements | 335.9 | 159.9 | 2.10× faster |
| result type | 3 elements | 194.2 | 92.4 | 2.10× faster |
| Output reuse: cos | 512 × 3, float64 | 5,530.0 | 2,630.0 | 2.10× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 511.0 | 243.0 | 2.10× faster |
| integer operator.negative | 1,024 elements, int64 | 417.3 | 198.3 | 2.10× faster |
| square | 1,024 elements | 452.5 | 215.0 | 2.10× faster |
| bitwise or | 3 elements | 271.5 | 128.9 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,400.0 | 2.11× faster |
| 3D vector component-wise division | pre-existing rows | 284.7 | 134.5 | 2.12× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 250.0 | 2.12× faster |
| isfinite | 3 elements | 251.5 | 118.5 | 2.12× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 378.0 | 178.0 | 2.12× faster |
| log1p | 1,024 elements | 5,314.0 | 2,500.0 | 2.13× faster |
| integer divmod | 3 elements, int64 | 620.5 | 291.8 | 2.13× faster |
| bitwise and | 3 elements | 278.0 | 130.5 | 2.13× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 415.5 | 195.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,130.0 | 530.0 | 2.13× faster |
| copy | 3 elements | 316.0 | 148.0 | 2.14× faster |
| square | 3 elements | 257.5 | 120.5 | 2.14× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 411.5 | 192.5 | 2.14× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 620.0 | 290.0 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 432.5 | 201.5 | 2.15× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| absolute | 1,024 elements | 510.7 | 236.9 | 2.16× faster |
| less equal | 3 elements | 268.2 | 124.4 | 2.16× faster |
| sin | 3 elements | 252.9 | 117.2 | 2.16× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 412.5 | 191.0 | 2.16× faster |
| minimum | 3 elements | 263.3 | 121.8 | 2.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| logical and | 3 elements | 284.1 | 131.0 | 2.17× faster |
| copy | 1,024 elements | 507.5 | 233.5 | 2.17× faster |
| integer less | 3 elements, int64 | 261.7 | 120.4 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,100.0 | 5,100.0 | 2.18× faster |
| integer greater | 3 elements, int64 | 273.7 | 125.7 | 2.18× faster |
| fmin.different | 1,024 elements | 490.0 | 225.0 | 2.18× faster |
| integer mod | 3 elements, int64 | 258.8 | 118.8 | 2.18× faster |
| 2D vector component-wise division | pre-existing rows | 297.5 | 136.5 | 2.18× faster |
| invert | 3 elements | 304.7 | 139.8 | 2.18× faster |
| left shift | 1,024 elements | 555.9 | 255.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| Output reuse: not equal | 512 × 3, float64 | 720.0 | 330.0 | 2.18× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 45,359.5 | 20,779.5 | 2.18× faster |
| isscalar | 3 elements | 561.5 | 257.0 | 2.18× faster |
| Output reuse: invert | 512 × 3, int64 | 590.0 | 270.0 | 2.19× faster |
| hypot | 3 elements | 281.3 | 128.6 | 2.19× faster |
| abs | 1,024 elements | 511.4 | 233.2 | 2.19× faster |
| integer not equal | 3 elements, int64 | 273.5 | 124.7 | 2.19× faster |
| vstack | 1,024 elements | 1,667.0 | 758.0 | 2.20× faster |
| isscalar | 1,024 elements | 563.0 | 256.0 | 2.20× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 695.0 | 316.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,250.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| less | 3 elements | 283.2 | 128.5 | 2.20× faster |
| size | 3 elements | 205.0 | 93.0 | 2.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| equal | 3 elements | 265.5 | 120.1 | 2.21× faster |
| isclose | 128 × 128, strided int64, broadcast column | 51,246.5 | 23,180.0 | 2.21× faster |
| empty like | 1,024 elements | 255.5 | 115.5 | 2.21× faster |
| integer equal | 3 elements, int64 | 273.6 | 123.5 | 2.22× faster |
| ones like | 1,024 elements | 1,146.5 | 517.0 | 2.22× faster |
| ceil | 1,024 elements | 414.1 | 186.6 | 2.22× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,670.0 | 750.0 | 2.23× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,237.5 | 1,003.5 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,160.0 | 520.0 | 2.23× faster |
| rint | 1,024 elements | 449.5 | 201.5 | 2.23× faster |
| Array method: astype | 1,024 elements | 495.8 | 222.2 | 2.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 3D vector negation | pre-existing rows | 271.0 | 121.1 | 2.24× faster |
| integer minimum | 3 elements, int64 | 270.9 | 120.7 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| size | 1,024 elements | 210.0 | 93.5 | 2.25× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 22,887.5 | 10,189.5 | 2.25× faster |
| signbit | 1,024 elements | 372.0 | 165.5 | 2.25× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place mod | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise xor | 3 elements | 900.0 | 400.0 | 2.25× faster |
| integer add | 1,024 elements, int64 | 517.0 | 229.6 | 2.25× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,220.0 | 2,760.0 | 2.25× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 245.9 | 109.0 | 2.26× faster |
| arccos | 3 elements | 254.7 | 112.8 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,300.0 | 5,000.0 | 2.26× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,450.0 | 2,850.0 | 2.26× faster |
| isfinite | 1,024 elements | 394.0 | 174.0 | 2.26× faster |
| tan | 3 elements | 244.3 | 107.8 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 4,500.0 | 2.27× faster |
| greater equal | 3 elements | 285.9 | 126.1 | 2.27× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,300.0 | 2.27× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 565.5 | 249.0 | 2.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,900.0 | 2.27× faster |
| maximum | 3 elements | 271.2 | 119.4 | 2.27× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 983.5 | 433.0 | 2.27× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 698.0 | 306.9 | 2.27× faster |
| integer remainder | 3 elements, int64 | 272.3 | 119.4 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 3,200.0 | 2.28× faster |
| integer maximum | 3 elements, int64 | 285.1 | 124.8 | 2.28× faster |
| integer operator.multiply | 3 elements, int64 | 401.9 | 175.9 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,050.0 | 2.29× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| arcsin | 1,024 elements | 4,143.5 | 1,812.5 | 2.29× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,804.0 | 6,912.5 | 2.29× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,310.0 | 1,010.0 | 2.29× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,330.0 | 580.0 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| not equal | 3 elements | 289.5 | 126.0 | 2.30× faster |
| greater | 3 elements | 291.2 | 126.7 | 2.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| in-place bitwise xor | 1,024 elements | 1,150.0 | 500.0 | 2.30× faster |
| integer operator.greater equal | 3 elements, int64 | 285.6 | 123.9 | 2.31× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,543.5 | 6,740.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,700.0 | 1,170.0 | 2.31× faster |
| negative | 1,024 elements | 440.6 | 190.9 | 2.31× faster |
| operator.right shift | 1,024 elements | 622.4 | 269.5 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,250.0 | 2.32× faster |
| fmin | 3 elements | 280.0 | 120.5 | 2.32× faster |
| integer abs | 3 elements, int64 | 312.9 | 134.6 | 2.32× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 800.0 | 343.5 | 2.33× faster |
| column stack | 3 elements | 1,138.5 | 488.5 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,400.0 | 8,300.0 | 2.34× faster |
| copysign | 3 elements | 275.0 | 117.5 | 2.34× faster |
| Arguments: tobytes order | 512 × 3, float64 | 820.0 | 350.0 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,640.0 | 4,960.0 | 2.35× faster |
| integer operator.less equal | 3 elements, int64 | 297.9 | 126.5 | 2.35× faster |
| operator.floordiv | 3 elements | 300.2 | 127.1 | 2.36× faster |
| cos | 3 elements | 248.8 | 105.2 | 2.37× faster |
| operator.right shift | 3 elements | 307.5 | 129.8 | 2.37× faster |
| integer positive | 3 elements, int64 | 242.5 | 102.0 | 2.38× faster |
| fmax | 3 elements | 283.0 | 119.0 | 2.38× faster |
| integer abs | 1,024 elements, int64 | 611.2 | 256.7 | 2.38× faster |
| sign | 3 elements | 252.4 | 106.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| integer negative | 3 elements, int64 | 245.9 | 103.1 | 2.39× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,628.5 | 3,197.5 | 2.39× faster |
| atleast 1d | 1,024 elements | 215.0 | 90.0 | 2.39× faster |
| 2D vector absolute value | pre-existing rows | 235.8 | 98.7 | 2.39× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 779.5 | 326.0 | 2.39× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,100.0 | 460.0 | 2.39× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,895.0 | 1,210.0 | 2.39× faster |
| atleast 1d | 3 elements | 214.5 | 89.5 | 2.40× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 4,500.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: power | 8 × 3, float64 | 600.0 | 250.0 | 2.40× faster |
| all | 1,024 elements | 1,438.0 | 598.5 | 2.40× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,500.0 | 3,120.0 | 2.40× faster |
| integer operator.add | 1,024 elements, int64 | 700.5 | 291.3 | 2.40× faster |
| power | 1,024 elements | 7,196.5 | 2,991.4 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,600.0 | 4,400.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,600.0 | 4,400.0 | 2.41× faster |
| operator.left shift | 1,024 elements | 763.8 | 316.3 | 2.41× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| atleast 2d | 1,024 elements | 391.5 | 162.0 | 2.42× faster |
| bincount | 3 elements | 272.5 | 112.5 | 2.42× faster |
| negative | 3 elements | 249.3 | 102.9 | 2.42× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,008.5 | 416.0 | 2.42× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,310.0 | 2,190.0 | 2.42× faster |
| searchsorted | 1,024 elements | 9,641.0 | 3,975.5 | 2.43× faster |
| broadcast arrays | 3 elements | 979.0 | 403.5 | 2.43× faster |
| integer operator.greater | 3 elements, int64 | 301.6 | 123.8 | 2.44× faster |
| abs | 3 elements | 239.1 | 98.1 | 2.44× faster |
| Array method: prod | 3 elements | 431.5 | 177.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.0 | 4,300.0 | 2.44× faster |
| operator.xor | 3 elements | 305.5 | 125.0 | 2.44× faster |
| integer operator.equal | 3 elements, int64 | 289.5 | 118.3 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,750.0 | 4,800.0 | 2.45× faster |
| 3D vector absolute value | pre-existing rows | 247.7 | 101.1 | 2.45× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,835.0 | 1,970.5 | 2.45× faster |
| integer operator.not equal | 3 elements, int64 | 290.3 | 118.1 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,500.0 | 2.47× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,135.0 | 460.0 | 2.47× faster |
| frombuffer | 3 elements | 221.0 | 89.5 | 2.47× faster |
| frombuffer | 1,024 elements | 221.0 | 89.5 | 2.47× faster |
| unravel index | 3 elements | 555.0 | 224.5 | 2.47× faster |
| nanmax | 1,024 elements, finite/NaN | 1,955.5 | 791.0 | 2.47× faster |
| atleast 2d | 3 elements | 402.0 | 162.5 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,150.0 | 2.48× faster |
| Output reuse: log | 512 × 3, float64 | 5,300.0 | 2,135.0 | 2.48× faster |
| around.decimals | 3 elements | 1,571.0 | 632.0 | 2.49× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 185.0 | 2.49× faster |
| Array method: max | 3 elements | 394.7 | 158.6 | 2.49× faster |
| copysign | 1,024 elements | 835.0 | 335.5 | 2.49× faster |
| where(condition): 1d | 512 elements | 1,220.0 | 490.0 | 2.49× faster |
| operator.floordiv | 1,024 elements | 1,294.3 | 518.8 | 2.49× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 101,648.0 | 40,647.5 | 2.50× faster |
| integer floor divide | 1,024 elements, int64 | 1,266.4 | 506.4 | 2.50× faster |
| integer operator.less | 3 elements, int64 | 297.6 | 118.9 | 2.50× faster |
| power | 3 elements | 276.5 | 110.3 | 2.51× faster |
| Output reuse: sin | 512 × 3, float64 | 5,870.0 | 2,340.0 | 2.51× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,230.0 | 490.0 | 2.51× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,185.0 | 2,860.0 | 2.51× faster |
| reshape | 1,024 elements | 553.5 | 219.5 | 2.52× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,740.5 | 4,653.0 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,600.0 | 4,200.0 | 2.52× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,590.0 | 630.0 | 2.52× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 210.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,600.0 | 3,800.0 | 2.53× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,900.0 | 4,700.0 | 2.53× faster |
| divmod | 1,024 elements | 5,511.7 | 2,176.0 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,600.0 | 3,000.0 | 2.53× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,700.0 | 670.0 | 2.54× faster |
| integer operator.absolute | 1,024 elements, int64 | 493.8 | 194.6 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 3,900.0 | 2.54× faster |
| bitwise not | 1,024 elements | 488.8 | 192.2 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| round.decimals | 3 elements | 1,591.0 | 625.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,550.0 | 1,000.0 | 2.55× faster |
| bitwise invert | 1,024 elements | 486.9 | 190.8 | 2.55× faster |
| Arguments: index range | 512 × 3, float64 | 17,160.0 | 6,720.0 | 2.55× faster |
| invert | 1,024 elements | 487.5 | 190.9 | 2.55× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| 3D vector component-wise multiplication | pre-existing rows | 305.7 | 119.6 | 2.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,000.0 | 4,300.0 | 2.56× faster |
| integer operator.positive | 1,024 elements, int64 | 478.9 | 187.2 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,250.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 4,450.0 | 2.56× faster |
| full | 1,024 elements | 725.5 | 283.0 | 2.56× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,205.0 | 470.0 | 2.56× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 4,300.0 | 2.58× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,106.5 | 816.0 | 2.58× faster |
| unravel index | 1,024 elements | 1,952.5 | 755.0 | 2.59× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,140.0 | 440.0 | 2.59× faster |
| nanmin | 1,024 elements, finite/NaN | 1,946.0 | 750.5 | 2.59× faster |
| diag | 32 elements | 1,013.0 | 390.5 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,760.0 | 3,750.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 1,400.0 | 2.61× faster |
| around.decimals | 1,024 elements | 2,220.0 | 851.0 | 2.61× faster |
| integer operator.negative | 3 elements, int64 | 269.3 | 103.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,970.0 | 1,515.0 | 2.62× faster |
| integer divmod | 1,024 elements, int64 | 2,049.7 | 781.6 | 2.62× faster |
| arange | 3 elements | 330.7 | 126.1 | 2.62× faster |
| pow | 3 elements | 287.9 | 109.7 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,550.0 | 4,400.0 | 2.62× faster |
| where(condition): 2d | 512 × 2 | 4,360.0 | 1,660.0 | 2.63× faster |
| integer operator.invert | 3 elements, int64 | 254.6 | 96.6 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,100.0 | 2.64× faster |
| floor | 3 elements | 254.9 | 96.5 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,760.0 | 1,420.0 | 2.65× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,300.0 | 2.65× faster |
| log | 1,024 elements | 3,886.5 | 1,462.0 | 2.66× faster |
| 3D vector unary plus | pre-existing rows | 270.8 | 101.8 | 2.66× faster |
| Arguments: reshape copy | 8 × 3, float64 | 825.0 | 310.0 | 2.66× faster |
| integer operator.invert | 1,024 elements, int64 | 495.7 | 186.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| log2 | 1,024 elements | 3,893.0 | 1,459.5 | 2.67× faster |
| Output reuse: maximum | 8 × 3, float64 | 455.0 | 170.0 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,450.0 | 4,650.0 | 2.68× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,340.0 | 500.0 | 2.68× faster |
| unique: return counts | 512 elements | 9,595.0 | 3,575.0 | 2.68× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 290.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| sinh | 1,024 elements | 6,465.0 | 2,400.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,200.0 | 4,900.0 | 2.69× faster |
| array equiv | 1,024 elements | 1,430.5 | 531.0 | 2.69× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 485.0 | 180.0 | 2.69× faster |
| Array method: any | 3 elements | 719.0 | 266.5 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,350.0 | 500.0 | 2.70× faster |
| Array method: min | 3 elements | 415.9 | 153.8 | 2.70× faster |
| integer operator.absolute | 3 elements, int64 | 269.9 | 99.7 | 2.71× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,751.4 | 646.1 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,400.0 | 2.71× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,140.0 | 420.0 | 2.71× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 780.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,350.0 | 4,900.0 | 2.72× faster |
| add | 3 elements | 275.2 | 101.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: copysign | 8 × 3, float64 | 465.0 | 170.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,050.0 | 4,400.0 | 2.74× faster |
| 2D vector unary plus | pre-existing rows | 345.5 | 126.0 | 2.74× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,180.0 | 430.0 | 2.74× faster |
| Arguments: unique equal nan | 512 elements | 7,575.0 | 2,760.0 | 2.74× faster |
| outer | 1,024 elements | 6,766.5 | 2,461.5 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,100.0 | 4,400.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,200.0 | 4,800.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| nonzero | 3 elements | 418.5 | 152.0 | 2.75× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 290.5 | 105.5 | 2.75× faster |
| integer operator.positive | 3 elements, int64 | 264.4 | 96.0 | 2.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,450.0 | 4,150.0 | 2.76× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,050.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,050.0 | 2.76× faster |
| sin out | 512 elements | 2,265.0 | 820.0 | 2.76× faster |
| eye | 32 × 32 | 1,029.5 | 372.5 | 2.76× faster |
| Output reuse: positive | 512 × 3, float64 | 830.0 | 300.0 | 2.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,900.0 | 4,300.0 | 2.77× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,190.0 | 430.0 | 2.77× faster |
| random.randint | 1,024 elements | 8,822.0 | 3,187.5 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| subtract | 3 elements | 275.7 | 99.5 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,200.0 | 4,400.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 13,003.0 | 4,680.5 | 2.78× faster |
| logical xor | 1,024 elements | 881.4 | 317.0 | 2.78× faster |
| diag | 3 elements | 805.0 | 289.5 | 2.78× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,480.0 | 890.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,000.0 | 4,300.0 | 2.79× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,400.0 | 860.0 | 2.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,000.5 | 4,300.0 | 2.79× faster |
| shape | 1,024 elements | 194.0 | 69.5 | 2.79× faster |
| Output reuse: logical not | 512 × 3, float64 | 950.0 | 340.0 | 2.79× faster |
| bool | scalar 1,024 | 208.5 | 74.5 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.0 | 4,250.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,800.0 | 1,000.0 | 2.80× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 150.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 999.9 | 2.80× faster |
| transpose | 1 × 3 | 320.0 | 114.0 | 2.81× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,050.0 | 730.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,200.0 | 4,700.0 | 2.81× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,818.5 | 7,034.5 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,200.0 | 6,100.0 | 2.82× faster |
| diagonal | 1 × 3 | 533.0 | 189.0 | 2.82× faster |
| ones | 1,024 elements | 844.6 | 299.3 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,450.0 | 4,400.0 | 2.83× faster |
| transpose | 16 × 64 | 324.0 | 114.5 | 2.83× faster |
| shape | 3 elements | 194.0 | 68.5 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,750.0 | 4,500.0 | 2.83× faster |
| reshape | 3 elements | 545.0 | 192.0 | 2.84× faster |
| full like | 1,024 elements | 863.5 | 304.0 | 2.84× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 1,900.0 | 2.84× faster |
| array equal | 1,024 elements | 1,225.0 | 431.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,800.0 | 4,500.0 | 2.84× faster |
| diagonal | 32 × 32 | 540.0 | 189.5 | 2.85× faster |
| Output reuse: sum | 512 × 3, float64 | 5,130.0 | 1,800.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 699.9 | 2.86× faster |
| right shift | 1,024 elements | 773.3 | 270.3 | 2.86× faster |
| stack | 1,024 elements | 1,822.2 | 636.8 | 2.86× faster |
| integer operator.add | 3 elements, int64 | 397.6 | 138.6 | 2.87× faster |
| Output reuse: stack | 8 × 3, float64 | 1,695.0 | 590.0 | 2.87× faster |
| count nonzero | 3 elements | 227.0 | 79.0 | 2.87× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,185.0 | 760.0 | 2.88× faster |
| Output reuse: less | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: less equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: greater | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,800.0 | 4,100.0 | 2.88× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,680.0 | 930.0 | 2.88× faster |
| eye | 2 × 2 | 790.0 | 274.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,500.0 | 2,600.0 | 2.88× faster |
| round.decimals | 1,024 elements | 2,459.5 | 851.5 | 2.89× faster |
| array equiv | 3 elements | 1,109.0 | 383.5 | 2.89× faster |
| integer operator.subtract | 3 elements, int64 | 390.9 | 135.0 | 2.90× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,000.0 | 690.0 | 2.90× faster |
| Output reuse: std | 512 × 3, float64 | 14,975.0 | 5,165.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,410.0 | 830.0 | 2.90× faster |
| bool | scalar 3 | 216.5 | 74.5 | 2.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.5 | 4,400.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,350.0 | 1,150.0 | 2.91× faster |
| fmin.different | 3 elements | 253.5 | 87.0 | 2.91× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,774.5 | 608.5 | 2.92× faster |
| flip | 1,024 elements | 348.5 | 119.5 | 2.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,400.0 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,850.0 | 4,400.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| vstack | 3 elements | 2,322.5 | 794.5 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: clip | 8 × 3, float64 | 1,450.0 | 495.0 | 2.93× faster |
| bitwise not | 3 elements | 312.2 | 106.5 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 4,400.0 | 2.93× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,446.9 | 492.1 | 2.94× faster |
| flip | 3 elements | 350.0 | 119.0 | 2.94× faster |
| 2D vector negation | pre-existing rows | 274.1 | 93.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,100.0 | 2,400.0 | 2.96× faster |
| bitwise invert | 3 elements | 302.1 | 102.1 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,400.0 | 2,500.0 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,400.0 | 2,500.0 | 2.96× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,850.0 | 1,300.0 | 2.96× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 280.0 | 2.96× faster |
| trace | 32 × 32 | 762.5 | 257.0 | 2.97× faster |
| interp.periodic | 1,024 elements | 25,239.5 | 8,490.0 | 2.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,150.0 | 2.98× faster |
| integer pow | 1,024 elements, int64 | 1,506.3 | 505.9 | 2.98× faster |
| trace | 1 × 3 | 746.5 | 250.0 | 2.99× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,750.0 | 3,600.0 | 2.99× faster |
| sqrt | 3 elements | 308.1 | 103.1 | 2.99× faster |
| sort | 3 elements, non-monotonic | 608.5 | 203.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,300.0 | 3.00× faster |
| Output reuse: left shift | 512 × 3, int64 | 840.0 | 280.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 699.9 | 3.00× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 15,438.5 | 5,131.0 | 3.01× faster |
| Arguments: std correction | 512 × 3, float64 | 15,110.0 | 5,020.0 | 3.01× faster |
| integer operator.power | 3 elements, int64 | 384.1 | 127.6 | 3.01× faster |
| int64 | scalar 1,024 | 225.0 | 74.5 | 3.02× faster |
| 3D vector addition | pre-existing rows | 306.0 | 100.9 | 3.03× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,600.0 | 2,500.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.1 | 2,300.0 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,350.0 | 3,400.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 4,200.0 | 3.05× faster |
| hstack | 1,024 elements | 1,512.4 | 495.9 | 3.05× faster |
| arccos | 1,024 elements | 5,583.0 | 1,829.2 | 3.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 950.0 | 3.05× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,700.0 | 3,500.0 | 3.06× faster |
| 2D vector addition | pre-existing rows | 301.5 | 98.6 | 3.06× faster |
| operator.left shift | 3 elements | 400.2 | 130.3 | 3.07× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 8,000.0 | 2,600.0 | 3.08× faster |
| multiply | 3 elements | 303.8 | 98.4 | 3.09× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,470.0 | 800.0 | 3.09× faster |
| intp | scalar 3 | 227.0 | 73.5 | 3.09× faster |
| integer absolute | 3 elements, int64 | 320.8 | 103.8 | 3.09× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,831.0 | 1,238.5 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,400.0 | 5,300.0 | 3.09× faster |
| Array method: sum | 1,024 elements | 549.4 | 177.4 | 3.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,900.0 | 2,550.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| absolute | 3 elements | 313.2 | 101.0 | 3.10× faster |
| int64 | scalar 3 | 228.0 | 73.5 | 3.10× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 780.0 | 3.10× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 553.9 | 178.4 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| frombuffer.offset | 1,024 elements | 414.0 | 133.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,200.0 | 5,200.0 | 3.12× faster |
| Arguments: take clip | 8 × 3, float64 | 810.0 | 260.0 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| intp | scalar 1,024 | 229.5 | 73.5 | 3.12× faster |
| deg2rad | 1,024 elements | 1,271.9 | 406.8 | 3.13× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,800.0 | 3,450.0 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| operator.divmod | 1,024 elements | 2,581.2 | 823.0 | 3.14× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 13,650.0 | 4,350.0 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,650.0 | 5,300.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,140.0 | 680.0 | 3.15× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,070.0 | 340.0 | 3.15× faster |
| integer power | 1,024 elements, int64 | 1,589.3 | 504.8 | 3.15× faster |
| count nonzero | 1,024 elements | 505.5 | 160.5 | 3.15× faster |
| frombuffer.offset | 3 elements | 420.5 | 133.5 | 3.15× faster |
| 3D vector subtraction | pre-existing rows | 303.3 | 96.2 | 3.15× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,250.0 | 3.16× faster |
| squeeze | 1 × 3 | 241.5 | 76.5 | 3.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,900.0 | 2,500.0 | 3.16× faster |
| result type | 1,024 elements | 229.5 | 72.6 | 3.16× faster |
| array equal | 3 elements | 913.0 | 288.5 | 3.16× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,120.0 | 4,775.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,650.0 | 2,100.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 437.0 | 137.9 | 3.17× faster |
| Arguments: index range | 8 × 3, float64 | 1,490.0 | 470.0 | 3.17× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,590.0 | 2,390.0 | 3.18× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,160.0 | 680.0 | 3.18× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 540.0 | 170.0 | 3.18× faster |
| Output reuse: left shift | 8 × 3, int64 | 540.0 | 170.0 | 3.18× faster |
| Output reuse: right shift | 8 × 3, int64 | 540.0 | 170.0 | 3.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,950.0 | 2,500.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 21,270.5 | 6,644.0 | 3.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,350.0 | 5,100.0 | 3.21× faster |
| integer operator.power | 1,024 elements, int64 | 1,612.4 | 502.5 | 3.21× faster |
| Arguments: interp period | 512 elements | 9,790.0 | 3,050.0 | 3.21× faster |
| Array protocol: iter | 3 int64 elements | 494.0 | 153.8 | 3.21× faster |
| Arguments: std dtype | 512 × 3, float64 | 16,125.0 | 5,020.0 | 3.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 2,300.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,100.0 | 5,000.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,030.0 | 630.0 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,300.0 | 3.23× faster |
| cumprod | 1,024 elements | 4,685.3 | 1,449.1 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 4,700.0 | 3.23× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| isneginf | 1,024 elements | 1,212.5 | 373.0 | 3.25× faster |
| integer mod | 1,024 elements, int64 | 1,652.8 | 507.8 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 4,600.0 | 3.26× faster |
| fliplr | 3 elements | 287.5 | 88.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,980.0 | 605.0 | 3.27× faster |
| remainder | 1,024 elements | 4,978.3 | 1,519.3 | 3.28× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,950.0 | 900.0 | 3.28× faster |
| Arguments: take wrap | 8 × 3, float64 | 820.0 | 250.0 | 3.28× faster |
| stack | 3 elements | 1,356.5 | 413.0 | 3.28× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 498.6 | 151.8 | 3.28× faster |
| 2D vector subtraction | pre-existing rows | 305.5 | 93.0 | 3.28× faster |
| 2D vector component-wise multiplication | pre-existing rows | 312.7 | 95.1 | 3.29× faster |
| Array method: all | 3 elements | 690.3 | 209.7 | 3.29× faster |
| Array protocol: repr | 1,024 int64 elements | 18,801.0 | 5,703.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| fliplr | 1,024 elements | 290.5 | 88.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,250.0 | 4,600.0 | 3.32× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 900.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| Output reuse: round | 512 × 3, float64 | 1,000.0 | 300.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.5 | 600.0 | 3.33× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,305.0 | 390.0 | 3.35× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,350.0 | 700.0 | 3.36× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,495.0 | 2,230.0 | 3.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| 3D vector subtraction | existing row, tuple as left operand | 506.6 | 150.4 | 3.37× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,080.0 | 320.0 | 3.38× faster |
| fromiter | 1,024 elements | 13,483.5 | 3,972.5 | 3.39× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| ix  | 1,024 elements | 1,802.9 | 529.7 | 3.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 850.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| integer remainder | 1,024 elements, int64 | 1,640.6 | 479.7 | 3.42× faster |
| random.rand | 3 elements | 443.0 | 129.5 | 3.42× faster |
| take | 1,024 elements | 1,463.0 | 427.5 | 3.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,050.0 | 3.43× faster |
| Output reuse: argmax | 8 × 3, float64 | 790.0 | 230.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| ceil | 3 elements | 330.1 | 95.7 | 3.45× faster |
| broadcast arrays | 1,024 elements | 1,005.5 | 289.5 | 3.47× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 550.6 | 158.3 | 3.48× faster |
| Output reuse: argmin | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| arange | 1,024 elements | 778.5 | 223.8 | 3.48× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,370.0 | 680.0 | 3.49× faster |
| argmax | 1,024 elements | 1,174.5 | 336.5 | 3.49× faster |
| identity | 32 × 32 | 1,387.5 | 397.5 | 3.49× faster |
| moveaxis | 16 × 64 | 2,042.0 | 584.5 | 3.49× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,050.0 | 2,590.0 | 3.49× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 561.2 | 160.6 | 3.49× faster |
| Array method: any | 1,024 elements | 909.5 | 260.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| Arguments: full like shape | 8 × 3, float64 | 910.0 | 260.0 | 3.50× faster |
| meshgrid | two 32-element vectors | 8,493.0 | 2,417.5 | 3.51× faster |
| log10 | 1,024 elements | 5,606.0 | 1,591.5 | 3.52× faster |
| diff | 1,024 elements | 1,806.5 | 512.5 | 3.52× faster |
| moveaxis | 1 × 3 | 2,050.5 | 581.5 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,250.0 | 1,200.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Array method: prod | 1,024 elements | 1,858.5 | 524.0 | 3.55× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 563.9 | 158.5 | 3.56× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,641.0 | 3,546.0 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 551.1 | 154.3 | 3.57× faster |
| matmul | 3 elements | 507.9 | 141.9 | 3.58× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 895.0 | 250.0 | 3.58× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| flatnonzero | 3 elements | 781.5 | 218.0 | 3.58× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,040.0 | 290.0 | 3.59× faster |
| diff | 3 elements | 1,486.5 | 414.5 | 3.59× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,900.0 | 2,200.0 | 3.59× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 27,650.0 | 7,700.0 | 3.59× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,905.0 | 530.0 | 3.59× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,905.0 | 530.0 | 3.59× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,330.0 | 370.0 | 3.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 750.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,655.0 | 3,510.5 | 3.60× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,950.0 | 4,700.0 | 3.61× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,305.0 | 1,470.0 | 3.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D vector addition | indexed row, tuple as right operand | 568.2 | 156.7 | 3.63× faster |
| arctan2 | 1,024 elements | 11,564.8 | 3,170.0 | 3.65× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,695.0 | 1,560.0 | 3.65× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 576.7 | 157.6 | 3.66× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 586.1 | 160.0 | 3.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,300.0 | 900.0 | 3.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 900.0 | 3.67× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,735.0 | 1,290.0 | 3.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,770.0 | 480.0 | 3.69× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 927.5 | 251.5 | 3.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,300.0 | 3.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,290.0 | 620.0 | 3.69× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,365.0 | 640.0 | 3.70× faster |
| Output reuse: radians | 512 × 3, float64 | 1,700.0 | 460.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| linalg.norm | 1,024 elements | 1,291.4 | 349.0 | 3.70× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 576.4 | 155.7 | 3.70× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,080.0 | 1,910.0 | 3.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 1,200.0 | 3.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,050.0 | 3.71× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 555.1 | 149.3 | 3.72× faster |
| Arguments: ones like shape | 8 × 3, float64 | 930.0 | 250.0 | 3.72× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,080.0 | 290.0 | 3.72× faster |
| integer divide | 3 elements, int64 | 555.5 | 149.1 | 3.73× faster |
| identity | 2 × 2 | 1,116.0 | 299.5 | 3.73× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,050.0 | 550.0 | 3.73× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,870.5 | 1,306.5 | 3.73× faster |
| 2D vector addition | indexed row, tuple as left operand | 573.4 | 153.2 | 3.74× faster |
| divmod | 3 elements | 787.5 | 210.3 | 3.74× faster |
| Output reuse: var | 512 × 3, float64 | 14,420.0 | 3,850.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 600.0 | 3.75× faster |
| ravel multi index | 3 elements | 673.5 | 179.5 | 3.75× faster |
| Array method: sum | 3 elements | 403.0 | 106.9 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 943.0 | 249.5 | 3.78× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 481.0 | 127.0 | 3.79× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 16,921.5 | 4,462.0 | 3.79× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,860.0 | 490.0 | 3.80× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: searchsorted right | 512 elements | 800.0 | 210.0 | 3.81× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,210.0 | 580.0 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| Output reuse: mean | 512 × 3, float64 | 6,305.0 | 1,650.0 | 3.82× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,090.0 | 1,330.0 | 3.83× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 603.6 | 157.5 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| where | 3 elements | 556.3 | 145.0 | 3.84× faster |
| Arguments: fromiter count | 512 Python integers | 7,520.0 | 1,960.0 | 3.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 590.8 | 153.9 | 3.84× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,779.0 | 463.0 | 3.84× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector addition | indexed row, tuple as left operand | 601.2 | 155.7 | 3.86× faster |
| integer true divide | 3 elements, int64 | 573.9 | 148.6 | 3.86× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,700.0 | 440.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 592.2 | 152.9 | 3.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,120.0 | 1,320.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 850.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| normalize | 1,024 elements | 2,585.5 | 663.8 | 3.89× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 586.8 | 150.5 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| linspace: retstep=True | 512 samples | 3,200.0 | 820.0 | 3.90× faster |
| Arguments: var correction | 512 × 3, float64 | 14,570.0 | 3,730.0 | 3.91× faster |
| where | 1,024 elements | 1,189.6 | 304.4 | 3.91× faster |
| vecdot | 3 elements | 455.5 | 116.5 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,150.0 | 3.91× faster |
| 3D vector addition | indexed row, tuple as right operand | 760.9 | 194.4 | 3.91× faster |
| broadcast shapes | 1,024 elements | 964.5 | 246.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,300.0 | 3.92× faster |
| rollaxis | 1 × 3 | 502.0 | 127.5 | 3.94× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 160.0 | 3.94× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,472.5 | 3,411.0 | 3.95× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| radians | 1,024 elements | 1,275.8 | 321.9 | 3.96× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 979.5 | 246.5 | 3.97× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,345.0 | 590.0 | 3.97× faster |
| linspace: dtype=int64 | 512 samples | 4,170.0 | 1,045.0 | 3.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 800.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| integer divide | 1,024 elements, int64 | 1,288.4 | 321.9 | 4.00× faster |
| integer operator.matmul | 3 elements, int64 | 500.2 | 124.8 | 4.01× faster |
| 2D vector cross product | pre-existing rows | 400.1 | 99.8 | 4.01× faster |
| Output reuse: amax | 512 × 3, float64 | 8,510.0 | 2,120.0 | 4.01× faster |
| broadcast shapes | 3 elements | 988.5 | 245.5 | 4.03× faster |
| 2D vector addition | existing row, tuple as right operand | 479.6 | 118.8 | 4.04× faster |
| rollaxis | 16 × 64 | 513.5 | 127.0 | 4.04× faster |
| integer true divide | 1,024 elements, int64 | 1,237.6 | 305.6 | 4.05× faster |
| Arguments: searchsorted right | 8 elements | 810.0 | 200.0 | 4.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 494.7 | 121.4 | 4.07× faster |
| 2D vector addition | existing row, tuple as left operand | 489.0 | 119.9 | 4.08× faster |
| repeat | 1,024 elements | 1,866.0 | 457.5 | 4.08× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 53,601.5 | 13,138.5 | 4.08× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,158.0 | 2,979.5 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,450.0 | 600.0 | 4.08× faster |
| expand dims | 3 elements | 1,188.5 | 290.0 | 4.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,000.0 | 4.10× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,585.0 | 3,550.0 | 4.11× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 487.7 | 118.5 | 4.12× faster |
| matmul | 1,024 elements | 1,269.1 | 307.6 | 4.13× faster |
| 2D vector subtraction | existing row, tuple as left operand | 493.2 | 119.3 | 4.13× faster |
| expand dims | 1,024 elements | 1,187.5 | 287.0 | 4.14× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,325.0 | 3,700.0 | 4.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 508.4 | 122.3 | 4.16× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,500.0 | 3,000.0 | 4.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 599.9 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,550.0 | 3,000.0 | 4.18× faster |
| interp.unordered | 3 elements | 557.5 | 133.0 | 4.19× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,740.0 | 415.0 | 4.19× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,964.5 | 14,773.0 | 4.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 3,000.0 | 4.20× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,700.0 | 880.0 | 4.20× faster |
| broadcast to | 3 elements | 1,688.5 | 401.5 | 4.21× faster |
| amax | 1,024 elements | 1,115.8 | 265.2 | 4.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 3D vector addition | existing row, tuple as left operand | 520.2 | 123.1 | 4.23× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,945.0 | 460.0 | 4.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| full | 3 elements | 487.0 | 115.0 | 4.23× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,570.0 | 370.0 | 4.24× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,435.0 | 1,045.0 | 4.24× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,125.1 | 7,330.0 | 4.25× faster |
| positive | 1,024 elements | 838.5 | 197.3 | 4.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| full like | 3 elements | 608.0 | 142.5 | 4.27× faster |
| isposinf | 1,024 elements | 1,601.5 | 375.0 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,850.0 | 3,000.0 | 4.28× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 490.6 | 114.5 | 4.28× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,290.0 | 300.0 | 4.30× faster |
| array split | 1,024 elements | 4,607.0 | 1,070.5 | 4.30× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,660.0 | 850.0 | 4.31× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,450.0 | 800.0 | 4.31× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| interp | 3 elements | 562.5 | 130.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 39,475.0 | 9,100.0 | 4.34× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,130.0 | 950.0 | 4.35× faster |
| unique: return index | 512 elements | 9,130.0 | 2,100.0 | 4.35× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 8,700.0 | 2,000.0 | 4.35× faster |
| zeros like: dtype=bool | 8 elements | 870.0 | 200.0 | 4.35× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 517.0 | 118.8 | 4.35× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,352.7 | 310.6 | 4.36× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| ptp | 1,024 elements | 1,725.0 | 392.0 | 4.40× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,110.0 | 705.0 | 4.41× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,860.0 | 420.0 | 4.43× faster |
| cumsum | 1,024 elements | 4,737.5 | 1,069.5 | 4.43× faster |
| ix  | 3 elements | 2,267.3 | 511.4 | 4.43× faster |
| 3D vector subtraction | existing row, tuple as right operand | 528.1 | 119.1 | 4.43× faster |
| 2D vector subtraction | existing row, tuple as right operand | 646.7 | 144.9 | 4.46× faster |
| indices | 32 × 32 | 2,552.5 | 571.5 | 4.47× faster |
| zeros like: dtype=float | 8 elements | 895.0 | 200.0 | 4.48× faster |
| meshgrid | two 3-element vectors | 7,693.5 | 1,715.5 | 4.48× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,250.5 | 3,175.5 | 4.49× faster |
| array split | 3 elements | 4,022.5 | 894.5 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,335.0 | 960.0 | 4.52× faster |
| Output reuse: prod | 512 × 3, float64 | 4,565.0 | 1,010.0 | 4.52× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,420.0 | 535.0 | 4.52× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 28,510.0 | 6,290.0 | 4.53× faster |
| broadcast to | 1,024 elements | 1,771.0 | 390.5 | 4.54× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 36,325.0 | 7,985.0 | 4.55× faster |
| linspace: dtype=float64 | 512 samples | 4,550.0 | 1,000.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,550.0 | 340.0 | 4.56× faster |
| mod | 1,024 elements | 6,662.2 | 1,457.2 | 4.57× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,105.0 | 460.0 | 4.58× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,670.0 | 1,020.0 | 4.58× faster |
| split | 1,024 elements | 5,239.5 | 1,143.5 | 4.58× faster |
| operator.matmul | 3 elements | 456.5 | 99.5 | 4.59× faster |
| zeros like: dtype=int | 8 elements | 895.0 | 195.0 | 4.59× faster |
| in-place mod | 1,024 elements | 2,300.0 | 500.0 | 4.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 513.4 | 110.9 | 4.63× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,049.5 | 10,555.0 | 4.65× faster |
| repeat | 3 elements | 653.0 | 140.5 | 4.65× faster |
| zeros like: dtype=bool | 512 elements | 930.0 | 200.0 | 4.65× faster |
| clip | 1,024 elements | 1,750.8 | 376.3 | 4.65× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,340.0 | 1,575.0 | 4.66× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,760.0 | 1,020.0 | 4.67× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 396.0 | 84.5 | 4.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,850.0 | 2,100.0 | 4.69× faster |
| split | 3 elements | 4,601.0 | 980.0 | 4.69× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,321.5 | 5,600.5 | 4.70× faster |
| linspace: endpoint=False | 512 samples | 3,150.0 | 670.0 | 4.70× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,625.0 | 980.0 | 4.72× faster |
| Array protocol: reversed | 1,024 int64 elements | 27,210.0 | 5,754.7 | 4.73× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 402.5 | 85.0 | 4.74× faster |
| around | 1,024 elements | 942.0 | 198.5 | 4.75× faster |
| vecdot | 1,024 elements | 921.5 | 193.5 | 4.76× faster |
| Output reuse: stack | 512 × 3, float64 | 5,025.0 | 1,055.0 | 4.76× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,574.5 | 330.5 | 4.76× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,400.0 | 500.0 | 4.80× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,600.0 | 2,000.0 | 4.80× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,250.0 | 1,300.0 | 4.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,850.0 | 800.0 | 4.81× faster |
| Output reuse: round | 8 × 3, float64 | 770.0 | 160.0 | 4.81× faster |
| Array method: mean | 1,024 elements | 1,631.5 | 339.0 | 4.81× faster |
| Output reuse: take | 512 × 3, float64 | 2,170.0 | 450.0 | 4.82× faster |
| 3D vector dot product | pre-existing rows | 383.0 | 79.2 | 4.84× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,736.5 | 359.0 | 4.84× faster |
| linalg.det | 32 × 32 | 6,299.3 | 1,302.1 | 4.84× faster |
| dot | 3 elements | 378.4 | 78.0 | 4.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,300.0 | 1,500.0 | 4.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 799.9 | 4.88× faster |
| argwhere | 1,024 elements | 3,782.4 | 775.0 | 4.88× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,550.0 | 520.0 | 4.90× faster |
| operator.matmul | 1,024 elements | 918.0 | 187.0 | 4.91× faster |
| distance | 1,024 elements | 1,855.9 | 377.0 | 4.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| squared distance | 1,024 elements | 1,807.4 | 367.1 | 4.92× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,980.0 | 400.0 | 4.95× faster |
| round | 1,024 elements | 922.5 | 186.2 | 4.95× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,601.5 | 6,575.5 | 4.96× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,900.0 | 2,400.0 | 4.96× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 340.0 | 4.97× faster |
| prod | 1,024 elements | 2,352.0 | 472.5 | 4.98× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,100.0 | 620.0 | 5.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,060.0 | 1,810.0 | 5.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,300.0 | 5.04× faster |
| zeros like: dtype=int | 512 elements | 1,060.0 | 210.0 | 5.05× faster |
| take | 3 elements | 702.0 | 139.0 | 5.05× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,782.0 | 352.0 | 5.06× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 750.0 | 5.07× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,540.0 | 500.0 | 5.08× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,985.0 | 980.0 | 5.09× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,445.0 | 480.0 | 5.09× faster |
| zeros like: dtype=float | 512 elements | 1,070.0 | 210.0 | 5.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,790.0 | 350.0 | 5.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| 2D vector dot product | pre-existing rows | 398.4 | 77.7 | 5.13× faster |
| dot | 1,024 elements | 856.7 | 167.0 | 5.13× faster |
| determinant | 32 × 32 | 6,973.3 | 1,356.7 | 5.14× faster |
| Array protocol: iter | 1,024 int64 elements | 27,793.5 | 5,404.4 | 5.14× faster |
| interp | 1,024 elements | 3,335.0 | 643.0 | 5.19× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 13,000.0 | 2,500.0 | 5.20× faster |
| degrees | 1,024 elements | 1,640.4 | 314.5 | 5.22× faster |
| bincount | 1,024 elements | 1,349.5 | 258.5 | 5.22× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,780.0 | 340.0 | 5.24× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 800.0 | 5.25× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,630.0 | 500.0 | 5.26× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 2,400.0 | 5.29× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,550.0 | 670.0 | 5.30× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,650.0 | 500.0 | 5.30× faster |
| rad2deg | 1,024 elements | 1,633.7 | 308.2 | 5.30× faster |
| inner | 1,024 elements | 976.5 | 184.0 | 5.31× faster |
| Array method: mean | 3 elements | 1,375.0 | 257.5 | 5.34× faster |
| integer operator.true divide | 3 elements, int64 | 771.2 | 144.1 | 5.35× faster |
| amin | 1,024 elements | 1,107.8 | 206.4 | 5.37× faster |
| Output reuse: sum | 8 × 3, float64 | 1,345.0 | 250.0 | 5.38× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.0 | 165.0 | 5.39× faster |
| array | 1,024 elements | 25,825.0 | 4,786.5 | 5.40× faster |
| any | 1,024 elements | 1,456.5 | 269.5 | 5.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| inner | 3 elements | 514.0 | 94.5 | 5.44× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,573.5 | 6,532.5 | 5.45× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,040.0 | 190.0 | 5.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,320.0 | 240.0 | 5.50× faster |
| squared length | 1,024 elements | 854.0 | 155.2 | 5.50× faster |
| Output reuse: prod | 8 × 3, float64 | 1,295.0 | 235.0 | 5.51× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 7,030.5 | 1,273.0 | 5.52× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,630.0 | 295.0 | 5.53× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,110.0 | 200.0 | 5.55× faster |
| flatnonzero | 1,024 elements | 2,716.5 | 488.5 | 5.56× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,740.0 | 1,211.5 | 5.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: take | 8 × 3, float64 | 1,115.0 | 200.0 | 5.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: amax | 8 × 3, float64 | 1,400.0 | 250.0 | 5.60× faster |
| diagflat | 32 elements | 2,570.0 | 458.0 | 5.61× faster |
| argmin | 1,024 elements | 1,130.5 | 201.0 | 5.62× faster |
| nonzero | 1,024 elements | 2,413.0 | 429.0 | 5.62× faster |
| 3D vector addition | existing row, tuple as right operand | 670.0 | 119.1 | 5.63× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,920.0 | 340.0 | 5.65× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,940.0 | 520.0 | 5.65× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 1,800.0 | 5.67× faster |
| isclose | 1,024 elements | 10,642.0 | 1,862.0 | 5.72× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 800.0 | 5.75× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,040.0 | 180.0 | 5.78× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,390.0 | 240.0 | 5.79× faster |
| ravel multi index | 1,024 elements | 3,945.0 | 681.0 | 5.79× faster |
| Arguments: unique options | 512 elements | 16,905.0 | 2,900.0 | 5.83× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,050.0 | 180.0 | 5.83× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,400.0 | 240.0 | 5.83× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,831.5 | 5,102.5 | 5.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 700.0 | 5.86× faster |
| 2D vector squared length | pre-existing rows | 429.5 | 73.3 | 5.86× faster |
| 3D vector squared length | pre-existing rows | 435.8 | 74.2 | 5.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 800.0 | 5.88× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,965.1 | 1,180.0 | 5.90× faster |
| Output reuse: amin | 8 × 3, float64 | 1,420.0 | 240.0 | 5.92× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,305.0 | 220.0 | 5.93× faster |
| Output reuse: any | 8 × 3, float64 | 1,370.0 | 230.0 | 5.96× faster |
| Output reuse: amin | 512 × 3, float64 | 8,955.0 | 1,500.0 | 5.97× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 11,015.0 | 1,840.0 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 550.0 | 6.00× faster |
| squared length | 3 elements | 427.0 | 70.9 | 6.02× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 2,700.0 | 447.0 | 6.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| Output reuse: all | 8 × 3, float64 | 1,340.0 | 220.0 | 6.09× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,800.0 | 1,770.0 | 6.10× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,314.0 | 215.0 | 6.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,900.0 | 800.0 | 6.13× faster |
| hypot | 1,024 elements | 5,679.6 | 926.3 | 6.13× faster |
| argmax | 3 elements | 819.0 | 133.5 | 6.13× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 2,000.0 | 6.15× faster |
| argmin | 3 elements | 831.0 | 135.0 | 6.16× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,140.0 | 510.0 | 6.16× faster |
| linspace: dtype=bool | 512 samples | 5,945.0 | 960.0 | 6.19× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,930.0 | 470.0 | 6.23× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,360.0 | 1,180.0 | 6.24× faster |
| random.uniform | 3 elements | 1,128.0 | 180.5 | 6.25× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,640.0 | 2,500.0 | 6.26× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,190.0 | 190.0 | 6.26× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,330.0 | 1,170.0 | 6.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,070.0 | 4,290.0 | 6.31× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 1,900.0 | 6.32× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 35,195.0 | 5,565.0 | 6.32× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,255.0 | 830.0 | 6.33× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,855.0 | 450.0 | 6.34× faster |
| sum | 1,024 elements | 1,194.8 | 187.1 | 6.39× faster |
| ones | 3 elements | 605.3 | 94.6 | 6.40× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 2,000.0 | 6.40× faster |
| Array protocol: contains | 1,024 int64 elements | 1,339.9 | 209.2 | 6.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 35,875.0 | 5,565.0 | 6.45× faster |
| around | 3 elements | 772.0 | 119.5 | 6.46× faster |
| sort | 64 × 64, bool, strided axis 0 | 26,434.0 | 4,091.0 | 6.46× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,100.0 | 170.0 | 6.47× faster |
| hstack | 3 elements | 1,311.3 | 202.3 | 6.48× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,800.0 | 6.50× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 36,020.1 | 5,540.0 | 6.50× faster |
| argsort | 3 elements, non-monotonic | 906.5 | 139.0 | 6.52× faster |
| unique: return index | 8 elements | 2,955.0 | 450.0 | 6.57× faster |
| searchsorted | 3 elements | 681.5 | 103.0 | 6.62× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,790.0 | 270.0 | 6.63× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 1,900.0 | 6.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| ones like | 3 elements | 800.0 | 119.5 | 6.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,400.0 | 1,100.0 | 6.73× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,181.0 | 175.5 | 6.73× faster |
| diagflat | 3 elements | 2,369.0 | 352.0 | 6.73× faster |
| outer | 3 elements | 1,214.5 | 180.0 | 6.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 37,095.0 | 5,470.0 | 6.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 600.0 | 6.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| linspace: dtype=int64 | 8 samples | 3,465.0 | 500.0 | 6.93× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,764.0 | 254.5 | 6.93× faster |
| tile | 1,024 elements | 2,355.0 | 339.5 | 6.94× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,110.0 | 160.0 | 6.94× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,815.0 | 260.0 | 6.98× faster |
| ptp | 3 elements | 1,436.0 | 205.0 | 7.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,405.1 | 200.0 | 7.03× faster |
| allclose | 1,024 elements | 12,197.0 | 1,735.5 | 7.03× faster |
| linspace | 1,024 elements | 4,525.9 | 643.7 | 7.03× faster |
| unique: return index, return counts, return inverse | 512 elements | 22,190.0 | 3,130.0 | 7.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,800.0 | 1,100.0 | 7.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,800.0 | 1,100.0 | 7.09× faster |
| cumsum | 3 elements | 1,069.5 | 150.5 | 7.11× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,495.0 | 210.0 | 7.12× faster |
| linspace: dtype=float64 | 8 samples | 3,140.0 | 440.0 | 7.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,500.0 | 1,050.0 | 7.14× faster |
| any | 3 elements | 1,194.0 | 167.0 | 7.15× faster |
| unique with inverse indices | 512 elements, float64, reversed | 13,000.0 | 1,800.0 | 7.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,950.0 | 1,100.0 | 7.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,950.0 | 1,100.0 | 7.23× faster |
| isneginf | 3 elements | 850.0 | 117.0 | 7.26× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,843.0 | 253.0 | 7.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,345.0 | 182.5 | 7.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,400.0 | 1,000.0 | 7.40× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,850.0 | 250.0 | 7.40× faster |
| round | 3 elements | 918.8 | 124.0 | 7.41× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,085.0 | 3,640.0 | 7.44× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 525.0 | 70.5 | 7.45× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,420.0 | 190.0 | 7.47× faster |
| linspace: retstep=True | 8 samples | 2,775.0 | 370.0 | 7.50× faster |
| linspace: endpoint=False | 8 samples | 2,580.0 | 340.0 | 7.59× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,580.0 | 470.0 | 7.62× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,457.0 | 190.0 | 7.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 2,771.0 | 355.0 | 7.81× faster |
| prod | 3 elements | 1,008.0 | 128.0 | 7.88× faster |
| sin | 1,024 elements | 4,217.4 | 530.2 | 7.95× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,970.0 | 3,640.0 | 7.96× faster |
| 2D vector distance | pre-existing rows | 1,108.9 | 139.3 | 7.96× faster |
| indices | 2 × 2 | 1,787.0 | 221.0 | 8.09× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,010.0 | 495.0 | 8.10× faster |
| all | 3 elements | 1,237.3 | 152.4 | 8.12× faster |
| cumprod | 3 elements | 988.6 | 121.4 | 8.14× faster |
| Arguments: interp period | 8 elements | 6,475.1 | 795.0 | 8.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 14,710.0 | 1,760.0 | 8.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 800.0 | 8.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 800.0 | 8.38× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,600.0 | 1,500.0 | 8.40× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,827.5 | 216.5 | 8.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.0 | 800.0 | 8.56× faster |
| 2D vector squared distance | pre-existing rows | 663.8 | 77.1 | 8.61× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 450.0 | 52.0 | 8.65× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,970.0 | 225.0 | 8.76× faster |
| mean | 1,024 elements | 1,991.5 | 227.0 | 8.77× faster |
| amax | 3 elements | 1,009.1 | 114.7 | 8.80× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 456.0 | 51.5 | 8.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 800.0 | 8.88× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,510.0 | 170.0 | 8.88× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,235.5 | 139.0 | 8.89× faster |
| interp.unordered | 1,024 elements | 46,657.0 | 5,241.0 | 8.90× faster |
| sum | 3 elements | 1,018.5 | 113.7 | 8.96× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 38,135.0 | 4,255.0 | 8.96× faster |
| Output reuse: any | 512 × 3, float64 | 4,945.0 | 550.0 | 8.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,980.0 | 220.0 | 9.00× faster |
| 3D vector squared distance | pre-existing rows | 695.2 | 77.0 | 9.03× faster |
| roll | 1,024 elements | 4,634.0 | 511.5 | 9.06× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,775.0 | 1,630.0 | 9.06× faster |
| squared distance | 3 elements | 699.3 | 76.9 | 9.09× faster |
| zeros like | 1,024 elements | 1,324.4 | 145.1 | 9.13× faster |
| std | 1,024 elements | 6,459.5 | 706.5 | 9.14× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,486.0 | 162.5 | 9.14× faster |
| cross | 1,024 × 3 | 17,341.0 | 1,894.3 | 9.15× faster |
| var | 1,024 elements | 5,961.5 | 651.0 | 9.16× faster |
| determinant | 3 × 3 | 1,621.0 | 174.9 | 9.27× faster |
| interp.periodic | 3 elements | 5,981.5 | 644.5 | 9.28× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,550.0 | 700.0 | 9.36× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,060.0 | 220.0 | 9.36× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,970.0 | 210.0 | 9.38× faster |
| 3D vector length (norm) | pre-existing rows | 829.0 | 87.3 | 9.50× faster |
| 2D vector length (norm) | pre-existing rows | 820.4 | 86.2 | 9.52× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,729.0 | 181.0 | 9.55× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,595.0 | 270.0 | 9.61× faster |
| linspace: dtype=bool | 8 samples | 4,345.0 | 450.0 | 9.66× faster |
| linalg.norm | 3 elements | 830.6 | 85.7 | 9.69× faster |
| Output reuse: mean | 8 × 3, float64 | 2,430.0 | 250.0 | 9.72× faster |
| fabs | 1,024 elements | 2,289.0 | 233.0 | 9.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 650.0 | 9.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| clip | 3 elements | 1,454.1 | 146.7 | 9.91× faster |
| zeros like | 3 elements | 991.5 | 99.6 | 9.95× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,253.5 | 628.0 | 9.96× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 700.0 | 10.00× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,620.0 | 260.0 | 10.08× faster |
| isposinf | 3 elements | 1,252.5 | 123.5 | 10.14× faster |
| cos | 1,024 elements | 4,304.6 | 423.6 | 10.16× faster |
| tan | 1,024 elements | 4,419.2 | 432.6 | 10.22× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,777.0 | 1,935.0 | 10.22× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,865.0 | 180.0 | 10.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,300.0 | 800.0 | 10.38× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,750.0 | 650.0 | 10.38× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,476.0 | 238.0 | 10.40× faster |
| 3D vector distance | pre-existing rows | 1,126.0 | 108.2 | 10.41× faster |
| distance | 3 elements | 1,130.4 | 107.2 | 10.54× faster |
| argwhere | 3 elements | 1,706.1 | 160.3 | 10.64× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,500.0 | 700.0 | 10.71× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,450.0 | 600.0 | 10.75× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,732.5 | 159.0 | 10.90× faster |
| mean | 3 elements | 1,768.5 | 161.0 | 10.98× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 280.0 | 11.00× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,743.5 | 1,650.5 | 11.36× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,710.5 | 149.0 | 11.48× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,870.0 | 250.0 | 11.48× faster |
| amin | 3 elements | 1,296.5 | 112.5 | 11.52× faster |
| Output reuse: all | 512 × 3, float64 | 5,840.0 | 500.0 | 11.68× faster |
| Output reuse: var | 8 × 3, float64 | 5,530.0 | 470.0 | 11.77× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,240.0 | 190.0 | 11.79× faster |
| Output reuse: std | 8 × 3, float64 | 5,790.0 | 490.0 | 11.82× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,200.0 | 600.0 | 12.00× faster |
| random.randint | 3 elements | 2,806.0 | 233.5 | 12.02× faster |
| linalg.det | 3 × 3 | 1,657.3 | 137.7 | 12.04× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 10,940.0 | 885.0 | 12.36× faster |
| nansum | 1,024 elements, finite/NaN | 4,446.5 | 355.0 | 12.53× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,053.5 | 160.5 | 12.79× faster |
| linspace | 3 elements | 2,704.0 | 209.6 | 12.90× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,440.0 | 2,270.0 | 12.97× faster |
| 3D vector normalization | pre-existing rows | 1,277.4 | 97.7 | 13.07× faster |
| normalize | 3 elements | 1,645.5 | 125.2 | 13.14× faster |
| Arguments: unique equal nan | 8 elements | 5,155.0 | 390.0 | 13.22× faster |
| 2D vector normalization | pre-existing rows | 1,287.3 | 96.7 | 13.31× faster |
| roll | 3 elements | 4,236.0 | 316.5 | 13.38× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,525.0 | 1,000.0 | 13.52× faster |
| tile | 3 elements | 2,050.0 | 146.5 | 13.99× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,470.0 | 2,145.0 | 14.21× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,250.0 | 2,050.0 | 14.27× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,605.0 | 2,270.0 | 14.36× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,815.0 | 540.0 | 14.47× faster |
| isclose | 16 × 16, strided int64, broadcast column | 12,333.0 | 849.5 | 14.52× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,395.0 | 2,020.0 | 14.55× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,680.0 | 390.0 | 14.56× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,125.0 | 620.0 | 14.72× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,810.0 | 1,950.0 | 14.77× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 61,623.5 | 4,100.0 | 15.03× faster |
| allclose | 16 × 16, strided float64, broadcast column | 13,229.0 | 855.5 | 15.46× faster |
| nanmin | 3 elements, finite/NaN | 1,799.5 | 114.5 | 15.72× faster |
| Arguments: var correction | 8 × 3, float64 | 5,640.0 | 350.0 | 16.11× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 123,890.5 | 7,660.5 | 16.17× faster |
| Arguments: unique options | 8 elements | 9,645.0 | 590.0 | 16.35× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,270.0 | 380.0 | 16.50× faster |
| Arguments: std correction | 8 × 3, float64 | 5,940.0 | 360.0 | 16.50× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,055.0 | 350.0 | 17.30× faster |
| isclose | 16 × 16, strided float64, broadcast column | 12,132.5 | 701.0 | 17.31× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,610.0 | 320.0 | 17.53× faster |
| Array protocol: contains | 3 int64 elements | 1,137.7 | 64.6 | 17.61× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,240.1 | 920.0 | 17.65× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,005.0 | 1,520.0 | 17.77× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,085.0 | 1,520.0 | 17.82× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,032.5 | 223.0 | 18.08× faster |
| unique | 1,024 elements | 8,840.3 | 487.7 | 18.13× faster |
| unique: return counts | 8 elements | 7,470.0 | 410.0 | 18.22× faster |
| linspace: array endpoints, axis=1 | 8 samples | 10,430.0 | 565.0 | 18.46× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 3,224.0 | 173.0 | 18.64× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,716.0 | 198.5 | 18.72× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,000.0 | 1,480.0 | 18.92× faster |
| nanmax | 3 elements, finite/NaN | 2,235.5 | 115.5 | 19.35× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 23,946.5 | 1,237.0 | 19.36× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 42,015.1 | 2,135.0 | 19.68× faster |
| mean function: out | 512 × 4 × 3, float64 | 38,590.0 | 1,915.0 | 20.15× faster |
| unique | 3 elements | 5,300.0 | 234.3 | 22.62× faster |
| nansum | 3 elements, finite/NaN | 2,492.0 | 109.0 | 22.86× faster |
| sum function: out | 512 × 4 × 3, float64 | 35,225.0 | 1,480.0 | 23.80× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,615.0 | 680.0 | 30.32× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,485.0 | 700.0 | 32.12× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 150,850.0 | 4,645.0 | 32.48× faster |
| isclose | 3 elements | 8,825.0 | 263.5 | 33.49× faster |
| std | 3 elements | 5,421.5 | 159.0 | 34.10× faster |
| unique: axis=0, return counts | 8 × 2 | 19,610.0 | 560.0 | 35.02× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,315.0 | 5,320.0 | 36.15× faster |
| unique: axis=0, return index | 8 × 2 | 22,455.0 | 540.0 | 41.58× faster |
| unique: axis=0, return index | 512 × 2 | 170,095.0 | 4,090.0 | 41.59× faster |
| var | 3 elements | 5,072.5 | 119.5 | 42.45× faster |
| unique: axis=0, return counts | 512 × 2 | 184,705.1 | 4,320.0 | 42.76× faster |
| allclose | 3 elements | 10,060.0 | 152.0 | 66.18× faster |
| 3D vector cross product | pre-existing rows | 11,221.5 | 99.7 | 112.55× faster |
| cross | 3 elements | 11,800.5 | 100.2 | 117.77× faster |
| Array protocol: repr | 3 int64 elements | 13,101.0 | 110.9 | 118.13× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,228.5 | 175.5 | 126.66× faster |
| coplanar | 4 points | 14,087.0 | 52.5 | 268.32× faster |
| coplanar | 1,024 points | 757,388.7 | 970.5 | 780.41× faster |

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
