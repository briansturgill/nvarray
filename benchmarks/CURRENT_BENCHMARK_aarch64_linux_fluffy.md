# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-16 20:07 MST on **fluffy**

**4406 benchmark measurements** · **2203 NumPy comparisons**

nvarray faster than NumPy: **2179/2203**
Median nvarray vs NumPy: **2.75× faster** · Average nvarray vs NumPy: **4.38× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 358.5 | 579.5 | 1.62× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 393.5 | 555.5 | 1.41× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 390.0 | 542.5 | 1.39× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 10,923.5 | 14,628.5 | 1.34× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 428.0 | 562.5 | 1.31× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,110.5 | 6,592.5 | 1.29× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,144.5 | 6,558.5 | 1.27× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 545.5 | 658.0 | 1.21× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 331.0 | 398.5 | 1.20× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 329.0 | 396.0 | 1.20× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 330.5 | 396.5 | 1.20× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 335.5 | 391.0 | 1.17× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 344.5 | 390.0 | 1.13× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 342.0 | 375.0 | 1.10× slower |
| Output reuse: sin **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 1,164.0 | 1,246.5 | 1.07× slower |
| Output reuse: sin **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 222,133.2 | 232,134.2 | 1.05× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 54.3 | 56.6 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 69.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 69.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.0 | 68.0 | 1.03× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,023.0 | 5,122.0 | 1.02× slower |
| Array protocol: len | 3 int64 elements | 56.3 | 56.3 | same speed |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| ascontiguousarray | 3 elements | 67.0 | 67.0 | same speed |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,675.5 | 5,673.0 | 1.00× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,721.0 | 5,706.5 | 1.00× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,765.0 | 5,736.5 | 1.00× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,660.5 | 8,610.5 | 1.01× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,761.0 | 10,685.0 | 1.01× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 9,153.0 | 9,081.5 | 1.01× faster |
| Column-major output: add | 128 × 256, float64, transposed | 9,323.5 | 9,206.5 | 1.01× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,802.0 | 5,670.5 | 1.02× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,826.0 | 5,691.5 | 1.02× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,401.0 | 6,239.5 | 1.03× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,687.5 | 3,594.0 | 1.03× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,679.5 | 8,397.0 | 1.03× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,371.5 | 6,153.5 | 1.04× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,804.0 | 8,501.5 | 1.04× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,371.5 | 6,151.0 | 1.04× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,673.0 | 8,367.5 | 1.04× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,679.0 | 8,368.5 | 1.04× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,391.0 | 6,141.5 | 1.04× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,427.5 | 6,172.5 | 1.04× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,389.5 | 6,134.5 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,338.7 | 83,329.7 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,029.1 | 68,635.6 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 228.2 | 216.5 | 1.05× faster |
| Array method: tolist | 3 elements | 130.5 | 123.7 | 1.05× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 9,121.5 | 8,619.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,393.0 | 15,459.0 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,726.0 | 3,398.5 | 1.10× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,606.6 | 52,289.6 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,671.1 | 64,132.6 | 1.12× faster |
| Array method: tobytes | 3 elements | 97.8 | 87.4 | 1.12× faster |
| Array method: transpose | 3 elements | 187.5 | 165.5 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 221.0 | 194.5 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,735.0 | 10,143.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,275.6 | 1,081.9 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 268.5 | 227.7 | 1.18× faster |
| Array method: reshape | 1,024 elements | 176.9 | 149.5 | 1.18× faster |
| Array method: transpose | 1,024 elements | 188.5 | 157.0 | 1.20× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,970.5 | 4,122.5 | 1.21× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,960.5 | 4,105.5 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.5 | 118.5 | 1.21× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 650.0 | 1.22× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,538.0 | 10,101.0 | 1.24× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,721.5 | 6,010.0 | 1.28× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,357.0 | 5,719.0 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,390.7 | 1,077.6 | 1.29× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 120.8 | 92.2 | 1.31× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 50,042.4 | 38,165.0 | 1.31× faster |
| zeros | 1,024 elements | 212.4 | 161.8 | 1.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,085.1 | 9,890.0 | 1.32× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 329,052.5 | 246,937.9 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Array method: ravel | 3 elements | 123.4 | 91.8 | 1.34× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 367.0 | 273.0 | 1.34× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,781.0 | 3,551.5 | 1.35× faster |
| Column-major output: add | 16 × 8, float64, transposed | 370.0 | 274.5 | 1.35× faster |
| Array method: reshape | 3 elements | 178.4 | 132.0 | 1.35× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 347.5 | 257.0 | 1.35× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,199.5 | 6,037.0 | 1.36× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,831.0 | 3,537.5 | 1.37× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,798.5 | 3,498.5 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,250.0 | 900.0 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,250.0 | 900.0 | 1.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,810.0 | 9,930.0 | 1.39× faster |
| empty | 1,024 elements | 141.2 | 101.2 | 1.40× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,230.5 | 1,595.5 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 341.5 | 243.0 | 1.41× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 453,699.5 | 322,788.6 | 1.41× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 361.5 | 257.0 | 1.41× faster |
| nvarray | 1,024 elements | 202.2 | 143.2 | 1.41× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 386.5 | 273.5 | 1.41× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 340.5 | 240.5 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 850.0 | 600.0 | 1.42× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,047.0 | 1,437.0 | 1.42× faster |
| Column-major output: less | 16 × 8, float64, transposed | 344.5 | 241.5 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 700.0 | 1.43× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 347.0 | 242.5 | 1.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,295.0 | 9,290.1 | 1.43× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 343.5 | 239.5 | 1.43× faster |
| Column-major output: add | 16 × 8, int64, transposed | 355.0 | 246.5 | 1.44× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 369,950.6 | 255,849.2 | 1.45× faster |
| sqrt | 1,024 elements | 578.1 | 397.8 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 550.0 | 1.45× faster |
| random.seed | seed value | 1,384.0 | 951.0 | 1.46× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 295.0 | 1.46× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,151.5 | 10,392.5 | 1.46× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 11,151.5 | 7,637.5 | 1.46× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,512.5 | 3,738.5 | 1.47× faster |
| nvarray | 3 elements | 129.1 | 87.0 | 1.48× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 355.5 | 238.5 | 1.49× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 361.5 | 242.5 | 1.49× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 361.0 | 241.5 | 1.49× faster |
| zeros | 3 elements | 130.9 | 87.3 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,310.0 | 1.50× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 482.0 | 317.5 | 1.52× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,009.0 | 3,278.0 | 1.53× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 488,890.9 | 319,509.6 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,152.2 | 2,057.8 | 1.53× faster |
| sqrt out | 512 elements | 470.0 | 305.0 | 1.54× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 9,600.0 | 1.54× faster |
| greater | 1,024 elements | 406.6 | 263.7 | 1.54× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,625.5 | 1,053.0 | 1.54× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,477.0 | 10,009.0 | 1.55× faster |
| random.rand | 1,024 elements | 3,788.5 | 2,447.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 409.7 | 263.3 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| float64 | scalar 1,024 | 125.0 | 80.0 | 1.56× faster |
| squared length | 16,384 values, stepped bool | 5,108.0 | 3,266.5 | 1.56× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| empty | 3 elements | 128.5 | 81.6 | 1.57× faster |
| float64 | scalar 3 | 127.0 | 80.5 | 1.58× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,066.0 | 3,835.0 | 1.58× faster |
| iterable | 1,024 elements | 110.0 | 69.5 | 1.58× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| arctan | 1,024 elements | 3,477.5 | 2,196.0 | 1.58× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.0 | 3,680.0 | 1.58× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,830.1 | 3,680.0 | 1.58× faster |
| integer greater equal | 1,024 elements, int64 | 397.4 | 249.5 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 398.7 | 250.3 | 1.59× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 830.5 | 520.5 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 401.2 | 251.4 | 1.60× faster |
| iterable | 3 elements | 111.0 | 69.5 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 400.0 | 1.60× faster |
| integer multiply | 1,024 elements, int64 | 638.5 | 397.4 | 1.61× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| greater equal | 1,024 elements | 404.6 | 250.0 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 550.0 | 1.64× faster |
| Array method: all | 1,024 elements | 840.0 | 513.1 | 1.64× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,457.2 | 1,495.5 | 1.64× faster |
| trunc | 3 elements | 237.0 | 144.0 | 1.65× faster |
| integer operator.less | 1,024 elements, int64 | 411.6 | 249.5 | 1.65× faster |
| integer less | 1,024 elements, int64 | 414.7 | 251.2 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 5,600.0 | 1.65× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,671.5 | 14,916.0 | 1.65× faster |
| Array method: flatten | 1,024 elements | 327.7 | 197.9 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| multiply | 1,024 elements | 468.1 | 281.6 | 1.66× faster |
| floor divide | 1,024 elements | 4,906.2 | 2,949.9 | 1.66× faster |
| Output reuse: maximum | 512 × 3, float64 | 865.0 | 520.0 | 1.66× faster |
| fabs | 3 elements | 239.0 | 143.5 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 599.9 | 1.67× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 872.0 | 523.0 | 1.67× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,285.0 | 770.0 | 1.67× faster |
| less | 1,024 elements | 446.1 | 266.9 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 422.7 | 252.2 | 1.68× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| integer operator.equal | 1,024 elements, int64 | 419.0 | 249.6 | 1.68× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,477.5 | 2,071.0 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| array | 3 elements | 218.2 | 129.6 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,596.0 | 7,457.0 | 1.69× faster |
| integer subtract | 1,024 elements, int64 | 490.7 | 290.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Array method: copy | 1,024 elements | 320.6 | 189.3 | 1.69× faster |
| integer operator.greater | 1,024 elements, int64 | 421.6 | 248.8 | 1.69× faster |
| integer operator.multiply | 1,024 elements, int64 | 629.5 | 371.3 | 1.70× faster |
| radians | 3 elements | 214.6 | 126.5 | 1.70× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,503.0 | 7,953.5 | 1.70× faster |
| isnan | 1,024 elements | 394.0 | 231.5 | 1.70× faster |
| less equal | 1,024 elements | 423.1 | 248.5 | 1.70× faster |
| arcsinh | 1,024 elements | 6,949.0 | 4,073.5 | 1.71× faster |
| arcsinh | 3 elements | 250.0 | 146.5 | 1.71× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,390.0 | 1.71× faster |
| equal | 1,024 elements | 427.4 | 249.7 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: trunc | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| integer operator.greater equal | 1,024 elements, int64 | 428.3 | 248.5 | 1.72× faster |
| operator.xor | 1,024 elements | 485.1 | 281.2 | 1.73× faster |
| deg2rad | 3 elements | 225.1 | 130.4 | 1.73× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 410.0 | 1.73× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 485.0 | 280.0 | 1.73× faster |
| fromiter | 3 elements | 429.0 | 247.5 | 1.73× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 481.8 | 277.9 | 1.73× faster |
| integer operator.subtract | 1,024 elements, int64 | 498.5 | 287.2 | 1.74× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,965.0 | 13,206.5 | 1.74× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| remainder | 3 elements | 250.5 | 143.9 | 1.74× faster |
| ndim | 3 elements | 159.5 | 91.5 | 1.74× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 492,939.4 | 281,701.2 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| ndim | 1,024 elements | 159.5 | 91.0 | 1.75× faster |
| bitwise xor | 1,024 elements | 492.1 | 280.4 | 1.75× faster |
| mod | 3 elements | 251.7 | 143.1 | 1.76× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 460.0 | 1.76× faster |
| isinf | 1,024 elements | 396.5 | 225.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 5,970.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,200.0 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,250.0 | 1.77× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 175.0 | 1.77× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 220.0 | 1.77× faster |
| Arguments: empty like shape | 512 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 530.0 | 1.77× faster |
| bitwise and | 1,024 elements | 497.1 | 279.8 | 1.78× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| Arguments: tobytes order | 8 × 3, float64 | 285.0 | 160.0 | 1.78× faster |
| concatenate | 3 elements | 379.5 | 213.0 | 1.78× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| sinh | 3 elements | 255.0 | 143.0 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 500.3 | 279.8 | 1.79× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 753.0 | 421.0 | 1.79× faster |
| count nonzero | 16,384 values, packed bool | 816.5 | 455.0 | 1.79× faster |
| Array method: copy | 3 elements | 171.4 | 95.5 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,400.0 | 1.80× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 320.0 | 1.80× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,565.0 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,290.3 | 2,385.4 | 1.80× faster |
| empty like | 3 elements | 206.0 | 114.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.5 | 500.0 | 1.80× faster |
| divide | 1,024 elements | 454.0 | 251.4 | 1.81× faster |
| not equal | 1,024 elements | 470.9 | 260.2 | 1.81× faster |
| true divide | 3 elements | 239.9 | 132.5 | 1.81× faster |
| exp | 1,024 elements | 3,187.0 | 1,760.0 | 1.81× faster |
| logical and | 1,024 elements | 788.6 | 435.1 | 1.81× faster |
| degrees | 3 elements | 216.3 | 119.2 | 1.81× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| logical or | 1,024 elements | 785.6 | 432.0 | 1.82× faster |
| Array method: flatten | 3 elements | 175.1 | 96.1 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,070.0 | 1,130.0 | 1.83× faster |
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
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 599.9 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 599.9 | 1.83× faster |
| bitwise or | 1,024 elements | 516.0 | 281.0 | 1.84× faster |
| true divide | 1,024 elements | 484.7 | 263.0 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| concatenate | 1,024 elements | 731.5 | 396.0 | 1.85× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,295.0 | 700.0 | 1.85× faster |
| log1p | 3 elements | 247.0 | 133.5 | 1.85× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,145.5 | 4,398.0 | 1.85× faster |
| log10 | 3 elements | 244.5 | 132.0 | 1.85× faster |
| Output reuse: square | 8 × 3, float64 | 315.0 | 170.0 | 1.85× faster |
| integer not equal | 1,024 elements, int64 | 467.6 | 252.2 | 1.85× faster |
| integer operator.not equal | 1,024 elements, int64 | 460.2 | 247.8 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| divide | 3 elements | 236.6 | 127.3 | 1.86× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 725.0 | 390.0 | 1.86× faster |
| Arguments: fromiter count | 8 Python integers | 615.0 | 330.0 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.5 | 5,100.0 | 1.87× faster |
| arctan | 3 elements | 237.0 | 126.5 | 1.87× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| random.uniform | 1,024 elements | 4,763.0 | 2,539.0 | 1.88× faster |
| isclose | 128 × 128, strided float64, broadcast column | 47,564.9 | 25,339.5 | 1.88× faster |
| Output reuse: cos | 8 × 3, float64 | 395.0 | 210.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,300.5 | 1,221.5 | 1.88× faster |
| frombuffer.writable | 3 elements | 184.5 | 97.5 | 1.89× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,340.0 | 3,870.1 | 1.90× faster |
| Output reuse: clip | 512 × 3, float64 | 1,840.0 | 970.0 | 1.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,700.0 | 5,100.0 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| integer subtract | 3 elements, int64 | 246.0 | 129.2 | 1.90× faster |
| integer multiply | 3 elements, int64 | 244.9 | 128.6 | 1.90× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 400.0 | 210.0 | 1.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| frombuffer.writable | 1,024 elements | 185.0 | 97.0 | 1.91× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 980.0 | 1.91× faster |
| rad2deg | 3 elements | 229.5 | 120.2 | 1.91× faster |
| arcsin | 3 elements | 246.5 | 129.0 | 1.91× faster |
| expm1 | 3 elements | 247.0 | 129.0 | 1.91× faster |
| log2 | 3 elements | 238.5 | 124.5 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,150.0 | 600.0 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,700.0 | 1.93× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,560.0 | 810.0 | 1.93× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| subtract | 1,024 elements | 460.9 | 238.4 | 1.93× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| where(condition): 1d | 8 elements | 310.0 | 160.0 | 1.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 320.0 | 1.94× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 620.0 | 320.0 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 500.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| Output reuse: sign | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| integer minimum | 1,024 elements, int64 | 449.8 | 231.5 | 1.94× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 215.0 | 1.95× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| signbit | 3 elements | 234.5 | 120.0 | 1.95× faster |
| log | 3 elements | 241.5 | 123.5 | 1.96× faster |
| integer add | 3 elements, int64 | 251.1 | 128.4 | 1.96× faster |
| exp | 3 elements | 244.0 | 124.5 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 232.5 | 118.5 | 1.96× faster |
| logical not | 1,024 elements | 670.3 | 341.4 | 1.96× faster |
| integer maximum | 1,024 elements, int64 | 446.9 | 227.6 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| trunc | 1,024 elements | 423.5 | 215.5 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| copy | 3 elements | 297.0 | 150.5 | 1.97× faster |
| floor divide | 3 elements | 262.7 | 133.1 | 1.97× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 395.0 | 200.0 | 1.97× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 395.0 | 200.0 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 8,100.0 | 1.98× faster |
| add | 1,024 elements | 435.2 | 219.2 | 1.99× faster |
| allclose | 128 × 128, strided float64, broadcast column | 51,195.4 | 25,777.0 | 1.99× faster |
| minimum | 1,024 elements | 440.2 | 221.2 | 1.99× faster |
| unique: return counts | 512 elements | 7,100.0 | 3,560.0 | 1.99× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 376.0 | 188.5 | 1.99× faster |
| maximum | 1,024 elements | 448.2 | 224.5 | 2.00× faster |
| log1p | 1,024 elements | 4,975.5 | 2,491.5 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 650.5 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 799.9 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 799.9 | 400.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 999.9 | 500.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 450.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: log | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 155.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,920.0 | 2.00× faster |
| Array method: min | 1,024 elements | 453.5 | 226.1 | 2.01× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,271.5 | 1,625.5 | 2.01× faster |
| fmin | 1,024 elements | 480.5 | 238.5 | 2.01× faster |
| column stack | 1,024 elements | 1,716.0 | 850.5 | 2.02× faster |
| logical xor | 3 elements | 248.4 | 122.6 | 2.03× faster |
| Output reuse: log2 | 8 × 3, float64 | 385.0 | 190.0 | 2.03× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 710.0 | 350.0 | 2.03× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 320.0 | 2.03× faster |
| expm1 | 1,024 elements | 3,915.0 | 1,927.0 | 2.03× faster |
| Array method: max | 1,024 elements | 463.4 | 227.5 | 2.04× faster |
| operator.divmod | 3 elements | 598.3 | 293.7 | 2.04× faster |
| copy | 1,024 elements | 479.0 | 235.0 | 2.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 10,200.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 1,100.0 | 2.05× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 440.0 | 2.05× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 890.0 | 435.0 | 2.05× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 880.0 | 430.0 | 2.05× faster |
| empty like | 1,024 elements | 237.5 | 116.0 | 2.05× faster |
| isinf | 3 elements | 241.0 | 117.5 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 4,006.2 | 1,949.7 | 2.05× faster |
| arctan2 | 3 elements | 261.9 | 127.1 | 2.06× faster |
| negative | 1,024 elements | 397.4 | 192.8 | 2.06× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| logical or | 3 elements | 263.3 | 127.4 | 2.07× faster |
| square | 3 elements | 239.0 | 115.5 | 2.07× faster |
| integer divmod | 3 elements, int64 | 550.1 | 265.8 | 2.07× faster |
| left shift | 3 elements | 242.8 | 117.3 | 2.07× faster |
| fmax | 1,024 elements | 500.0 | 241.5 | 2.07× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,467.0 | 707.0 | 2.07× faster |
| logical and | 3 elements | 249.8 | 120.0 | 2.08× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| isfinite | 3 elements | 244.0 | 117.0 | 2.09× faster |
| isnan | 3 elements | 243.0 | 116.5 | 2.09× faster |
| rint | 3 elements | 241.0 | 115.5 | 2.09× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,640.0 | 2.09× faster |
| size | 1,024 elements | 199.5 | 95.5 | 2.09× faster |
| size | 3 elements | 197.5 | 94.5 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| Array method: astype | 3 elements | 230.1 | 109.8 | 2.10× faster |
| absolute | 1,024 elements | 373.3 | 178.0 | 2.10× faster |
| integer floor divide | 3 elements, int64 | 241.4 | 115.0 | 2.10× faster |
| bitwise and | 3 elements | 250.5 | 119.3 | 2.10× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 395.0 | 2.10× faster |
| bitwise or | 3 elements | 252.1 | 119.9 | 2.10× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 689.0 | 327.5 | 2.10× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 405.5 | 192.5 | 2.11× faster |
| integer not equal | 3 elements, int64 | 242.9 | 115.3 | 2.11× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,750.0 | 5,100.0 | 2.11× faster |
| right shift | 3 elements | 254.7 | 120.7 | 2.11× faster |
| integer add | 1,024 elements, int64 | 475.3 | 225.2 | 2.11× faster |
| isscalar | 3 elements | 530.0 | 251.0 | 2.11× faster |
| integer pow | 3 elements, int64 | 241.5 | 114.2 | 2.11× faster |
| integer power | 3 elements, int64 | 252.6 | 119.4 | 2.12× faster |
| ceil | 1,024 elements | 375.6 | 177.5 | 2.12× faster |
| square | 1,024 elements | 431.5 | 203.5 | 2.12× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 580.0 | 2.12× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 485.0 | 228.5 | 2.12× faster |
| integer minimum | 3 elements, int64 | 241.9 | 113.9 | 2.12× faster |
| isscalar | 1,024 elements | 530.0 | 249.5 | 2.12× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,400.0 | 2.12× faster |
| bitwise xor | 3 elements | 240.9 | 113.2 | 2.13× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 390.0 | 2.13× faster |
| sin | 3 elements | 221.0 | 103.8 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| Output reuse: trunc | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| integer negative | 1,024 elements, int64 | 396.1 | 185.5 | 2.14× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 220.0 | 2.14× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,785.5 | 2,235.0 | 2.14× faster |
| integer operator.add | 3 elements, int64 | 271.4 | 126.4 | 2.15× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 414.0 | 192.5 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 840.0 | 390.0 | 2.15× faster |
| integer less | 3 elements, int64 | 242.9 | 112.6 | 2.16× faster |
| floor | 1,024 elements | 375.4 | 174.0 | 2.16× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| abs | 1,024 elements | 375.2 | 173.6 | 2.16× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 485.0 | 2.16× faster |
| fmin.different | 1,024 elements | 452.5 | 209.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Array method: astype | 1,024 elements | 454.8 | 209.9 | 2.17× faster |
| squared length | 16,384 values, packed bool | 818.0 | 377.5 | 2.17× faster |
| sign | 3 elements | 220.2 | 101.6 | 2.17× faster |
| 3D vector component-wise division | pre-existing rows | 258.3 | 118.9 | 2.17× faster |
| integer less equal | 3 elements, int64 | 244.1 | 112.3 | 2.17× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 440.0 | 202.0 | 2.18× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 280.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 550.0 | 2.18× faster |
| integer greater | 3 elements, int64 | 245.9 | 112.7 | 2.18× faster |
| hypot | 3 elements | 244.6 | 112.0 | 2.18× faster |
| sign | 1,024 elements | 730.9 | 334.2 | 2.19× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,746.0 | 3,541.0 | 2.19× faster |
| integer operator.negative | 1,024 elements, int64 | 411.7 | 188.2 | 2.19× faster |
| operator.right shift | 1,024 elements | 561.4 | 256.6 | 2.19× faster |
| integer equal | 3 elements, int64 | 245.3 | 112.1 | 2.19× faster |
| cos | 3 elements | 218.5 | 99.8 | 2.19× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 260.0 | 2.19× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 21,820.5 | 9,953.0 | 2.19× faster |
| tan | 3 elements | 218.3 | 99.5 | 2.19× faster |
| Output reuse: power | 512 × 3, float64 | 10,685.0 | 4,870.0 | 2.19× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 380.0 | 173.0 | 2.20× faster |
| integer operator.subtract | 3 elements, int64 | 274.5 | 124.9 | 2.20× faster |
| right shift | 1,024 elements | 542.9 | 246.9 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,560.0 | 7,064.0 | 2.20× faster |
| 2D vector component-wise division | pre-existing rows | 260.2 | 118.1 | 2.20× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 240.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,700.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,700.0 | 2.21× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 406.5 | 183.5 | 2.22× faster |
| integer greater equal | 3 elements, int64 | 246.2 | 111.1 | 2.22× faster |
| integer remainder | 3 elements, int64 | 240.0 | 108.2 | 2.22× faster |
| equal | 3 elements | 248.8 | 112.0 | 2.22× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,600.0 | 720.0 | 2.22× faster |
| bitwise not | 3 elements | 213.0 | 95.7 | 2.23× faster |
| bitwise invert | 3 elements | 213.1 | 95.6 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| greater | 3 elements | 250.1 | 112.1 | 2.23× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,108.5 | 945.0 | 2.23× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,410.0 | 1,080.0 | 2.23× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,030.1 | 4,940.1 | 2.23× faster |
| less equal | 3 elements | 262.7 | 117.6 | 2.23× faster |
| rint | 1,024 elements | 448.0 | 200.5 | 2.23× faster |
| arccos | 3 elements | 233.2 | 104.3 | 2.24× faster |
| invert | 3 elements | 214.2 | 95.8 | 2.24× faster |
| atleast 2d | 1,024 elements | 383.5 | 171.5 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| left shift | 1,024 elements | 540.1 | 241.1 | 2.24× faster |
| integer mod | 3 elements, int64 | 242.5 | 108.2 | 2.24× faster |
| not equal | 3 elements | 261.3 | 116.4 | 2.24× faster |
| integer maximum | 3 elements, int64 | 241.5 | 107.5 | 2.25× faster |
| in-place mod | 3 elements | 899.9 | 400.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise or | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place left shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| integer operator.multiply | 3 elements, int64 | 267.0 | 118.5 | 2.25× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 2,750.0 | 2.25× faster |
| copysign | 3 elements | 255.0 | 113.0 | 2.26× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,007.0 | 4,874.5 | 2.26× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.7 | 102.1 | 2.26× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,845.0 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,150.5 | 9,350.5 | 2.26× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| column stack | 3 elements | 1,131.0 | 499.5 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 4,500.0 | 2.27× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 530.0 | 233.5 | 2.27× faster |
| nanmax | 1,024 elements, finite/NaN | 1,857.0 | 818.0 | 2.27× faster |
| isfinite | 1,024 elements | 390.5 | 172.0 | 2.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,900.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 4,700.0 | 2.28× faster |
| minimum | 3 elements | 259.9 | 114.1 | 2.28× faster |
| integer negative | 3 elements, int64 | 220.1 | 96.6 | 2.28× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 14,705.0 | 6,451.0 | 2.28× faster |
| integer abs | 3 elements, int64 | 224.2 | 98.3 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,200.0 | 2.29× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 988.5 | 430.5 | 2.30× faster |
| arcsin | 1,024 elements | 4,156.5 | 1,809.5 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| integer absolute | 3 elements, int64 | 215.4 | 93.6 | 2.30× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,661.0 | 6,802.5 | 2.30× faster |
| signbit | 1,024 elements | 372.0 | 161.5 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,300.0 | 4,900.0 | 2.31× faster |
| less | 3 elements | 261.2 | 113.2 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| operator.left shift | 1,024 elements | 528.6 | 228.9 | 2.31× faster |
| fmin | 3 elements | 264.5 | 114.5 | 2.31× faster |
| atleast 1d | 3 elements | 204.5 | 88.5 | 2.31× faster |
| atleast 1d | 1,024 elements | 204.5 | 88.5 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,550.0 | 670.0 | 2.31× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,065.0 | 460.0 | 2.32× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 863.5 | 372.5 | 2.32× faster |
| 3D vector absolute value | pre-existing rows | 216.6 | 93.2 | 2.32× faster |
| absolute | 3 elements | 221.3 | 95.2 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| 2D vector absolute value | pre-existing rows | 221.3 | 94.9 | 2.33× faster |
| greater equal | 3 elements | 256.1 | 109.8 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 15,116.5 | 6,476.5 | 2.33× faster |
| fmax | 3 elements | 265.0 | 113.5 | 2.33× faster |
| operator.right shift | 3 elements | 266.9 | 114.2 | 2.34× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,315.0 | 990.0 | 2.34× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 738.5 | 315.5 | 2.34× faster |
| reshape | 1,024 elements | 501.0 | 214.0 | 2.34× faster |
| copysign | 1,024 elements | 741.0 | 316.5 | 2.34× faster |
| atleast 2d | 3 elements | 381.0 | 162.5 | 2.34× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,360.0 | 580.0 | 2.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 1,000.0 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,350.5 | 1,000.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| positive | 3 elements | 230.0 | 97.5 | 2.36× faster |
| isclose | 128 × 128, strided int64, broadcast column | 53,885.4 | 22,820.5 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| maximum | 3 elements | 254.1 | 107.5 | 2.36× faster |
| arccos | 1,024 elements | 4,505.5 | 1,906.0 | 2.36× faster |
| vstack | 1,024 elements | 1,685.0 | 711.0 | 2.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,349.5 | 3,100.0 | 2.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| integer positive | 1,024 elements, int64 | 451.3 | 190.0 | 2.38× faster |
| integer operator.add | 1,024 elements, int64 | 527.9 | 222.2 | 2.38× faster |
| integer operator.power | 3 elements, int64 | 262.3 | 110.3 | 2.38× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,008.0 | 423.0 | 2.38× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 465.1 | 195.0 | 2.39× faster |
| operator.divmod | 1,024 elements | 1,908.9 | 799.0 | 2.39× faster |
| logical not | 3 elements | 220.8 | 92.3 | 2.39× faster |
| integer operator.less | 3 elements, int64 | 263.9 | 110.3 | 2.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 850.0 | 355.0 | 2.39× faster |
| operator.floordiv | 3 elements | 288.1 | 120.3 | 2.39× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 430.0 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| abs | 3 elements | 222.5 | 92.7 | 2.40× faster |
| pow | 1,024 elements | 6,805.0 | 2,832.4 | 2.40× faster |
| divmod | 1,024 elements | 5,231.1 | 2,171.4 | 2.41× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.9 | 111.9 | 2.41× faster |
| unravel index | 3 elements | 558.5 | 231.5 | 2.41× faster |
| frombuffer | 1,024 elements | 221.0 | 91.5 | 2.42× faster |
| integer operator.greater equal | 3 elements, int64 | 277.3 | 114.8 | 2.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| frombuffer | 3 elements | 220.0 | 91.0 | 2.42× faster |
| Array method: prod | 3 elements | 426.0 | 176.0 | 2.42× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,180.0 | 2.42× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,180.0 | 2.42× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 425.0 | 2.42× faster |
| bitwise not | 1,024 elements | 446.0 | 184.0 | 2.42× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.9 | 110.5 | 2.42× faster |
| Array method: min | 3 elements | 361.3 | 148.8 | 2.43× faster |
| operator.left shift | 3 elements | 282.0 | 116.1 | 2.43× faster |
| operator.xor | 3 elements | 267.8 | 110.2 | 2.43× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 185.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,550.0 | 2.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,189.7 | 487.3 | 2.44× faster |
| sqrt | 3 elements | 222.2 | 91.0 | 2.44× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| negative | 3 elements | 223.4 | 91.4 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| bincount | 3 elements | 257.0 | 105.0 | 2.45× faster |
| integer positive | 3 elements, int64 | 221.3 | 90.4 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,670.0 | 1,090.0 | 2.45× faster |
| power | 1,024 elements | 6,934.2 | 2,829.4 | 2.45× faster |
| floor | 3 elements | 216.7 | 88.4 | 2.45× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,570.0 | 640.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| result type | 1,024 elements | 174.6 | 71.1 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| integer operator.equal | 3 elements, int64 | 266.6 | 108.3 | 2.46× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,930.0 | 1,190.0 | 2.46× faster |
| searchsorted | 1,024 elements | 9,156.5 | 3,718.5 | 2.46× faster |
| around.decimals | 3 elements | 1,563.5 | 634.5 | 2.46× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| integer operator.not equal | 3 elements, int64 | 270.6 | 109.4 | 2.47× faster |
| integer abs | 1,024 elements, int64 | 455.4 | 184.1 | 2.47× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,000.0 | 2.48× faster |
| Output reuse: hypot | 8 × 3, float64 | 520.0 | 210.0 | 2.48× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 4,400.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,400.0 | 2.48× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 460.0 | 2.48× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,375.0 | 1,359.5 | 2.48× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 763.5 | 307.5 | 2.48× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 283.5 | 114.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,900.0 | 2.49× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,350.1 | 2.49× faster |
| Array method: max | 3 elements | 366.3 | 146.8 | 2.50× faster |
| integer operator.remainder | 3 elements, int64 | 263.5 | 105.6 | 2.50× faster |
| around.decimals | 1,024 elements | 2,156.5 | 864.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,000.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,600.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: add | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| full | 1,024 elements | 747.5 | 299.0 | 2.50× faster |
| bitwise invert | 1,024 elements | 438.3 | 175.2 | 2.50× faster |
| result type | 3 elements | 179.7 | 71.7 | 2.51× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,150.0 | 4,448.5 | 2.51× faster |
| invert | 1,024 elements | 436.1 | 173.8 | 2.51× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 310.0 | 2.52× faster |
| round.decimals | 1,024 elements | 2,171.0 | 862.5 | 2.52× faster |
| integer operator.negative | 3 elements, int64 | 240.2 | 95.3 | 2.52× faster |
| integer operator.greater | 3 elements, int64 | 279.2 | 110.7 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,200.0 | 2.52× faster |
| integer operator.less equal | 3 elements, int64 | 277.3 | 109.5 | 2.53× faster |
| integer divmod | 1,024 elements, int64 | 1,898.0 | 749.0 | 2.53× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 735.0 | 290.0 | 2.53× faster |
| integer absolute | 1,024 elements, int64 | 466.7 | 183.9 | 2.54× faster |
| operator.floordiv | 1,024 elements | 1,273.9 | 501.7 | 2.54× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,641.0 | 5,765.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,700.0 | 2.54× faster |
| vstack | 3 elements | 1,249.0 | 491.5 | 2.54× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 240.0 | 2.54× faster |
| bool | scalar 1,024 | 180.5 | 71.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,400.0 | 2.55× faster |
| round.decimals | 3 elements | 1,580.0 | 619.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 3,800.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: subtract | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| 2D vector unary plus | pre-existing rows | 231.1 | 90.3 | 2.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| arange | 3 elements | 272.3 | 106.3 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,250.5 | 4,000.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,050.0 | 2.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 4,400.0 | 2.57× faster |
| integer operator.absolute | 1,024 elements, int64 | 455.9 | 177.4 | 2.57× faster |
| integer operator.invert | 3 elements, int64 | 233.0 | 90.6 | 2.57× faster |
| shape | 3 elements | 181.5 | 70.5 | 2.57× faster |
| integer operator.invert | 1,024 elements, int64 | 457.3 | 177.4 | 2.58× faster |
| array equiv | 1,024 elements | 1,337.0 | 518.0 | 2.58× faster |
| diag | 32 elements | 1,010.0 | 391.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| nanmin | 1,024 elements, finite/NaN | 1,847.5 | 715.0 | 2.58× faster |
| subtract | 3 elements | 245.1 | 94.8 | 2.59× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,540.0 | 595.1 | 2.59× faster |
| unravel index | 1,024 elements | 1,927.5 | 744.5 | 2.59× faster |
| ceil | 3 elements | 228.9 | 88.4 | 2.59× faster |
| 2D vector negation | pre-existing rows | 234.7 | 90.6 | 2.59× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,850.0 | 1,100.0 | 2.59× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,700.5 | 4,500.0 | 2.60× faster |
| bool | scalar 3 | 183.5 | 70.5 | 2.60× faster |
| Output reuse: multiply | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| pow | 3 elements | 260.7 | 99.7 | 2.61× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,725.0 | 2.62× faster |
| Output reuse: divide | 8 × 3, float64 | 445.0 | 170.0 | 2.62× faster |
| 3D vector negation | pre-existing rows | 236.6 | 90.3 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,050.0 | 400.5 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,050.0 | 400.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| integer operator.positive | 1,024 elements, int64 | 467.0 | 177.6 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,800.0 | 2.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 950.0 | 2.63× faster |
| shape | 1,024 elements | 181.0 | 68.5 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,000.0 | 2.65× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,236.0 | 843.0 | 2.65× faster |
| diagonal | 32 × 32 | 501.0 | 188.5 | 2.66× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,170.0 | 440.0 | 2.66× faster |
| log2 | 1,024 elements | 3,691.0 | 1,387.5 | 2.66× faster |
| diagonal | 1 × 3 | 503.0 | 189.0 | 2.66× faster |
| nonzero | 3 elements | 414.0 | 155.5 | 2.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 4,050.5 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| where(condition): 2d | 512 × 2 | 4,140.0 | 1,550.0 | 2.67× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,740.0 | 1,400.0 | 2.67× faster |
| log | 1,024 elements | 3,701.5 | 1,383.0 | 2.68× faster |
| integer operator.absolute | 3 elements, int64 | 236.1 | 88.2 | 2.68× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,663.0 | 6,964.0 | 2.68× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,180.0 | 440.0 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,000.0 | 4,100.0 | 2.68× faster |
| array equal | 1,024 elements | 1,135.0 | 423.0 | 2.68× faster |
| Output reuse: positive | 512 × 3, float64 | 805.0 | 300.0 | 2.68× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 104,568.9 | 38,892.9 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| add | 3 elements | 254.1 | 94.3 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 4,600.0 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,150.0 | 2.70× faster |
| sinh | 1,024 elements | 6,508.0 | 2,412.5 | 2.70× faster |
| Arguments: index range | 512 × 3, float64 | 18,060.1 | 6,690.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,350.0 | 500.0 | 2.70× faster |
| array equiv | 3 elements | 1,035.5 | 383.5 | 2.70× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,130.0 | 2,640.0 | 2.70× faster |
| sin out | 512 elements | 2,245.0 | 830.0 | 2.70× faster |
| power | 3 elements | 269.5 | 99.6 | 2.71× faster |
| Output reuse: minimum | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,650.5 | 4,300.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,500.0 | 2.71× faster |
| diag | 3 elements | 790.5 | 291.5 | 2.71× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,980.0 | 730.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,845.0 | 2,890.0 | 2.71× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.1 | 880.0 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| multiply | 3 elements | 257.2 | 94.2 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 4,100.0 | 2.73× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 150.0 | 2.73× faster |
| transpose | 1 × 3 | 313.0 | 114.5 | 2.73× faster |
| transpose | 16 × 64 | 313.0 | 114.5 | 2.73× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 4,600.0 | 2.74× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,180.0 | 430.0 | 2.74× faster |
| reshape | 3 elements | 534.5 | 194.5 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| Array method: any | 3 elements | 719.0 | 261.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| eye | 2 × 2 | 752.0 | 272.0 | 2.76× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 820.0 | 2.77× faster |
| arctan2 | 1,024 elements | 8,389.7 | 3,029.7 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,400.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,050.5 | 1,100.0 | 2.77× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 44,785.1 | 16,129.0 | 2.78× faster |
| Arguments: unique equal nan | 512 elements | 7,220.0 | 2,600.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,400.0 | 4,100.0 | 2.78× faster |
| Output reuse: sum | 512 × 3, float64 | 4,770.1 | 1,715.0 | 2.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 445.0 | 2.79× faster |
| frombuffer.offset | 3 elements | 412.5 | 148.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 430.0 | 2.79× faster |
| eye | 32 × 32 | 1,034.5 | 370.5 | 2.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 655.0 | 2.79× faster |
| ones | 1,024 elements | 780.0 | 278.6 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 999.9 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,350.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,800.0 | 4,550.0 | 2.81× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 660.0 | 2.82× faster |
| outer | 1,024 elements | 6,443.0 | 2,285.0 | 2.82× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,980.0 | 1,410.0 | 2.82× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,991.5 | 6,019.5 | 2.82× faster |
| Output reuse: maximum | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 835.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,450.0 | 4,400.0 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,550.0 | 900.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 950.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,800.0 | 4,500.0 | 2.84× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 330.0 | 2.85× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,165.0 | 760.0 | 2.85× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 740.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 4,200.0 | 2.86× faster |
| 3D vector unary plus | pre-existing rows | 246.6 | 86.3 | 2.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,300.0 | 6,050.0 | 2.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 4,100.0 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,450.0 | 1,200.0 | 2.88× faster |
| Output reuse: equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: not equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: less | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,790.0 | 970.0 | 2.88× faster |
| fmin.different | 3 elements | 239.0 | 83.0 | 2.88× faster |
| normalize | 1,024 elements | 1,880.0 | 652.6 | 2.88× faster |
| integer operator.positive | 3 elements, int64 | 248.6 | 86.2 | 2.88× faster |
| full like | 1,024 elements | 867.5 | 299.5 | 2.90× faster |
| flip | 3 elements | 346.5 | 119.5 | 2.90× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 4,200.0 | 2.90× faster |
| Output reuse: greater equal | 8 × 3, float64 | 465.0 | 160.0 | 2.91× faster |
| random.randint | 1,024 elements | 8,789.0 | 3,024.0 | 2.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 4,300.0 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,073.5 | 1,053.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| count nonzero | 3 elements | 228.0 | 78.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| flip | 1,024 elements | 354.0 | 120.0 | 2.95× faster |
| trace | 32 × 32 | 754.0 | 255.5 | 2.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,100.5 | 4,100.0 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,050.0 | 2.95× faster |
| sort | 3 elements, non-monotonic | 571.5 | 193.5 | 2.95× faster |
| logical xor | 1,024 elements | 902.7 | 304.0 | 2.97× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,600.0 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.0 | 4,200.0 | 2.98× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,678.5 | 563.0 | 2.98× faster |
| 2D vector addition | pre-existing rows | 278.4 | 93.2 | 2.99× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 379.2 | 126.7 | 2.99× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 260.0 | 3.00× faster |
| Output reuse: left shift | 512 × 3, int64 | 840.0 | 280.0 | 3.00× faster |
| trace | 1 × 3 | 744.0 | 246.5 | 3.02× faster |
| squeeze | 1 × 3 | 231.5 | 76.5 | 3.03× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 14,672.0 | 4,845.5 | 3.03× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 155.1 | 3.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,950.0 | 1,300.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| int64 | scalar 1,024 | 213.5 | 70.0 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 14,920.0 | 4,885.0 | 3.05× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 730.0 | 3.05× faster |
| intp | scalar 1,024 | 213.0 | 69.5 | 3.06× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 460.0 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,750.0 | 3,500.0 | 3.07× faster |
| int64 | scalar 3 | 215.0 | 70.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,000.0 | 5,200.0 | 3.08× faster |
| 3D vector addition | pre-existing rows | 278.2 | 90.4 | 3.08× faster |
| interp.periodic | 1,024 elements | 24,897.0 | 8,088.0 | 3.08× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,130.0 | 690.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| integer operator.power | 1,024 elements, int64 | 1,507.4 | 485.8 | 3.10× faster |
| frombuffer.offset | 1,024 elements | 411.5 | 132.5 | 3.11× faster |
| Array method: sum | 1,024 elements | 527.9 | 169.9 | 3.11× faster |
| fliplr | 3 elements | 273.5 | 88.0 | 3.11× faster |
| all | 1,024 elements | 1,365.8 | 439.1 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| Output reuse: right shift | 512 × 3, int64 | 840.0 | 270.0 | 3.11× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.4 | 84.9 | 3.11× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,282.0 | 1,053.5 | 3.12× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.2 | 84.9 | 3.12× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| integer pow | 1,024 elements, int64 | 1,505.2 | 481.6 | 3.13× faster |
| 3D vector subtraction | pre-existing rows | 266.0 | 85.1 | 3.13× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,220.0 | 390.0 | 3.13× faster |
| 2D vector subtraction | pre-existing rows | 265.1 | 84.7 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| intp | scalar 3 | 218.5 | 69.5 | 3.14× faster |
| array equal | 3 elements | 882.5 | 280.5 | 3.15× faster |
| divmod | 3 elements | 571.5 | 181.6 | 3.15× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,800.0 | 4,700.0 | 3.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 1,000.0 | 3.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,150.0 | 1,000.0 | 3.15× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,348.0 | 427.7 | 3.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 650.0 | 3.15× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 950.0 | 3.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| stack | 1,024 elements | 1,790.9 | 566.0 | 3.16× faster |
| integer power | 1,024 elements, int64 | 1,510.3 | 477.3 | 3.16× faster |
| fliplr | 1,024 elements | 277.0 | 87.5 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,899.5 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 4,800.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.5 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,850.0 | 5,000.0 | 3.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,075.0 | 4,750.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,350.0 | 2,000.0 | 3.17× faster |
| Arguments: std correction | 512 × 3, float64 | 15,785.1 | 4,970.0 | 3.18× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 850.0 | 3.18× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,805.0 | 4,975.0 | 3.18× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,380.0 | 3.18× faster |
| Arguments: interp period | 512 elements | 9,495.0 | 2,985.0 | 3.18× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,440.0 | 765.0 | 3.19× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.1 | 2,100.0 | 3.19× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| arange | 1,024 elements | 627.2 | 195.8 | 3.20× faster |
| count nonzero | 1,024 elements | 509.5 | 158.5 | 3.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,930.0 | 600.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| linspace: dtype=float64 | 512 samples | 3,255.0 | 1,010.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 4,900.0 | 3.22× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,550.0 | 3.23× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 155.0 | 3.23× faster |
| squared length | 128 values, stepped bool | 219.5 | 68.0 | 3.23× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| radians | 1,024 elements | 1,184.0 | 366.0 | 3.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,050.0 | 3.24× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 250.0 | 3.24× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,110.0 | 650.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,250.0 | 999.9 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,300.0 | 3.26× faster |
| Output reuse: stack | 8 × 3, float64 | 1,680.0 | 515.0 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 17,730.1 | 5,431.3 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| matmul | 3 elements | 455.2 | 138.8 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 4,500.0 | 3.29× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,918.0 | 4,831.5 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 4,700.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,300.0 | 3.30× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,164.5 | 653.5 | 3.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,700.0 | 4,100.0 | 3.34× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,060.1 | 2,110.0 | 3.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,350.0 | 1,000.0 | 3.35× faster |
| Array protocol: iter | 3 int64 elements | 475.9 | 141.9 | 3.35× faster |
| positive | 1,024 elements | 642.3 | 191.5 | 3.35× faster |
| Array method: any | 1,024 elements | 887.5 | 264.5 | 3.36× faster |
| broadcast arrays | 3 elements | 928.0 | 276.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| take | 1,024 elements | 1,461.5 | 433.5 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 280.0 | 3.39× faster |
| ix  | 1,024 elements | 1,652.3 | 486.5 | 3.40× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 985.0 | 290.0 | 3.40× faster |
| isneginf | 1,024 elements | 1,193.0 | 351.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.1 | 2,000.0 | 3.40× faster |
| diff | 3 elements | 1,366.0 | 401.5 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 2,100.0 | 3.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,700.0 | 4,900.0 | 3.41× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.0 | 425.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,250.0 | 950.0 | 3.42× faster |
| argmax | 1,024 elements | 1,061.0 | 310.0 | 3.42× faster |
| broadcast arrays | 1,024 elements | 931.0 | 272.0 | 3.42× faster |
| integer remainder | 1,024 elements, int64 | 1,629.0 | 475.4 | 3.43× faster |
| Array method: prod | 1,024 elements | 1,691.5 | 493.5 | 3.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 489.4 | 142.7 | 3.43× faster |
| integer mod | 1,024 elements, int64 | 1,650.7 | 480.5 | 3.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 900.0 | 3.44× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| diff | 1,024 elements | 1,637.5 | 474.0 | 3.45× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 350.0 | 3.46× faster |
| cumprod | 1,024 elements | 4,753.6 | 1,372.3 | 3.46× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 560.0 | 3.46× faster |
| flatnonzero | 3 elements | 770.5 | 222.0 | 3.47× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| random.rand | 3 elements | 443.0 | 127.5 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.0 | 2,000.0 | 3.48× faster |
| moveaxis | 1 × 3 | 2,023.5 | 582.0 | 3.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 620.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 800.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| Array method: sum | 3 elements | 378.3 | 107.7 | 3.51× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,090.0 | 310.0 | 3.52× faster |
| log10 | 1,024 elements | 5,258.0 | 1,495.0 | 3.52× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,782.0 | 3,344.5 | 3.52× faster |
| remainder | 1,024 elements | 5,174.8 | 1,468.6 | 3.52× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 4,991.5 | 1,414.0 | 3.53× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,260.0 | 640.0 | 3.53× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,721.5 | 3,313.0 | 3.54× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 550.0 | 3.55× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,800.0 | 2,200.0 | 3.55× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 510.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 1,000.0 | 3.55× faster |
| count nonzero | 128 values, packed bool | 193.5 | 54.5 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 509.5 | 143.1 | 3.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 800.0 | 3.56× faster |
| 2D vector addition | indexed row, tuple as right operand | 506.4 | 142.1 | 3.56× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 505.0 | 3.56× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,729.9 | 484.4 | 3.57× faster |
| meshgrid | two 32-element vectors | 7,958.0 | 2,228.0 | 3.57× faster |
| identity | 32 × 32 | 1,407.0 | 393.0 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 600.0 | 3.58× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| moveaxis | 16 × 64 | 2,085.0 | 581.0 | 3.59× faster |
| mod | 1,024 elements | 4,897.4 | 1,362.4 | 3.59× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,641.5 | 1,291.0 | 3.60× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 1,390.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 4,700.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,050.0 | 3.62× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 290.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 799.9 | 3.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| linspace: dtype=bool | 512 samples | 3,565.0 | 980.0 | 3.64× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 503.9 | 138.0 | 3.65× faster |
| ones like | 1,024 elements | 1,038.0 | 284.0 | 3.65× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,000.0 | 2,460.0 | 3.66× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 560.0 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 270.0 | 3.67× faster |
| 2D vector addition | indexed row, tuple as left operand | 506.6 | 138.0 | 3.67× faster |
| squared length | 128 values, packed bool | 195.0 | 53.0 | 3.68× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 230.0 | 3.70× faster |
| stack | 3 elements | 1,384.1 | 374.5 | 3.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 519.1 | 139.9 | 3.71× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 210.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.5 | 700.0 | 3.71× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,235.0 | 600.0 | 3.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: argmax | 8 × 3, float64 | 820.0 | 220.0 | 3.73× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 846.5 | 226.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,250.0 | 600.0 | 3.75× faster |
| ix  | 3 elements | 1,652.7 | 440.4 | 3.75× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,670.0 | 1,510.0 | 3.75× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 184,207.8 | 48,942.1 | 3.76× faster |
| linalg.norm | 1,024 elements | 1,185.9 | 314.9 | 3.77× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 521.0 | 138.2 | 3.77× faster |
| Output reuse: argmin | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| Arguments: fromiter count | 512 Python integers | 7,330.0 | 1,940.0 | 3.78× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 513.2 | 135.8 | 3.78× faster |
| 3D vector addition | indexed row, tuple as left operand | 526.0 | 139.1 | 3.78× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 230.0 | 3.78× faster |
| fromiter | 1,024 elements | 13,621.5 | 3,599.5 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| linspace: retstep=True | 512 samples | 3,030.0 | 800.0 | 3.79× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,086.0 | 4,505.5 | 3.79× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,316.0 | 5,875.5 | 3.80× faster |
| squared distance | 1,024 elements | 1,239.4 | 326.2 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: searchsorted right | 8 elements | 760.0 | 200.0 | 3.80× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 179,471.3 | 47,227.6 | 3.80× faster |
| identity | 2 × 2 | 1,123.5 | 295.5 | 3.80× faster |
| vecdot | 3 elements | 418.5 | 110.0 | 3.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 440.0 | 3.82× faster |
| ravel multi index | 3 elements | 690.0 | 180.5 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D vector subtraction | existing row, tuple as right operand | 425.6 | 111.1 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| in-place mod | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,730.0 | 450.0 | 3.84× faster |
| 2D vector addition | existing row, tuple as left operand | 428.7 | 111.3 | 3.85× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 460.5 | 119.5 | 3.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| broadcast shapes | 1,024 elements | 889.5 | 230.5 | 3.86× faster |
| Output reuse: mean | 512 × 3, float64 | 6,020.1 | 1,560.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 534.2 | 138.1 | 3.87× faster |
| 3D vector addition | indexed row, tuple as right operand | 527.5 | 136.3 | 3.87× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 971.5 | 251.0 | 3.87× faster |
| linspace: dtype=int64 | 512 samples | 3,950.0 | 1,020.0 | 3.87× faster |
| integer operator.matmul | 3 elements, int64 | 479.8 | 123.8 | 3.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 530.7 | 136.5 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 530.5 | 136.4 | 3.89× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,684.0 | 432.5 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 950.0 | 3.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 950.0 | 3.89× faster |
| 2D vector addition | existing row, tuple as right operand | 432.0 | 110.7 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 517.1 | 132.5 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,150.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,880.0 | 480.0 | 3.92× faster |
| broadcast shapes | 3 elements | 907.5 | 231.5 | 3.92× faster |
| rollaxis | 1 × 3 | 500.0 | 127.5 | 3.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,350.0 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| rollaxis | 16 × 64 | 502.5 | 127.5 | 3.94× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,395.0 | 1,870.0 | 3.95× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,594.0 | 3,175.5 | 3.97× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,258.1 | 6,618.0 | 3.97× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 413.6 | 104.2 | 3.97× faster |
| hstack | 1,024 elements | 1,358.3 | 341.6 | 3.98× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,100.0 | 1,280.0 | 3.98× faster |
| where | 3 elements | 515.5 | 128.9 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 800.0 | 4.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 150.0 | 4.00× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,610.1 | 3,645.0 | 4.01× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,102.5 | 3,019.0 | 4.01× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 530.0 | 4.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 426.9 | 106.1 | 4.02× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,052.5 | 5,720.5 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 554.0 | 137.3 | 4.03× faster |
| integer divide | 3 elements, int64 | 542.9 | 134.5 | 4.04× faster |
| Output reuse: var | 512 × 3, float64 | 14,650.0 | 3,620.0 | 4.05× faster |
| deg2rad | 1,024 elements | 1,180.2 | 291.5 | 4.05× faster |
| matmul | 1,024 elements | 882.2 | 217.3 | 4.06× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,360.0 | 1,320.0 | 4.06× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 429.1 | 105.6 | 4.06× faster |
| 3D vector addition | existing row, tuple as right operand | 451.3 | 111.0 | 4.07× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 552.3 | 135.8 | 4.07× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,465.0 | 360.0 | 4.07× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| expand dims | 3 elements | 1,182.5 | 289.5 | 4.08× faster |
| expand dims | 1,024 elements | 1,180.5 | 289.0 | 4.08× faster |
| repeat | 1,024 elements | 1,869.5 | 457.5 | 4.09× faster |
| 3D vector subtraction | existing row, tuple as left operand | 438.5 | 107.3 | 4.09× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,760.0 | 430.0 | 4.09× faster |
| where | 1,024 elements | 1,126.1 | 275.1 | 4.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 500.0 | 4.10× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 3,000.0 | 4.10× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 428.7 | 104.5 | 4.10× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 50,593.1 | 12,332.0 | 4.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 950.0 | 4.11× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,354.6 | 14,694.0 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D vector subtraction | existing row, tuple as left operand | 445.4 | 108.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 799.9 | 4.13× faster |
| Arguments: var correction | 512 × 3, float64 | 15,285.0 | 3,700.1 | 4.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,000.0 | 4.13× faster |
| 3D vector addition | existing row, tuple as left operand | 457.8 | 110.7 | 4.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,434.5 | 1,069.5 | 4.15× faster |
| 3D vector subtraction | existing row, tuple as right operand | 441.7 | 106.5 | 4.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,149.5 | 1,000.0 | 4.15× faster |
| rad2deg | 1,024 elements | 1,182.9 | 284.1 | 4.16× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 426.0 | 102.3 | 4.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.6 | 107.1 | 4.17× faster |
| unique: return index | 512 elements | 8,530.0 | 2,040.0 | 4.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 550.0 | 4.18× faster |
| integer divide | 1,024 elements, int64 | 1,252.9 | 299.6 | 4.18× faster |
| integer true divide | 3 elements, int64 | 545.3 | 129.9 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.5 | 500.0 | 4.20× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,650.1 | 3,480.0 | 4.21× faster |
| degrees | 1,024 elements | 1,246.5 | 295.3 | 4.22× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 1,300.0 | 4.23× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,640.0 | 860.0 | 4.23× faster |
| broadcast to | 3 elements | 1,642.5 | 387.5 | 4.24× faster |
| full | 3 elements | 479.5 | 113.0 | 4.24× faster |
| Output reuse: amax | 512 × 3, float64 | 8,490.0 | 2,000.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 400.0 | 4.25× faster |
| integer operator.true divide | 3 elements, int64 | 536.5 | 125.9 | 4.26× faster |
| zeros like: dtype=bool | 8 elements | 810.0 | 190.0 | 4.26× faster |
| isposinf | 1,024 elements | 1,516.0 | 355.5 | 4.26× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 415.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 900.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| array split | 1,024 elements | 4,372.5 | 1,017.0 | 4.30× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 441.0 | 102.5 | 4.30× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,771.1 | 5,059.3 | 4.30× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,005.0 | 930.0 | 4.31× faster |
| broadcast to | 1,024 elements | 1,654.5 | 384.0 | 4.31× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,500.0 | 2,900.0 | 4.31× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| integer true divide | 1,024 elements, int64 | 1,219.5 | 281.7 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| interp | 3 elements | 555.0 | 128.0 | 4.34× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,150.5 | 2,800.0 | 4.34× faster |
| indices | 32 × 32 | 2,345.5 | 539.5 | 4.35× faster |
| interp.unordered | 3 elements | 559.0 | 128.5 | 4.35× faster |
| cumsum | 1,024 elements | 4,448.5 | 1,022.5 | 4.35× faster |
| Array method: all | 3 elements | 644.8 | 148.0 | 4.36× faster |
| 2D vector cross product | pre-existing rows | 335.4 | 76.9 | 4.36× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,705.0 | 390.0 | 4.37× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,630.0 | 830.0 | 4.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,950.0 | 900.0 | 4.39× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,240.0 | 3,242.0 | 4.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| ptp | 1,024 elements | 1,646.0 | 373.5 | 4.41× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,324.5 | 5,963.0 | 4.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 468.2 | 105.7 | 4.43× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,870.0 | 1,325.0 | 4.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,100.0 | 4.45× faster |
| split | 1,024 elements | 4,932.0 | 1,103.5 | 4.47× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 850.0 | 4.47× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,300.0 | 2,300.0 | 4.48× faster |
| meshgrid | two 3-element vectors | 7,283.5 | 1,625.0 | 4.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,005.0 | 890.0 | 4.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,300.0 | 510.0 | 4.51× faster |
| repeat | 3 elements | 632.0 | 140.0 | 4.51× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,243.3 | 274.8 | 4.52× faster |
| array split | 3 elements | 3,847.5 | 848.0 | 4.54× faster |
| dot | 3 elements | 352.9 | 77.7 | 4.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| operator.matmul | 3 elements | 435.0 | 95.0 | 4.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| split | 3 elements | 4,362.5 | 947.0 | 4.61× faster |
| distance | 1,024 elements | 1,783.7 | 385.9 | 4.62× faster |
| around | 1,024 elements | 912.5 | 197.0 | 4.63× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 209,024.4 | 45,053.1 | 4.64× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 46,418.6 | 10,000.0 | 4.64× faster |
| Array protocol: iter | 1,024 int64 elements | 23,062.1 | 4,961.8 | 4.65× faster |
| 3D vector dot product | pre-existing rows | 345.1 | 74.2 | 4.65× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,135.0 | 5,608.0 | 4.66× faster |
| clip | 1,024 elements | 1,625.1 | 348.4 | 4.66× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 280.0 | 4.68× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 800.0 | 4.69× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,875.0 | 610.0 | 4.71× faster |
| vecdot | 1,024 elements | 879.5 | 186.0 | 4.73× faster |
| hypot | 1,024 elements | 4,243.7 | 897.2 | 4.73× faster |
| linspace: endpoint=False | 512 samples | 2,980.0 | 630.0 | 4.73× faster |
| Output reuse: prod | 512 × 3, float64 | 4,500.1 | 950.0 | 4.74× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,620.0 | 975.0 | 4.74× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,900.0 | 2,300.0 | 4.74× faster |
| Output reuse: round | 8 × 3, float64 | 760.0 | 160.0 | 4.75× faster |
| 2D vector dot product | pre-existing rows | 356.4 | 75.0 | 4.75× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,950.0 | 410.0 | 4.76× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,810.0 | 380.0 | 4.76× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,050.0 | 1,480.0 | 4.76× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 170.0 | 4.76× faster |
| zeros like: dtype=float | 8 elements | 810.0 | 170.0 | 4.76× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 376.5 | 79.0 | 4.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,300.0 | 4.77× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,480.0 | 310.0 | 4.77× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 180.0 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 2,300.0 | 4.78× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.1 | 980.0 | 4.80× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,660.0 | 970.0 | 4.80× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,830.0 | 380.0 | 4.82× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,675.0 | 970.0 | 4.82× faster |
| argwhere | 1,024 elements | 3,532.4 | 732.2 | 4.82× faster |
| array | 1,024 elements | 18,620.0 | 3,854.8 | 4.83× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,240.1 | 5,410.0 | 4.85× faster |
| full like | 3 elements | 675.0 | 139.0 | 4.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,618.5 | 331.5 | 4.88× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.0 | 1,900.0 | 4.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,350.0 | 1,500.0 | 4.90× faster |
| operator.matmul | 1,024 elements | 871.5 | 177.5 | 4.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 750.0 | 4.93× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,665.5 | 337.5 | 4.93× faster |
| prod | 1,024 elements | 2,207.5 | 447.0 | 4.94× faster |
| Output reuse: stack | 512 × 3, float64 | 4,990.0 | 1,010.0 | 4.94× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,661.0 | 335.5 | 4.95× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,697.6 | 6,567.0 | 4.98× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,440.0 | 490.0 | 4.98× faster |
| dot | 1,024 elements | 823.0 | 165.2 | 4.98× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,681.0 | 337.0 | 4.99× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,679.5 | 336.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 399.5 | 79.5 | 5.03× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,000.0 | 5,370.0 | 5.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,300.0 | 5.04× faster |
| Output reuse: take | 512 × 3, float64 | 2,135.0 | 420.0 | 5.08× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,005.1 | 5,695.0 | 5.09× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,186.5 | 232.5 | 5.10× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,280.0 | 250.0 | 5.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 200.0 | 5.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,275.1 | 5,655.0 | 5.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,150.0 | 800.0 | 5.19× faster |
| round | 1,024 elements | 938.4 | 180.8 | 5.19× faster |
| take | 3 elements | 727.5 | 140.0 | 5.20× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 750.0 | 5.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,340.0 | 450.0 | 5.20× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 200.0 | 5.20× faster |
| zeros like: dtype=float | 512 elements | 990.0 | 190.0 | 5.21× faster |
| squared length | 1,024 elements | 810.4 | 154.6 | 5.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| interp | 1,024 elements | 3,399.5 | 643.5 | 5.28× faster |
| squared length | 3 elements | 377.3 | 71.4 | 5.28× faster |
| inner | 1,024 elements | 983.0 | 186.0 | 5.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,040.0 | 1,710.0 | 5.29× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,200.0 | 2,300.0 | 5.30× faster |
| diagflat | 32 elements | 2,525.5 | 475.5 | 5.31× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,755.0 | 330.0 | 5.32× faster |
| bincount | 1,024 elements | 1,279.5 | 239.0 | 5.35× faster |
| 3D vector squared length | pre-existing rows | 377.2 | 70.4 | 5.36× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,955.0 | 920.0 | 5.39× faster |
| linalg.det | 32 × 32 | 6,345.4 | 1,176.9 | 5.39× faster |
| 2D vector squared length | pre-existing rows | 375.5 | 69.6 | 5.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 850.0 | 5.41× faster |
| inner | 3 elements | 520.0 | 96.0 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| nonzero | 1,024 elements | 2,317.0 | 426.0 | 5.44× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,745.0 | 320.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 550.0 | 5.45× faster |
| determinant | 32 × 32 | 6,351.9 | 1,162.9 | 5.46× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,093.1 | 6,394.5 | 5.49× faster |
| argmin | 1,024 elements | 1,063.0 | 193.5 | 5.49× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,738.0 | 1,221.5 | 5.52× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,540.0 | 460.0 | 5.52× faster |
| amax | 1,024 elements | 1,035.0 | 186.8 | 5.54× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 207,491.9 | 37,351.6 | 5.56× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 1,700.0 | 5.59× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,790.0 | 320.0 | 5.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| flatnonzero | 1,024 elements | 2,747.0 | 489.5 | 5.61× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,290.6 | 5,040.5 | 5.61× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,480.0 | 440.0 | 5.64× faster |
| Array method: mean | 3 elements | 1,424.5 | 252.5 | 5.64× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 6,600.0 | 1,168.0 | 5.65× faster |
| amin | 1,024 elements | 1,054.5 | 186.5 | 5.65× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,020.0 | 180.0 | 5.67× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 150.0 | 5.67× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,015.0 | 530.0 | 5.69× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,783.5 | 1,190.0 | 5.70× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,250.0 | 570.0 | 5.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 800.0 | 5.75× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,610.0 | 280.0 | 5.75× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,850.0 | 495.0 | 5.76× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,775.1 | 2,910.0 | 5.76× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,040.0 | 180.0 | 5.78× faster |
| Array protocol: contains | 1,024 int64 elements | 1,176.2 | 202.5 | 5.81× faster |
| Arguments: unique options | 512 elements | 16,390.0 | 2,800.0 | 5.85× faster |
| isclose | 1,024 elements | 10,593.5 | 1,799.5 | 5.89× faster |
| Array method: mean | 1,024 elements | 1,854.5 | 315.0 | 5.89× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,060.0 | 180.0 | 5.89× faster |
| ravel multi index | 1,024 elements | 3,783.5 | 642.0 | 5.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 320.0 | 5.91× faster |
| Output reuse: amin | 512 × 3, float64 | 8,500.1 | 1,425.0 | 5.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,800.0 | 800.0 | 6.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 800.0 | 6.00× faster |
| around | 3 elements | 720.5 | 120.0 | 6.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,310.0 | 1,705.0 | 6.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 180.0 | 6.06× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,275.0 | 210.0 | 6.07× faster |
| random.uniform | 3 elements | 1,102.5 | 181.5 | 6.07× faster |
| argmax | 3 elements | 784.5 | 129.0 | 6.08× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,030.1 | 1,640.0 | 6.12× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,665.0 | 1,740.0 | 6.13× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,045.0 | 170.0 | 6.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 600.0 | 6.17× faster |
| argmin | 3 elements | 788.5 | 127.5 | 6.18× faster |
| hstack | 3 elements | 894.2 | 144.5 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 1,900.0 | 6.21× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 220.0 | 6.23× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,335.1 | 1,170.0 | 6.27× faster |
| Output reuse: all | 8 × 3, float64 | 1,380.0 | 220.0 | 6.27× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,380.0 | 220.0 | 6.27× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,970.0 | 470.0 | 6.32× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,800.0 | 6.33× faster |
| Output reuse: amax | 8 × 3, float64 | 1,460.0 | 230.0 | 6.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 1,900.0 | 6.37× faster |
| ones | 3 elements | 544.9 | 85.5 | 6.37× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,250.0 | 196.0 | 6.38× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| zeros like | 1,024 elements | 960.0 | 149.9 | 6.40× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,776.0 | 3,863.5 | 6.41× faster |
| Output reuse: prod | 8 × 3, float64 | 1,350.0 | 210.0 | 6.43× faster |
| diagflat | 3 elements | 2,329.5 | 359.0 | 6.49× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 445.0 | 6.49× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,690.0 | 260.0 | 6.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,700.0 | 6.53× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,159.5 | 177.5 | 6.53× faster |
| searchsorted | 3 elements | 645.5 | 98.5 | 6.55× faster |
| outer | 3 elements | 1,105.5 | 168.0 | 6.58× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,485.0 | 830.0 | 6.61× faster |
| ones like | 3 elements | 780.0 | 118.0 | 6.61× faster |
| linspace | 1,024 elements | 3,120.9 | 468.2 | 6.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,020.1 | 4,040.0 | 6.69× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,880.0 | 430.0 | 6.70× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,880.0 | 430.0 | 6.70× faster |
| Output reuse: amin | 8 × 3, float64 | 1,480.0 | 220.0 | 6.73× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,420.0 | 2,440.0 | 6.73× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,290.0 | 190.0 | 6.79× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,632.5 | 240.0 | 6.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 550.0 | 6.82× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 1,750.0 | 6.86× faster |
| unique: return index | 8 elements | 2,750.0 | 400.0 | 6.88× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| tile | 1,024 elements | 2,226.5 | 323.0 | 6.89× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,660.0 | 239.0 | 6.95× faster |
| argsort | 3 elements, non-monotonic | 920.5 | 132.5 | 6.95× faster |
| sum | 1,024 elements | 1,172.1 | 168.6 | 6.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,000.0 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 150.0 | 7.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,670.0 | 1,090.0 | 7.04× faster |
| Output reuse: any | 8 × 3, float64 | 1,410.0 | 200.0 | 7.05× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,700.0 | 7.06× faster |
| cumsum | 3 elements | 1,011.0 | 143.0 | 7.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 550.0 | 7.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,330.0 | 1,170.0 | 7.12× faster |
| allclose | 1,024 elements | 11,842.5 | 1,662.5 | 7.12× faster |
| ptp | 3 elements | 1,405.0 | 197.0 | 7.13× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 499.5 | 70.0 | 7.14× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,285.0 | 180.0 | 7.14× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: dtype=float64 | 8 samples | 2,830.0 | 390.0 | 7.26× faster |
| isneginf | 3 elements | 842.5 | 116.0 | 7.26× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,055.1 | 3,990.1 | 7.28× faster |
| linspace: dtype=int64 | 8 samples | 3,280.0 | 450.0 | 7.29× faster |
| round | 3 elements | 716.0 | 97.4 | 7.35× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| any | 3 elements | 1,225.5 | 165.5 | 7.40× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,860.0 | 250.0 | 7.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 900.0 | 7.44× faster |
| linspace: dtype=bool | 8 samples | 3,095.0 | 415.0 | 7.46× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,685.1 | 3,440.1 | 7.47× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,695.1 | 3,430.0 | 7.49× faster |
| prod | 3 elements | 935.0 | 123.5 | 7.57× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,860.0 | 245.0 | 7.59× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| linspace: retstep=True | 8 samples | 2,670.0 | 350.0 | 7.63× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,385.0 | 180.5 | 7.67× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,385.5 | 179.0 | 7.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,430.1 | 3,410.0 | 7.75× faster |
| linspace: endpoint=False | 8 samples | 2,560.0 | 330.0 | 7.76× faster |
| Arguments: interp period | 8 elements | 5,765.0 | 740.0 | 7.79× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,455.1 | 3,390.0 | 7.80× faster |
| zeros like | 3 elements | 682.5 | 87.0 | 7.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,245.1 | 3,460.0 | 7.87× faster |
| indices | 2 × 2 | 1,658.0 | 210.0 | 7.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,150.0 | 900.0 | 7.94× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,075.1 | 3,600.0 | 8.08× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,480.0 | 430.0 | 8.09× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,787.5 | 220.5 | 8.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 800.0 | 8.19× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 13,150.0 | 1,600.0 | 8.22× faster |
| 3D vector squared distance | pre-existing rows | 604.8 | 72.7 | 8.32× faster |
| 2D vector squared distance | pre-existing rows | 615.3 | 73.6 | 8.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 800.0 | 8.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,750.0 | 800.0 | 8.44× faster |
| squared distance | 3 elements | 608.2 | 72.0 | 8.45× faster |
| interp.periodic | 3 elements | 5,638.0 | 665.0 | 8.48× faster |
| any | 1,024 elements | 1,401.0 | 165.0 | 8.49× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 439.5 | 51.5 | 8.53× faster |
| sum | 3 elements | 953.7 | 111.5 | 8.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.5 | 800.0 | 8.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,350.0 | 850.0 | 8.65× faster |
| amax | 3 elements | 970.8 | 112.0 | 8.67× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 449.0 | 51.5 | 8.72× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,930.0 | 220.0 | 8.77× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,137.0 | 129.5 | 8.78× faster |
| amin | 3 elements | 928.0 | 105.0 | 8.84× faster |
| cross | 1,024 × 3 | 16,799.1 | 1,895.7 | 8.86× faster |
| mean | 1,024 elements | 1,928.0 | 217.5 | 8.86× faster |
| isposinf | 3 elements | 1,030.5 | 116.0 | 8.88× faster |
| roll | 1,024 elements | 4,563.5 | 512.5 | 8.90× faster |
| cumprod | 3 elements | 988.5 | 110.9 | 8.91× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,980.0 | 220.0 | 9.00× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,995.0 | 220.0 | 9.07× faster |
| 2D vector length (norm) | pre-existing rows | 750.0 | 82.6 | 9.08× faster |
| interp.unordered | 1,024 elements | 43,116.6 | 4,737.5 | 9.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 800.0 | 9.12× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,555.0 | 170.0 | 9.15× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,840.0 | 200.0 | 9.20× faster |
| var | 1,024 elements | 5,964.0 | 647.0 | 9.22× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,390.0 | 1,450.0 | 9.23× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,475.0 | 159.5 | 9.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 650.0 | 9.38× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| 3D vector length (norm) | pre-existing rows | 746.8 | 78.8 | 9.48× faster |
| std | 1,024 elements | 6,457.5 | 680.5 | 9.49× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,650.0 | 700.0 | 9.50× faster |
| linalg.norm | 3 elements | 789.3 | 82.7 | 9.54× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,614.0 | 169.0 | 9.55× faster |
| fabs | 1,024 elements | 2,185.0 | 228.5 | 9.56× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,640.1 | 170.0 | 9.65× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,887.5 | 602.0 | 9.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| Output reuse: any | 512 × 3, float64 | 5,140.0 | 510.0 | 10.08× faster |
| distance | 3 elements | 1,085.0 | 106.5 | 10.19× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,150.0 | 600.0 | 10.25× faster |
| 2D vector distance | pre-existing rows | 1,101.7 | 107.3 | 10.27× faster |
| tan | 1,024 elements | 4,491.8 | 436.5 | 10.29× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,489.5 | 241.5 | 10.31× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,777.5 | 171.5 | 10.36× faster |
| clip | 3 elements | 1,382.3 | 133.3 | 10.37× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,725.5 | 1,884.0 | 10.47× faster |
| 3D vector distance | pre-existing rows | 1,078.9 | 102.7 | 10.51× faster |
| cos | 1,024 elements | 4,227.0 | 402.0 | 10.51× faster |
| Output reuse: all | 512 × 3, float64 | 5,280.0 | 500.0 | 10.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 600.0 | 10.58× faster |
| sin | 1,024 elements | 4,243.8 | 399.8 | 10.61× faster |
| all | 3 elements | 1,160.0 | 109.0 | 10.64× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,400.0 | 600.0 | 10.67× faster |
| Output reuse: mean | 8 × 3, float64 | 2,470.0 | 230.0 | 10.74× faster |
| mean | 3 elements | 1,694.0 | 154.0 | 11.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,410.0 | 760.0 | 11.07× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,030.0 | 180.0 | 11.28× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,717.5 | 151.5 | 11.34× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,853.5 | 1,660.0 | 11.36× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 270.0 | 11.37× faster |
| random.randint | 3 elements | 2,757.5 | 230.5 | 11.96× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,350.0 | 600.0 | 12.25× faster |
| Output reuse: var | 8 × 3, float64 | 5,530.0 | 450.0 | 12.29× faster |
| nansum | 1,024 elements, finite/NaN | 4,399.5 | 353.0 | 12.46× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,910.0 | 230.0 | 12.65× faster |
| normalize | 3 elements | 1,167.9 | 92.2 | 12.67× faster |
| determinant | 3 × 3 | 1,499.0 | 118.3 | 12.67× faster |
| Output reuse: std | 8 × 3, float64 | 5,830.0 | 460.0 | 12.67× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,978.5 | 152.5 | 12.97× faster |
| roll | 3 elements | 4,234.5 | 323.5 | 13.09× faster |
| Arguments: unique equal nan | 8 elements | 4,950.0 | 375.0 | 13.20× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,110.1 | 2,120.0 | 13.26× faster |
| linspace | 3 elements | 2,517.9 | 189.6 | 13.28× faster |
| linalg.det | 3 × 3 | 1,567.7 | 118.0 | 13.29× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,235.0 | 920.1 | 13.30× faster |
| 3D vector normalization | pre-existing rows | 1,176.8 | 87.8 | 13.40× faster |
| unique: return counts | 8 elements | 5,005.0 | 370.0 | 13.53× faster |
| 2D vector normalization | pre-existing rows | 1,183.7 | 87.4 | 13.54× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,331.6 | 4,132.5 | 13.63× faster |
| sum | 128 values, packed bool | 1,304.0 | 95.0 | 13.73× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,770.1 | 2,090.0 | 13.77× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,415.0 | 385.0 | 14.06× faster |
| argwhere | 3 elements | 1,559.2 | 108.0 | 14.44× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,790.1 | 2,130.1 | 14.45× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,265.0 | 570.0 | 14.50× faster |
| tile | 3 elements | 2,018.0 | 139.0 | 14.52× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,680.0 | 390.0 | 14.56× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,490.1 | 2,190.0 | 14.84× faster |
| Arguments: var correction | 8 × 3, float64 | 5,370.0 | 360.0 | 14.92× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,675.0 | 510.0 | 15.05× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,562.5 | 825.0 | 15.23× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,685.0 | 565.0 | 15.37× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 118,430.2 | 7,649.5 | 15.48× faster |
| Array protocol: contains | 3 int64 elements | 1,021.0 | 65.2 | 15.66× faster |
| nanmin | 3 elements, finite/NaN | 1,661.0 | 105.5 | 15.74× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,425.1 | 1,690.0 | 16.23× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,490.1 | 1,690.0 | 16.27× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,590.0 | 340.0 | 16.44× faster |
| Arguments: std correction | 8 × 3, float64 | 5,630.0 | 340.0 | 16.56× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,837.5 | 171.0 | 16.59× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,330.0 | 320.0 | 16.66× faster |
| Arguments: unique options | 8 elements | 9,350.0 | 560.0 | 16.70× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,300.1 | 1,740.0 | 16.84× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,245.5 | 666.5 | 16.87× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,340.1 | 1,730.0 | 16.96× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,720.1 | 1,430.0 | 17.99× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,605.1 | 1,420.0 | 18.03× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,712.5 | 201.0 | 18.47× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,215.0 | 870.0 | 18.64× faster |
| sum | 16,384 values, packed bool | 7,945.0 | 424.5 | 18.72× faster |
| nanmax | 3 elements, finite/NaN | 2,134.0 | 112.5 | 18.97× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,445.1 | 1,390.0 | 19.03× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,595.0 | 1,380.0 | 19.27× faster |
| unique | 1,024 elements | 8,635.0 | 447.9 | 19.28× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,763.5 | 191.0 | 19.70× faster |
| nansum | 3 elements, finite/NaN | 2,288.0 | 110.0 | 20.80× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,542.0 | 552.0 | 20.91× faster |
| unique | 3 elements | 5,000.0 | 200.6 | 24.93× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,730.0 | 893.5 | 25.44× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,975.0 | 650.0 | 30.73× faster |
| unique: axis=0, return counts | 512 × 2 | 140,810.4 | 4,490.0 | 31.36× faster |
| isclose | 3 elements | 8,499.5 | 266.5 | 31.89× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,925.5 | 4,550.0 | 32.95× faster |
| std | 3 elements | 5,454.0 | 161.0 | 33.88× faster |
| unique: axis=0, return index | 8 × 2 | 16,025.0 | 470.0 | 34.10× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,095.1 | 660.0 | 34.99× faster |
| unique: axis=0, return index | 512 × 2 | 147,695.5 | 4,035.0 | 36.60× faster |
| unique: axis=0, return counts | 8 × 2 | 19,125.1 | 510.0 | 37.50× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 191,815.4 | 5,010.0 | 38.29× faster |
| var | 3 elements | 5,040.0 | 121.0 | 41.65× faster |
| allclose | 3 elements | 9,509.0 | 148.0 | 64.25× faster |
| 3D vector cross product | pre-existing rows | 10,952.5 | 96.3 | 113.73× faster |
| cross | 3 elements | 11,070.1 | 91.0 | 121.65× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,024.5 | 171.0 | 122.95× faster |
| Array protocol: repr | 3 int64 elements | 13,322.0 | 107.0 | 124.50× faster |
| coplanar | 4 points | 13,819.0 | 49.5 | 279.17× faster |
| coplanar | 1,024 points | 728,194.3 | 1,025.5 | 710.09× faster |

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
