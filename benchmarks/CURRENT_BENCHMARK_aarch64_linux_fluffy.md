# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-16 18:05 MST on **fluffy**

**4286 benchmark measurements** · **2143 NumPy comparisons**

nvarray faster than NumPy: **2122/2143**
Median nvarray vs NumPy: **2.71× faster** · Average nvarray vs NumPy: **4.29× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 348.5 | 578.5 | 1.66× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 394.0 | 557.5 | 1.41× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 390.0 | 541.0 | 1.39× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,172.6 | 6,665.6 | 1.29× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,111.1 | 6,571.6 | 1.29× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 319.0 | 396.5 | 1.24× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 322.0 | 398.5 | 1.24× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 335.0 | 405.5 | 1.21× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 328.0 | 390.0 | 1.19× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 336.5 | 391.0 | 1.16× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 335.0 | 387.5 | 1.16× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 65.5 | 68.5 | 1.05× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,993.6 | 5,222.1 | 1.05× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,742.0 | 5,997.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 69.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 67.0 | 68.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 68.5 | 1.02× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 6,005.0 | 6,032.6 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.5 | 53.6 | 1.00× slower |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Column-major output: invert | 128 × 256, int64, transposed | 5,811.6 | 5,803.0 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 214.0 | 212.6 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 56.7 | 56.3 | 1.01× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,771.0 | 5,719.5 | 1.01× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,820.6 | 5,742.0 | 1.01× faster |
| Array method: tolist | 3 elements | 135.0 | 132.9 | 1.02× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,833.1 | 8,694.1 | 1.02× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,337.1 | 6,154.1 | 1.03× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,726.6 | 8,463.1 | 1.03× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,398.1 | 6,180.5 | 1.04× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,735.1 | 8,435.6 | 1.04× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,366.6 | 6,147.1 | 1.04× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,660.6 | 11,216.1 | 1.04× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,783.1 | 8,439.1 | 1.04× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,414.6 | 6,140.5 | 1.04× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,418.1 | 6,138.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,727.6 | 85,328.6 | 1.05× faster |
| Column-major output: add | 128 × 256, float64, transposed | 9,159.6 | 8,706.1 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,195.5 | 71,160.9 | 1.06× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 9,157.1 | 8,569.1 | 1.07× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 9,057.6 | 8,412.6 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: transpose | 1,024 elements | 191.5 | 177.0 | 1.08× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 9,471.1 | 8,694.6 | 1.09× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 595.0 | 544.0 | 1.09× faster |
| Array method: tolist | 1,024 elements | 18,298.2 | 16,693.6 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,441.9 | 66,342.8 | 1.11× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,890.6 | 6,188.6 | 1.11× faster |
| Array method: tobytes | 3 elements | 97.9 | 87.5 | 1.12× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,020.6 | 4,432.1 | 1.13× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,764.2 | 10,356.1 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,240.7 | 51,265.6 | 1.14× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,927.0 | 3,455.5 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 235.5 | 204.5 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: reshape | 1,024 elements | 174.9 | 150.8 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 297.7 | 256.6 | 1.16× faster |
| Array method: transpose | 3 elements | 198.5 | 169.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,228.7 | 1,039.9 | 1.18× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 5,022.6 | 4,248.1 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 144.0 | 119.0 | 1.21× faster |
| zeros | 1,024 elements | 204.7 | 166.6 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: reshape | 3 elements | 168.8 | 137.0 | 1.23× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,629.2 | 10,181.6 | 1.24× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Array method: ravel | 1,024 elements | 114.3 | 91.0 | 1.26× faster |
| Array method: ravel | 3 elements | 113.8 | 90.2 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 840.0 | 650.0 | 1.29× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 4,876.5 | 3,718.0 | 1.31× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 338,120.8 | 257,708.7 | 1.31× faster |
| nvarray | 3 elements | 129.6 | 97.7 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.5 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,794.5 | 3,569.5 | 1.34× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 352.0 | 260.0 | 1.35× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,198.1 | 6,045.1 | 1.36× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 354.5 | 261.0 | 1.36× faster |
| Column-major output: add | 16 × 8, float64, transposed | 371.5 | 273.5 | 1.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,155.1 | 9,660.0 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,449.6 | 1,063.5 | 1.36× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,914.7 | 2,129.6 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| empty | 1,024 elements | 156.3 | 113.5 | 1.38× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 415.0 | 300.0 | 1.38× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,947.5 | 3,571.0 | 1.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,795.1 | 9,860.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 355.0 | 251.0 | 1.41× faster |
| Column-major output: add | 16 × 8, int64, transposed | 353.5 | 249.5 | 1.42× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,310.1 | 9,380.1 | 1.42× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 310.0 | 1.42× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,553.1 | 10,951.1 | 1.42× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 343.0 | 241.5 | 1.42× faster |
| empty | 3 elements | 124.8 | 87.8 | 1.42× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 338.5 | 238.0 | 1.42× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 339.5 | 238.5 | 1.42× faster |
| zeros | 3 elements | 128.9 | 90.5 | 1.42× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,280.0 | 1,598.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| sqrt | 1,024 elements | 577.3 | 403.2 | 1.43× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 342.5 | 239.0 | 1.43× faster |
| multiply | 1,024 elements | 433.0 | 301.1 | 1.44× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 344.5 | 239.0 | 1.44× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 11,037.6 | 7,651.6 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,587.0 | 1,098.5 | 1.44× faster |
| random.seed | seed value | 1,380.5 | 951.5 | 1.45× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 352.0 | 241.5 | 1.46× faster |
| Column-major output: less | 16 × 8, float64, transposed | 348.5 | 239.0 | 1.46× faster |
| equal | 1,024 elements | 403.2 | 274.7 | 1.47× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 440.0 | 1.48× faster |
| integer less | 1,024 elements, int64 | 415.2 | 279.5 | 1.49× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 472.5 | 318.0 | 1.49× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,207.0 | 1,484.5 | 1.49× faster |
| integer operator.less | 1,024 elements, int64 | 415.1 | 279.2 | 1.49× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,995.5 | 3,356.0 | 1.49× faster |
| Output reuse: add | 512 × 3, float64 | 655.0 | 440.0 | 1.49× faster |
| integer subtract | 1,024 elements, int64 | 462.0 | 310.0 | 1.49× faster |
| array | 3 elements | 220.5 | 147.8 | 1.49× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.1 | 3,330.0 | 1.49× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 360.5 | 241.5 | 1.49× faster |
| integer greater equal | 1,024 elements, int64 | 409.0 | 273.9 | 1.49× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 385.5 | 258.0 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 599.9 | 1.50× faster |
| integer less equal | 1,024 elements, int64 | 412.1 | 274.1 | 1.50× faster |
| integer operator.greater equal | 1,024 elements, int64 | 420.4 | 279.2 | 1.51× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,474.6 | 10,253.1 | 1.51× faster |
| nvarray | 1,024 elements | 227.6 | 150.2 | 1.52× faster |
| integer equal | 1,024 elements, int64 | 419.5 | 275.6 | 1.52× faster |
| integer operator.less equal | 1,024 elements, int64 | 415.1 | 272.7 | 1.52× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 377,137.7 | 246,995.1 | 1.53× faster |
| mod | 3 elements | 249.3 | 163.1 | 1.53× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| float64 | scalar 3 | 125.0 | 81.5 | 1.53× faster |
| float64 | scalar 1,024 | 125.0 | 81.5 | 1.53× faster |
| greater | 1,024 elements | 401.0 | 260.7 | 1.54× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 650.0 | 1.54× faster |
| greater equal | 1,024 elements | 421.7 | 273.8 | 1.54× faster |
| less equal | 1,024 elements | 423.2 | 274.0 | 1.54× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 220.0 | 1.55× faster |
| integer greater | 1,024 elements, int64 | 417.3 | 269.7 | 1.55× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,781.1 | 7,606.6 | 1.55× faster |
| integer multiply | 1,024 elements, int64 | 610.5 | 393.7 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 899.9 | 1.56× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,651.1 | 8,130.6 | 1.56× faster |
| radians | 3 elements | 217.4 | 139.0 | 1.56× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: multiply | 512 × 3, float64 | 690.0 | 440.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| deg2rad | 3 elements | 217.0 | 138.0 | 1.57× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,647.5 | 3,583.5 | 1.58× faster |
| Array protocol: unpickle | 3 int64 elements | 2,639.3 | 1,673.0 | 1.58× faster |
| remainder | 3 elements | 256.4 | 162.5 | 1.58× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,810.1 | 3,680.1 | 1.58× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,800.0 | 3,670.1 | 1.58× faster |
| maximum | 1,024 elements | 436.1 | 274.9 | 1.59× faster |
| iterable | 3 elements | 112.5 | 70.5 | 1.60× faster |
| random.rand | 1,024 elements | 3,897.5 | 2,442.0 | 1.60× faster |
| integer operator.equal | 1,024 elements, int64 | 415.2 | 259.9 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 560.0 | 350.0 | 1.60× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| arctan | 1,024 elements | 3,469.5 | 2,168.0 | 1.60× faster |
| Array method: copy | 1,024 elements | 315.4 | 196.6 | 1.60× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,080.1 | 3,159.5 | 1.61× faster |
| iterable | 1,024 elements | 113.5 | 70.5 | 1.61× faster |
| integer operator.subtract | 1,024 elements, int64 | 502.4 | 311.9 | 1.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 650.0 | 1.62× faster |
| degrees | 3 elements | 221.6 | 136.4 | 1.62× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 350.0 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,800.5 | 9,700.0 | 1.63× faster |
| Output reuse: trunc | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| operator.xor | 1,024 elements | 477.1 | 292.1 | 1.63× faster |
| bitwise and | 1,024 elements | 494.7 | 302.7 | 1.63× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,286.7 | 7,516.6 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| less | 1,024 elements | 424.8 | 259.4 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 760.0 | 1.64× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,270.1 | 3,808.0 | 1.65× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 290.1 | 1.65× faster |
| floor divide | 1,024 elements | 4,920.8 | 2,973.1 | 1.66× faster |
| Output reuse: floor | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| Array method: copy | 3 elements | 173.1 | 104.4 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| isnan | 1,024 elements | 387.0 | 233.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,900.0 | 1.66× faster |
| fabs | 3 elements | 234.5 | 141.0 | 1.66× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,350.0 | 5,600.0 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.1 | 6,270.1 | 1.68× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| integer operator.multiply | 1,024 elements, int64 | 621.1 | 369.3 | 1.68× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| integer not equal | 1,024 elements, int64 | 464.5 | 275.7 | 1.68× faster |
| bitwise or | 1,024 elements | 517.6 | 306.8 | 1.69× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,340.2 | 2,572.3 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| Array method: all | 1,024 elements | 833.4 | 493.1 | 1.69× faster |
| integer operator.greater | 1,024 elements, int64 | 437.4 | 258.6 | 1.69× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| divide | 3 elements | 238.9 | 140.7 | 1.70× faster |
| isinf | 1,024 elements | 388.0 | 228.5 | 1.70× faster |
| Arguments: bincount weights | 512 elements | 985.0 | 580.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 999.9 | 1.70× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 23,773.8 | 13,972.2 | 1.70× faster |
| not equal | 1,024 elements | 443.4 | 260.5 | 1.70× faster |
| trunc | 3 elements | 249.5 | 146.5 | 1.70× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 520.2 | 305.2 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| arcsinh | 1,024 elements | 6,934.1 | 4,057.5 | 1.71× faster |
| bitwise xor | 1,024 elements | 507.9 | 296.8 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| Array method: flatten | 3 elements | 180.7 | 105.2 | 1.72× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 14,316.1 | 8,327.1 | 1.72× faster |
| logical xor | 3 elements | 244.2 | 141.0 | 1.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 1,120.1 | 1.74× faster |
| fromiter | 3 elements | 436.0 | 250.0 | 1.74× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,683.0 | 2,110.5 | 1.75× faster |
| rad2deg | 3 elements | 217.2 | 124.2 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: bincount weights | 8 elements | 385.0 | 220.0 | 1.75× faster |
| Output reuse: negative | 512 × 3, float64 | 525.0 | 300.0 | 1.75× faster |
| Output reuse: divide | 512 × 3, float64 | 770.0 | 440.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,101.0 | 5,200.0 | 1.75× faster |
| Output reuse: divmod | 8 × 3, float64 | 860.0 | 490.0 | 1.76× faster |
| logical and | 1,024 elements | 749.2 | 426.2 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,900.0 | 1.76× faster |
| Output reuse: abs | 512 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| Array method: flatten | 1,024 elements | 342.5 | 194.7 | 1.76× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 510.9 | 290.4 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,500.0 | 1.76× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 340.0 | 1.76× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.5 | 260.2 | 1.77× faster |
| true divide | 3 elements | 237.7 | 134.6 | 1.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 730.0 | 1.77× faster |
| logical or | 1,024 elements | 744.3 | 420.7 | 1.77× faster |
| Arguments: take clip | 512 × 3, float64 | 1,880.0 | 1,060.0 | 1.77× faster |
| arcsinh | 3 elements | 253.0 | 142.5 | 1.78× faster |
| where(condition): 1d | 8 elements | 320.0 | 180.0 | 1.78× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 772.0 | 433.5 | 1.78× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| sinh | 3 elements | 254.5 | 142.5 | 1.79× faster |
| arctan2 | 3 elements | 259.6 | 144.4 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 500.0 | 1.80× faster |
| concatenate | 3 elements | 381.0 | 211.5 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 6,120.0 | 3,390.0 | 1.81× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| empty like | 3 elements | 206.0 | 114.0 | 1.81× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,617.3 | 14,156.7 | 1.81× faster |
| floor divide | 3 elements | 262.6 | 145.0 | 1.81× faster |
| Output reuse: sign | 512 × 3, float64 | 960.1 | 530.0 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 870.1 | 480.0 | 1.81× faster |
| true divide | 1,024 elements | 466.8 | 257.3 | 1.81× faster |
| integer multiply | 3 elements, int64 | 241.3 | 133.0 | 1.81× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 380.0 | 1.82× faster |
| integer add | 3 elements, int64 | 261.2 | 143.7 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: minimum | 512 × 3, float64 | 910.0 | 500.0 | 1.82× faster |
| Output reuse: clip | 512 × 3, float64 | 1,770.0 | 970.0 | 1.82× faster |
| ndim | 3 elements | 161.5 | 88.5 | 1.82× faster |
| integer minimum | 1,024 elements, int64 | 430.6 | 235.6 | 1.83× faster |
| Array method: astype | 3 elements | 220.2 | 120.3 | 1.83× faster |
| ndim | 1,024 elements | 162.0 | 88.5 | 1.83× faster |
| exp | 1,024 elements | 3,192.5 | 1,743.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.5 | 1.83× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,181.6 | 4,463.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| sin out | 8 elements | 330.0 | 180.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 599.9 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 599.9 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.5 | 600.0 | 1.83× faster |
| divide | 1,024 elements | 477.9 | 260.3 | 1.84× faster |
| logical not | 1,024 elements | 674.7 | 367.2 | 1.84× faster |
| operator.divmod | 3 elements | 572.9 | 310.7 | 1.84× faster |
| arcsin | 3 elements | 242.5 | 131.5 | 1.84× faster |
| integer maximum | 1,024 elements, int64 | 444.4 | 240.9 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,200.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 650.0 | 1.85× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Output reuse: less equal | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| integer divmod | 3 elements, int64 | 549.7 | 296.9 | 1.85× faster |
| Output reuse: exp | 512 × 3, float64 | 4,870.0 | 2,630.1 | 1.85× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,450.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,950.0 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.5 | 5,200.0 | 1.87× faster |
| log10 | 3 elements | 246.5 | 132.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.5 | 5,400.0 | 1.87× faster |
| logical or | 3 elements | 245.6 | 131.3 | 1.87× faster |
| log1p | 3 elements | 246.0 | 131.5 | 1.87× faster |
| expm1 | 3 elements | 246.0 | 131.5 | 1.87× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 730.0 | 390.0 | 1.87× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 750.0 | 400.0 | 1.88× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,330.0 | 1,240.0 | 1.88× faster |
| log | 3 elements | 236.0 | 125.5 | 1.88× faster |
| frombuffer.writable | 1,024 elements | 185.5 | 98.5 | 1.88× faster |
| bitwise or | 3 elements | 245.0 | 129.9 | 1.89× faster |
| arctan | 3 elements | 241.5 | 128.0 | 1.89× faster |
| Output reuse: equal | 512 × 3, float64 | 605.0 | 320.0 | 1.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,250.0 | 5,400.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| frombuffer.writable | 3 elements | 185.5 | 97.5 | 1.90× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| subtract | 1,024 elements | 456.9 | 239.7 | 1.91× faster |
| integer negative | 1,024 elements, int64 | 365.6 | 191.8 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,150.0 | 2,700.0 | 1.91× faster |
| exp | 3 elements | 239.5 | 125.5 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.1 | 670.0 | 1.91× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 810.0 | 1.91× faster |
| integer pow | 3 elements, int64 | 240.2 | 125.4 | 1.92× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 600.0 | 1.92× faster |
| integer subtract | 3 elements, int64 | 254.0 | 132.5 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.5 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 260.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,550.5 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| integer power | 3 elements, int64 | 242.4 | 125.0 | 1.94× faster |
| trunc | 1,024 elements | 418.0 | 215.5 | 1.94× faster |
| log2 | 3 elements | 242.5 | 125.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| Array method: max | 1,024 elements | 492.9 | 253.9 | 1.94× faster |
| ceil | 1,024 elements | 368.5 | 189.8 | 1.94× faster |
| random.uniform | 1,024 elements | 4,856.6 | 2,500.5 | 1.94× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.5 | 8,200.0 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 210.0 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| fmin | 1,024 elements | 472.5 | 241.5 | 1.96× faster |
| add | 1,024 elements | 450.2 | 230.1 | 1.96× faster |
| fmax | 1,024 elements | 481.5 | 245.0 | 1.97× faster |
| bitwise xor | 3 elements | 241.8 | 123.0 | 1.97× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 310.1 | 1.97× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| sin | 3 elements | 219.8 | 111.3 | 1.97× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 400.0 | 1.97× faster |
| right shift | 3 elements | 243.6 | 123.1 | 1.98× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 376.0 | 190.0 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 236.5 | 119.5 | 1.98× faster |
| expm1 | 1,024 elements | 3,881.5 | 1,961.0 | 1.98× faster |
| Array method: min | 1,024 elements | 474.6 | 239.7 | 1.98× faster |
| Arguments: astype dtype | 512 × 3, float64 | 555.0 | 280.0 | 1.98× faster |
| bitwise and | 3 elements | 244.3 | 123.2 | 1.98× faster |
| signbit | 3 elements | 233.0 | 117.5 | 1.98× faster |
| Array protocol: pickle | 3 int64 elements | 3,868.9 | 1,950.7 | 1.98× faster |
| integer equal | 3 elements, int64 | 254.3 | 128.2 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.5 | 6,600.1 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,730.1 | 3,890.0 | 1.99× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 795.0 | 400.0 | 1.99× faster |
| hypot | 3 elements | 255.6 | 128.5 | 1.99× faster |
| integer maximum | 3 elements, int64 | 241.5 | 121.2 | 1.99× faster |
| integer less | 3 elements, int64 | 253.7 | 127.3 | 1.99× faster |
| left shift | 3 elements | 242.8 | 121.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 420.0 | 210.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 395.0 | 2.00× faster |
| less | 3 elements | 249.2 | 124.4 | 2.00× faster |
| unique: return counts | 512 elements | 7,595.0 | 3,780.0 | 2.01× faster |
| not equal | 3 elements | 250.5 | 124.6 | 2.01× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,270.0 | 1,626.0 | 2.01× faster |
| logical and | 3 elements | 245.3 | 121.8 | 2.01× faster |
| copy | 1,024 elements | 480.5 | 238.5 | 2.01× faster |
| right shift | 1,024 elements | 550.0 | 272.9 | 2.02× faster |
| integer greater | 3 elements, int64 | 254.8 | 126.3 | 2.02× faster |
| integer add | 1,024 elements, int64 | 467.3 | 231.5 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,850.5 | 10,800.0 | 2.02× faster |
| integer not equal | 3 elements, int64 | 254.3 | 125.5 | 2.03× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,295.0 | 1,132.0 | 2.03× faster |
| column stack | 1,024 elements | 1,750.0 | 862.5 | 2.03× faster |
| less equal | 3 elements | 251.6 | 123.8 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 1,500.0 | 2.03× faster |
| Output reuse: isnan | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 510.0 | 2.04× faster |
| sign | 1,024 elements | 704.2 | 344.7 | 2.04× faster |
| copy | 3 elements | 304.5 | 149.0 | 2.04× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 397.5 | 194.5 | 2.04× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 900.0 | 440.0 | 2.05× faster |
| Output reuse: fmin | 512 × 3, float64 | 900.0 | 440.0 | 2.05× faster |
| integer operator.add | 3 elements, int64 | 280.8 | 136.9 | 2.05× faster |
| minimum | 1,024 elements | 457.9 | 223.2 | 2.05× faster |
| log1p | 1,024 elements | 5,107.5 | 2,489.5 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 720.0 | 2.06× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 905.0 | 440.0 | 2.06× faster |
| tan | 3 elements | 218.3 | 106.1 | 2.06× faster |
| Output reuse: floor divide | 8 × 3, float64 | 535.0 | 260.0 | 2.06× faster |
| Array method: astype | 1,024 elements | 451.8 | 219.3 | 2.06× faster |
| integer remainder | 3 elements, int64 | 240.7 | 116.8 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 320.0 | 2.06× faster |
| rint | 3 elements | 243.5 | 118.0 | 2.06× faster |
| square | 3 elements | 241.5 | 117.0 | 2.06× faster |
| abs | 1,024 elements | 391.5 | 189.6 | 2.06× faster |
| floor | 1,024 elements | 375.7 | 181.9 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 150.0 | 2.07× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 670.0 | 324.0 | 2.07× faster |
| integer mod | 3 elements, int64 | 240.5 | 116.2 | 2.07× faster |
| square | 1,024 elements | 426.5 | 205.5 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| integer greater equal | 3 elements, int64 | 250.9 | 120.8 | 2.08× faster |
| integer operator.subtract | 3 elements, int64 | 266.1 | 128.0 | 2.08× faster |
| isfinite | 3 elements | 243.5 | 117.0 | 2.08× faster |
| arccos | 3 elements | 224.5 | 107.8 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,160.0 | 2,950.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,200.5 | 6,800.0 | 2.09× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 940.0 | 450.0 | 2.09× faster |
| Output reuse: fmax | 512 × 3, float64 | 920.0 | 440.0 | 2.09× faster |
| isnan | 3 elements | 248.0 | 118.5 | 2.09× faster |
| cos | 3 elements | 219.9 | 105.0 | 2.09× faster |
| fmin.different | 1,024 elements | 448.5 | 214.0 | 2.10× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| empty like | 1,024 elements | 240.5 | 114.5 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.5 | 500.0 | 2.10× faster |
| integer operator.multiply | 3 elements, int64 | 268.1 | 127.6 | 2.10× faster |
| equal | 3 elements | 248.0 | 118.0 | 2.10× faster |
| Output reuse: remainder | 8 × 3, float64 | 515.0 | 245.0 | 2.10× faster |
| operator.right shift | 1,024 elements | 561.9 | 267.2 | 2.10× faster |
| left shift | 1,024 elements | 508.4 | 241.5 | 2.11× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 473.0 | 224.5 | 2.11× faster |
| 3D vector component-wise division | pre-existing rows | 265.2 | 125.7 | 2.11× faster |
| Output reuse: log | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| absolute | 1,024 elements | 396.9 | 188.0 | 2.11× faster |
| Output reuse: invert | 512 × 3, int64 | 570.1 | 270.0 | 2.11× faster |
| greater equal | 3 elements | 262.2 | 124.1 | 2.11× faster |
| integer less equal | 3 elements, int64 | 252.3 | 119.4 | 2.11× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,201.0 | 5,300.0 | 2.11× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,300.0 | 2.12× faster |
| integer floor divide | 3 elements, int64 | 274.1 | 129.5 | 2.12× faster |
| integer negative | 3 elements, int64 | 224.8 | 106.1 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| isinf | 3 elements | 249.0 | 117.0 | 2.13× faster |
| sign | 3 elements | 224.4 | 105.4 | 2.13× faster |
| diagonal | 32 × 32 | 557.5 | 261.5 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| integer abs | 3 elements, int64 | 219.2 | 102.7 | 2.13× faster |
| negative | 1,024 elements | 388.4 | 181.9 | 2.14× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 983.0 | 460.0 | 2.14× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 145.0 | 2.14× faster |
| invert | 3 elements | 219.0 | 102.4 | 2.14× faster |
| concatenate | 1,024 elements | 841.0 | 393.0 | 2.14× faster |
| bitwise invert | 3 elements | 213.9 | 99.9 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 415.0 | 193.5 | 2.14× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 414.0 | 193.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| integer operator.negative | 1,024 elements, int64 | 406.8 | 188.1 | 2.16× faster |
| maximum | 3 elements | 245.7 | 113.6 | 2.16× faster |
| 2D vector component-wise division | pre-existing rows | 272.1 | 125.6 | 2.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.5 | 4,800.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 599.9 | 2.17× faster |
| minimum | 3 elements | 256.9 | 118.5 | 2.17× faster |
| size | 1,024 elements | 197.5 | 91.0 | 2.17× faster |
| greater | 3 elements | 258.0 | 118.8 | 2.17× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,065.0 | 490.0 | 2.17× faster |
| integer operator.power | 3 elements, int64 | 275.1 | 126.4 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 5,050.0 | 2.18× faster |
| integer minimum | 3 elements, int64 | 253.5 | 116.3 | 2.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 550.5 | 2.18× faster |
| size | 3 elements | 198.5 | 91.0 | 2.18× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 236.4 | 108.2 | 2.18× faster |
| signbit | 1,024 elements | 374.5 | 171.0 | 2.19× faster |
| Output reuse: power | 512 × 3, float64 | 10,660.1 | 4,865.0 | 2.19× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,600.0 | 730.0 | 2.19× faster |
| integer operator.bitwise or | 3 elements, int64 | 281.5 | 128.3 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,550.0 | 4,800.0 | 2.20× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 376.0 | 171.0 | 2.20× faster |
| isfinite | 1,024 elements | 380.5 | 173.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 499.9 | 2.20× faster |
| integer absolute | 3 elements, int64 | 215.3 | 97.6 | 2.21× faster |
| Output reuse: cos | 512 × 3, float64 | 5,810.1 | 2,630.0 | 2.21× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 470.0 | 2.21× faster |
| operator.left shift | 3 elements | 273.7 | 123.6 | 2.21× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,182.0 | 984.0 | 2.22× faster |
| integer abs | 1,024 elements, int64 | 445.4 | 200.7 | 2.22× faster |
| operator.floordiv | 3 elements | 268.2 | 120.8 | 2.22× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 22,273.7 | 10,023.6 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| Output reuse: sin | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| integer operator.less | 3 elements, int64 | 265.3 | 119.2 | 2.23× faster |
| integer operator.not equal | 3 elements, int64 | 276.1 | 124.0 | 2.23× faster |
| integer positive | 3 elements, int64 | 225.1 | 100.9 | 2.23× faster |
| operator.left shift | 1,024 elements | 527.1 | 236.1 | 2.23× faster |
| integer operator.add | 1,024 elements, int64 | 487.9 | 218.5 | 2.23× faster |
| atleast 1d | 1,024 elements | 201.0 | 90.0 | 2.23× faster |
| integer operator.greater equal | 3 elements, int64 | 265.9 | 119.0 | 2.23× faster |
| integer absolute | 1,024 elements, int64 | 434.9 | 194.5 | 2.24× faster |
| operator.xor | 3 elements | 271.9 | 121.5 | 2.24× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 6,300.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,900.0 | 2.24× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 4,800.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 350.1 | 2.26× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,310.0 | 580.0 | 2.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| copysign | 3 elements | 255.5 | 112.5 | 2.27× faster |
| rint | 1,024 elements | 451.0 | 198.5 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| sqrt | 3 elements | 220.0 | 96.8 | 2.27× faster |
| operator.divmod | 1,024 elements | 1,914.9 | 839.9 | 2.28× faster |
| negative | 3 elements | 230.5 | 101.0 | 2.28× faster |
| atleast 1d | 3 elements | 205.5 | 90.0 | 2.28× faster |
| integer operator.greater | 3 elements, int64 | 272.1 | 119.1 | 2.28× faster |
| pow | 1,024 elements | 6,813.2 | 2,980.7 | 2.29× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,350.5 | 8,900.0 | 2.29× faster |
| column stack | 3 elements | 1,145.0 | 500.0 | 2.29× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 534.5 | 233.0 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| floor | 3 elements | 220.7 | 96.2 | 2.29× faster |
| Array method: max | 3 elements | 376.0 | 163.7 | 2.30× faster |
| copysign | 1,024 elements | 734.5 | 319.5 | 2.30× faster |
| positive | 3 elements | 220.7 | 96.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| 3D vector absolute value | pre-existing rows | 230.3 | 100.1 | 2.30× faster |
| integer operator.remainder | 3 elements, int64 | 290.3 | 125.9 | 2.31× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,615.0 | 700.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| integer operator.bitwise and | 3 elements, int64 | 282.3 | 122.1 | 2.31× faster |
| operator.right shift | 3 elements | 280.6 | 121.2 | 2.32× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 250.0 | 2.32× faster |
| integer operator.less equal | 3 elements, int64 | 278.7 | 120.0 | 2.32× faster |
| bitwise not | 1,024 elements | 459.2 | 197.6 | 2.32× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 185.0 | 2.32× faster |
| absolute | 3 elements | 233.3 | 100.1 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.5 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| integer operator.equal | 3 elements, int64 | 278.1 | 119.1 | 2.34× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,360.0 | 1,010.0 | 2.34× faster |
| integer divmod | 1,024 elements, int64 | 1,922.1 | 821.9 | 2.34× faster |
| arange | 3 elements | 288.6 | 122.9 | 2.35× faster |
| fmin | 3 elements | 268.0 | 114.0 | 2.35× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,545.0 | 2,780.0 | 2.35× faster |
| result type | 1,024 elements | 166.0 | 70.4 | 2.36× faster |
| bitwise not | 3 elements | 235.3 | 99.6 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| add | 3 elements | 244.4 | 103.4 | 2.36× faster |
| reshape | 1,024 elements | 518.0 | 219.0 | 2.37× faster |
| arccos | 1,024 elements | 4,470.3 | 1,888.7 | 2.37× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,693.1 | 3,248.0 | 2.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 400.0 | 2.38× faster |
| vstack | 1,024 elements | 1,677.0 | 705.5 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,780.1 | 2,850.0 | 2.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,900.0 | 2.38× faster |
| power | 1,024 elements | 7,169.0 | 3,012.3 | 2.38× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 778.0 | 326.5 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.5 | 1,300.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,500.0 | 4,400.0 | 2.39× faster |
| atleast 2d | 1,024 elements | 389.0 | 163.0 | 2.39× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| fmax | 3 elements | 276.5 | 115.5 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 4,800.0 | 2.40× faster |
| integer operator.absolute | 1,024 elements, int64 | 452.1 | 188.5 | 2.40× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| where(condition): 1d | 512 elements | 1,200.1 | 500.0 | 2.40× faster |
| nanmax | 1,024 elements, finite/NaN | 1,844.5 | 766.5 | 2.41× faster |
| logical not | 3 elements | 237.4 | 98.5 | 2.41× faster |
| result type | 3 elements | 165.6 | 68.7 | 2.41× faster |
| nanmin | 1,024 elements, finite/NaN | 1,796.0 | 745.0 | 2.41× faster |
| atleast 2d | 3 elements | 393.5 | 163.0 | 2.41× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,869.1 | 2,016.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| bincount | 3 elements | 261.0 | 108.0 | 2.42× faster |
| integer operator.invert | 3 elements, int64 | 234.2 | 96.9 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,300.5 | 2.42× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| invert | 1,024 elements | 436.4 | 180.2 | 2.42× faster |
| unravel index | 3 elements | 553.5 | 228.5 | 2.42× faster |
| abs | 3 elements | 234.0 | 96.6 | 2.42× faster |
| bitwise invert | 1,024 elements | 468.1 | 193.2 | 2.42× faster |
| integer positive | 1,024 elements, int64 | 464.9 | 191.7 | 2.43× faster |
| divmod | 1,024 elements | 5,207.8 | 2,146.0 | 2.43× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,150.5 | 8,300.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 210.0 | 2.43× faster |
| 2D vector absolute value | pre-existing rows | 227.2 | 93.5 | 2.43× faster |
| arcsin | 1,024 elements | 4,496.0 | 1,850.0 | 2.43× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,650.0 | 1,500.0 | 2.43× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 104,546.3 | 42,947.0 | 2.43× faster |
| ceil | 3 elements | 219.6 | 90.2 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,150.0 | 2.43× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,668.1 | 4,791.1 | 2.44× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 763.5 | 313.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,250.0 | 4,200.0 | 2.44× faster |
| integer operator.positive | 1,024 elements, int64 | 476.4 | 195.2 | 2.44× faster |
| 2D vector unary plus | pre-existing rows | 233.7 | 95.7 | 2.44× faster |
| integer operator.positive | 3 elements, int64 | 243.0 | 99.5 | 2.44× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,350.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| searchsorted | 1,024 elements | 9,200.6 | 3,763.5 | 2.44× faster |
| frombuffer | 3 elements | 221.5 | 90.5 | 2.45× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,009.0 | 412.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,000.0 | 2.45× faster |
| frombuffer | 1,024 elements | 220.5 | 90.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| pow | 3 elements | 259.0 | 105.5 | 2.45× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,090.1 | 2.46× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,610.1 | 4,720.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,900.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,100.0 | 2.46× faster |
| operator.floordiv | 1,024 elements | 1,266.3 | 513.9 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,300.0 | 2.47× faster |
| Array method: min | 3 elements | 388.3 | 157.4 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,800.0 | 2.47× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,900.0 | 4,800.0 | 2.48× faster |
| power | 3 elements | 276.4 | 111.4 | 2.48× faster |
| Array method: prod | 3 elements | 440.0 | 177.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,450.5 | 3,800.0 | 2.49× faster |
| log2 | 1,024 elements | 3,628.5 | 1,458.5 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,850.0 | 2.49× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,560.0 | 1,425.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 999.9 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 999.9 | 2.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.5 | 500.0 | 2.50× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,565.0 | 625.0 | 2.50× faster |
| integer floor divide | 1,024 elements, int64 | 1,246.4 | 496.1 | 2.51× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 175.0 | 2.51× faster |
| Arguments: unique equal nan | 512 elements | 6,995.1 | 2,780.0 | 2.52× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,050.5 | 2.52× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.5 | 4,200.0 | 2.52× faster |
| Arguments: index range | 512 × 3, float64 | 17,040.2 | 6,740.1 | 2.53× faster |
| diag | 32 elements | 987.0 | 390.0 | 2.53× faster |
| integer operator.absolute | 3 elements, int64 | 248.5 | 98.1 | 2.53× faster |
| isscalar | 1,024 elements | 626.5 | 247.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.5 | 1,300.0 | 2.54× faster |
| isscalar | 3 elements | 625.0 | 245.5 | 2.55× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,070.1 | 1,205.0 | 2.55× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.1 | 2,930.0 | 2.55× faster |
| Output reuse: log | 512 × 3, float64 | 5,570.0 | 2,180.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| integer operator.negative | 3 elements, int64 | 250.2 | 97.9 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,250.0 | 2.56× faster |
| 3D vector negation | pre-existing rows | 235.8 | 92.1 | 2.56× faster |
| full | 1,024 elements | 724.0 | 282.5 | 2.56× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,875.0 | 730.0 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 4,200.0 | 2.57× faster |
| vstack | 3 elements | 1,269.0 | 493.0 | 2.57× faster |
| integer operator.invert | 1,024 elements, int64 | 458.1 | 177.9 | 2.58× faster |
| reshape | 3 elements | 506.0 | 196.5 | 2.58× faster |
| unravel index | 1,024 elements | 1,947.5 | 756.0 | 2.58× faster |
| subtract | 3 elements | 243.2 | 94.4 | 2.58× faster |
| log | 1,024 elements | 3,783.5 | 1,466.5 | 2.58× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 310.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| shape | 1,024 elements | 183.5 | 71.0 | 2.58× faster |
| bool | scalar 3 | 187.5 | 72.5 | 2.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 3D vector unary plus | pre-existing rows | 247.4 | 95.5 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,100.0 | 2.59× faster |
| round.decimals | 1,024 elements | 2,243.0 | 865.5 | 2.59× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,245.0 | 480.0 | 2.59× faster |
| divmod | 3 elements | 543.5 | 209.3 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,700.0 | 4,500.0 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,000.0 | 2.60× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 12,167.7 | 4,677.1 | 2.60× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,145.0 | 440.0 | 2.60× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,765.1 | 3,750.0 | 2.60× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,580.0 | 2,140.0 | 2.61× faster |
| multiply | 3 elements | 243.2 | 93.2 | 2.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| diag | 3 elements | 760.0 | 290.5 | 2.62× faster |
| 2D vector negation | pre-existing rows | 238.0 | 90.9 | 2.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,800.0 | 4,500.0 | 2.62× faster |
| where(condition): 2d | 512 × 2 | 4,355.1 | 1,660.0 | 2.62× faster |
| nonzero | 3 elements | 408.0 | 155.5 | 2.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 950.0 | 2.63× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,185.0 | 450.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,100.0 | 2.64× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,160.0 | 440.0 | 2.64× faster |
| shape | 3 elements | 183.5 | 69.5 | 2.64× faster |
| Output reuse: sin | 512 × 3, float64 | 6,180.0 | 2,340.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,050.0 | 2.65× faster |
| bool | scalar 1,024 | 191.0 | 72.0 | 2.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,150.0 | 4,200.0 | 2.65× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 820.0 | 2.66× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,130.0 | 425.0 | 2.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,700.0 | 4,400.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 690.0 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| array equiv | 3 elements | 1,056.0 | 395.5 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,600.0 | 4,700.0 | 2.68× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,260.0 | 470.0 | 2.68× faster |
| transpose | 1 × 3 | 308.5 | 115.0 | 2.68× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,100.0 | 410.0 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,150.5 | 4,900.0 | 2.68× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 350.0 | 2.69× faster |
| around.decimals | 3 elements | 1,624.5 | 604.0 | 2.69× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 290.0 | 2.69× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 840.0 | 2.69× faster |
| array equal | 1,024 elements | 1,127.5 | 419.0 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 4,300.0 | 2.70× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,530.1 | 2,790.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: sum | 512 × 3, float64 | 4,890.0 | 1,810.0 | 2.70× faster |
| transpose | 16 × 64 | 313.5 | 116.0 | 2.70× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,380.1 | 880.0 | 2.70× faster |
| arctan2 | 1,024 elements | 8,413.8 | 3,110.1 | 2.71× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,980.0 | 730.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 699.9 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 699.9 | 2.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,920.0 | 1,440.0 | 2.72× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 800.0 | 2.72× faster |
| ones | 1,024 elements | 780.6 | 286.4 | 2.73× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,400.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 4,500.0 | 2.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 950.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,650.0 | 4,250.0 | 2.74× faster |
| sin out | 512 elements | 2,250.0 | 820.0 | 2.74× faster |
| array equiv | 1,024 elements | 1,478.0 | 538.5 | 2.74× faster |
| Array method: any | 3 elements | 735.0 | 267.5 | 2.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,650.0 | 4,600.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| round.decimals | 3 elements | 1,758.0 | 638.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,700.0 | 4,600.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,050.0 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,600.0 | 4,200.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 4,700.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| eye | 2 × 2 | 763.5 | 275.5 | 2.77× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| count nonzero | 3 elements | 225.0 | 81.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,950.5 | 4,300.0 | 2.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 4,100.0 | 2.78× faster |
| diagonal | 1 × 3 | 526.0 | 189.0 | 2.78× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,780.2 | 6,746.1 | 2.78× faster |
| eye | 32 × 32 | 1,019.5 | 366.0 | 2.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 4,200.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,400.0 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,350.5 | 1,200.0 | 2.79× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 292.5 | 104.5 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,600.0 | 4,500.0 | 2.80× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 150.0 | 2.80× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,650.0 | 1,300.0 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,750.0 | 2,400.0 | 2.81× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 750.0 | 2.81× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| logical xor | 1,024 elements | 898.4 | 318.3 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 411.2 | 145.0 | 2.84× faster |
| around.decimals | 1,024 elements | 2,412.5 | 849.0 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,650.5 | 4,100.0 | 2.84× faster |
| all | 1,024 elements | 1,329.7 | 467.8 | 2.84× faster |
| Output reuse: greater | 8 × 3, float64 | 455.0 | 160.0 | 2.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| fmin.different | 3 elements | 240.0 | 84.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.5 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.5 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 2,550.0 | 2.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,200.0 | 6,000.0 | 2.87× faster |
| outer | 1,024 elements | 6,535.6 | 2,278.0 | 2.87× faster |
| sinh | 1,024 elements | 6,958.6 | 2,421.0 | 2.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,650.5 | 4,400.0 | 2.88× faster |
| sort | 3 elements, non-monotonic | 609.0 | 211.5 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| Output reuse: stack | 8 × 3, float64 | 1,700.1 | 590.0 | 2.88× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,110.0 | 730.0 | 2.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,150.0 | 4,200.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| stack | 1,024 elements | 1,794.5 | 618.4 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| flip | 3 elements | 351.0 | 120.5 | 2.91× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,750.5 | 600.0 | 2.92× faster |
| normalize | 1,024 elements | 1,874.3 | 642.1 | 2.92× faster |
| full like | 1,024 elements | 886.0 | 303.5 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 650.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 699.9 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,050.5 | 700.0 | 2.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 4,300.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,200.0 | 2.93× faster |
| Output reuse: positive | 512 × 3, float64 | 880.0 | 300.0 | 2.93× faster |
| interp.periodic | 1,024 elements | 25,426.8 | 8,662.1 | 2.94× faster |
| trace | 32 × 32 | 751.5 | 256.0 | 2.94× faster |
| Arguments: interp period | 512 elements | 10,165.1 | 3,460.0 | 2.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,385.1 | 810.0 | 2.94× faster |
| flip | 1,024 elements | 355.0 | 120.5 | 2.95× faster |
| 3D vector addition | pre-existing rows | 280.3 | 95.1 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,950.5 | 1,000.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,250.5 | 1,100.0 | 2.96× faster |
| integer operator.power | 1,024 elements, int64 | 1,525.0 | 515.5 | 2.96× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,850.1 | 5,010.0 | 2.96× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,890.2 | 5,000.1 | 2.98× faster |
| Arguments: std correction | 512 × 3, float64 | 14,815.1 | 4,970.0 | 2.98× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,750.5 | 3,600.0 | 2.99× faster |
| squeeze | 1 × 3 | 228.5 | 76.5 | 2.99× faster |
| integer power | 1,024 elements, int64 | 1,504.4 | 502.9 | 2.99× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,408.6 | 470.8 | 2.99× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 501.9 | 167.6 | 2.99× faster |
| Output reuse: std | 512 × 3, float64 | 14,750.2 | 4,920.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,600.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,800.0 | 2,600.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.5 | 3,700.0 | 3.00× faster |
| Array protocol: iter | 3 int64 elements | 466.2 | 154.6 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,250.0 | 2,400.0 | 3.02× faster |
| arange | 1,024 elements | 622.6 | 205.8 | 3.03× faster |
| frombuffer.offset | 3 elements | 408.5 | 135.0 | 3.03× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 340.0 | 3.03× faster |
| 2D vector addition | pre-existing rows | 283.3 | 93.5 | 3.03× faster |
| int64 | scalar 3 | 215.5 | 71.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,250.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,250.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| int64 | scalar 1,024 | 218.0 | 71.5 | 3.05× faster |
| Array method: sum | 1,024 elements | 521.2 | 170.9 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.5 | 2,000.0 | 3.05× faster |
| Arguments: index range | 8 × 3, float64 | 1,435.1 | 470.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.5 | 900.0 | 3.06× faster |
| moveaxis | 16 × 64 | 2,002.0 | 655.0 | 3.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,650.5 | 2,500.0 | 3.06× faster |
| Output reuse: clip | 8 × 3, float64 | 1,485.0 | 485.1 | 3.06× faster |
| integer pow | 1,024 elements, int64 | 1,495.4 | 488.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,250.0 | 5,300.0 | 3.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.0 | 600.0 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,750.5 | 2,200.0 | 3.07× faster |
| array equal | 3 elements | 855.0 | 278.5 | 3.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 43,137.9 | 14,041.1 | 3.07× faster |
| Arguments: take clip | 8 × 3, float64 | 830.0 | 270.0 | 3.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,150.0 | 2,000.0 | 3.08× faster |
| 3D vector addition | indexed row, tuple as left operand | 522.9 | 170.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.5 | 5,000.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.4 | 90.2 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,050.5 | 5,200.0 | 3.09× faster |
| frombuffer.offset | 1,024 elements | 415.5 | 134.5 | 3.09× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 165.0 | 3.09× faster |
| intp | scalar 3 | 219.5 | 71.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| fliplr | 3 elements | 276.5 | 89.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,950.5 | 4,800.0 | 3.11× faster |
| intp | scalar 1,024 | 216.5 | 69.5 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,200.0 | 5,200.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,500.0 | 3.12× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,250.0 | 720.0 | 3.12× faster |
| 3D vector subtraction | pre-existing rows | 281.5 | 89.9 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.1 | 2,100.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 4,800.0 | 3.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,820.5 | 577.0 | 3.16× faster |
| positive | 1,024 elements | 604.3 | 191.4 | 3.16× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 950.0 | 3.16× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 5,000.0 | 3.16× faster |
| fliplr | 1,024 elements | 280.0 | 88.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.5 | 600.0 | 3.17× faster |
| 2D vector component-wise multiplication | pre-existing rows | 281.3 | 88.8 | 3.17× faster |
| count nonzero | 1,024 elements | 508.5 | 160.5 | 3.17× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 505.9 | 159.3 | 3.18× faster |
| 2D vector subtraction | pre-existing rows | 282.9 | 89.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 160.0 | 3.19× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.1 | 160.0 | 3.19× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.1 | 160.0 | 3.19× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,150.0 | 1,300.0 | 3.19× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 310.0 | 3.19× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 310.0 | 3.19× faster |
| integer remainder | 1,024 elements, int64 | 1,623.6 | 507.5 | 3.20× faster |
| random.randint | 1,024 elements | 8,937.1 | 2,793.0 | 3.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,050.0 | 2,200.0 | 3.20× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 750.0 | 3.21× faster |
| integer mod | 1,024 elements, int64 | 1,631.6 | 507.6 | 3.21× faster |
| ix  | 1,024 elements | 1,667.7 | 518.6 | 3.22× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 517.8 | 161.0 | 3.22× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,930.0 | 600.0 | 3.22× faster |
| Output reuse: right shift | 8 × 3, int64 | 515.0 | 160.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,850.0 | 4,600.0 | 3.23× faster |
| 2D vector addition | indexed row, tuple as right operand | 507.3 | 157.1 | 3.23× faster |
| Array protocol: repr | 1,024 int64 elements | 17,610.1 | 5,450.8 | 3.23× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,300.0 | 3.23× faster |
| matmul | 3 elements | 454.0 | 140.2 | 3.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,450.0 | 2,300.0 | 3.24× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,450.0 | 3.24× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,450.0 | 3.24× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,039.0 | 629.0 | 3.24× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.1 | 320.0 | 3.25× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.4 | 155.0 | 3.26× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,240.0 | 380.0 | 3.26× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 522.0 | 159.8 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,950.0 | 3.28× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,450.0 | 1,050.0 | 3.29× faster |
| linspace: dtype=float64 | 512 samples | 3,455.1 | 1,050.0 | 3.29× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 516.9 | 156.7 | 3.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 999.9 | 3.30× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.0 | 630.0 | 3.30× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,190.0 | 360.0 | 3.31× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 526.0 | 159.0 | 3.31× faster |
| stack | 3 elements | 1,328.1 | 401.1 | 3.31× faster |
| ix  | 3 elements | 1,658.1 | 499.5 | 3.32× faster |
| trace | 1 × 3 | 802.0 | 241.5 | 3.32× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 650.0 | 3.32× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 526.3 | 158.3 | 3.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,950.0 | 3.33× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 540.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 599.9 | 3.33× faster |
| 3D vector addition | indexed row, tuple as right operand | 524.7 | 157.0 | 3.34× faster |
| Arguments: take wrap | 8 × 3, float64 | 870.0 | 260.0 | 3.35× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 503.2 | 149.7 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| flatnonzero | 3 elements | 757.0 | 225.0 | 3.36× faster |
| take | 1,024 elements | 1,439.5 | 426.0 | 3.38× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 511.8 | 151.3 | 3.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,150.0 | 3.39× faster |
| integer divide | 3 elements, int64 | 522.5 | 154.0 | 3.39× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 250.0 | 3.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,980.1 | 2,340.0 | 3.41× faster |
| Output reuse: argmax | 8 × 3, float64 | 785.0 | 230.0 | 3.41× faster |
| cumprod | 1,024 elements | 4,473.3 | 1,310.4 | 3.41× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.5 | 600.0 | 3.42× faster |
| random.rand | 3 elements | 446.5 | 130.5 | 3.42× faster |
| diff | 1,024 elements | 1,620.5 | 473.5 | 3.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,050.0 | 3.43× faster |
| Output reuse: round | 512 × 3, float64 | 960.0 | 280.0 | 3.43× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,753.3 | 511.3 | 3.43× faster |
| isneginf | 1,024 elements | 1,275.0 | 371.5 | 3.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 600.0 | 3.43× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,655.0 | 1,640.0 | 3.45× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,830.0 | 530.0 | 3.45× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| broadcast arrays | 3 elements | 949.0 | 274.5 | 3.46× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 610.0 | 3.46× faster |
| Array method: sum | 3 elements | 369.9 | 106.7 | 3.47× faster |
| Output reuse: mean | 512 × 3, float64 | 5,965.0 | 1,720.0 | 3.47× faster |
| Array method: any | 1,024 elements | 907.0 | 261.5 | 3.47× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 250.0 | 3.48× faster |
| moveaxis | 1 × 3 | 2,020.0 | 579.0 | 3.49× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 522.0 | 149.4 | 3.49× faster |
| argmax | 1,024 elements | 1,076.5 | 308.0 | 3.50× faster |
| broadcast arrays | 1,024 elements | 952.5 | 272.5 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 800.0 | 3.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| mod | 1,024 elements | 4,863.5 | 1,389.5 | 3.50× faster |
| Array method: prod | 1,024 elements | 1,741.5 | 496.5 | 3.51× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 532.5 | 151.8 | 3.51× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,455.1 | 2,125.0 | 3.51× faster |
| integer true divide | 3 elements, int64 | 518.3 | 147.0 | 3.53× faster |
| 2D vector addition | indexed row, tuple as left operand | 535.6 | 151.5 | 3.54× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,210.0 | 625.0 | 3.54× faster |
| repeat | 1,024 elements | 1,870.0 | 528.5 | 3.54× faster |
| diff | 3 elements | 1,384.0 | 391.0 | 3.54× faster |
| Arguments: searchsorted right | 512 elements | 815.0 | 230.0 | 3.54× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 550.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| log10 | 1,024 elements | 5,296.0 | 1,493.0 | 3.55× faster |
| identity | 32 × 32 | 1,387.5 | 391.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| remainder | 1,024 elements | 5,179.6 | 1,445.8 | 3.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,830.0 | 510.0 | 3.59× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 417.7 | 116.4 | 3.59× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.5 | 4,700.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| vecdot | 3 elements | 400.0 | 111.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,350.0 | 1,200.0 | 3.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| deg2rad | 1,024 elements | 1,180.9 | 325.6 | 3.63× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,000.1 | 1,930.0 | 3.63× faster |
| meshgrid | two 32-element vectors | 8,055.1 | 2,219.0 | 3.63× faster |
| integer operator.matmul | 3 elements, int64 | 475.0 | 130.8 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,260.1 | 1,440.0 | 3.65× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,990.1 | 2,460.0 | 3.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,246.2 | 338.6 | 3.68× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,735.0 | 1,285.0 | 3.68× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,614.2 | 3,416.5 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 200.0 | 3.70× faster |
| integer true divide | 1,024 elements, int64 | 1,200.4 | 324.0 | 3.70× faster |
| linspace: retstep=True | 512 samples | 3,230.0 | 870.0 | 3.71× faster |
| identity | 2 × 2 | 1,114.0 | 299.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| ravel multi index | 3 elements | 677.0 | 181.5 | 3.73× faster |
| 2D vector subtraction | existing row, tuple as right operand | 440.9 | 118.2 | 3.73× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,620.5 | 1,238.0 | 3.73× faster |
| Arguments: fromiter count | 512 Python integers | 7,330.1 | 1,960.0 | 3.74× faster |
| fromiter | 1,024 elements | 13,465.7 | 3,600.5 | 3.74× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| linspace: dtype=bool | 512 samples | 3,600.1 | 960.0 | 3.75× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 450.0 | 3.76× faster |
| 2D vector addition | existing row, tuple as left operand | 426.0 | 113.4 | 3.76× faster |
| linspace: dtype=int64 | 512 samples | 4,220.1 | 1,120.0 | 3.77× faster |
| squared distance | 1,024 elements | 1,330.2 | 352.8 | 3.77× faster |
| where | 3 elements | 495.6 | 131.4 | 3.77× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 947.0 | 251.0 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 950.0 | 3.79× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 878.5 | 231.5 | 3.79× faster |
| where | 1,024 elements | 1,081.5 | 284.9 | 3.80× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,785.1 | 470.0 | 3.80× faster |
| Array method: all | 3 elements | 616.1 | 162.2 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| linalg.norm | 1,024 elements | 1,192.7 | 312.1 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| in-place mod | 1,024 elements | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,025.1 | 1,310.0 | 3.84× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 472.0 | 123.0 | 3.84× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.1 | 440.0 | 3.84× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,890.0 | 490.0 | 3.86× faster |
| rollaxis | 16 × 64 | 505.0 | 130.5 | 3.87× faster |
| broadcast shapes | 1,024 elements | 896.0 | 231.5 | 3.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 800.0 | 3.88× faster |
| hstack | 1,024 elements | 1,437.9 | 370.4 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 850.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,737.0 | 446.5 | 3.89× faster |
| 2D vector subtraction | existing row, tuple as left operand | 461.6 | 118.6 | 3.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 950.0 | 3.89× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| radians | 1,024 elements | 1,263.5 | 323.2 | 3.91× faster |
| broadcast shapes | 3 elements | 906.0 | 231.0 | 3.92× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 447.1 | 113.5 | 3.94× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 452.9 | 114.7 | 3.95× faster |
| 3D vector addition | existing row, tuple as left operand | 446.3 | 113.0 | 3.95× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 462.0 | 116.8 | 3.96× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,680.0 | 930.0 | 3.96× faster |
| rad2deg | 1,024 elements | 1,200.2 | 302.6 | 3.97× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 916.5 | 230.0 | 3.98× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 51,836.4 | 12,967.6 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 550.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,480.0 | 370.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.5 | 500.0 | 4.00× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 16,995.6 | 4,237.0 | 4.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 470.0 | 117.0 | 4.02× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,275.0 | 1,310.0 | 4.03× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,189.1 | 3,027.0 | 4.03× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,460.2 | 3,590.0 | 4.03× faster |
| 3D vector subtraction | existing row, tuple as left operand | 477.8 | 118.5 | 4.03× faster |
| integer operator.true divide | 3 elements, int64 | 556.3 | 137.9 | 4.03× faster |
| degrees | 1,024 elements | 1,349.5 | 334.5 | 4.03× faster |
| Arguments: var correction | 512 × 3, float64 | 14,385.2 | 3,560.1 | 4.04× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 476.3 | 117.7 | 4.05× faster |
| 3D vector addition | existing row, tuple as right operand | 475.2 | 117.3 | 4.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 453.4 | 111.6 | 4.06× faster |
| Output reuse: var | 512 × 3, float64 | 14,315.1 | 3,515.1 | 4.07× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,625.1 | 890.0 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,450.0 | 600.0 | 4.08× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,680.1 | 410.0 | 4.10× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,930.1 | 470.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| matmul | 1,024 elements | 963.4 | 234.2 | 4.11× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 449.0 | 109.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| expand dims | 3 elements | 1,186.5 | 287.5 | 4.13× faster |
| 2D vector addition | existing row, tuple as right operand | 465.7 | 112.6 | 4.14× faster |
| full | 3 elements | 476.0 | 115.0 | 4.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,350.0 | 4.15× faster |
| expand dims | 1,024 elements | 1,186.5 | 286.0 | 4.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| operator.matmul | 3 elements | 436.0 | 104.5 | 4.17× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,840.0 | 680.0 | 4.18× faster |
| integer divide | 1,024 elements, int64 | 1,269.4 | 303.8 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,760.1 | 3,525.0 | 4.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 800.0 | 4.19× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 840.0 | 200.0 | 4.20× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 62,702.5 | 14,910.6 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.1 | 2,010.0 | 4.23× faster |
| broadcast to | 1,024 elements | 1,614.0 | 381.5 | 4.23× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 1,300.0 | 4.23× faster |
| unique: return index | 512 elements | 9,020.0 | 2,130.1 | 4.23× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,800.0 | 4.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,400.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.5 | 1,200.0 | 4.25× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,000.0 | 940.0 | 4.26× faster |
| ptp | 1,024 elements | 1,681.0 | 394.5 | 4.26× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,000.3 | 6,800.0 | 4.26× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 640.0 | 150.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,800.0 | 420.0 | 4.29× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,245.0 | 990.0 | 4.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,295.0 | 535.0 | 4.29× faster |
| isposinf | 1,024 elements | 1,512.5 | 352.0 | 4.30× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,100.0 | 2,350.0 | 4.30× faster |
| zeros like: dtype=bool | 8 elements | 860.0 | 200.0 | 4.30× faster |
| array split | 1,024 elements | 4,411.5 | 1,022.5 | 4.31× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,900.0 | 440.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| ones like | 1,024 elements | 1,242.0 | 286.0 | 4.34× faster |
| repeat | 3 elements | 628.0 | 143.5 | 4.38× faster |
| linspace: endpoint=False | 512 samples | 2,980.0 | 680.0 | 4.38× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,490.0 | 340.0 | 4.38× faster |
| full like | 3 elements | 620.0 | 141.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| cumsum | 1,024 elements | 4,481.5 | 1,018.5 | 4.40× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,260.2 | 6,635.1 | 4.41× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,805.2 | 6,280.1 | 4.43× faster |
| indices | 32 × 32 | 2,421.0 | 544.0 | 4.45× faster |
| split | 1,024 elements | 4,927.0 | 1,106.0 | 4.45× faster |
| clip | 1,024 elements | 1,676.4 | 376.2 | 4.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,700.0 | 1,500.0 | 4.47× faster |
| Output reuse: prod | 512 × 3, float64 | 4,295.1 | 960.0 | 4.47× faster |
| zeros like: dtype=int | 8 elements | 855.0 | 190.0 | 4.50× faster |
| zeros like: dtype=float | 8 elements | 855.0 | 190.0 | 4.50× faster |
| array split | 3 elements | 3,863.5 | 857.0 | 4.51× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,270.0 | 280.0 | 4.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 550.0 | 4.55× faster |
| zeros like: dtype=bool | 512 elements | 910.0 | 200.0 | 4.55× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,695.1 | 1,030.0 | 4.56× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,959.7 | 3,059.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| around | 1,024 elements | 923.5 | 202.0 | 4.57× faster |
| hypot | 1,024 elements | 4,213.1 | 921.2 | 4.57× faster |
| vecdot | 1,024 elements | 840.0 | 183.5 | 4.58× faster |
| Array protocol: reversed | 1,024 int64 elements | 24,451.2 | 5,337.5 | 4.58× faster |
| 2D vector cross product | pre-existing rows | 333.8 | 72.6 | 4.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,580.1 | 990.0 | 4.63× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 46,846.9 | 10,123.1 | 4.63× faster |
| 3D vector subtraction | existing row, tuple as right operand | 519.4 | 112.2 | 4.63× faster |
| rollaxis | 1 × 3 | 608.0 | 130.5 | 4.66× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,543.5 | 330.5 | 4.67× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,460.0 | 525.0 | 4.69× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,985.1 | 1,490.0 | 4.69× faster |
| interp | 1,024 elements | 3,529.5 | 747.0 | 4.72× faster |
| broadcast to | 3 elements | 1,787.0 | 376.5 | 4.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 800.0 | 4.75× faster |
| round | 1,024 elements | 845.4 | 177.1 | 4.77× faster |
| Output reuse: take | 512 × 3, float64 | 2,005.1 | 420.0 | 4.77× faster |
| split | 3 elements | 4,441.5 | 930.0 | 4.78× faster |
| take | 3 elements | 688.5 | 144.0 | 4.78× faster |
| dot | 3 elements | 348.1 | 72.7 | 4.79× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,750.0 | 2,450.0 | 4.80× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 3D vector dot product | pre-existing rows | 350.9 | 73.0 | 4.81× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,937.3 | 5,602.1 | 4.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,850.0 | 800.0 | 4.81× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,315.0 | 480.0 | 4.82× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,155.2 | 5,630.0 | 4.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,300.0 | 4.85× faster |
| Output reuse: stack | 512 × 3, float64 | 5,045.0 | 1,040.0 | 4.85× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,330.0 | 480.0 | 4.85× faster |
| 2D vector dot product | pre-existing rows | 350.9 | 72.1 | 4.87× faster |
| distance | 1,024 elements | 1,810.2 | 371.9 | 4.87× faster |
| interp.unordered | 3 elements | 613.5 | 126.0 | 4.87× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,700.0 | 2,400.0 | 4.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,740.0 | 970.0 | 4.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 2,000.0 | 4.90× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,450.0 | 500.0 | 4.90× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 210.0 | 4.90× faster |
| prod | 1,024 elements | 2,326.5 | 473.5 | 4.91× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,770.0 | 970.0 | 4.92× faster |
| meshgrid | two 3-element vectors | 7,800.1 | 1,581.5 | 4.93× faster |
| argwhere | 1,024 elements | 3,638.8 | 737.3 | 4.94× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 210.0 | 4.95× faster |
| determinant | 32 × 32 | 6,395.8 | 1,283.6 | 4.98× faster |
| Array method: mean | 1,024 elements | 1,594.0 | 319.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,000.0 | 5.00× faster |
| zeros like: dtype=float | 512 elements | 1,050.0 | 210.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| interp | 3 elements | 615.5 | 122.5 | 5.02× faster |
| Array protocol: iter | 1,024 int64 elements | 26,457.2 | 5,263.4 | 5.03× faster |
| operator.matmul | 1,024 elements | 870.5 | 172.5 | 5.05× faster |
| dot | 1,024 elements | 790.2 | 156.5 | 5.05× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,740.0 | 540.0 | 5.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 2,500.0 | 5.08× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,270.1 | 250.0 | 5.08× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,725.0 | 930.0 | 5.08× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,260.0 | 640.0 | 5.09× faster |
| Output reuse: round | 8 × 3, float64 | 790.0 | 155.0 | 5.10× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,015.0 | 590.0 | 5.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 2,400.0 | 5.12× faster |
| bincount | 1,024 elements | 1,257.0 | 244.5 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| linalg.det | 32 × 32 | 6,625.2 | 1,285.4 | 5.15× faster |
| amin | 1,024 elements | 1,017.5 | 197.3 | 5.16× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 1,900.0 | 5.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,200.0 | 5.17× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,760.0 | 340.0 | 5.18× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,760.0 | 340.0 | 5.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| inner | 1,024 elements | 970.5 | 186.0 | 5.22× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 320.0 | 5.22× faster |
| Array method: mean | 3 elements | 1,380.5 | 264.0 | 5.23× faster |
| 3D vector squared length | pre-existing rows | 384.4 | 73.3 | 5.24× faster |
| 2D vector squared length | pre-existing rows | 382.0 | 72.8 | 5.25× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,005.1 | 1,715.0 | 5.25× faster |
| array | 1,024 elements | 19,905.7 | 3,781.5 | 5.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 550.0 | 5.27× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,530.0 | 290.0 | 5.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| inner | 3 elements | 518.0 | 98.0 | 5.29× faster |
| squared length | 1,024 elements | 819.2 | 154.4 | 5.31× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,847.8 | 6,692.1 | 5.36× faster |
| amax | 1,024 elements | 1,056.6 | 197.2 | 5.36× faster |
| Output reuse: sum | 8 × 3, float64 | 1,340.0 | 250.0 | 5.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,700.0 | 500.0 | 5.40× faster |
| nonzero | 1,024 elements | 2,309.5 | 426.0 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.0 | 230.0 | 5.52× faster |
| flatnonzero | 1,024 elements | 2,690.0 | 486.0 | 5.53× faster |
| hstack | 3 elements | 906.8 | 163.8 | 5.54× faster |
| squared length | 3 elements | 388.4 | 70.0 | 5.55× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 180.0 | 5.56× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,450.0 | 1,700.0 | 5.56× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.1 | 250.0 | 5.56× faster |
| ravel multi index | 1,024 elements | 3,974.6 | 713.5 | 5.57× faster |
| diagflat | 32 elements | 2,595.0 | 465.0 | 5.58× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,723.6 | 1,202.0 | 5.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| argmin | 1,024 elements | 1,073.0 | 191.5 | 5.60× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,695.2 | 2,970.0 | 5.62× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 36,210.8 | 6,416.1 | 5.64× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 230.0 | 5.65× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,250.0 | 220.0 | 5.68× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 190.0 | 5.68× faster |
| ones | 3 elements | 542.6 | 95.1 | 5.71× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,816.6 | 1,191.5 | 5.72× faster |
| Arguments: unique options | 512 elements | 17,465.1 | 3,050.0 | 5.73× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,840.1 | 495.0 | 5.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,235.3 | 214.0 | 5.77× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 240.0 | 5.79× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,650.5 | 800.0 | 5.81× faster |
| Output reuse: any | 8 × 3, float64 | 1,340.0 | 230.0 | 5.83× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,050.0 | 180.0 | 5.83× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,890.1 | 1,180.0 | 5.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 700.0 | 5.86× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,055.0 | 180.0 | 5.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 800.0 | 5.88× faster |
| zeros like | 1,024 elements | 913.8 | 153.9 | 5.94× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,010.0 | 170.0 | 5.94× faster |
| isclose | 1,024 elements | 10,552.1 | 1,774.5 | 5.95× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 485.0 | 5.96× faster |
| Output reuse: amin | 512 × 3, float64 | 8,470.1 | 1,420.0 | 5.96× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,910.0 | 320.0 | 5.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,800.0 | 800.0 | 6.00× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,700.0 | 450.0 | 6.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 900.0 | 150.0 | 6.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,700.1 | 1,770.0 | 6.05× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 30,623.4 | 5,065.1 | 6.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,000.0 | 6.05× faster |
| linspace | 1,024 elements | 3,143.7 | 516.4 | 6.09× faster |
| argmin | 3 elements | 790.5 | 129.5 | 6.10× faster |
| argmax | 3 elements | 772.5 | 126.5 | 6.11× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,770.1 | 1,750.0 | 6.15× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,740.0 | 445.0 | 6.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| around | 3 elements | 743.0 | 120.5 | 6.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| sum | 1,024 elements | 1,132.4 | 183.1 | 6.18× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,670.0 | 270.0 | 6.19× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,300.1 | 1,180.0 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 1,900.0 | 6.21× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,850.0 | 1,100.0 | 6.23× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,290.1 | 1,170.0 | 6.23× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,485.1 | 880.0 | 6.23× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,258.0 | 201.5 | 6.24× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 1,900.0 | 6.32× faster |
| unique: return index | 8 elements | 2,970.0 | 470.0 | 6.32× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 175.0 | 6.34× faster |
| outer | 3 elements | 1,079.5 | 170.0 | 6.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,735.0 | 1,690.0 | 6.35× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,470.0 | 230.0 | 6.39× faster |
| linspace: dtype=int64 | 8 samples | 3,480.0 | 540.0 | 6.44× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,450.0 | 225.0 | 6.44× faster |
| sort | 64 × 64, bool, strided axis 0 | 25,071.8 | 3,879.5 | 6.46× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 1,900.0 | 6.47× faster |
| argsort | 3 elements, non-monotonic | 950.0 | 146.5 | 6.48× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,235.2 | 2,490.1 | 6.52× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,050.0 | 2,000.0 | 6.53× faster |
| ones like | 3 elements | 785.0 | 120.0 | 6.54× faster |
| linspace: dtype=float64 | 8 samples | 3,010.1 | 460.0 | 6.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,100.0 | 6.55× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 195.0 | 6.56× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,185.5 | 179.5 | 6.60× faster |
| random.uniform | 3 elements | 1,187.0 | 179.5 | 6.61× faster |
| diagflat | 3 elements | 2,327.0 | 351.5 | 6.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,300.0 | 1,100.0 | 6.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,100.0 | 6.64× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,710.2 | 3,830.0 | 6.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 600.0 | 6.75× faster |
| searchsorted | 3 elements | 651.5 | 96.5 | 6.75× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,652.5 | 244.0 | 6.77× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,550.5 | 1,100.0 | 6.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 1,050.0 | 6.95× faster |
| linspace: retstep=True | 8 samples | 2,790.0 | 400.0 | 6.98× faster |
| round | 3 elements | 668.5 | 95.7 | 6.99× faster |
| linspace: dtype=bool | 8 samples | 3,305.1 | 470.0 | 7.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 1,700.0 | 7.06× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,708.0 | 241.5 | 7.07× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,345.0 | 190.0 | 7.08× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,750.0 | 1,800.0 | 7.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,800.0 | 1,100.0 | 7.09× faster |
| isneginf | 3 elements | 871.0 | 122.5 | 7.11× faster |
| ptp | 3 elements | 1,481.0 | 208.0 | 7.12× faster |
| tile | 1,024 elements | 2,305.5 | 323.5 | 7.13× faster |
| allclose | 1,024 elements | 11,878.1 | 1,658.5 | 7.16× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,795.0 | 250.0 | 7.18× faster |
| any | 3 elements | 1,209.0 | 168.0 | 7.20× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,080.0 | 150.0 | 7.20× faster |
| cumsum | 3 elements | 1,031.5 | 143.0 | 7.21× faster |
| linspace: endpoint=False | 8 samples | 2,600.0 | 360.0 | 7.22× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,300.0 | 180.0 | 7.22× faster |
| zeros like | 3 elements | 685.3 | 94.4 | 7.26× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,310.1 | 450.0 | 7.36× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.0 | 240.0 | 7.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,750.0 | 1,050.0 | 7.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,710.2 | 3,470.0 | 7.41× faster |
| Arguments: interp period | 8 elements | 5,865.1 | 790.0 | 7.42× faster |
| prod | 3 elements | 993.0 | 133.5 | 7.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.5 | 500.0 | 7.50× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,368.5 | 180.0 | 7.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| interp.unordered | 1,024 elements | 44,246.1 | 5,742.1 | 7.71× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,400.2 | 3,685.0 | 7.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 900.0 | 7.78× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,125.2 | 3,480.0 | 7.79× faster |
| cumprod | 3 elements | 939.0 | 119.4 | 7.86× faster |
| indices | 2 × 2 | 1,668.0 | 212.0 | 7.87× faster |
| amin | 3 elements | 912.7 | 115.2 | 7.92× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,700.0 | 1,600.0 | 7.94× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,465.2 | 3,460.1 | 7.94× faster |
| 3D vector squared distance | pre-existing rows | 612.0 | 76.6 | 7.99× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,565.2 | 3,440.0 | 8.01× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,443.5 | 180.0 | 8.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,350.5 | 900.0 | 8.17× faster |
| 2D vector squared distance | pre-existing rows | 620.0 | 75.8 | 8.18× faster |
| amax | 3 elements | 909.2 | 110.3 | 8.24× faster |
| sum | 3 elements | 936.1 | 113.5 | 8.25× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,450.0 | 175.0 | 8.29× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 30,140.2 | 3,630.0 | 8.30× faster |
| squared distance | 3 elements | 639.1 | 76.8 | 8.32× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 30,135.2 | 3,600.0 | 8.37× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,815.5 | 216.5 | 8.39× faster |
| any | 1,024 elements | 1,410.5 | 168.0 | 8.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 220.0 | 8.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| isposinf | 3 elements | 1,020.5 | 118.0 | 8.65× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.0 | 210.0 | 8.71× faster |
| interp.periodic | 3 elements | 5,749.1 | 657.5 | 8.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,925.1 | 220.0 | 8.75× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,940.0 | 220.0 | 8.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,200.0 | 700.0 | 8.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,265.1 | 1,590.0 | 8.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| cross | 1,024 × 3 | 16,204.1 | 1,797.1 | 9.02× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,512.5 | 167.0 | 9.06× faster |
| mean | 1,024 elements | 2,092.5 | 231.0 | 9.06× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,487.5 | 163.5 | 9.10× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,160.5 | 127.5 | 9.10× faster |
| var | 1,024 elements | 6,081.6 | 658.0 | 9.24× faster |
| clip | 3 elements | 1,310.0 | 141.3 | 9.27× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 650.0 | 9.38× faster |
| linalg.norm | 3 elements | 742.4 | 79.1 | 9.39× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 250.1 | 9.40× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| Output reuse: any | 512 × 3, float64 | 4,910.0 | 520.0 | 9.44× faster |
| sin | 1,024 elements | 4,015.5 | 424.4 | 9.46× faster |
| 3D vector length (norm) | pre-existing rows | 752.2 | 79.3 | 9.49× faster |
| 2D vector length (norm) | pre-existing rows | 752.8 | 79.3 | 9.49× faster |
| std | 1,024 elements | 6,601.6 | 691.5 | 9.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,730.0 | 180.0 | 9.61× faster |
| fabs | 1,024 elements | 2,163.5 | 225.0 | 9.62× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| roll | 1,024 elements | 4,832.5 | 492.5 | 9.81× faster |
| 3D vector distance | pre-existing rows | 1,016.6 | 103.3 | 9.84× faster |
| 2D vector distance | pre-existing rows | 1,019.1 | 103.3 | 9.87× faster |
| distance | 3 elements | 1,034.0 | 104.7 | 9.88× faster |
| all | 3 elements | 1,148.3 | 114.4 | 10.04× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,465.0 | 830.0 | 10.20× faster |
| cos | 1,024 elements | 4,398.0 | 431.1 | 10.20× faster |
| tan | 1,024 elements | 4,364.1 | 427.7 | 10.20× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,068.0 | 593.5 | 10.22× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,650.0 | 650.0 | 10.23× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,200.0 | 700.0 | 10.29× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,470.5 | 237.5 | 10.40× faster |
| Output reuse: all | 512 × 3, float64 | 5,015.0 | 480.0 | 10.45× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,726.8 | 1,954.0 | 10.61× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 290.0 | 10.62× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,450.0 | 700.0 | 10.64× faster |
| mean | 3 elements | 1,764.0 | 165.0 | 10.69× faster |
| linalg.det | 3 × 3 | 1,476.9 | 137.5 | 10.74× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,550.0 | 600.0 | 10.92× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.1 | 180.0 | 11.11× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,822.3 | 1,752.5 | 11.31× faster |
| determinant | 3 × 3 | 1,514.0 | 132.1 | 11.46× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,838.0 | 159.5 | 11.52× faster |
| Output reuse: std | 8 × 3, float64 | 5,535.1 | 480.0 | 11.53× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,690.0 | 146.5 | 11.54× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,770.1 | 240.0 | 11.54× faster |
| Output reuse: var | 8 × 3, float64 | 5,545.1 | 460.0 | 12.05× faster |
| random.randint | 3 elements | 2,769.0 | 229.0 | 12.09× faster |
| unique: return counts | 8 elements | 5,360.0 | 440.0 | 12.18× faster |
| linspace | 3 elements | 2,550.5 | 202.0 | 12.63× faster |
| nansum | 1,024 elements, finite/NaN | 4,698.5 | 372.0 | 12.63× faster |
| normalize | 3 elements | 1,204.3 | 95.0 | 12.68× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,949.5 | 153.5 | 12.70× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,260.1 | 950.0 | 12.91× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,335.2 | 2,160.0 | 13.12× faster |
| argwhere | 3 elements | 1,546.8 | 117.9 | 13.12× faster |
| 3D vector normalization | pre-existing rows | 1,192.7 | 90.9 | 13.12× faster |
| 2D vector normalization | pre-existing rows | 1,188.8 | 90.5 | 13.14× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 102,903.4 | 7,698.1 | 13.37× faster |
| roll | 3 elements | 4,521.5 | 336.5 | 13.44× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,400.0 | 400.1 | 13.50× faster |
| Arguments: unique equal nan | 8 elements | 5,360.0 | 390.0 | 13.74× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,250.2 | 2,120.0 | 13.80× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,890.1 | 565.1 | 13.96× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,515.2 | 1,965.0 | 14.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,400.2 | 2,160.0 | 14.07× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,820.2 | 1,960.0 | 14.19× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,410.1 | 660.0 | 14.26× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,705.0 | 540.0 | 14.27× faster |
| tile | 3 elements | 2,019.0 | 140.5 | 14.37× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,130.2 | 2,140.0 | 14.55× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,960.3 | 1,920.0 | 14.56× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,975.2 | 1,920.0 | 14.57× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,705.0 | 390.0 | 14.63× faster |
| Arguments: var correction | 8 × 3, float64 | 5,350.0 | 360.0 | 14.86× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 57,619.5 | 3,817.0 | 15.10× faster |
| nanmax | 3 elements, finite/NaN | 1,650.0 | 109.0 | 15.14× faster |
| Arguments: unique options | 8 elements | 8,825.1 | 580.0 | 15.22× faster |
| Array protocol: contains | 3 int64 elements | 1,005.3 | 64.8 | 15.51× faster |
| nanmin | 3 elements, finite/NaN | 1,639.0 | 105.0 | 15.61× faster |
| Arguments: std correction | 8 × 3, float64 | 5,675.1 | 350.0 | 16.21× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,355.0 | 330.0 | 16.23× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,690.0 | 350.0 | 16.26× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,981.5 | 174.5 | 17.09× faster |
| unique | 1,024 elements | 8,524.3 | 487.0 | 17.50× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,752.0 | 210.5 | 17.82× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,860.2 | 1,450.0 | 17.83× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,810.2 | 1,440.0 | 17.92× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,190.2 | 1,490.0 | 18.25× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,190.1 | 880.0 | 18.40× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,748.5 | 203.5 | 18.42× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 23,293.8 | 1,213.0 | 19.20× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 29,975.3 | 1,500.0 | 19.98× faster |
| nansum | 3 elements, finite/NaN | 2,477.0 | 118.0 | 20.99× faster |
| unique | 3 elements | 4,800.0 | 224.1 | 21.42× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,445.2 | 710.0 | 28.80× faster |
| unique: axis=0, return index | 8 × 2 | 15,955.1 | 525.0 | 30.39× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,790.2 | 710.0 | 30.69× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,906.3 | 4,910.0 | 31.35× faster |
| isclose | 3 elements | 8,359.6 | 266.5 | 31.37× faster |
| unique: axis=0, return counts | 512 × 2 | 140,986.2 | 4,320.1 | 32.63× faster |
| unique: axis=0, return counts | 8 × 2 | 18,235.1 | 540.0 | 33.77× faster |
| std | 3 elements | 5,485.1 | 160.0 | 34.28× faster |
| unique: axis=0, return index | 512 × 2 | 145,196.1 | 3,885.0 | 37.37× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 188,406.6 | 5,040.1 | 37.38× faster |
| var | 3 elements | 5,038.6 | 121.5 | 41.47× faster |
| allclose | 3 elements | 9,770.6 | 145.5 | 67.15× faster |
| 3D vector cross product | pre-existing rows | 10,872.1 | 97.4 | 111.62× faster |
| cross | 3 elements | 11,066.6 | 94.9 | 116.61× faster |
| Array protocol: repr | 3 int64 elements | 13,193.6 | 106.5 | 123.88× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,033.3 | 170.5 | 129.23× faster |
| coplanar | 4 points | 13,564.2 | 50.5 | 268.60× faster |
| coplanar | 1,024 points | 715,588.1 | 976.0 | 733.18× faster |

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
