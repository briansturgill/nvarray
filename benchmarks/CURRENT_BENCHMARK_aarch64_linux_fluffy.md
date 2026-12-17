# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-16 17:52 MST on **fluffy**

**4262 benchmark measurements** · **2131 NumPy comparisons**

nvarray faster than NumPy: **2108/2131**
Median nvarray vs NumPy: **2.71× faster** · Average nvarray vs NumPy: **4.30× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 384.0 | 600.0 | 1.56× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 390.0 | 550.5 | 1.41× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 413.0 | 561.5 | 1.36× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 410.5 | 531.0 | 1.29× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,120.0 | 6,596.0 | 1.29× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,381.5 | 6,679.0 | 1.24× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 329.0 | 398.0 | 1.21× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 340.0 | 401.5 | 1.18× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 327.5 | 385.0 | 1.18× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 336.0 | 386.5 | 1.15× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 341.0 | 391.5 | 1.15× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 333.0 | 374.5 | 1.12× slower |
| asarray **NumPy wins** | 1,024 elements | 66.0 | 69.5 | 1.05× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,870.1 | 9,209.6 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 69.0 | 1.04× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,978.0 | 5,140.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 67.5 | 69.0 | 1.02× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 9,139.6 | 9,308.1 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.5 | 53.6 | 1.00× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,700.5 | 5,711.0 | 1.00× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,691.5 | 5,700.0 | 1.00× slower |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| ascontiguousarray | 3 elements | 68.5 | 68.5 | same speed |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,750.6 | 10,737.6 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 53.5 | 53.4 | 1.00× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,750.1 | 8,697.6 | 1.01× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,708.6 | 8,647.6 | 1.01× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,768.0 | 5,724.0 | 1.01× faster |
| Array method: tolist | 3 elements | 128.8 | 127.7 | 1.01× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,790.0 | 5,678.5 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,580.1 | 82,950.6 | 1.02× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,815.0 | 5,701.5 | 1.02× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,831.0 | 6,660.5 | 1.03× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,738.0 | 6,524.5 | 1.03× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,691.5 | 6,475.0 | 1.03× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,691.1 | 8,383.1 | 1.04× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,743.5 | 6,482.5 | 1.04× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,691.6 | 8,353.1 | 1.04× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,750.5 | 6,477.0 | 1.04× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,225.0 | 5,013.0 | 1.04× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,724.1 | 8,364.6 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 268.1 | 256.9 | 1.04× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,758.5 | 6,472.5 | 1.04× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,703.6 | 8,323.6 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 224.6 | 214.0 | 1.05× faster |
| Array method: tobytes | 3 elements | 97.2 | 92.3 | 1.05× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,021.4 | 52,917.8 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,659.5 | 67,318.9 | 1.08× faster |
| Array method: reshape | 1,024 elements | 167.9 | 152.2 | 1.10× faster |
| Array method: tolist | 1,024 elements | 16,973.6 | 15,333.1 | 1.11× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,701.0 | 3,329.0 | 1.11× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,756.6 | 10,473.1 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 232.0 | 204.5 | 1.13× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,205.6 | 1,040.1 | 1.16× faster |
| Array method: transpose | 3 elements | 184.0 | 158.0 | 1.16× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,553.1 | 10,777.1 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 75,606.5 | 64,386.9 | 1.17× faster |
| Arguments: astype copy | 8 × 3, float64 | 165.0 | 140.0 | 1.18× faster |
| Array method: ravel | 3 elements | 118.9 | 100.6 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.0 | 116.5 | 1.21× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,968.5 | 4,052.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 193.5 | 157.5 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 650.0 | 1.23× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| Array method: reshape | 3 elements | 179.0 | 139.6 | 1.28× faster |
| zeros | 1,024 elements | 210.8 | 164.1 | 1.28× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,365.7 | 1,061.2 | 1.29× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,980.1 | 9,985.0 | 1.30× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| empty | 3 elements | 125.4 | 94.7 | 1.32× faster |
| empty | 1,024 elements | 149.6 | 112.6 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 355.0 | 265.5 | 1.34× faster |
| nvarray | 3 elements | 135.9 | 100.8 | 1.35× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 375.0 | 277.5 | 1.35× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,205.1 | 6,059.5 | 1.35× faster |
| zeros | 3 elements | 128.2 | 94.5 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,245.1 | 9,710.1 | 1.36× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 400.0 | 1.38× faster |
| nvarray | 1,024 elements | 203.5 | 147.6 | 1.38× faster |
| Column-major output: add | 16 × 8, float64, transposed | 359.0 | 259.5 | 1.38× faster |
| sqrt | 1,024 elements | 581.2 | 418.9 | 1.39× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 356.0 | 255.0 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 14,040.1 | 10,045.1 | 1.40× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 352.5 | 252.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,239.5 | 1,588.5 | 1.41× faster |
| Column-major output: less | 16 × 8, float64, transposed | 358.0 | 252.5 | 1.42× faster |
| multiply | 1,024 elements | 425.3 | 299.4 | 1.42× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 358.0 | 251.5 | 1.42× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 359.5 | 252.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 11,042.6 | 7,723.6 | 1.43× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,054.5 | 1,436.0 | 1.43× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 300.0 | 1.43× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 358.5 | 249.0 | 1.44× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 361.5 | 249.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 800.0 | 550.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 800.0 | 550.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 800.0 | 550.0 | 1.45× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 367.5 | 251.0 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,791.9 | 1,902.6 | 1.47× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 368.0 | 250.5 | 1.47× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,216.5 | 3,537.5 | 1.47× faster |
| Column-major output: add | 16 × 8, int64, transposed | 355.5 | 241.0 | 1.48× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,596.5 | 1,074.0 | 1.49× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| random.seed | seed value | 1,432.5 | 955.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,350.0 | 899.9 | 1.50× faster |
| integer less equal | 1,024 elements, int64 | 409.7 | 272.3 | 1.50× faster |
| array | 3 elements | 218.0 | 144.6 | 1.51× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 487.5 | 323.0 | 1.51× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 6,400.0 | 1.52× faster |
| sqrt out | 512 elements | 470.0 | 310.0 | 1.52× faster |
| Array method: ravel | 1,024 elements | 147.6 | 97.3 | 1.52× faster |
| iterable | 1,024 elements | 111.5 | 73.5 | 1.52× faster |
| integer less | 1,024 elements, int64 | 396.0 | 260.8 | 1.52× faster |
| integer operator.equal | 1,024 elements, int64 | 412.4 | 271.4 | 1.52× faster |
| float64 | scalar 3 | 125.0 | 82.0 | 1.52× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 6,100.0 | 1.52× faster |
| float64 | scalar 1,024 | 124.5 | 81.5 | 1.53× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,105.6 | 9,865.1 | 1.53× faster |
| iterable | 3 elements | 113.0 | 73.5 | 1.54× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 415.0 | 1.54× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 415.0 | 1.54× faster |
| greater equal | 1,024 elements | 402.7 | 260.5 | 1.55× faster |
| less | 1,024 elements | 410.6 | 265.6 | 1.55× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 6,400.0 | 1.55× faster |
| bitwise and | 1,024 elements | 467.4 | 302.1 | 1.55× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| bitwise or | 1,024 elements | 454.9 | 293.3 | 1.55× faster |
| greater | 1,024 elements | 422.6 | 272.3 | 1.55× faster |
| radians | 3 elements | 213.2 | 137.1 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 360.0 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 402.9 | 259.0 | 1.56× faster |
| equal | 1,024 elements | 401.5 | 258.0 | 1.56× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 377.0 | 242.0 | 1.56× faster |
| remainder | 3 elements | 263.5 | 168.9 | 1.56× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.1 | 230.0 | 1.57× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 415.0 | 1.57× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 565.0 | 360.0 | 1.57× faster |
| integer equal | 1,024 elements, int64 | 417.0 | 265.6 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 6,300.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| random.rand | 1,024 elements | 3,894.0 | 2,476.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,160.0 | 1.57× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,017.5 | 3,826.0 | 1.57× faster |
| Array method: copy | 3 elements | 172.9 | 109.9 | 1.57× faster |
| less equal | 1,024 elements | 407.3 | 258.6 | 1.58× faster |
| mod | 3 elements | 265.7 | 168.5 | 1.58× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,820.1 | 3,690.0 | 1.58× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,825.1 | 3,690.0 | 1.58× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 950.0 | 600.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| integer operator.less | 1,024 elements, int64 | 412.4 | 258.6 | 1.59× faster |
| integer operator.greater | 1,024 elements, int64 | 414.0 | 259.5 | 1.60× faster |
| integer subtract | 1,024 elements, int64 | 486.9 | 305.0 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.5 | 9,200.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: trunc | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| arctan | 1,024 elements | 3,468.5 | 2,165.5 | 1.60× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| integer operator.multiply | 1,024 elements, int64 | 634.0 | 393.9 | 1.61× faster |
| Output reuse: divmod | 8 × 3, float64 | 805.0 | 500.0 | 1.61× faster |
| integer multiply | 1,024 elements, int64 | 603.5 | 374.8 | 1.61× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 16,171.1 | 10,038.6 | 1.61× faster |
| fabs | 3 elements | 232.5 | 144.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| integer operator.less equal | 1,024 elements, int64 | 420.8 | 259.6 | 1.62× faster |
| deg2rad | 3 elements | 224.2 | 138.3 | 1.62× faster |
| Array method: copy | 1,024 elements | 314.2 | 193.6 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.0 | 400.0 | 1.62× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 350.0 | 1.63× faster |
| integer operator.greater equal | 1,024 elements, int64 | 418.0 | 256.6 | 1.63× faster |
| integer greater | 1,024 elements, int64 | 444.7 | 271.8 | 1.64× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,521.2 | 1,539.9 | 1.64× faster |
| trunc | 3 elements | 238.5 | 145.5 | 1.64× faster |
| Arguments: bincount weights | 512 elements | 935.0 | 570.0 | 1.64× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| floor divide | 1,024 elements | 5,002.0 | 3,036.4 | 1.65× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,534.1 | 8,192.1 | 1.65× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| integer not equal | 1,024 elements, int64 | 435.1 | 262.0 | 1.66× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,730.6 | 7,052.5 | 1.66× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,215.0 | 730.0 | 1.66× faster |
| Array method: flatten | 3 elements | 177.1 | 106.4 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 599.9 | 1.67× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 505.6 | 303.3 | 1.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.1 | 6,290.0 | 1.67× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,733.6 | 6,996.0 | 1.68× faster |
| Output reuse: negative | 512 × 3, float64 | 495.0 | 295.0 | 1.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,149.1 | 13,183.6 | 1.68× faster |
| not equal | 1,024 elements | 437.6 | 259.9 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| Output reuse: square | 8 × 3, float64 | 295.0 | 175.0 | 1.69× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| operator.xor | 1,024 elements | 486.5 | 287.4 | 1.69× faster |
| Output reuse: minimum | 512 × 3, float64 | 850.0 | 500.0 | 1.70× faster |
| arcsinh | 1,024 elements | 6,916.5 | 4,064.0 | 1.70× faster |
| integer operator.subtract | 1,024 elements, int64 | 520.4 | 304.9 | 1.71× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,915.1 | 7,563.6 | 1.71× faster |
| floor divide | 3 elements | 250.3 | 146.3 | 1.71× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 3,390.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: divide | 512 × 3, float64 | 720.0 | 420.0 | 1.71× faster |
| Output reuse: rint | 512 × 3, float64 | 465.1 | 270.0 | 1.72× faster |
| Array method: all | 1,024 elements | 825.0 | 478.9 | 1.72× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 400.0 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,150.0 | 5,300.0 | 1.73× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 220.0 | 1.73× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,235.0 | 2,429.4 | 1.74× faster |
| fromiter | 3 elements | 459.5 | 263.0 | 1.75× faster |
| isnan | 1,024 elements | 397.0 | 227.0 | 1.75× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 719.0 | 411.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: signbit | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| Output reuse: ceil | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 730.0 | 1.75× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,485.0 | 1,986.5 | 1.75× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 1,110.0 | 1.76× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 165.0 | 1.76× faster |
| ndim | 3 elements | 160.0 | 91.0 | 1.76× faster |
| isinf | 1,024 elements | 401.0 | 227.5 | 1.76× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| integer add | 3 elements, int64 | 243.6 | 137.9 | 1.77× faster |
| ndim | 1,024 elements | 160.0 | 90.5 | 1.77× faster |
| logical or | 1,024 elements | 745.1 | 421.3 | 1.77× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,542.7 | 13,875.1 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.5 | 650.0 | 1.77× faster |
| bitwise xor | 1,024 elements | 512.7 | 289.6 | 1.77× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| degrees | 3 elements | 217.1 | 122.4 | 1.77× faster |
| divide | 3 elements | 236.3 | 133.2 | 1.77× faster |
| Output reuse: vecdot | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.0 | 270.1 | 1.78× faster |
| logical and | 1,024 elements | 791.1 | 445.1 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| divide | 1,024 elements | 478.8 | 268.8 | 1.78× faster |
| integer minimum | 1,024 elements, int64 | 431.0 | 241.8 | 1.78× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 230.0 | 1.78× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| integer multiply | 3 elements, int64 | 240.3 | 134.7 | 1.78× faster |
| operator.divmod | 3 elements | 570.6 | 319.6 | 1.79× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| arcsinh | 3 elements | 252.5 | 141.0 | 1.79× faster |
| Array method: flatten | 1,024 elements | 349.0 | 194.1 | 1.80× faster |
| true divide | 1,024 elements | 458.3 | 254.7 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 899.9 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| integer operator.not equal | 1,024 elements, int64 | 471.8 | 260.8 | 1.81× faster |
| subtract | 1,024 elements | 427.3 | 236.1 | 1.81× faster |
| logical xor | 3 elements | 244.1 | 134.7 | 1.81× faster |
| Arguments: take clip | 512 × 3, float64 | 1,905.0 | 1,050.0 | 1.81× faster |
| logical or | 3 elements | 247.4 | 136.2 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| integer subtract | 3 elements, int64 | 240.6 | 132.2 | 1.82× faster |
| concatenate | 3 elements | 407.0 | 223.5 | 1.82× faster |
| where(condition): 1d | 8 elements | 310.0 | 170.0 | 1.82× faster |
| empty like | 3 elements | 207.0 | 113.5 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,730.0 | 2,590.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,200.0 | 1.83× faster |
| add | 1,024 elements | 428.9 | 234.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 525.8 | 286.5 | 1.84× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 380.0 | 1.84× faster |
| Output reuse: invert | 8 × 3, int64 | 295.0 | 160.0 | 1.84× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 650.0 | 1.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| sinh | 3 elements | 256.0 | 138.5 | 1.85× faster |
| Array method: astype | 3 elements | 221.1 | 119.4 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 5,400.0 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| integer divmod | 3 elements, int64 | 539.9 | 291.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: arctan | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| concatenate | 1,024 elements | 782.0 | 421.0 | 1.86× faster |
| bitwise xor | 3 elements | 241.3 | 129.8 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 595.0 | 320.0 | 1.86× faster |
| rad2deg | 3 elements | 228.0 | 122.4 | 1.86× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,590.6 | 4,608.5 | 1.86× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.5 | 8,100.0 | 1.86× faster |
| Output reuse: clip | 512 × 3, float64 | 1,930.0 | 1,035.0 | 1.86× faster |
| integer floor divide | 3 elements, int64 | 240.1 | 128.2 | 1.87× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,700.0 | 1.88× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 495.0 | 1.88× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 250.0 | 1.88× faster |
| true divide | 3 elements | 252.1 | 134.0 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 5,100.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,185.0 | 3,805.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,700.0 | 1.89× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 470.0 | 1.89× faster |
| Array method: min | 1,024 elements | 457.8 | 241.3 | 1.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.5 | 500.0 | 1.90× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 815.0 | 1.90× faster |
| log10 | 3 elements | 247.5 | 130.0 | 1.90× faster |
| logical not | 1,024 elements | 704.6 | 369.6 | 1.91× faster |
| integer power | 3 elements, int64 | 252.2 | 132.2 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| arctan | 3 elements | 242.0 | 126.5 | 1.91× faster |
| exp | 1,024 elements | 3,242.0 | 1,691.5 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| log2 | 3 elements | 235.0 | 122.5 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| integer pow | 3 elements, int64 | 242.1 | 126.0 | 1.92× faster |
| arcsin | 3 elements | 247.0 | 128.5 | 1.92× faster |
| sign | 1,024 elements | 689.5 | 358.7 | 1.92× faster |
| frombuffer.writable | 3 elements | 185.5 | 96.5 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| integer equal | 3 elements, int64 | 243.3 | 126.5 | 1.92× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 885.0 | 460.0 | 1.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,290.0 | 670.1 | 1.93× faster |
| maximum | 1,024 elements | 430.3 | 223.3 | 1.93× faster |
| frombuffer.writable | 1,024 elements | 186.0 | 96.5 | 1.93× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| arctan2 | 3 elements | 272.5 | 141.2 | 1.93× faster |
| Output reuse: sign | 512 × 3, float64 | 965.0 | 500.0 | 1.93× faster |
| left shift | 3 elements | 243.4 | 126.1 | 1.93× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| right shift | 3 elements | 241.8 | 125.2 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 890.0 | 460.0 | 1.93× faster |
| minimum | 1,024 elements | 433.1 | 223.7 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| log1p | 3 elements | 250.0 | 129.0 | 1.94× faster |
| Array method: max | 1,024 elements | 457.1 | 235.7 | 1.94× faster |
| integer operator.add | 3 elements, int64 | 266.6 | 137.4 | 1.94× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,520.0 | 780.0 | 1.95× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 205.0 | 1.95× faster |
| Output reuse: greater equal | 512 × 3, float64 | 625.1 | 320.0 | 1.95× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| integer maximum | 1,024 elements, int64 | 458.3 | 234.2 | 1.96× faster |
| bitwise and | 3 elements | 254.9 | 130.2 | 1.96× faster |
| logical not | 3 elements | 217.9 | 111.3 | 1.96× faster |
| integer negative | 1,024 elements, int64 | 391.4 | 199.8 | 1.96× faster |
| expm1 | 3 elements | 246.0 | 125.5 | 1.96× faster |
| column stack | 1,024 elements | 1,883.0 | 958.0 | 1.97× faster |
| hypot | 3 elements | 246.2 | 125.2 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 1,500.0 | 1.97× faster |
| exp | 3 elements | 238.0 | 121.0 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| fmin | 1,024 elements | 482.0 | 244.5 | 1.97× faster |
| trunc | 1,024 elements | 427.5 | 216.5 | 1.97× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,730.0 | 3,905.0 | 1.98× faster |
| integer operator.negative | 1,024 elements, int64 | 370.2 | 186.9 | 1.98× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,270.0 | 1,140.0 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 235.0 | 118.0 | 1.99× faster |
| random.uniform | 1,024 elements | 4,973.5 | 2,496.0 | 1.99× faster |
| integer less | 3 elements, int64 | 242.7 | 121.8 | 1.99× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,930.0 | 1.99× faster |
| integer operator.multiply | 3 elements, int64 | 265.2 | 133.0 | 1.99× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.5 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 999.9 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 999.9 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 850.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,150.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 290.0 | 2.00× faster |
| Arguments: transpose axes | 512 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 155.0 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| expm1 | 1,024 elements | 3,854.0 | 1,926.0 | 2.00× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,035.0 | 2,514.5 | 2.00× faster |
| floor | 1,024 elements | 355.0 | 177.1 | 2.00× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,255.5 | 1,623.5 | 2.01× faster |
| negative | 1,024 elements | 359.1 | 178.3 | 2.01× faster |
| log1p | 1,024 elements | 5,011.5 | 2,485.0 | 2.02× faster |
| copy | 1,024 elements | 476.0 | 236.0 | 2.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,300.0 | 5,100.0 | 2.02× faster |
| abs | 1,024 elements | 383.2 | 189.3 | 2.02× faster |
| signbit | 3 elements | 237.0 | 117.0 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| Output reuse: power | 512 × 3, float64 | 10,135.1 | 4,990.0 | 2.03× faster |
| Output reuse: greater | 512 × 3, float64 | 650.0 | 320.0 | 2.03× faster |
| bitwise or | 3 elements | 252.9 | 124.3 | 2.03× faster |
| integer mod | 3 elements, int64 | 239.5 | 117.7 | 2.03× faster |
| log | 3 elements | 250.5 | 123.0 | 2.04× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| integer maximum | 3 elements, int64 | 252.6 | 123.6 | 2.04× faster |
| Output reuse: not equal | 512 × 3, float64 | 655.0 | 320.0 | 2.05× faster |
| integer not equal | 3 elements, int64 | 245.3 | 119.7 | 2.05× faster |
| ceil | 1,024 elements | 368.2 | 179.6 | 2.05× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| 3D vector component-wise division | pre-existing rows | 259.7 | 126.5 | 2.05× faster |
| not equal | 3 elements | 247.3 | 120.4 | 2.05× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,329.5 | 1,133.5 | 2.06× faster |
| square | 3 elements | 238.5 | 116.0 | 2.06× faster |
| equal | 3 elements | 248.0 | 120.6 | 2.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 510.0 | 2.06× faster |
| isnan | 3 elements | 244.0 | 118.5 | 2.06× faster |
| integer remainder | 3 elements, int64 | 253.6 | 123.1 | 2.06× faster |
| arccos | 3 elements | 219.8 | 106.6 | 2.06× faster |
| integer minimum | 3 elements, int64 | 242.7 | 117.7 | 2.06× faster |
| Output reuse: positive | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| copy | 3 elements | 305.5 | 148.0 | 2.06× faster |
| cos | 3 elements | 218.2 | 105.7 | 2.06× faster |
| empty like | 1,024 elements | 237.5 | 115.0 | 2.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 150.1 | 2.07× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| logical and | 3 elements | 257.0 | 124.3 | 2.07× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 400.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.5 | 6,500.0 | 2.08× faster |
| fmax | 1,024 elements | 498.5 | 240.0 | 2.08× faster |
| Output reuse: log | 8 × 3, float64 | 395.0 | 190.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,250.0 | 2.08× faster |
| Array method: astype | 1,024 elements | 454.2 | 218.3 | 2.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D vector component-wise division | pre-existing rows | 259.5 | 124.5 | 2.08× faster |
| bitwise invert | 3 elements | 212.3 | 101.8 | 2.09× faster |
| greater equal | 3 elements | 264.4 | 126.7 | 2.09× faster |
| integer negative | 3 elements, int64 | 215.0 | 103.0 | 2.09× faster |
| integer operator.bitwise and | 3 elements, int64 | 269.8 | 129.2 | 2.09× faster |
| integer greater | 3 elements, int64 | 253.1 | 121.2 | 2.09× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 2,640.0 | 2.09× faster |
| invert | 3 elements | 212.8 | 101.7 | 2.09× faster |
| bitwise not | 3 elements | 213.5 | 101.8 | 2.10× faster |
| less equal | 3 elements | 262.0 | 124.9 | 2.10× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 393.5 | 187.5 | 2.10× faster |
| square | 1,024 elements | 432.5 | 206.0 | 2.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 840.0 | 400.0 | 2.10× faster |
| size | 3 elements | 198.5 | 94.5 | 2.10× faster |
| integer operator.power | 3 elements, int64 | 275.6 | 131.2 | 2.10× faster |
| Array protocol: pickle | 3 int64 elements | 4,024.3 | 1,914.1 | 2.10× faster |
| sin | 3 elements | 231.5 | 110.1 | 2.10× faster |
| isinf | 3 elements | 247.5 | 117.5 | 2.11× faster |
| operator.floordiv | 3 elements | 263.0 | 124.5 | 2.11× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 475.5 | 225.0 | 2.11× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.0 | 690.0 | 2.12× faster |
| integer abs | 3 elements, int64 | 216.1 | 102.1 | 2.12× faster |
| size | 1,024 elements | 199.0 | 94.0 | 2.12× faster |
| isscalar | 3 elements | 530.5 | 250.5 | 2.12× faster |
| isscalar | 1,024 elements | 529.5 | 250.0 | 2.12× faster |
| integer operator.subtract | 3 elements, int64 | 278.9 | 131.4 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 850.0 | 400.0 | 2.12× faster |
| integer less equal | 3 elements, int64 | 257.8 | 121.2 | 2.13× faster |
| maximum | 3 elements | 246.0 | 115.5 | 2.13× faster |
| integer greater equal | 3 elements, int64 | 255.8 | 119.9 | 2.13× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 21,550.6 | 10,101.1 | 2.13× faster |
| tan | 3 elements | 229.1 | 107.3 | 2.14× faster |
| integer operator.not equal | 3 elements, int64 | 266.0 | 124.4 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| integer add | 1,024 elements, int64 | 466.1 | 217.6 | 2.14× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: sin | 8 × 3, float64 | 420.0 | 195.0 | 2.15× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 687.5 | 318.5 | 2.16× faster |
| right shift | 1,024 elements | 550.7 | 254.9 | 2.16× faster |
| integer absolute | 3 elements, int64 | 224.6 | 103.7 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 395.5 | 182.5 | 2.17× faster |
| absolute | 1,024 elements | 388.3 | 179.1 | 2.17× faster |
| sign | 3 elements | 219.2 | 101.1 | 2.17× faster |
| rint | 3 elements | 236.5 | 109.0 | 2.17× faster |
| left shift | 1,024 elements | 511.6 | 235.6 | 2.17× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 425.0 | 195.5 | 2.17× faster |
| integer positive | 3 elements, int64 | 214.5 | 98.6 | 2.18× faster |
| isfinite | 3 elements | 253.5 | 116.5 | 2.18× faster |
| fmin.different | 1,024 elements | 464.0 | 213.0 | 2.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 399.5 | 183.0 | 2.18× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,340.0 | 1,070.0 | 2.19× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 414.5 | 189.5 | 2.19× faster |
| signbit | 1,024 elements | 372.0 | 170.0 | 2.19× faster |
| operator.right shift | 1,024 elements | 582.8 | 266.3 | 2.19× faster |
| abs | 3 elements | 221.1 | 101.0 | 2.19× faster |
| greater | 3 elements | 261.4 | 119.4 | 2.19× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 419.0 | 191.0 | 2.19× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,075.0 | 490.0 | 2.19× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 958.0 | 436.5 | 2.19× faster |
| less | 3 elements | 259.7 | 118.3 | 2.20× faster |
| operator.left shift | 3 elements | 269.7 | 122.7 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| integer operator.less | 3 elements, int64 | 264.0 | 119.7 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 4,800.0 | 2.21× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| integer operator.greater | 3 elements, int64 | 263.6 | 119.2 | 2.21× faster |
| integer operator.equal | 3 elements, int64 | 264.1 | 119.4 | 2.21× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.7 | 120.9 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| operator.xor | 3 elements | 281.6 | 127.1 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,100.0 | 5,000.5 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,100.0 | 5,000.0 | 2.22× faster |
| integer operator.greater equal | 3 elements, int64 | 265.5 | 119.4 | 2.22× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 445.0 | 200.0 | 2.23× faster |
| rint | 1,024 elements | 424.0 | 190.5 | 2.23× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 530.0 | 238.0 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| isfinite | 1,024 elements | 396.0 | 177.5 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.5 | 1,300.0 | 2.23× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,090.5 | 936.5 | 2.23× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,558.0 | 3,379.5 | 2.24× faster |
| integer operator.less equal | 3 elements, int64 | 266.6 | 119.2 | 2.24× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 2,775.1 | 2.24× faster |
| positive | 3 elements | 220.3 | 98.4 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 4,500.0 | 2.24× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 899.9 | 400.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| shape | 1,024 elements | 182.5 | 81.0 | 2.25× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,301.0 | 5,900.0 | 2.25× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.1 | 2,850.0 | 2.26× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 270.0 | 2.26× faster |
| arcsin | 1,024 elements | 4,142.0 | 1,832.5 | 2.26× faster |
| 3D vector absolute value | pre-existing rows | 216.8 | 95.8 | 2.26× faster |
| minimum | 3 elements | 257.4 | 113.7 | 2.26× faster |
| operator.left shift | 1,024 elements | 556.2 | 245.6 | 2.26× faster |
| atleast 1d | 1,024 elements | 204.0 | 90.0 | 2.27× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.1 | 675.0 | 2.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,800.5 | 3,000.0 | 2.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,300.5 | 2.27× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 260.0 | 2.27× faster |
| negative | 3 elements | 217.6 | 95.8 | 2.27× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,025.0 | 450.0 | 2.28× faster |
| integer positive | 1,024 elements, int64 | 443.3 | 194.6 | 2.28× faster |
| arange | 3 elements | 284.8 | 124.9 | 2.28× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 228.7 | 100.2 | 2.28× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 718.5 | 314.5 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| absolute | 3 elements | 219.3 | 95.8 | 2.29× faster |
| integer operator.invert | 3 elements, int64 | 233.8 | 102.1 | 2.29× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,910.0 | 1,270.0 | 2.29× faster |
| sqrt | 3 elements | 221.4 | 96.6 | 2.29× faster |
| floor | 3 elements | 216.6 | 94.3 | 2.30× faster |
| reshape | 1,024 elements | 504.5 | 219.5 | 2.30× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| operator.right shift | 3 elements | 283.5 | 122.9 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| atleast 1d | 3 elements | 207.0 | 89.5 | 2.31× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: divide | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,600.1 | 690.0 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| integer operator.remainder | 3 elements, int64 | 282.1 | 121.0 | 2.33× faster |
| 2D vector absolute value | pre-existing rows | 218.1 | 93.5 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.1 | 4,720.0 | 2.33× faster |
| vstack | 1,024 elements | 1,632.0 | 698.0 | 2.34× faster |
| integer absolute | 1,024 elements, int64 | 447.9 | 191.3 | 2.34× faster |
| atleast 2d | 3 elements | 379.5 | 162.0 | 2.34× faster |
| integer operator.positive | 1,024 elements, int64 | 462.0 | 196.9 | 2.35× faster |
| copysign | 3 elements | 260.5 | 111.0 | 2.35× faster |
| fmin | 3 elements | 266.5 | 113.5 | 2.35× faster |
| ceil | 3 elements | 229.7 | 97.4 | 2.36× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,300.1 | 550.0 | 2.36× faster |
| Output reuse: add | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| integer abs | 1,024 elements, int64 | 456.3 | 192.5 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| Arguments: reshape copy | 8 × 3, float64 | 785.0 | 330.0 | 2.38× faster |
| result type | 1,024 elements | 171.8 | 72.1 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| arccos | 1,024 elements | 4,332.5 | 1,816.8 | 2.38× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 775.5 | 325.0 | 2.39× faster |
| fmax | 3 elements | 270.0 | 113.0 | 2.39× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 2,210.0 | 2.39× faster |
| power | 1,024 elements | 6,879.8 | 2,872.8 | 2.39× faster |
| atleast 2d | 1,024 elements | 406.0 | 169.5 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| power | 3 elements | 266.9 | 111.2 | 2.40× faster |
| Output reuse: log | 512 × 3, float64 | 5,290.0 | 2,200.0 | 2.40× faster |
| copysign | 1,024 elements | 764.0 | 317.5 | 2.41× faster |
| divmod | 1,024 elements | 5,215.0 | 2,163.9 | 2.41× faster |
| result type | 3 elements | 165.1 | 68.5 | 2.41× faster |
| integer operator.add | 1,024 elements, int64 | 542.5 | 224.8 | 2.41× faster |
| pow | 1,024 elements | 6,813.2 | 2,820.3 | 2.42× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| Array method: max | 3 elements | 362.8 | 150.1 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,400.0 | 4,300.0 | 2.42× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,090.0 | 450.0 | 2.42× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,064.0 | 439.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,550.0 | 4,350.0 | 2.43× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 470.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,900.5 | 4,900.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.5 | 4,200.0 | 2.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,820.1 | 1,160.0 | 2.43× faster |
| operator.floordiv | 1,024 elements | 1,205.7 | 495.7 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,900.0 | 2.44× faster |
| bincount | 3 elements | 256.0 | 105.0 | 2.44× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,195.0 | 490.0 | 2.44× faster |
| diag | 32 elements | 988.0 | 405.0 | 2.44× faster |
| pow | 3 elements | 257.2 | 105.4 | 2.44× faster |
| Array method: min | 3 elements | 366.1 | 150.0 | 2.44× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| bitwise not | 1,024 elements | 439.9 | 179.8 | 2.45× faster |
| searchsorted | 1,024 elements | 9,233.1 | 3,773.5 | 2.45× faster |
| integer operator.positive | 3 elements, int64 | 230.1 | 94.0 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,200.0 | 2.45× faster |
| bool | scalar 3 | 185.5 | 75.5 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,300.0 | 2.47× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,135.0 | 460.0 | 2.47× faster |
| bitwise invert | 1,024 elements | 445.3 | 180.0 | 2.47× faster |
| frombuffer | 1,024 elements | 220.5 | 89.0 | 2.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,253.2 | 505.7 | 2.48× faster |
| invert | 1,024 elements | 461.8 | 186.2 | 2.48× faster |
| nanmax | 1,024 elements, finite/NaN | 1,834.5 | 738.0 | 2.49× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.1 | 2,355.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 4,700.0 | 2.49× faster |
| integer operator.absolute | 1,024 elements, int64 | 457.1 | 183.5 | 2.49× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 760.0 | 305.0 | 2.49× faster |
| frombuffer | 3 elements | 222.0 | 89.0 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,000.0 | 2,800.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,250.0 | 500.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 420.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 999.9 | 2.50× faster |
| column stack | 3 elements | 1,277.5 | 510.0 | 2.50× faster |
| unravel index | 3 elements | 527.5 | 210.5 | 2.51× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,255.6 | 4,490.0 | 2.51× faster |
| Arguments: tobytes order | 512 × 3, float64 | 840.0 | 335.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,050.5 | 4,000.0 | 2.51× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,148.1 | 4,430.5 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 4,200.0 | 2.52× faster |
| add | 3 elements | 247.5 | 98.0 | 2.53× faster |
| operator.divmod | 1,024 elements | 1,988.4 | 784.3 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.5 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| Array method: prod | 3 elements | 442.0 | 174.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,400.0 | 3,700.0 | 2.54× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,860.1 | 3,090.0 | 2.54× faster |
| Arguments: index range | 512 × 3, float64 | 17,040.2 | 6,695.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,550.0 | 1,000.0 | 2.55× faster |
| bool | scalar 1,024 | 189.0 | 74.0 | 2.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 4,500.0 | 2.56× faster |
| unravel index | 1,024 elements | 1,863.5 | 728.5 | 2.56× faster |
| integer operator.negative | 3 elements, int64 | 247.8 | 96.8 | 2.56× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 160.0 | 2.56× faster |
| diagonal | 1 × 3 | 519.5 | 202.0 | 2.57× faster |
| log2 | 1,024 elements | 3,651.0 | 1,418.0 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 4,500.0 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| nanmin | 1,024 elements, finite/NaN | 1,858.5 | 719.0 | 2.58× faster |
| around.decimals | 1,024 elements | 2,252.5 | 871.0 | 2.59× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,765.0 | 2.59× faster |
| shape | 3 elements | 184.0 | 71.0 | 2.59× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,245.1 | 480.0 | 2.59× faster |
| around.decimals | 3 elements | 1,594.5 | 614.5 | 2.59× faster |
| round.decimals | 1,024 elements | 2,257.0 | 869.5 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,850.0 | 4,950.0 | 2.60× faster |
| integer operator.absolute | 3 elements, int64 | 245.7 | 94.6 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| round.decimals | 3 elements | 1,611.0 | 619.0 | 2.60× faster |
| multiply | 3 elements | 246.1 | 94.3 | 2.61× faster |
| array equiv | 1,024 elements | 1,335.0 | 511.5 | 2.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,750.5 | 4,500.0 | 2.61× faster |
| subtract | 3 elements | 256.2 | 98.0 | 2.61× faster |
| reshape | 3 elements | 517.0 | 197.5 | 2.62× faster |
| log | 1,024 elements | 3,638.5 | 1,388.5 | 2.62× faster |
| integer divmod | 1,024 elements, int64 | 1,996.6 | 761.6 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| Arguments: unique equal nan | 512 elements | 6,930.1 | 2,640.0 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 11,700.0 | 4,450.0 | 2.63× faster |
| where(condition): 2d | 512 × 2 | 4,130.1 | 1,570.1 | 2.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 950.0 | 2.63× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,765.1 | 1,430.0 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,800.0 | 4,100.0 | 2.63× faster |
| diag | 3 elements | 761.0 | 288.5 | 2.64× faster |
| 2D vector negation | pre-existing rows | 249.1 | 94.3 | 2.64× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,100.5 | 4,950.0 | 2.65× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| full | 1,024 elements | 742.5 | 280.5 | 2.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 690.0 | 2.65× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 820.0 | 2.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,100.0 | 4,550.5 | 2.66× faster |
| sinh | 1,024 elements | 6,470.0 | 2,430.5 | 2.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,250.0 | 4,600.0 | 2.66× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 103,227.7 | 38,739.3 | 2.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,800.0 | 4,800.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| in-place right shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,786.0 | 1,790.5 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,900.0 | 4,450.5 | 2.67× faster |
| diagonal | 32 × 32 | 541.5 | 202.5 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,500.0 | 4,300.0 | 2.67× faster |
| vstack | 3 elements | 1,301.5 | 486.5 | 2.68× faster |
| arctan2 | 1,024 elements | 8,390.5 | 3,135.0 | 2.68× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,815.0 | 1,050.0 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,600.5 | 4,700.0 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,800.0 | 4,400.0 | 2.68× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 284.5 | 106.0 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,900.0 | 4,800.0 | 2.69× faster |
| 3D vector negation | pre-existing rows | 253.3 | 94.2 | 2.69× faster |
| 2D vector unary plus | pre-existing rows | 253.8 | 94.3 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,650.0 | 4,700.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,600.0 | 4,300.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.5 | 4,300.0 | 2.70× faster |
| eye | 2 × 2 | 742.0 | 275.0 | 2.70× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,970.0 | 730.0 | 2.70× faster |
| divmod | 3 elements | 540.6 | 200.3 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,900.0 | 4,400.0 | 2.70× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.1 | 780.0 | 2.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,165.0 | 800.0 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,150.0 | 2,640.0 | 2.71× faster |
| transpose | 16 × 64 | 312.0 | 115.0 | 2.71× faster |
| transpose | 1 × 3 | 308.0 | 113.5 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,400.0 | 2.71× faster |
| nonzero | 3 elements | 437.0 | 161.0 | 2.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,180.1 | 1,540.0 | 2.71× faster |
| sin out | 512 elements | 2,240.0 | 825.0 | 2.72× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,255.1 | 830.0 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,395.0 | 880.0 | 2.72× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| ones | 1,024 elements | 776.4 | 284.5 | 2.73× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 750.0 | 2.73× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 300.0 | 2.73× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 680.0 | 2.74× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 950.5 | 2.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,600.0 | 950.0 | 2.74× faster |
| stack | 1,024 elements | 1,789.3 | 653.2 | 2.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: sum | 512 × 3, float64 | 4,720.0 | 1,715.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,250.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 4,600.0 | 2.76× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 300.0 | 2.77× faster |
| array equal | 1,024 elements | 1,142.0 | 412.5 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 3D vector addition | pre-existing rows | 265.7 | 95.9 | 2.77× faster |
| eye | 32 × 32 | 1,022.0 | 368.5 | 2.77× faster |
| Arguments: interp period | 512 elements | 9,550.1 | 3,440.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 899.9 | 2.78× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.0 | 600.0 | 2.78× faster |
| Array method: any | 3 elements | 734.5 | 263.5 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 1,200.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 4,500.0 | 2.80× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,846.1 | 6,708.5 | 2.81× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 505.1 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.5 | 1,600.0 | 2.81× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 385.6 | 137.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,850.0 | 4,200.0 | 2.82× faster |
| count nonzero | 3 elements | 237.0 | 84.0 | 2.82× faster |
| outer | 1,024 elements | 6,440.5 | 2,279.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.5 | 1,200.0 | 2.83× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,500.0 | 2.84× faster |
| array equiv | 3 elements | 1,050.0 | 369.5 | 2.84× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,250.0 | 2,550.0 | 2.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.5 | 4,500.0 | 2.84× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 330.0 | 2.85× faster |
| Output reuse: std | 512 × 3, float64 | 14,910.1 | 5,230.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| logical xor | 1,024 elements | 855.9 | 299.2 | 2.86× faster |
| flip | 3 elements | 350.5 | 122.5 | 2.86× faster |
| full like | 1,024 elements | 882.0 | 308.0 | 2.86× faster |
| intp | scalar 1,024 | 213.5 | 74.5 | 2.87× faster |
| argmax | 1,024 elements | 1,125.0 | 392.0 | 2.87× faster |
| 2D vector addition | pre-existing rows | 267.3 | 93.1 | 2.87× faster |
| Output reuse: less | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| flip | 1,024 elements | 351.0 | 122.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.5 | 2,500.0 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 450.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.5 | 900.0 | 2.89× faster |
| int64 | scalar 3 | 213.0 | 73.5 | 2.90× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 999.9 | 2.90× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,550.5 | 5,700.0 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.1 | 2,300.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,750.5 | 600.0 | 2.92× faster |
| intp | scalar 3 | 214.5 | 73.5 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 2,500.0 | 2.92× faster |
| normalize | 1,024 elements | 1,868.3 | 639.4 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 2,600.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 765.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| interp.periodic | 1,024 elements | 25,282.2 | 8,614.1 | 2.93× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| trace | 32 × 32 | 785.0 | 267.0 | 2.94× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| 3D vector unary plus | pre-existing rows | 281.4 | 95.6 | 2.94× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,708.0 | 580.0 | 2.94× faster |
| int64 | scalar 1,024 | 215.0 | 73.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,000.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.1 | 490.0 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,600.0 | 2.96× faster |
| fmin.different | 3 elements | 247.5 | 83.5 | 2.96× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 280.0 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,750.0 | 4,300.0 | 2.97× faster |
| Output reuse: right shift | 8 × 3, int64 | 505.0 | 170.0 | 2.97× faster |
| Array method: sum | 1,024 elements | 513.3 | 172.7 | 2.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,550.0 | 2,200.0 | 2.98× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,342.9 | 450.9 | 2.98× faster |
| sort | 3 elements, non-monotonic | 578.0 | 193.0 | 2.99× faster |
| all | 1,024 elements | 1,330.7 | 443.6 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.5 | 900.0 | 3.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 266.5 | 88.8 | 3.00× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 45,854.8 | 15,246.1 | 3.01× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,110.1 | 700.0 | 3.01× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,300.0 | 3,400.0 | 3.03× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,170.1 | 5,005.0 | 3.03× faster |
| integer pow | 1,024 elements, int64 | 1,486.6 | 489.9 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,400.0 | 5,400.0 | 3.04× faster |
| arange | 1,024 elements | 622.7 | 205.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,500.0 | 3.04× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 3,450.0 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,350.0 | 3.04× faster |
| squeeze | 1 × 3 | 230.0 | 75.5 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.5 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.5 | 2,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 1,000.0 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 600.0 | 3.05× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.7 | 91.3 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,200.0 | 5,300.0 | 3.06× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,415.1 | 790.0 | 3.06× faster |
| positive | 1,024 elements | 600.7 | 196.3 | 3.06× faster |
| fliplr | 1,024 elements | 276.0 | 90.0 | 3.07× faster |
| 3D vector subtraction | pre-existing rows | 281.9 | 91.7 | 3.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,150.0 | 2,000.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 5,200.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,500.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,280.0 | 1,710.0 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,750.0 | 5,100.0 | 3.09× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 340.0 | 3.09× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,255.0 | 730.0 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 4,800.0 | 3.10× faster |
| trace | 1 × 3 | 789.0 | 254.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 899.9 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,850.0 | 2,200.0 | 3.11× faster |
| Arguments: take clip | 8 × 3, float64 | 810.0 | 260.0 | 3.12× faster |
| integer operator.power | 1,024 elements, int64 | 1,508.1 | 483.8 | 3.12× faster |
| frombuffer.offset | 1,024 elements | 410.0 | 131.5 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| array equal | 3 elements | 858.5 | 274.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,050.0 | 5,100.0 | 3.15× faster |
| frombuffer.offset | 3 elements | 416.0 | 132.0 | 3.15× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,950.0 | 2,200.0 | 3.16× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,013.0 | 637.0 | 3.16× faster |
| count nonzero | 1,024 elements | 537.5 | 170.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.5 | 3,500.0 | 3.17× faster |
| stack | 3 elements | 1,311.2 | 413.3 | 3.17× faster |
| Arguments: std correction | 512 × 3, float64 | 15,000.1 | 4,725.0 | 3.17× faster |
| 2D vector subtraction | pre-existing rows | 280.6 | 88.3 | 3.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| fliplr | 3 elements | 286.5 | 90.0 | 3.18× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.1 | 600.0 | 3.18× faster |
| integer mod | 1,024 elements, int64 | 1,636.6 | 513.7 | 3.19× faster |
| integer power | 1,024 elements, int64 | 1,564.7 | 490.3 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,700.0 | 4,600.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,000.0 | 1,250.0 | 3.20× faster |
| Array protocol: iter | 3 int64 elements | 474.5 | 148.2 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,050.0 | 2,200.0 | 3.20× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 320.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 899.9 | 3.22× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.0 | 2,350.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| ix  | 1,024 elements | 1,740.7 | 538.7 | 3.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 850.0 | 3.24× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,050.0 | 3.24× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 670.0 | 3.24× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,450.0 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 4,900.0 | 3.24× faster |
| integer remainder | 1,024 elements, int64 | 1,630.3 | 502.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.5 | 600.0 | 3.25× faster |
| linspace: dtype=float64 | 512 samples | 3,255.1 | 1,000.0 | 3.26× faster |
| take | 1,024 elements | 1,351.0 | 415.0 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 17,689.6 | 5,429.8 | 3.26× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,240.0 | 380.0 | 3.26× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 550.0 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.5 | 900.0 | 3.28× faster |
| Arguments: take wrap | 8 × 3, float64 | 820.0 | 250.0 | 3.28× faster |
| random.randint | 1,024 elements | 9,186.6 | 2,794.5 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 260.0 | 3.31× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 260.0 | 3.31× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 995.0 | 300.0 | 3.32× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 508.1 | 152.9 | 3.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,950.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.5 | 900.0 | 3.33× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 230.0 | 3.35× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,350.0 | 1,000.0 | 3.35× faster |
| diff | 1,024 elements | 1,613.5 | 481.5 | 3.35× faster |
| cumprod | 1,024 elements | 4,624.6 | 1,377.8 | 3.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 640.0 | 3.36× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,950.1 | 4,745.0 | 3.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| moveaxis | 16 × 64 | 2,025.0 | 600.0 | 3.38× faster |
| Array method: sum | 3 elements | 359.5 | 106.5 | 3.38× faster |
| remainder | 1,024 elements | 4,876.8 | 1,443.7 | 3.38× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 517.2 | 153.0 | 3.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,030.0 | 600.0 | 3.38× faster |
| Output reuse: round | 512 × 3, float64 | 1,015.0 | 300.0 | 3.38× faster |
| Arguments: ones like shape | 8 × 3, float64 | 880.0 | 260.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 530.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| broadcast arrays | 3 elements | 931.0 | 273.5 | 3.40× faster |
| isneginf | 1,024 elements | 1,197.5 | 351.5 | 3.41× faster |
| random.rand | 3 elements | 434.5 | 127.5 | 3.41× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 290.0 | 3.41× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,646.5 | 1,361.0 | 3.41× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.1 | 530.0 | 3.42× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 499.8 | 146.3 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,570.0 | 1,630.0 | 3.42× faster |
| Array method: prod | 1,024 elements | 1,715.5 | 500.5 | 3.43× faster |
| matmul | 3 elements | 478.5 | 139.4 | 3.43× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 230.0 | 3.43× faster |
| 2D vector addition | indexed row, tuple as left operand | 507.8 | 147.6 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,100.0 | 3.45× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 350.0 | 3.46× faster |
| ix  | 3 elements | 1,771.6 | 512.2 | 3.46× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 529.6 | 153.1 | 3.46× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 507.8 | 146.6 | 3.46× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 534.7 | 154.3 | 3.47× faster |
| Array method: any | 1,024 elements | 904.5 | 261.0 | 3.47× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,040.0 | 2,600.0 | 3.48× faster |
| broadcast arrays | 1,024 elements | 948.0 | 272.5 | 3.48× faster |
| log10 | 1,024 elements | 5,290.5 | 1,512.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| squared distance | 1,024 elements | 1,243.6 | 355.3 | 3.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,150.5 | 900.0 | 3.50× faster |
| flatnonzero | 3 elements | 801.0 | 228.5 | 3.51× faster |
| Output reuse: mean | 512 × 3, float64 | 6,030.0 | 1,720.0 | 3.51× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,050.0 | 3.52× faster |
| meshgrid | two 32-element vectors | 7,855.0 | 2,227.0 | 3.53× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,450.1 | 2,110.0 | 3.53× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.1 | 1,410.0 | 3.54× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,804.6 | 509.6 | 3.54× faster |
| identity | 32 × 32 | 1,378.0 | 389.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,900.5 | 1,100.0 | 3.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 1,000.0 | 3.55× faster |
| moveaxis | 1 × 3 | 2,071.5 | 583.5 | 3.55× faster |
| Arguments: fromiter count | 512 Python integers | 7,320.0 | 2,060.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 899.9 | 3.56× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,100.0 | 590.0 | 3.56× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 529.1 | 148.4 | 3.57× faster |
| 3D vector addition | indexed row, tuple as right operand | 525.3 | 146.4 | 3.59× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 528.7 | 147.2 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 561.1 | 155.4 | 3.61× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 824.5 | 228.0 | 3.62× faster |
| integer divide | 3 elements, int64 | 548.6 | 151.5 | 3.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 4,500.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 556.7 | 153.4 | 3.63× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,890.0 | 520.0 | 3.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| diff | 3 elements | 1,408.0 | 386.5 | 3.64× faster |
| 2D vector addition | indexed row, tuple as right operand | 532.2 | 146.0 | 3.65× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 424.0 | 116.2 | 3.65× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| mod | 1,024 elements | 5,056.1 | 1,378.2 | 3.67× faster |
| vecdot | 3 elements | 433.0 | 118.0 | 3.67× faster |
| identity | 2 × 2 | 1,103.5 | 299.0 | 3.69× faster |
| ones like | 1,024 elements | 1,057.5 | 286.5 | 3.69× faster |
| 3D vector addition | indexed row, tuple as left operand | 547.4 | 148.2 | 3.69× faster |
| linspace: retstep=True | 512 samples | 3,030.0 | 820.1 | 3.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 200.0 | 3.70× faster |
| integer operator.matmul | 3 elements, int64 | 457.3 | 122.9 | 3.72× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| linspace: dtype=int64 | 512 samples | 3,955.0 | 1,060.0 | 3.73× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 570.0 | 3.74× faster |
| linspace: dtype=bool | 512 samples | 3,590.0 | 960.0 | 3.74× faster |
| where | 3 elements | 517.3 | 138.1 | 3.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,200.0 | 3.75× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 825.0 | 220.0 | 3.75× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 160.0 | 3.75× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 536.2 | 142.9 | 3.75× faster |
| ravel multi index | 3 elements | 636.5 | 169.0 | 3.77× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 935.5 | 248.0 | 3.77× faster |
| integer true divide | 3 elements, int64 | 549.3 | 145.6 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 545.9 | 144.1 | 3.79× faster |
| 2D vector addition | existing row, tuple as left operand | 423.1 | 111.5 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,830.0 | 480.0 | 3.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 800.0 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| Array method: all | 3 elements | 611.4 | 159.9 | 3.82× faster |
| hstack | 1,024 elements | 1,388.4 | 362.8 | 3.83× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 909.5 | 237.5 | 3.83× faster |
| Output reuse: var | 512 × 3, float64 | 14,410.1 | 3,760.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| linalg.norm | 1,024 elements | 1,195.5 | 311.8 | 3.83× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,580.0 | 930.0 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 699.9 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.5 | 700.0 | 3.86× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 438.8 | 113.5 | 3.87× faster |
| radians | 1,024 elements | 1,176.1 | 303.7 | 3.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 459.5 | 118.5 | 3.88× faster |
| broadcast shapes | 1,024 elements | 904.5 | 233.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| integer operator.invert | 1,024 elements, int64 | 717.7 | 184.5 | 3.89× faster |
| deg2rad | 1,024 elements | 1,184.4 | 303.9 | 3.90× faster |
| 2D vector subtraction | existing row, tuple as right operand | 432.0 | 110.8 | 3.90× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 430.0 | 3.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 438.8 | 112.1 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.5 | 700.0 | 3.93× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 430.0 | 3.93× faster |
| integer operator.true divide | 3 elements, int64 | 564.1 | 143.2 | 3.94× faster |
| broadcast shapes | 3 elements | 922.5 | 233.5 | 3.95× faster |
| 2D vector subtraction | existing row, tuple as left operand | 441.1 | 111.5 | 3.96× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 424.0 | 107.1 | 3.96× faster |
| fromiter | 1,024 elements | 14,131.6 | 3,564.0 | 3.97× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 435.4 | 109.8 | 3.97× faster |
| 2D vector addition | existing row, tuple as right operand | 436.8 | 110.0 | 3.97× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 390.0 | 3.97× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 443.0 | 111.2 | 3.98× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,082.6 | 3,030.5 | 3.99× faster |
| rollaxis | 1 × 3 | 503.0 | 126.0 | 3.99× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,706.0 | 427.0 | 4.00× faster |
| where | 1,024 elements | 1,117.5 | 279.5 | 4.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 550.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 550.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,200.0 | 550.0 | 4.00× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,960.0 | 1,240.0 | 4.00× faster |
| 3D vector subtraction | existing row, tuple as left operand | 455.5 | 113.8 | 4.00× faster |
| rollaxis | 16 × 64 | 507.5 | 126.5 | 4.01× faster |
| rad2deg | 1,024 elements | 1,176.4 | 292.8 | 4.02× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,020.0 | 1,000.0 | 4.02× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 445.2 | 110.5 | 4.03× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,400.0 | 1,830.0 | 4.04× faster |
| degrees | 1,024 elements | 1,186.2 | 292.8 | 4.05× faster |
| 3D vector subtraction | existing row, tuple as right operand | 448.7 | 110.5 | 4.06× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,149.6 | 4,216.0 | 4.07× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,790.0 | 440.0 | 4.07× faster |
| repeat | 1,024 elements | 1,861.5 | 457.5 | 4.07× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,610.1 | 3,585.1 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| matmul | 1,024 elements | 893.1 | 217.9 | 4.10× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| zeros like: dtype=bool | 8 elements | 780.0 | 190.0 | 4.11× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 900.0 | 4.11× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 463.5 | 112.7 | 4.11× faster |
| integer divide | 1,024 elements, int64 | 1,291.8 | 314.0 | 4.11× faster |
| 3D vector addition | existing row, tuple as right operand | 456.8 | 110.8 | 4.12× faster |
| broadcast to | 3 elements | 1,600.0 | 387.5 | 4.13× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,490.0 | 360.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 1,300.0 | 4.15× faster |
| expand dims | 3 elements | 1,181.5 | 284.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.5 | 1,200.0 | 4.17× faster |
| broadcast to | 1,024 elements | 1,599.0 | 383.0 | 4.17× faster |
| expand dims | 1,024 elements | 1,184.0 | 283.5 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,275.0 | 1,260.0 | 4.19× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,980.1 | 950.0 | 4.19× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,850.0 | 680.0 | 4.19× faster |
| integer true divide | 1,024 elements, int64 | 1,275.0 | 304.2 | 4.19× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| Output reuse: amax | 512 × 3, float64 | 8,470.1 | 2,010.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| unique: return index | 512 elements | 8,540.1 | 2,025.0 | 4.22× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,800.0 | 900.0 | 4.22× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,330.2 | 6,945.0 | 4.22× faster |
| full like | 3 elements | 608.5 | 144.0 | 4.23× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,770.0 | 890.0 | 4.24× faster |
| 3D vector addition | existing row, tuple as left operand | 475.2 | 112.1 | 4.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,901.0 | 2,800.0 | 4.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,300.0 | 540.0 | 4.26× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,309.9 | 306.6 | 4.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,800.0 | 420.0 | 4.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| ptp | 1,024 elements | 1,693.0 | 392.5 | 4.31× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| isposinf | 1,024 elements | 1,525.5 | 353.0 | 4.32× faster |
| Arguments: var correction | 512 × 3, float64 | 14,545.1 | 3,365.0 | 4.32× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,375.2 | 6,785.0 | 4.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,934.1 | 5,296.6 | 4.33× faster |
| full | 3 elements | 496.0 | 114.5 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| zeros like: dtype=int | 8 elements | 780.0 | 180.0 | 4.33× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,753.4 | 14,693.6 | 4.34× faster |
| cumsum | 1,024 elements | 4,701.5 | 1,083.5 | 4.34× faster |
| array split | 1,024 elements | 4,417.0 | 1,016.0 | 4.35× faster |
| repeat | 3 elements | 618.5 | 142.0 | 4.36× faster |
| linspace: endpoint=False | 512 samples | 2,810.1 | 645.0 | 4.36× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 300.0 | 4.37× faster |
| split | 1,024 elements | 5,091.0 | 1,162.5 | 4.38× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 180.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 190.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: prod | 512 × 3, float64 | 4,320.1 | 970.0 | 4.45× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,450.5 | 550.0 | 4.46× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,450.1 | 995.0 | 4.47× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,060.0 | 460.0 | 4.48× faster |
| clip | 1,024 elements | 1,606.9 | 357.9 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| meshgrid | two 3-element vectors | 7,217.5 | 1,600.5 | 4.51× faster |
| Array protocol: iter | 1,024 int64 elements | 22,213.1 | 4,912.4 | 4.52× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 1,030.0 | 4.55× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,650.0 | 800.0 | 4.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 800.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| indices | 32 × 32 | 2,609.5 | 570.0 | 4.58× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,345.1 | 3,340.0 | 4.59× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,750.1 | 380.0 | 4.61× faster |
| array split | 3 elements | 3,911.5 | 848.0 | 4.61× faster |
| 3D vector dot product | pre-existing rows | 355.9 | 77.0 | 4.62× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,725.1 | 1,020.0 | 4.63× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,825.2 | 5,995.0 | 4.64× faster |
| around | 1,024 elements | 918.0 | 197.5 | 4.65× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,556.5 | 333.5 | 4.67× faster |
| distance | 1,024 elements | 1,724.3 | 368.8 | 4.68× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 160.0 | 4.69× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,760.0 | 375.0 | 4.69× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,005.1 | 1,490.0 | 4.70× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,460.0 | 520.0 | 4.73× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,985.0 | 630.0 | 4.74× faster |
| round | 1,024 elements | 832.4 | 175.6 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| operator.matmul | 3 elements | 450.0 | 94.5 | 4.76× faster |
| interp | 1,024 elements | 3,372.0 | 708.0 | 4.76× faster |
| Output reuse: stack | 512 × 3, float64 | 5,060.0 | 1,060.0 | 4.77× faster |
| interp.unordered | 3 elements | 570.5 | 119.5 | 4.77× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 2,300.0 | 4.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,700.0 | 1,400.0 | 4.79× faster |
| zeros like: dtype=int | 512 elements | 960.0 | 200.0 | 4.80× faster |
| zeros like: dtype=float | 512 elements | 960.0 | 200.0 | 4.80× faster |
| vecdot | 1,024 elements | 892.5 | 185.5 | 4.81× faster |
| dot | 3 elements | 352.2 | 73.2 | 4.81× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,310.0 | 480.0 | 4.81× faster |
| amax | 1,024 elements | 1,013.6 | 210.3 | 4.82× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.5 | 2,300.5 | 4.83× faster |
| interp | 3 elements | 565.0 | 117.0 | 4.83× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,840.0 | 380.0 | 4.84× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,265.2 | 5,615.0 | 4.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D vector dot product | pre-existing rows | 370.1 | 75.9 | 4.88× faster |
| dot | 1,024 elements | 783.8 | 160.5 | 4.88× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,985.1 | 1,020.0 | 4.89× faster |
| argwhere | 1,024 elements | 3,618.6 | 738.0 | 4.90× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,360.0 | 480.0 | 4.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.5 | 1,200.0 | 4.92× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 750.0 | 4.93× faster |
| prod | 1,024 elements | 2,333.5 | 473.0 | 4.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 1,900.0 | 4.95× faster |
| hypot | 1,024 elements | 4,628.8 | 933.0 | 4.96× faster |
| operator.matmul | 1,024 elements | 876.0 | 176.0 | 4.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,050.1 | 1,810.0 | 5.00× faster |
| 2D vector cross product | pre-existing rows | 358.0 | 71.5 | 5.01× faster |
| split | 3 elements | 4,703.5 | 935.0 | 5.03× faster |
| array | 1,024 elements | 19,358.3 | 3,845.6 | 5.03× faster |
| bincount | 1,024 elements | 1,356.5 | 269.0 | 5.04× faster |
| Array method: mean | 1,024 elements | 1,610.0 | 318.0 | 5.06× faster |
| squared length | 3 elements | 375.7 | 74.0 | 5.08× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,228.7 | 6,928.5 | 5.08× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,255.0 | 640.0 | 5.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| Output reuse: take | 512 × 3, float64 | 2,215.0 | 430.0 | 5.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| flatnonzero | 1,024 elements | 2,808.5 | 543.5 | 5.17× faster |
| amin | 1,024 elements | 1,009.2 | 195.0 | 5.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 750.0 | 5.20× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.1 | 200.0 | 5.20× faster |
| inner | 1,024 elements | 928.5 | 178.5 | 5.20× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,550.1 | 490.0 | 5.20× faster |
| 2D vector squared length | pre-existing rows | 377.1 | 72.4 | 5.21× faster |
| Output reuse: logical xor | 8 × 3, float64 | 990.0 | 190.0 | 5.21× faster |
| take | 3 elements | 690.0 | 132.0 | 5.23× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,780.0 | 340.0 | 5.24× faster |
| inner | 3 elements | 482.0 | 92.0 | 5.24× faster |
| squared length | 1,024 elements | 857.5 | 163.0 | 5.26× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,300.0 | 5.26× faster |
| nonzero | 1,024 elements | 2,471.0 | 469.0 | 5.27× faster |
| Output reuse: sum | 8 × 3, float64 | 1,320.0 | 250.0 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,270.0 | 240.0 | 5.29× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,010.1 | 190.0 | 5.32× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 2,200.0 | 5.32× faster |
| Output reuse: prod | 8 × 3, float64 | 1,250.0 | 235.0 | 5.32× faster |
| linalg.det | 32 × 32 | 6,535.6 | 1,226.0 | 5.33× faster |
| determinant | 32 × 32 | 6,252.8 | 1,170.6 | 5.34× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,985.0 | 930.0 | 5.36× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,240.0 | 230.0 | 5.39× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,620.0 | 300.0 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| Array method: mean | 3 elements | 1,387.0 | 255.5 | 5.43× faster |
| Arguments: unique options | 512 elements | 16,535.1 | 3,040.0 | 5.44× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,725.0 | 500.0 | 5.45× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 7,074.0 | 1,290.0 | 5.48× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 155.0 | 5.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| 3D vector squared length | pre-existing rows | 384.1 | 69.8 | 5.50× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 250.0 | 5.52× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,725.0 | 312.5 | 5.52× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 37,048.3 | 6,694.0 | 5.53× faster |
| hstack | 3 elements | 911.7 | 164.2 | 5.55× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,060.0 | 190.0 | 5.58× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,710.0 | 1,202.5 | 5.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,550.0 | 1,700.0 | 5.62× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,685.1 | 2,970.0 | 5.62× faster |
| diagflat | 32 elements | 2,543.0 | 452.0 | 5.63× faster |
| argmin | 1,024 elements | 1,080.0 | 191.0 | 5.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,550.0 | 800.0 | 5.69× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 700.0 | 5.71× faster |
| Array protocol: contains | 1,024 int64 elements | 1,237.1 | 215.1 | 5.75× faster |
| ones | 3 elements | 544.6 | 94.6 | 5.76× faster |
| Output reuse: amin | 8 × 3, float64 | 1,395.0 | 240.0 | 5.81× faster |
| Output reuse: all | 8 × 3, float64 | 1,310.0 | 225.0 | 5.82× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 180.0 | 5.83× faster |
| Output reuse: take | 8 × 3, float64 | 1,110.0 | 190.0 | 5.84× faster |
| Output reuse: amin | 512 × 3, float64 | 8,500.0 | 1,450.1 | 5.86× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.1 | 290.0 | 5.86× faster |
| isclose | 1,024 elements | 10,703.6 | 1,824.0 | 5.87× faster |
| Output reuse: any | 8 × 3, float64 | 1,350.0 | 230.0 | 5.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,000.0 | 340.0 | 5.88× faster |
| ravel multi index | 1,024 elements | 3,778.5 | 641.5 | 5.89× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,065.0 | 180.0 | 5.92× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,335.0 | 1,740.0 | 5.94× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 480.0 | 5.96× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,745.1 | 460.0 | 5.97× faster |
| argmax | 3 elements | 777.5 | 130.0 | 5.98× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,354.2 | 4,738.0 | 5.98× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,060.1 | 1,680.0 | 5.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 750.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,700.0 | 450.0 | 6.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,440.0 | 240.0 | 6.00× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,450.0 | 240.0 | 6.04× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,270.0 | 210.0 | 6.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,550.0 | 1,900.0 | 6.08× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,233.5 | 201.5 | 6.12× faster |
| random.uniform | 3 elements | 1,121.0 | 183.0 | 6.13× faster |
| argmin | 3 elements | 787.5 | 128.5 | 6.13× faster |
| unique: return index | 8 elements | 2,760.1 | 450.0 | 6.13× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,800.0 | 6.17× faster |
| linspace | 1,024 elements | 3,139.6 | 508.3 | 6.18× faster |
| zeros like | 1,024 elements | 917.1 | 148.4 | 6.18× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 1,900.0 | 6.21× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,505.1 | 880.0 | 6.26× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,370.1 | 1,330.0 | 6.29× faster |
| around | 3 elements | 739.5 | 117.5 | 6.29× faster |
| outer | 3 elements | 1,080.5 | 171.0 | 6.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,800.0 | 6.33× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,720.2 | 4,050.0 | 6.35× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,060.0 | 480.0 | 6.38× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,129.0 | 176.0 | 6.41× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 1,900.0 | 6.42× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,280.0 | 1,130.0 | 6.44× faster |
| linspace: dtype=int64 | 8 samples | 3,295.0 | 510.0 | 6.46× faster |
| sum | 1,024 elements | 1,117.2 | 172.7 | 6.47× faster |
| linspace: dtype=float64 | 8 samples | 2,855.0 | 440.0 | 6.49× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,390.1 | 2,370.0 | 6.49× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,330.0 | 1,120.0 | 6.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,100.0 | 6.55× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.5 | 1,100.0 | 6.55× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,055.0 | 160.0 | 6.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.5 | 1,800.0 | 6.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,300.0 | 1,100.0 | 6.64× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,800.0 | 270.0 | 6.67× faster |
| ones like | 3 elements | 790.0 | 118.5 | 6.67× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 11,955.1 | 1,780.0 | 6.72× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,680.1 | 3,785.0 | 6.78× faster |
| ptp | 3 elements | 1,432.0 | 211.0 | 6.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 1,100.0 | 6.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,500.0 | 1,100.0 | 6.82× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,600.0 | 1,700.0 | 6.82× faster |
| diagflat | 3 elements | 2,389.5 | 350.0 | 6.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| searchsorted | 3 elements | 668.0 | 97.5 | 6.85× faster |
| zeros like | 3 elements | 669.8 | 97.5 | 6.87× faster |
| argsort | 3 elements, non-monotonic | 911.0 | 132.5 | 6.88× faster |
| linspace: retstep=True | 8 samples | 2,620.0 | 380.0 | 6.89× faster |
| round | 3 elements | 670.4 | 97.1 | 6.90× faster |
| linspace: endpoint=False | 8 samples | 2,440.0 | 350.0 | 6.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| linspace: dtype=bool | 8 samples | 3,080.0 | 440.0 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,700.5 | 1,100.0 | 7.00× faster |
| tile | 1,024 elements | 2,243.5 | 320.0 | 7.01× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,693.5 | 240.0 | 7.06× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,050.5 | 1,700.0 | 7.09× faster |
| interp.unordered | 1,024 elements | 43,255.8 | 6,092.5 | 7.10× faster |
| cumsum | 3 elements | 1,060.0 | 149.0 | 7.11× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,295.0 | 180.0 | 7.19× faster |
| allclose | 1,024 elements | 11,867.6 | 1,643.5 | 7.22× faster |
| isneginf | 3 elements | 837.0 | 115.5 | 7.25× faster |
| Arguments: interp period | 8 elements | 5,765.1 | 795.0 | 7.25× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,820.0 | 250.0 | 7.28× faster |
| prod | 3 elements | 998.5 | 137.0 | 7.29× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,310.0 | 450.0 | 7.36× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,400.1 | 190.0 | 7.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,337.5 | 179.5 | 7.45× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,600.0 | 7.50× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,149.0 | 152.5 | 7.53× faster |
| any | 3 elements | 1,352.5 | 179.0 | 7.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,850.0 | 900.0 | 7.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,865.2 | 3,620.0 | 7.70× faster |
| cumprod | 3 elements | 969.6 | 125.9 | 7.70× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,005.2 | 3,490.0 | 7.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,810.1 | 3,590.1 | 7.75× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,404.0 | 181.0 | 7.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,190.2 | 3,480.0 | 7.81× faster |
| 3D vector squared distance | pre-existing rows | 598.6 | 76.6 | 7.81× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,360.2 | 3,460.0 | 7.91× faster |
| indices | 2 × 2 | 1,671.0 | 210.5 | 7.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 900.0 | 8.00× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,670.1 | 3,450.0 | 8.02× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,872.0 | 232.0 | 8.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 900.0 | 8.11× faster |
| amax | 3 elements | 937.2 | 114.8 | 8.16× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 500.0 | 8.20× faster |
| 2D vector squared distance | pre-existing rows | 630.9 | 76.6 | 8.24× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,900.0 | 230.0 | 8.26× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,910.0 | 230.0 | 8.30× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 220.0 | 8.32× faster |
| squared distance | 3 elements | 605.1 | 72.5 | 8.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| mean | 1,024 elements | 1,969.5 | 232.0 | 8.49× faster |
| any | 1,024 elements | 1,482.0 | 174.5 | 8.49× faster |
| sum | 3 elements | 936.7 | 109.3 | 8.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| interp.periodic | 3 elements | 5,658.5 | 640.5 | 8.83× faster |
| amin | 3 elements | 944.5 | 106.9 | 8.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,370.1 | 1,510.0 | 8.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,200.0 | 700.0 | 8.86× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,599.0 | 178.5 | 8.96× faster |
| 2D vector length (norm) | pre-existing rows | 744.7 | 82.8 | 8.99× faster |
| roll | 1,024 elements | 4,854.0 | 539.5 | 9.00× faster |
| isposinf | 3 elements | 1,031.0 | 114.5 | 9.00× faster |
| 3D vector distance | pre-existing rows | 1,017.4 | 112.9 | 9.01× faster |
| cross | 1,024 × 3 | 16,207.3 | 1,798.1 | 9.01× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 700.0 | 9.07× faster |
| clip | 3 elements | 1,312.3 | 142.5 | 9.21× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,496.5 | 162.5 | 9.21× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,850.0 | 200.0 | 9.25× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.1 | 250.0 | 9.36× faster |
| 3D vector length (norm) | pre-existing rows | 742.3 | 79.2 | 9.37× faster |
| Output reuse: any | 512 × 3, float64 | 4,900.0 | 520.0 | 9.42× faster |
| var | 1,024 elements | 5,690.0 | 603.5 | 9.43× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,360.0 | 250.0 | 9.44× faster |
| Output reuse: mean | 8 × 3, float64 | 2,365.0 | 250.0 | 9.46× faster |
| std | 1,024 elements | 6,125.0 | 644.0 | 9.51× faster |
| sin | 1,024 elements | 3,907.0 | 408.4 | 9.57× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,640.0 | 170.0 | 9.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| 2D vector distance | pre-existing rows | 1,014.2 | 103.1 | 9.84× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 700.0 | 9.86× faster |
| fabs | 1,024 elements | 2,219.0 | 225.0 | 9.86× faster |
| distance | 3 elements | 1,021.6 | 103.1 | 9.91× faster |
| linalg.norm | 3 elements | 784.8 | 79.1 | 9.92× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,171.5 | 622.0 | 9.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 600.0 | 10.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,440.1 | 830.0 | 10.17× faster |
| all | 3 elements | 1,154.3 | 112.5 | 10.26× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,569.5 | 250.0 | 10.28× faster |
| cos | 1,024 elements | 4,195.0 | 405.4 | 10.35× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,250.0 | 600.0 | 10.42× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,681.6 | 1,878.0 | 10.48× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,350.0 | 600.0 | 10.58× faster |
| tan | 1,024 elements | 4,735.4 | 438.5 | 10.80× faster |
| mean | 3 elements | 1,835.0 | 167.0 | 10.99× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.0 | 180.0 | 11.11× faster |
| Output reuse: var | 8 × 3, float64 | 5,345.0 | 480.0 | 11.14× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,795.0 | 250.0 | 11.18× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,854.0 | 164.0 | 11.30× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.5 | 600.0 | 11.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 270.0 | 11.37× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,838.1 | 1,656.0 | 11.38× faster |
| linalg.det | 3 × 3 | 1,478.2 | 129.2 | 11.44× faster |
| linspace | 3 elements | 2,448.2 | 212.6 | 11.52× faster |
| determinant | 3 × 3 | 1,498.8 | 129.5 | 11.57× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,772.5 | 152.0 | 11.66× faster |
| Output reuse: std | 8 × 3, float64 | 5,890.0 | 505.0 | 11.66× faster |
| random.randint | 3 elements | 2,775.0 | 236.5 | 11.73× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,100.0 | 600.0 | 11.83× faster |
| Output reuse: all | 512 × 3, float64 | 5,820.1 | 480.0 | 12.13× faster |
| Arguments: unique equal nan | 8 elements | 4,985.1 | 410.0 | 12.16× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 94,168.6 | 7,726.1 | 12.19× faster |
| nansum | 1,024 elements, finite/NaN | 4,649.0 | 379.5 | 12.25× faster |
| unique: return counts | 8 elements | 5,060.0 | 410.0 | 12.34× faster |
| normalize | 3 elements | 1,144.7 | 91.9 | 12.46× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,190.0 | 970.0 | 12.57× faster |
| argwhere | 3 elements | 1,524.3 | 120.6 | 12.64× faster |
| 2D vector normalization | pre-existing rows | 1,179.7 | 90.1 | 13.09× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,964.0 | 150.0 | 13.09× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,285.2 | 2,150.0 | 13.16× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,670.2 | 580.0 | 13.22× faster |
| roll | 3 elements | 4,437.5 | 332.0 | 13.37× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,800.1 | 580.0 | 13.45× faster |
| 3D vector normalization | pre-existing rows | 1,255.2 | 92.5 | 13.57× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,835.2 | 2,230.1 | 13.83× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,570.2 | 1,960.1 | 14.07× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,645.2 | 1,955.0 | 14.14× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,400.1 | 380.0 | 14.21× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,975.2 | 2,160.0 | 14.34× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,055.0 | 630.0 | 14.37× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 57,087.4 | 3,941.5 | 14.48× faster |
| Array protocol: contains | 3 int64 elements | 1,008.4 | 69.6 | 14.49× faster |
| tile | 3 elements | 2,026.0 | 139.5 | 14.52× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,020.2 | 1,920.0 | 14.59× faster |
| Arguments: var correction | 8 × 3, float64 | 5,400.0 | 370.0 | 14.59× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,145.2 | 1,920.0 | 14.66× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,235.2 | 2,120.1 | 14.73× faster |
| Arguments: std correction | 8 × 3, float64 | 5,680.1 | 380.0 | 14.95× faster |
| Arguments: unique options | 8 elements | 8,675.2 | 580.0 | 14.96× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,715.1 | 380.0 | 15.04× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,620.1 | 370.0 | 15.19× faster |
| nanmax | 3 elements, finite/NaN | 1,688.0 | 110.5 | 15.28× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,350.1 | 340.0 | 15.74× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,894.5 | 166.5 | 17.38× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,200.1 | 920.0 | 17.61× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,655.2 | 1,450.0 | 17.69× faster |
| unique | 1,024 elements | 8,237.6 | 463.8 | 17.76× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,755.2 | 1,450.0 | 17.76× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,766.0 | 210.5 | 17.89× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,700.2 | 1,485.0 | 17.98× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,487.6 | 1,210.5 | 18.58× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,717.0 | 198.5 | 18.73× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,905.1 | 1,490.0 | 18.73× faster |
| nanmin | 3 elements, finite/NaN | 2,093.5 | 111.0 | 18.86× faster |
| nansum | 3 elements, finite/NaN | 2,499.0 | 124.5 | 20.07× faster |
| unique | 3 elements | 5,000.0 | 242.4 | 20.63× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,610.3 | 720.0 | 27.24× faster |
| unique: axis=0, return index | 8 × 2 | 16,065.1 | 520.0 | 30.89× faster |
| unique: axis=0, return counts | 512 × 2 | 133,920.9 | 4,310.1 | 31.07× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,855.2 | 690.0 | 31.67× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 146,946.0 | 4,570.0 | 32.15× faster |
| std | 3 elements | 5,090.0 | 157.0 | 32.42× faster |
| unique: axis=0, return index | 512 × 2 | 139,575.9 | 4,090.1 | 34.13× faster |
| isclose | 3 elements | 9,199.6 | 268.0 | 34.33× faster |
| unique: axis=0, return counts | 8 × 2 | 18,255.1 | 530.0 | 34.44× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 196,951.3 | 5,100.0 | 38.62× faster |
| var | 3 elements | 4,884.5 | 117.5 | 41.57× faster |
| allclose | 3 elements | 9,579.6 | 149.5 | 64.08× faster |
| 3D vector cross product | pre-existing rows | 10,860.1 | 95.8 | 113.36× faster |
| cross | 3 elements | 11,047.2 | 95.7 | 115.44× faster |
| Array protocol: repr | 3 int64 elements | 12,889.1 | 106.5 | 121.02× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,028.6 | 169.0 | 124.43× faster |
| coplanar | 4 points | 13,533.1 | 50.0 | 270.66× faster |
| coplanar | 1,024 points | 735,216.1 | 975.0 | 754.07× faster |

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
