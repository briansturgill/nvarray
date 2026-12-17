# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-16 18:18 MST on **fluffy**

**4310 benchmark measurements** · **2155 NumPy comparisons**

nvarray faster than NumPy: **2127/2155**
Median nvarray vs NumPy: **2.70× faster** · Average nvarray vs NumPy: **4.29× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 344.0 | 591.0 | 1.72× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 393.0 | 553.5 | 1.41× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 393.5 | 540.5 | 1.37× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 404.0 | 541.5 | 1.34× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,080.0 | 6,752.6 | 1.33× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,146.5 | 6,444.1 | 1.25× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 328.0 | 405.0 | 1.23× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 332.0 | 408.5 | 1.23× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 329.5 | 403.0 | 1.22× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 326.5 | 391.0 | 1.20× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 332.0 | 390.5 | 1.18× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 333.0 | 376.5 | 1.13× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.5 | 56.2 | 1.05× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 6,519.1 | 6,767.6 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.5 | 70.0 | 1.04× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,898.6 | 9,155.1 | 1.03× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 5,824.0 | 5,957.1 | 1.02× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,956.5 | 5,069.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 68.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 67.5 | 69.0 | 1.02× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,703.0 | 5,769.5 | 1.01× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,708.5 | 5,756.0 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 67.5 | 68.0 | 1.01× slower |
| Column-major output: sqrt **NumPy wins** | 128 × 256, float64, transposed | 10,709.1 | 10,772.6 | 1.01× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,616.1 | 8,638.6 | 1.00× slower |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,721.5 | 5,712.1 | 1.00× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,343.6 | 6,322.0 | 1.00× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 9,149.6 | 9,111.6 | 1.00× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,803.6 | 5,748.0 | 1.01× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 9,282.1 | 9,163.6 | 1.01× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,757.6 | 8,633.6 | 1.01× faster |
| Array method: tolist | 3 elements | 131.6 | 128.1 | 1.03× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,647.6 | 8,386.6 | 1.03× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,349.6 | 6,150.6 | 1.03× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,375.6 | 6,135.6 | 1.04× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,375.1 | 6,130.1 | 1.04× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,426.5 | 6,155.1 | 1.04× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,421.1 | 6,136.1 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,912.3 | 84,880.7 | 1.05× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,810.6 | 8,400.1 | 1.05× faster |
| Array protocol: len | 1,024 int64 elements | 56.2 | 53.4 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 214.2 | 203.5 | 1.05× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,954.6 | 8,329.6 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,037.1 | 70,460.6 | 1.08× faster |
| Array method: tolist | 1,024 elements | 16,675.6 | 15,441.6 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,215.1 | 65,862.6 | 1.10× faster |
| Array method: reshape | 1,024 elements | 167.7 | 152.1 | 1.10× faster |
| Array method: transpose | 1,024 elements | 186.0 | 168.0 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 270.7 | 242.0 | 1.12× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,701.5 | 3,284.5 | 1.13× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: tobytes | 3 elements | 100.1 | 87.2 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 235.5 | 205.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,213.3 | 1,050.7 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 62,276.0 | 53,892.0 | 1.16× faster |
| Array method: transpose | 3 elements | 192.5 | 164.5 | 1.17× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,996.6 | 10,114.1 | 1.19× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,893.0 | 4,108.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.5 | 118.5 | 1.19× faster |
| zeros | 1,024 elements | 201.6 | 168.2 | 1.20× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 5,021.5 | 4,114.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: ravel | 1,024 elements | 112.7 | 90.8 | 1.24× faster |
| Array method: ravel | 3 elements | 113.5 | 91.3 | 1.24× faster |
| empty | 1,024 elements | 141.8 | 113.8 | 1.25× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,550.6 | 10,040.6 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.5 | 400.0 | 1.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,055.1 | 10,155.1 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 610.0 | 1.30× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 650.0 | 500.0 | 1.30× faster |
| Array method: reshape | 3 elements | 176.4 | 135.4 | 1.30× faster |
| nvarray | 3 elements | 129.2 | 98.8 | 1.31× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 370.0 | 278.5 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 6,931.1 | 5,162.0 | 1.34× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,442.5 | 1,072.7 | 1.34× faster |
| nvarray | 1,024 elements | 213.7 | 158.5 | 1.35× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,143.6 | 6,019.1 | 1.35× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,517.1 | 7,756.6 | 1.36× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 444,681.7 | 327,053.8 | 1.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,980.1 | 9,530.1 | 1.36× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,155.5 | 3,774.5 | 1.37× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,674.0 | 3,411.5 | 1.37× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 374.0 | 272.5 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| in-place power | 3 elements | 550.0 | 400.0 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,030.1 | 10,140.1 | 1.38× faster |
| random.rand | 1,024 elements | 3,782.5 | 2,720.0 | 1.39× faster |
| empty | 3 elements | 124.6 | 89.5 | 1.39× faster |
| zeros | 3 elements | 129.3 | 91.5 | 1.41× faster |
| Column-major output: add | 16 × 8, float64, transposed | 411.0 | 290.5 | 1.41× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,264.5 | 1,600.0 | 1.42× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 340.5 | 239.0 | 1.42× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 341.5 | 239.5 | 1.43× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 340.5 | 238.5 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 350.0 | 1.43× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,059.0 | 1,438.5 | 1.43× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 374,787.7 | 261,462.2 | 1.43× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 343.0 | 239.0 | 1.44× faster |
| Column-major output: less | 16 × 8, float64, transposed | 342.0 | 238.0 | 1.44× faster |
| multiply | 1,024 elements | 434.8 | 301.5 | 1.44× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,450.0 | 1,000.0 | 1.45× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,594.0 | 3,856.5 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 550.0 | 1.45× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 352.5 | 242.0 | 1.46× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 347.0 | 238.0 | 1.46× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 473.5 | 323.0 | 1.47× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 331,678.8 | 226,067.4 | 1.47× faster |
| greater equal | 1,024 elements | 404.3 | 274.2 | 1.47× faster |
| Column-major output: add | 16 × 8, int64, transposed | 355.0 | 240.5 | 1.48× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 490,644.6 | 329,385.8 | 1.49× faster |
| sqrt | 1,024 elements | 596.9 | 400.0 | 1.49× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,320.0 | 1.49× faster |
| mod | 3 elements | 257.3 | 171.9 | 1.50× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 363.0 | 242.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 600.0 | 400.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,050.5 | 700.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,831.1 | 1,881.0 | 1.51× faster |
| integer less equal | 1,024 elements, int64 | 393.8 | 261.5 | 1.51× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,278.5 | 3,494.0 | 1.51× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,155.6 | 10,030.6 | 1.51× faster |
| random.seed | seed value | 1,438.5 | 952.0 | 1.51× faster |
| integer less | 1,024 elements, int64 | 414.1 | 274.0 | 1.51× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,420.1 | 10,195.6 | 1.51× faster |
| integer subtract | 1,024 elements, int64 | 459.6 | 303.3 | 1.52× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| integer equal | 1,024 elements, int64 | 398.4 | 262.1 | 1.52× faster |
| array | 3 elements | 219.0 | 144.0 | 1.52× faster |
| float64 | scalar 1,024 | 124.0 | 81.5 | 1.52× faster |
| Arguments: empty like shape | 512 × 3, float64 | 350.0 | 230.0 | 1.52× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 368.0 | 241.5 | 1.52× faster |
| float64 | scalar 3 | 125.0 | 82.0 | 1.52× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,598.5 | 1,047.5 | 1.53× faster |
| remainder | 3 elements | 252.5 | 165.0 | 1.53× faster |
| less equal | 1,024 elements | 425.1 | 277.7 | 1.53× faster |
| radians | 3 elements | 214.0 | 139.5 | 1.53× faster |
| Array method: all | 1,024 elements | 781.7 | 508.2 | 1.54× faster |
| greater | 1,024 elements | 401.7 | 260.3 | 1.54× faster |
| integer greater equal | 1,024 elements, int64 | 402.6 | 260.5 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| iterable | 3 elements | 109.5 | 70.5 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| floor divide | 1,024 elements | 4,887.2 | 3,130.9 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| sqrt out | 512 elements | 470.0 | 300.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,100.0 | 1.58× faster |
| deg2rad | 3 elements | 230.3 | 145.6 | 1.58× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.1 | 3,685.1 | 1.58× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,840.1 | 3,690.1 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 950.0 | 600.0 | 1.58× faster |
| integer operator.less | 1,024 elements, int64 | 411.9 | 259.5 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,305.0 | 3,327.0 | 1.59× faster |
| iterable | 1,024 elements | 112.5 | 70.5 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.5 | 9,200.0 | 1.60× faster |
| arctan | 1,024 elements | 3,465.0 | 2,166.5 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| bitwise and | 1,024 elements | 488.2 | 304.7 | 1.60× faster |
| Output reuse: ceil | 512 × 3, float64 | 465.0 | 290.0 | 1.60× faster |
| Output reuse: square | 512 × 3, float64 | 465.0 | 290.0 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 425.2 | 264.7 | 1.61× faster |
| Output reuse: rint | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| integer multiply | 1,024 elements, int64 | 635.0 | 395.1 | 1.61× faster |
| integer operator.equal | 1,024 elements, int64 | 415.4 | 258.2 | 1.61× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,052.6 | 3,761.5 | 1.61× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 463.0 | 287.0 | 1.61× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,210.0 | 750.0 | 1.61× faster |
| equal | 1,024 elements | 422.2 | 260.6 | 1.62× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 290.1 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| integer operator.greater | 1,024 elements, int64 | 444.5 | 274.2 | 1.62× faster |
| less | 1,024 elements | 428.3 | 264.2 | 1.62× faster |
| Array method: copy | 1,024 elements | 317.1 | 195.5 | 1.62× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 887.0 | 546.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| integer operator.less equal | 1,024 elements, int64 | 445.0 | 273.8 | 1.63× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 4,993.0 | 3,059.0 | 1.63× faster |
| Array method: copy | 3 elements | 170.6 | 104.5 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 474.7 | 289.9 | 1.64× faster |
| trunc | 3 elements | 237.5 | 145.0 | 1.64× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 360.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| integer not equal | 1,024 elements, int64 | 433.9 | 262.8 | 1.65× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,653.1 | 7,049.6 | 1.65× faster |
| integer operator.multiply | 1,024 elements, int64 | 644.1 | 387.6 | 1.66× faster |
| Array method: flatten | 1,024 elements | 326.1 | 196.0 | 1.66× faster |
| operator.xor | 1,024 elements | 480.4 | 288.7 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.5 | 1,200.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.5 | 600.0 | 1.67× faster |
| bitwise or | 1,024 elements | 512.4 | 306.5 | 1.67× faster |
| not equal | 1,024 elements | 439.7 | 262.6 | 1.67× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,281.4 | 2,555.3 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,550.5 | 1.68× faster |
| integer add | 3 elements, int64 | 242.7 | 144.7 | 1.68× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.1 | 6,275.1 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| divide | 3 elements | 237.7 | 141.3 | 1.68× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 876.0 | 520.0 | 1.68× faster |
| Arguments: bincount weights | 512 elements | 945.0 | 560.0 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 575.0 | 340.0 | 1.69× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 685.1 | 405.0 | 1.69× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| floor divide | 3 elements | 265.4 | 156.8 | 1.69× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,550.0 | 1.69× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,443.0 | 2,030.5 | 1.70× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,485.1 | 7,950.1 | 1.70× faster |
| Arguments: fromiter count | 8 Python integers | 560.0 | 330.0 | 1.70× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,465.2 | 13,231.6 | 1.70× faster |
| arcsinh | 1,024 elements | 6,894.6 | 4,058.5 | 1.70× faster |
| Output reuse: divmod | 8 × 3, float64 | 850.0 | 500.0 | 1.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 500.0 | 1.70× faster |
| integer operator.greater equal | 1,024 elements, int64 | 444.2 | 260.9 | 1.70× faster |
| integer operator.subtract | 1,024 elements, int64 | 507.8 | 297.6 | 1.71× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 385.0 | 225.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 350.0 | 1.71× faster |
| isnan | 1,024 elements | 412.0 | 240.0 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 2,645.8 | 1,539.6 | 1.72× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 12,054.6 | 7,009.1 | 1.72× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 709.5 | 412.5 | 1.72× faster |
| bitwise xor | 1,024 elements | 501.5 | 291.3 | 1.72× faster |
| sin out | 8 elements | 310.0 | 180.0 | 1.72× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,550.0 | 900.0 | 1.72× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,270.0 | 730.0 | 1.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 1,120.0 | 1.74× faster |
| isinf | 1,024 elements | 419.5 | 240.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: bincount weights | 8 elements | 385.0 | 220.0 | 1.75× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,630.0 | 1.75× faster |
| fromiter | 3 elements | 433.0 | 247.0 | 1.75× faster |
| logical and | 1,024 elements | 750.7 | 427.2 | 1.76× faster |
| degrees | 3 elements | 225.8 | 128.2 | 1.76× faster |
| logical or | 1,024 elements | 747.7 | 422.8 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.5 | 5,200.0 | 1.77× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,230.0 | 1,260.0 | 1.77× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,050.0 | 1.77× faster |
| fabs | 3 elements | 248.0 | 140.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| integer minimum | 1,024 elements, int64 | 441.5 | 248.6 | 1.78× faster |
| divide | 1,024 elements | 480.6 | 270.5 | 1.78× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| integer operator.not equal | 1,024 elements, int64 | 479.8 | 269.8 | 1.78× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,816.6 | 6,634.1 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 423.7 | 237.3 | 1.79× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,245.0 | 1.79× faster |
| integer subtract | 3 elements, int64 | 241.7 | 135.2 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Array method: flatten | 3 elements | 186.7 | 104.4 | 1.79× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,653.7 | 13,758.1 | 1.79× faster |
| arcsinh | 3 elements | 252.5 | 140.5 | 1.80× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 516.8 | 287.3 | 1.80× faster |
| empty like | 3 elements | 206.0 | 114.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.5 | 500.0 | 1.80× faster |
| rad2deg | 3 elements | 219.4 | 121.7 | 1.80× faster |
| integer divmod | 3 elements, int64 | 546.8 | 302.8 | 1.81× faster |
| logical xor | 3 elements | 242.9 | 134.4 | 1.81× faster |
| integer multiply | 3 elements, int64 | 242.7 | 134.2 | 1.81× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| logical or | 3 elements | 247.0 | 136.2 | 1.81× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 215.0 | 1.81× faster |
| true divide | 1,024 elements | 479.1 | 263.8 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| concatenate | 3 elements | 412.5 | 226.0 | 1.83× faster |
| integer pow | 3 elements, int64 | 240.6 | 131.5 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| where(condition): 1d | 8 elements | 330.0 | 180.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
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
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| sinh | 3 elements | 253.0 | 138.0 | 1.83× faster |
| true divide | 3 elements | 253.5 | 138.1 | 1.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 5,200.0 | 1.84× faster |
| log10 | 3 elements | 244.5 | 133.0 | 1.84× faster |
| Output reuse: less | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,065.6 | 4,372.0 | 1.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 460.0 | 1.85× faster |
| Output reuse: fmax | 512 × 3, float64 | 850.1 | 460.0 | 1.85× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| sin | 3 elements | 217.0 | 117.2 | 1.85× faster |
| Output reuse: clip | 512 × 3, float64 | 1,780.0 | 960.1 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| bitwise or | 3 elements | 239.9 | 129.1 | 1.86× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 785.0 | 420.0 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| arctan2 | 3 elements | 257.4 | 137.5 | 1.87× faster |
| ndim | 1,024 elements | 161.0 | 86.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 5,150.0 | 1.87× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 400.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| exp | 1,024 elements | 3,229.0 | 1,717.5 | 1.88× faster |
| random.uniform | 1,024 elements | 4,738.5 | 2,518.5 | 1.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| ndim | 3 elements | 161.0 | 85.5 | 1.88× faster |
| integer negative | 1,024 elements, int64 | 362.1 | 192.2 | 1.88× faster |
| operator.divmod | 3 elements | 576.1 | 305.7 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 810.0 | 1.89× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 680.0 | 360.0 | 1.89× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 275.0 | 1.89× faster |
| subtract | 1,024 elements | 480.5 | 253.9 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| Array method: max | 1,024 elements | 471.1 | 248.6 | 1.90× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| Array method: astype | 3 elements | 230.1 | 121.2 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| arcsin | 3 elements | 246.5 | 129.5 | 1.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,150.5 | 2,700.0 | 1.91× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 550.0 | 1.91× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 550.0 | 1.91× faster |
| Array method: min | 1,024 elements | 448.2 | 234.7 | 1.91× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 1,700.0 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 500.0 | 1.92× faster |
| log1p | 3 elements | 248.0 | 129.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 260.0 | 1.92× faster |
| Output reuse: remainder | 8 × 3, float64 | 500.0 | 260.0 | 1.92× faster |
| fmax | 1,024 elements | 474.0 | 246.0 | 1.93× faster |
| logical not | 1,024 elements | 676.0 | 350.8 | 1.93× faster |
| exp | 3 elements | 239.0 | 124.0 | 1.93× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| arctan | 3 elements | 245.0 | 127.0 | 1.93× faster |
| add | 1,024 elements | 427.4 | 221.5 | 1.93× faster |
| expm1 | 3 elements | 247.0 | 128.0 | 1.93× faster |
| trunc | 1,024 elements | 416.0 | 215.5 | 1.93× faster |
| log | 3 elements | 238.5 | 123.5 | 1.93× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| frombuffer.writable | 1,024 elements | 191.5 | 99.0 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 460.0 | 1.93× faster |
| abs | 1,024 elements | 366.7 | 189.3 | 1.94× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 160.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.5 | 1,600.0 | 1.94× faster |
| frombuffer.writable | 3 elements | 192.0 | 99.0 | 1.94× faster |
| integer power | 3 elements, int64 | 247.2 | 127.4 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| bitwise xor | 3 elements | 241.3 | 124.3 | 1.94× faster |
| fmin | 1,024 elements | 477.5 | 245.5 | 1.95× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 185.0 | 1.95× faster |
| integer mod | 3 elements, int64 | 240.6 | 123.5 | 1.95× faster |
| integer floor divide | 3 elements, int64 | 239.4 | 122.8 | 1.95× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 400.0 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| left shift | 3 elements | 242.3 | 123.8 | 1.96× faster |
| right shift | 3 elements | 243.5 | 124.3 | 1.96× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,235.0 | 630.0 | 1.96× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,300.5 | 7,800.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,450.0 | 1.97× faster |
| maximum | 1,024 elements | 435.5 | 221.5 | 1.97× faster |
| Output reuse: trunc | 8 × 3, float64 | 295.0 | 150.0 | 1.97× faster |
| Output reuse: greater | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| greater equal | 3 elements | 248.1 | 126.0 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 233.0 | 118.0 | 1.97× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 400.0 | 1.97× faster |
| log2 | 3 elements | 243.0 | 123.0 | 1.98× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 5,100.0 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.1 | 3,700.0 | 1.98× faster |
| minimum | 1,024 elements | 458.0 | 230.9 | 1.98× faster |
| unique: return counts | 512 elements | 7,155.1 | 3,605.0 | 1.98× faster |
| negative | 1,024 elements | 378.6 | 190.7 | 1.99× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,279.5 | 1,147.5 | 1.99× faster |
| integer equal | 3 elements, int64 | 241.3 | 120.8 | 2.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,200.0 | 6,600.1 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 650.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 550.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| logical and | 3 elements | 247.6 | 123.8 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 145.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 145.0 | 2.00× faster |
| bitwise and | 3 elements | 243.5 | 121.5 | 2.00× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 378.0 | 188.5 | 2.01× faster |
| Array protocol: pickle | 3 int64 elements | 4,097.8 | 2,042.0 | 2.01× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.1 | 2,900.0 | 2.01× faster |
| expm1 | 1,024 elements | 3,879.0 | 1,928.0 | 2.01× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,270.0 | 1,624.0 | 2.01× faster |
| signbit | 3 elements | 283.0 | 140.0 | 2.02× faster |
| floor | 1,024 elements | 388.3 | 192.0 | 2.02× faster |
| log1p | 1,024 elements | 5,033.0 | 2,488.5 | 2.02× faster |
| copy | 3 elements | 317.0 | 156.5 | 2.03× faster |
| cos | 3 elements | 222.6 | 109.8 | 2.03× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 730.0 | 2.03× faster |
| sign | 1,024 elements | 696.5 | 343.5 | 2.03× faster |
| ceil | 1,024 elements | 365.6 | 180.2 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| Output reuse: fabs | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| integer operator.multiply | 3 elements, int64 | 263.7 | 129.6 | 2.03× faster |
| integer maximum | 3 elements, int64 | 241.5 | 118.6 | 2.04× faster |
| integer greater equal | 3 elements, int64 | 257.0 | 126.2 | 2.04× faster |
| integer less equal | 3 elements, int64 | 243.7 | 119.4 | 2.04× faster |
| integer not equal | 3 elements, int64 | 247.8 | 121.3 | 2.04× faster |
| absolute | 1,024 elements | 373.9 | 183.0 | 2.04× faster |
| integer greater | 3 elements, int64 | 256.5 | 125.5 | 2.04× faster |
| integer less | 3 elements, int64 | 244.9 | 119.7 | 2.05× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,105.0 | 540.0 | 2.05× faster |
| minimum | 3 elements | 246.7 | 120.5 | 2.05× faster |
| bitwise not | 3 elements | 215.8 | 105.1 | 2.05× faster |
| square | 1,024 elements | 419.0 | 204.0 | 2.05× faster |
| Output reuse: log2 | 8 × 3, float64 | 380.0 | 185.0 | 2.05× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 180.0 | 2.06× faster |
| integer operator.subtract | 3 elements, int64 | 279.2 | 135.7 | 2.06× faster |
| integer operator.negative | 1,024 elements, int64 | 386.5 | 187.8 | 2.06× faster |
| not equal | 3 elements | 248.7 | 120.4 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| tan | 3 elements | 218.5 | 105.7 | 2.07× faster |
| isinf | 3 elements | 258.5 | 125.0 | 2.07× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,677.6 | 3,712.5 | 2.07× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 910.0 | 440.0 | 2.07× faster |
| isfinite | 3 elements | 263.0 | 127.0 | 2.07× faster |
| isnan | 3 elements | 260.0 | 125.5 | 2.07× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 275.0 | 2.07× faster |
| less | 3 elements | 260.3 | 125.4 | 2.08× faster |
| square | 3 elements | 241.0 | 116.0 | 2.08× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.1 | 4,870.1 | 2.08× faster |
| 2D vector component-wise division | pre-existing rows | 259.2 | 124.7 | 2.08× faster |
| concatenate | 1,024 elements | 869.5 | 418.0 | 2.08× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,540.0 | 740.0 | 2.08× faster |
| empty like | 1,024 elements | 237.0 | 113.5 | 2.09× faster |
| integer operator.add | 3 elements, int64 | 276.8 | 132.3 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,500.0 | 2.09× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,060.0 | 2.09× faster |
| arccos | 3 elements | 219.8 | 104.9 | 2.10× faster |
| fmin.different | 1,024 elements | 450.5 | 215.0 | 2.10× faster |
| less equal | 3 elements | 248.6 | 118.4 | 2.10× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,620.0 | 2.10× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| operator.right shift | 1,024 elements | 563.2 | 267.5 | 2.11× faster |
| Output reuse: cos | 8 × 3, float64 | 400.1 | 190.0 | 2.11× faster |
| integer remainder | 3 elements, int64 | 247.6 | 117.5 | 2.11× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 479.5 | 227.5 | 2.11× faster |
| column stack | 1,024 elements | 1,784.0 | 846.0 | 2.11× faster |
| right shift | 1,024 elements | 555.9 | 263.5 | 2.11× faster |
| hypot | 3 elements | 256.8 | 121.7 | 2.11× faster |
| rint | 3 elements | 238.5 | 113.0 | 2.11× faster |
| integer operator.power | 3 elements, int64 | 274.4 | 130.0 | 2.11× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 270.0 | 2.11× faster |
| integer abs | 3 elements, int64 | 217.4 | 102.8 | 2.11× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,300.0 | 2.12× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 967.5 | 456.5 | 2.12× faster |
| Output reuse: not equal | 512 × 3, float64 | 680.0 | 320.0 | 2.12× faster |
| greater | 3 elements | 252.3 | 118.7 | 2.13× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 410.5 | 193.0 | 2.13× faster |
| operator.floordiv | 3 elements | 261.9 | 123.1 | 2.13× faster |
| Output reuse: abs | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| copy | 1,024 elements | 503.5 | 234.5 | 2.15× faster |
| maximum | 3 elements | 244.2 | 113.6 | 2.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 223.0 | 103.6 | 2.15× faster |
| integer add | 1,024 elements, int64 | 470.8 | 218.6 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: arccos | 8 × 3, float64 | 420.0 | 195.0 | 2.15× faster |
| integer minimum | 3 elements, int64 | 253.1 | 117.5 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 5,100.0 | 2.16× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| equal | 3 elements | 272.4 | 126.1 | 2.16× faster |
| left shift | 1,024 elements | 513.1 | 237.2 | 2.16× faster |
| sqrt | 3 elements | 209.9 | 97.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,800.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| bitwise invert | 3 elements | 216.3 | 99.8 | 2.17× faster |
| isscalar | 3 elements | 529.0 | 244.0 | 2.17× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 470.0 | 2.17× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.0 | 520.0 | 2.17× faster |
| invert | 3 elements | 215.8 | 99.3 | 2.17× faster |
| rint | 1,024 elements | 419.5 | 193.0 | 2.17× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,414.2 | 9,383.6 | 2.18× faster |
| isscalar | 1,024 elements | 535.5 | 246.0 | 2.18× faster |
| reshape | 1,024 elements | 504.0 | 231.5 | 2.18× faster |
| integer negative | 3 elements, int64 | 219.2 | 100.5 | 2.18× faster |
| isfinite | 1,024 elements | 442.0 | 202.5 | 2.18× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.9 | 122.6 | 2.19× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,290.0 | 590.0 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.2 | 121.0 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,850.0 | 1,300.0 | 2.19× faster |
| operator.right shift | 3 elements | 267.3 | 121.9 | 2.19× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 205.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,550.5 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.5 | 2.20× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 691.5 | 314.5 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Array method: astype | 1,024 elements | 479.0 | 217.6 | 2.20× faster |
| 3D vector component-wise division | pre-existing rows | 278.3 | 126.4 | 2.20× faster |
| integer absolute | 3 elements, int64 | 226.0 | 102.5 | 2.20× faster |
| operator.xor | 3 elements | 266.0 | 120.6 | 2.21× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,010.1 | 4,980.0 | 2.21× faster |
| operator.left shift | 1,024 elements | 525.1 | 236.6 | 2.22× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 382.0 | 172.0 | 2.22× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 422.0 | 190.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| signbit | 1,024 elements | 387.5 | 174.0 | 2.23× faster |
| atleast 2d | 3 elements | 383.5 | 172.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| size | 3 elements | 199.0 | 89.0 | 2.24× faster |
| size | 1,024 elements | 198.0 | 88.5 | 2.24× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 460.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,050.5 | 9,400.0 | 2.24× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 424.0 | 189.0 | 2.24× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.1 | 2,760.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: hypot | 8 × 3, float64 | 495.0 | 220.0 | 2.25× faster |
| operator.left shift | 3 elements | 272.6 | 121.1 | 2.25× faster |
| integer operator.remainder | 3 elements, int64 | 261.5 | 116.1 | 2.25× faster |
| integer operator.greater equal | 3 elements, int64 | 279.4 | 123.9 | 2.26× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 350.0 | 2.26× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 406.5 | 180.0 | 2.26× faster |
| sign | 3 elements | 230.4 | 101.9 | 2.26× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,103.0 | 930.0 | 2.26× faster |
| integer operator.less equal | 3 elements, int64 | 264.7 | 117.0 | 2.26× faster |
| positive | 3 elements | 228.9 | 101.1 | 2.26× faster |
| nanmax | 1,024 elements, finite/NaN | 1,828.5 | 807.0 | 2.27× faster |
| integer positive | 3 elements, int64 | 218.7 | 96.4 | 2.27× faster |
| integer operator.not equal | 3 elements, int64 | 265.6 | 116.9 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| negative | 3 elements | 227.5 | 100.0 | 2.27× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 704.5 | 309.5 | 2.28× faster |
| arcsin | 1,024 elements | 4,120.5 | 1,810.0 | 2.28× faster |
| logical not | 3 elements | 223.4 | 98.1 | 2.28× faster |
| column stack | 3 elements | 1,182.0 | 519.0 | 2.28× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| integer operator.less | 3 elements, int64 | 281.2 | 123.4 | 2.28× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 533.5 | 233.5 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,200.0 | 3,150.0 | 2.29× faster |
| in-place bitwise or | 3 elements | 800.0 | 350.0 | 2.29× faster |
| Output reuse: positive | 8 × 3, float64 | 320.0 | 140.0 | 2.29× faster |
| integer operator.equal | 3 elements, int64 | 267.5 | 116.9 | 2.29× faster |
| pow | 1,024 elements | 6,835.5 | 2,986.3 | 2.29× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,910.1 | 1,270.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| integer operator.greater | 3 elements, int64 | 280.6 | 122.4 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| atleast 1d | 1,024 elements | 206.5 | 89.5 | 2.31× faster |
| abs | 3 elements | 219.3 | 95.0 | 2.31× faster |
| 2D vector absolute value | pre-existing rows | 216.9 | 93.9 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 250.0 | 2.32× faster |
| atleast 1d | 3 elements | 206.5 | 89.0 | 2.32× faster |
| copysign | 1,024 elements | 736.0 | 316.5 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,350.5 | 8,300.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,200.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 4,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.5 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.5 | 1,200.0 | 2.33× faster |
| copysign | 3 elements | 263.0 | 112.5 | 2.34× faster |
| fmin | 3 elements | 268.0 | 114.5 | 2.34× faster |
| atleast 2d | 1,024 elements | 381.0 | 162.5 | 2.34× faster |
| arange | 3 elements | 273.4 | 116.6 | 2.34× faster |
| vstack | 1,024 elements | 1,750.0 | 745.5 | 2.35× faster |
| 3D vector absolute value | pre-existing rows | 222.6 | 94.8 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,050.0 | 4,700.0 | 2.35× faster |
| fmax | 3 elements | 269.5 | 114.5 | 2.35× faster |
| divmod | 1,024 elements | 5,341.7 | 2,267.8 | 2.36× faster |
| integer positive | 1,024 elements, int64 | 443.3 | 188.2 | 2.36× faster |
| floor | 3 elements | 217.2 | 92.2 | 2.36× faster |
| integer floor divide | 1,024 elements, int64 | 1,182.3 | 501.8 | 2.36× faster |
| absolute | 3 elements | 223.6 | 94.9 | 2.36× faster |
| arccos | 1,024 elements | 4,354.9 | 1,843.8 | 2.36× faster |
| Array method: max | 3 elements | 357.2 | 151.1 | 2.36× faster |
| pow | 3 elements | 261.3 | 110.5 | 2.36× faster |
| ceil | 3 elements | 218.0 | 92.1 | 2.37× faster |
| integer operator.invert | 3 elements, int64 | 240.5 | 101.5 | 2.37× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 5,900.0 | 2.37× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 670.0 | 2.37× faster |
| power | 1,024 elements | 6,802.5 | 2,866.4 | 2.37× faster |
| operator.divmod | 1,024 elements | 1,894.2 | 797.9 | 2.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 950.0 | 400.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.1 | 2,705.0 | 2.38× faster |
| result type | 1,024 elements | 169.9 | 71.3 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,100.0 | 2.39× faster |
| integer operator.positive | 3 elements, int64 | 236.2 | 98.7 | 2.39× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 984.5 | 411.0 | 2.40× faster |
| Array method: prod | 3 elements | 440.0 | 183.5 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,085.0 | 450.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| integer operator.absolute | 1,024 elements, int64 | 448.0 | 185.1 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 4,500.0 | 2.42× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,665.0 | 1,100.0 | 2.42× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 630.0 | 2.43× faster |
| result type | 3 elements | 168.7 | 69.4 | 2.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,150.0 | 2.43× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.0 | 460.0 | 2.43× faster |
| frombuffer | 1,024 elements | 220.5 | 90.5 | 2.44× faster |
| invert | 1,024 elements | 438.7 | 180.0 | 2.44× faster |
| integer absolute | 1,024 elements, int64 | 463.6 | 190.2 | 2.44× faster |
| integer operator.add | 1,024 elements, int64 | 518.9 | 212.7 | 2.44× faster |
| Array method: min | 3 elements | 362.1 | 148.2 | 2.44× faster |
| integer operator.positive | 1,024 elements, int64 | 474.9 | 194.3 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| frombuffer | 3 elements | 220.0 | 90.0 | 2.44× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,100.1 | 450.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| bitwise invert | 1,024 elements | 443.6 | 181.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,200.0 | 2.46× faster |
| searchsorted | 1,024 elements | 9,153.6 | 3,723.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,850.5 | 4,000.0 | 2.46× faster |
| unravel index | 3 elements | 522.5 | 212.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,300.0 | 2.47× faster |
| operator.floordiv | 1,024 elements | 1,205.0 | 488.8 | 2.47× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,400.0 | 3,000.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,050.0 | 2.47× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 760.5 | 308.0 | 2.47× faster |
| 2D vector unary plus | pre-existing rows | 235.6 | 95.4 | 2.47× faster |
| diag | 32 elements | 966.0 | 391.0 | 2.47× faster |
| bincount | 3 elements | 254.5 | 103.0 | 2.47× faster |
| integer operator.negative | 3 elements, int64 | 239.2 | 96.7 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,050.5 | 2.48× faster |
| 3D vector unary plus | pre-existing rows | 235.4 | 95.0 | 2.48× faster |
| integer abs | 1,024 elements, int64 | 498.8 | 200.5 | 2.49× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,540.0 | 1,420.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 4,450.5 | 2.49× faster |
| power | 3 elements | 262.2 | 105.0 | 2.50× faster |
| around.decimals | 3 elements | 1,580.0 | 632.5 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 999.9 | 400.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Arguments: unique equal nan | 512 elements | 6,950.1 | 2,780.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 799.9 | 2.50× faster |
| Arguments: index range | 512 × 3, float64 | 17,030.2 | 6,810.1 | 2.50× faster |
| add | 3 elements | 243.9 | 97.3 | 2.51× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,141.1 | 4,442.0 | 2.51× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,144.6 | 4,442.0 | 2.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 4,500.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.5 | 3,900.0 | 2.51× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,600.5 | 4,600.0 | 2.52× faster |
| log2 | 1,024 elements | 3,626.5 | 1,436.5 | 2.52× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,894.5 | 1,937.5 | 2.53× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.1 | 2,090.0 | 2.53× faster |
| vstack | 3 elements | 1,328.5 | 525.5 | 2.53× faster |
| subtract | 3 elements | 245.9 | 97.1 | 2.53× faster |
| nanmin | 1,024 elements, finite/NaN | 1,823.5 | 719.5 | 2.53× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.1 | 410.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,800.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,050.0 | 1,200.0 | 2.54× faster |
| bool | scalar 1,024 | 184.5 | 72.5 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 4,400.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 290.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 305.0 | 2.56× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,100.0 | 2.56× faster |
| 3D vector negation | pre-existing rows | 249.2 | 97.3 | 2.56× faster |
| log | 1,024 elements | 3,677.0 | 1,434.0 | 2.56× faster |
| integer divmod | 1,024 elements, int64 | 1,994.6 | 777.0 | 2.57× faster |
| integer operator.absolute | 3 elements, int64 | 242.7 | 94.5 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,050.0 | 2.57× faster |
| bool | scalar 3 | 186.5 | 72.5 | 2.57× faster |
| unravel index | 1,024 elements | 1,843.0 | 715.5 | 2.58× faster |
| shape | 1,024 elements | 183.0 | 71.0 | 2.58× faster |
| shape | 3 elements | 182.0 | 70.5 | 2.58× faster |
| around.decimals | 1,024 elements | 2,220.5 | 858.5 | 2.59× faster |
| bitwise not | 1,024 elements | 465.7 | 179.8 | 2.59× faster |
| 2D vector negation | pre-existing rows | 250.0 | 96.5 | 2.59× faster |
| round.decimals | 1,024 elements | 2,228.0 | 858.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| arctan2 | 1,024 elements | 8,374.7 | 3,219.7 | 2.60× faster |
| round.decimals | 3 elements | 1,639.0 | 630.0 | 2.60× faster |
| divmod | 3 elements | 543.8 | 209.0 | 2.60× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 480.0 | 2.60× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,250.0 | 480.0 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 4,300.0 | 2.60× faster |
| full | 1,024 elements | 732.0 | 280.5 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 4,125.0 | 1,580.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,700.0 | 2.62× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,825.1 | 2,990.0 | 2.62× faster |
| multiply | 3 elements | 245.6 | 93.6 | 2.62× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.1 | 2,720.1 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 160.0 | 2.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 830.0 | 2.63× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,230.0 | 2.63× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,760.0 | 1,050.0 | 2.63× faster |
| array equiv | 1,024 elements | 1,338.0 | 508.5 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,800.5 | 4,100.0 | 2.63× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,520.1 | 2,095.0 | 2.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 4,200.0 | 2.64× faster |
| diag | 3 elements | 763.0 | 288.5 | 2.64× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,365.1 | 890.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.5 | 4,700.0 | 2.66× faster |
| reshape | 3 elements | 516.0 | 194.0 | 2.66× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 289.0 | 108.5 | 2.66× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,865.0 | 700.0 | 2.66× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.5 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 4,050.5 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 295.0 | 2.68× faster |
| sinh | 1,024 elements | 6,439.1 | 2,403.0 | 2.68× faster |
| where(condition): 1d | 512 elements | 1,260.0 | 470.0 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,800.0 | 4,400.0 | 2.68× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,255.0 | 840.1 | 2.68× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,960.0 | 730.0 | 2.68× faster |
| integer operator.invert | 1,024 elements, int64 | 474.4 | 176.5 | 2.69× faster |
| nonzero | 3 elements | 413.0 | 153.5 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 4,150.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| eye | 2 × 2 | 775.0 | 287.0 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 3,700.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,900.5 | 4,400.0 | 2.70× faster |
| transpose | 1 × 3 | 313.0 | 115.5 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,500.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 106,329.4 | 39,142.8 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,150.0 | 4,100.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,450.0 | 900.0 | 2.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.0 | 900.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,450.5 | 900.0 | 2.72× faster |
| Output reuse: sum | 512 × 3, float64 | 4,690.1 | 1,720.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| ones | 1,024 elements | 818.4 | 299.9 | 2.73× faster |
| interp.periodic | 1,024 elements | 24,850.2 | 9,094.6 | 2.73× faster |
| array equal | 1,024 elements | 1,124.5 | 411.5 | 2.73× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 300.0 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,760.1 | 3,570.1 | 2.73× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,440.0 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 950.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,100.0 | 4,400.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: right shift | 512 × 3, int64 | 770.0 | 280.0 | 2.75× faster |
| Array method: any | 3 elements | 722.5 | 262.5 | 2.75× faster |
| Arguments: interp period | 512 elements | 9,535.1 | 3,450.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,450.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| Output reuse: less equal | 8 × 3, float64 | 445.0 | 160.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| diagonal | 1 × 3 | 524.0 | 188.0 | 2.79× faster |
| diagonal | 32 × 32 | 525.5 | 188.5 | 2.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,315.0 | 830.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| sin out | 512 elements | 2,300.0 | 820.0 | 2.80× faster |
| transpose | 16 × 64 | 323.0 | 115.0 | 2.81× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 690.0 | 2.81× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,750.0 | 2,400.0 | 2.81× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 750.0 | 2.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,100.0 | 2.82× faster |
| logical xor | 1,024 elements | 853.7 | 302.5 | 2.82× faster |
| array equiv | 3 elements | 1,046.0 | 370.5 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| outer | 1,024 elements | 6,429.6 | 2,275.0 | 2.83× faster |
| full like | 1,024 elements | 875.0 | 309.5 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,600.0 | 4,100.0 | 2.83× faster |
| 2D vector addition | pre-existing rows | 278.5 | 98.4 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,550.0 | 900.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.5 | 3,600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 4,400.5 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 950.0 | 2.84× faster |
| eye | 32 × 32 | 1,089.0 | 382.5 | 2.85× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.1 | 330.0 | 2.85× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.5 | 1,000.0 | 2.85× faster |
| normalize | 1,024 elements | 1,984.0 | 695.6 | 2.85× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,400.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 410.7 | 143.7 | 2.86× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,150.0 | 1,800.0 | 2.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 4,400.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| stack | 1,024 elements | 1,774.8 | 618.7 | 2.87× faster |
| fmin.different | 3 elements | 241.0 | 84.0 | 2.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: not equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.5 | 5,700.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,750.0 | 1,300.0 | 2.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,350.0 | 2,200.0 | 2.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,550.5 | 4,000.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| array split | 3 elements | 4,042.5 | 1,397.0 | 2.89× faster |
| flip | 1,024 elements | 346.5 | 119.5 | 2.90× faster |
| count nonzero | 3 elements | 225.0 | 77.5 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.5 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 4,100.0 | 2.93× faster |
| trace | 1 × 3 | 726.0 | 248.0 | 2.93× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| trace | 32 × 32 | 746.0 | 254.0 | 2.94× faster |
| Output reuse: clip | 8 × 3, float64 | 1,470.0 | 500.0 | 2.94× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,725.2 | 5,005.0 | 2.94× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,120.0 | 720.0 | 2.94× faster |
| Arguments: std correction | 512 × 3, float64 | 14,815.2 | 5,025.0 | 2.95× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 800.0 | 2.95× faster |
| sort | 3 elements, non-monotonic | 576.5 | 194.5 | 2.96× faster |
| Output reuse: stack | 8 × 3, float64 | 1,750.0 | 590.0 | 2.97× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 20,145.7 | 6,786.6 | 2.97× faster |
| 3D vector addition | pre-existing rows | 282.4 | 95.0 | 2.97× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,880.1 | 5,005.0 | 2.97× faster |
| Output reuse: std | 512 × 3, float64 | 14,665.1 | 4,930.0 | 2.97× faster |
| 3D vector subtraction | pre-existing rows | 268.4 | 90.1 | 2.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,250.5 | 4,100.0 | 2.99× faster |
| 2D vector subtraction | pre-existing rows | 266.9 | 89.3 | 2.99× faster |
| intp | scalar 1,024 | 214.0 | 71.5 | 2.99× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,400.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 3,500.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,500.0 | 3,500.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,643.5 | 547.0 | 3.00× faster |
| intp | scalar 3 | 213.5 | 71.0 | 3.01× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,925.0 | 640.0 | 3.01× faster |
| 2D vector component-wise multiplication | pre-existing rows | 267.0 | 88.7 | 3.01× faster |
| fliplr | 1,024 elements | 269.5 | 89.5 | 3.01× faster |
| flip | 3 elements | 361.0 | 119.5 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,350.0 | 2,100.0 | 3.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 4,200.0 | 3.02× faster |
| integer power | 1,024 elements, int64 | 1,494.3 | 493.9 | 3.03× faster |
| int64 | scalar 1,024 | 215.0 | 71.0 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,900.0 | 5,250.0 | 3.03× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 340.0 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 5,050.0 | 3.03× faster |
| squeeze | 1 × 3 | 230.5 | 76.0 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 5,000.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| arange | 1,024 elements | 630.6 | 207.1 | 3.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| int64 | scalar 3 | 215.5 | 70.5 | 3.06× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.0 | 600.0 | 3.07× faster |
| fliplr | 3 elements | 276.0 | 90.0 | 3.07× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,750.5 | 2,200.0 | 3.07× faster |
| Array method: sum | 1,024 elements | 545.4 | 177.5 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| integer operator.power | 1,024 elements, int64 | 1,507.1 | 489.4 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 4,900.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| Output reuse: left shift | 8 × 3, int64 | 525.0 | 170.0 | 3.09× faster |
| Output reuse: right shift | 8 × 3, int64 | 525.0 | 170.0 | 3.09× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 500.3 | 161.9 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 42,802.4 | 13,842.6 | 3.09× faster |
| frombuffer.offset | 3 elements | 414.0 | 133.5 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| positive | 1,024 elements | 606.9 | 194.7 | 3.12× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| all | 1,024 elements | 1,387.0 | 444.8 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,800.0 | 3.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| stack | 3 elements | 1,324.6 | 423.4 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| frombuffer.offset | 1,024 elements | 415.5 | 132.5 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| Array protocol: iter | 3 int64 elements | 461.4 | 147.0 | 3.14× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,350.3 | 430.1 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 5,000.0 | 3.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 535.0 | 170.0 | 3.15× faster |
| array equal | 3 elements | 859.5 | 273.0 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,250.0 | 2,300.0 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| Arguments: take clip | 8 × 3, float64 | 820.0 | 260.0 | 3.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 900.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| Arguments: index range | 8 × 3, float64 | 1,460.0 | 460.0 | 3.17× faster |
| count nonzero | 1,024 elements | 509.5 | 160.5 | 3.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,210.0 | 380.0 | 3.18× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,633.6 | 512.1 | 3.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,250.5 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.5 | 1,000.0 | 3.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.1 | 660.0 | 3.21× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 527.1 | 163.8 | 3.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.1 | 640.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| integer pow | 1,024 elements, int64 | 1,578.8 | 489.9 | 3.22× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 750.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,501.0 | 4,800.0 | 3.23× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,300.0 | 3.23× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,230.0 | 690.0 | 3.23× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 507.6 | 157.0 | 3.23× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 850.0 | 3.24× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,050.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D vector addition | indexed row, tuple as left operand | 505.8 | 155.6 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.5 | 600.0 | 3.25× faster |
| 3D vector addition | indexed row, tuple as left operand | 523.9 | 160.6 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 17,735.2 | 5,431.4 | 3.27× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 260.0 | 3.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 550.0 | 3.27× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 512.8 | 156.5 | 3.28× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 525.0 | 160.1 | 3.28× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.1 | 320.0 | 3.28× faster |
| integer remainder | 1,024 elements, int64 | 1,623.4 | 494.5 | 3.28× faster |
| matmul | 3 elements | 462.5 | 140.7 | 3.29× faster |
| ix  | 1,024 elements | 1,753.6 | 533.3 | 3.29× faster |
| random.randint | 1,024 elements | 9,287.1 | 2,822.0 | 3.29× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 515.8 | 156.4 | 3.30× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 499.5 | 151.4 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,950.0 | 1,500.0 | 3.30× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 300.0 | 3.30× faster |
| linspace: dtype=float64 | 512 samples | 3,470.0 | 1,050.0 | 3.30× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 900.0 | 3.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.5 | 600.0 | 3.33× faster |
| diff | 1,024 elements | 1,583.0 | 474.0 | 3.34× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,805.0 | 540.0 | 3.34× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 970.0 | 290.0 | 3.34× faster |
| broadcast arrays | 3 elements | 920.5 | 275.0 | 3.35× faster |
| integer mod | 1,024 elements, int64 | 1,700.6 | 508.0 | 3.35× faster |
| take | 1,024 elements | 1,364.5 | 407.5 | 3.35× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 508.3 | 151.6 | 3.35× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,745.0 | 520.0 | 3.36× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 280.0 | 3.36× faster |
| log10 | 1,024 elements | 5,286.0 | 1,574.0 | 3.36× faster |
| Arguments: take wrap | 8 × 3, float64 | 840.0 | 250.0 | 3.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.5 | 1,100.0 | 3.36× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 2,065.1 | 3.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.5 | 4,650.0 | 3.38× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 531.5 | 157.4 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| moveaxis | 16 × 64 | 1,990.0 | 587.0 | 3.39× faster |
| moveaxis | 1 × 3 | 1,999.0 | 589.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,190.0 | 350.0 | 3.40× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,580.0 | 1,640.0 | 3.40× faster |
| Array method: prod | 1,024 elements | 1,686.0 | 495.0 | 3.41× faster |
| argmax | 1,024 elements | 1,063.0 | 312.0 | 3.41× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 524.1 | 153.7 | 3.41× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.1 | 2,220.0 | 3.41× faster |
| broadcast arrays | 1,024 elements | 939.5 | 275.5 | 3.41× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 527.3 | 154.3 | 3.42× faster |
| 2D vector addition | indexed row, tuple as right operand | 538.2 | 157.3 | 3.42× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,105.0 | 615.0 | 3.42× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 536.7 | 156.4 | 3.43× faster |
| Output reuse: mean | 512 × 3, float64 | 5,890.1 | 1,715.0 | 3.43× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| flatnonzero | 3 elements | 749.5 | 217.5 | 3.45× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,173.5 | 629.5 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,150.0 | 1,200.0 | 3.46× faster |
| random.rand | 3 elements | 440.0 | 127.0 | 3.46× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,315.6 | 4,987.5 | 3.47× faster |
| ix  | 3 elements | 1,755.2 | 504.6 | 3.48× faster |
| diff | 3 elements | 1,355.5 | 389.5 | 3.48× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.1 | 620.0 | 3.48× faster |
| deg2rad | 1,024 elements | 1,188.1 | 340.3 | 3.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.0 | 520.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,100.0 | 600.0 | 3.50× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 220.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 599.9 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.5 | 800.0 | 3.50× faster |
| Array method: any | 1,024 elements | 896.0 | 255.5 | 3.51× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 225.0 | 3.51× faster |
| integer true divide | 3 elements, int64 | 511.5 | 145.3 | 3.52× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,430.0 | 2,110.0 | 3.52× faster |
| Array method: sum | 3 elements | 384.7 | 109.0 | 3.53× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.5 | 850.0 | 3.53× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 421.2 | 119.3 | 3.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| cumprod | 1,024 elements | 4,645.6 | 1,309.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 899.9 | 3.56× faster |
| remainder | 1,024 elements | 5,121.2 | 1,440.1 | 3.56× faster |
| integer divide | 3 elements, int64 | 515.5 | 144.9 | 3.56× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 890.1 | 250.0 | 3.56× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 950.0 | 3.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 950.0 | 3.58× faster |
| 2D vector addition | existing row, tuple as left operand | 429.3 | 119.9 | 3.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,715.0 | 1,305.0 | 3.61× faster |
| 3D vector addition | indexed row, tuple as right operand | 543.7 | 150.1 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| identity | 32 × 32 | 1,412.0 | 388.5 | 3.63× faster |
| where | 3 elements | 507.3 | 139.5 | 3.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,710.0 | 470.1 | 3.64× faster |
| meshgrid | two 32-element vectors | 8,135.6 | 2,234.0 | 3.64× faster |
| vecdot | 3 elements | 403.0 | 110.5 | 3.65× faster |
| radians | 1,024 elements | 1,183.9 | 324.3 | 3.65× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,020.1 | 2,470.0 | 3.65× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 460.0 | 3.65× faster |
| fromiter | 1,024 elements | 13,631.1 | 3,721.5 | 3.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 899.9 | 3.67× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,603.5 | 437.0 | 3.67× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 800.0 | 218.0 | 3.67× faster |
| 3D vector component-wise multiplication | pre-existing rows | 328.1 | 89.4 | 3.67× faster |
| linalg.norm | 1,024 elements | 1,247.9 | 339.1 | 3.68× faster |
| mod | 1,024 elements | 5,130.1 | 1,393.0 | 3.68× faster |
| linspace: retstep=True | 512 samples | 3,210.0 | 870.0 | 3.69× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,030.1 | 1,900.0 | 3.70× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.1 | 600.0 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,350.0 | 900.0 | 3.72× faster |
| linspace: dtype=bool | 512 samples | 3,760.1 | 1,010.0 | 3.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 550.0 | 3.73× faster |
| ones like | 1,024 elements | 1,063.5 | 285.0 | 3.73× faster |
| where | 1,024 elements | 1,057.2 | 283.0 | 3.74× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 449.7 | 120.0 | 3.75× faster |
| linspace: dtype=int64 | 512 samples | 4,180.0 | 1,115.0 | 3.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 600.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 887.5 | 236.5 | 3.75× faster |
| 2D vector subtraction | existing row, tuple as left operand | 430.7 | 114.7 | 3.76× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,765.0 | 470.0 | 3.76× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 432.2 | 114.9 | 3.76× faster |
| broadcast shapes | 1,024 elements | 875.0 | 232.5 | 3.76× faster |
| integer operator.matmul | 3 elements, int64 | 469.5 | 124.4 | 3.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,637.5 | 1,225.0 | 3.79× faster |
| broadcast shapes | 3 elements | 882.5 | 233.0 | 3.79× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,040.1 | 1,330.1 | 3.79× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,040.0 | 1,330.0 | 3.79× faster |
| isneginf | 1,024 elements | 1,340.5 | 353.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| ravel multi index | 3 elements | 646.5 | 170.0 | 3.80× faster |
| 2D vector subtraction | existing row, tuple as right operand | 433.0 | 113.7 | 3.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 800.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.5 | 800.0 | 3.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.5 | 800.0 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 440.0 | 3.82× faster |
| 2D vector addition | existing row, tuple as right operand | 429.4 | 112.3 | 3.82× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 438.6 | 114.5 | 3.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 449.8 | 117.4 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: searchsorted right | 8 elements | 730.0 | 190.0 | 3.84× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,680.5 | 437.0 | 3.85× faster |
| identity | 2 × 2 | 1,206.5 | 313.0 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| squared distance | 1,024 elements | 1,323.6 | 342.8 | 3.86× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,630.0 | 940.0 | 3.86× faster |
| 3D vector addition | existing row, tuple as left operand | 464.7 | 120.2 | 3.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 750.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 799.9 | 3.88× faster |
| integer operator.true divide | 3 elements, int64 | 535.2 | 137.7 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 463.0 | 119.0 | 3.89× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| zeros like: dtype=bool | 8 elements | 780.0 | 200.0 | 3.90× faster |
| integer divide | 1,024 elements, int64 | 1,192.5 | 305.7 | 3.90× faster |
| hstack | 1,024 elements | 1,415.8 | 362.7 | 3.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| integer true divide | 1,024 elements, int64 | 1,198.3 | 305.8 | 3.92× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 160.0 | 3.94× faster |
| Array method: all | 3 elements | 611.0 | 155.1 | 3.94× faster |
| rollaxis | 1 × 3 | 502.0 | 127.0 | 3.95× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,426.6 | 3,394.5 | 3.96× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,750.0 | 1,200.0 | 3.96× faster |
| Arguments: var correction | 512 × 3, float64 | 14,285.1 | 3,605.0 | 3.96× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,470.0 | 370.0 | 3.97× faster |
| 3D vector addition | existing row, tuple as right operand | 448.3 | 112.7 | 3.98× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 468.1 | 117.4 | 3.99× faster |
| rollaxis | 16 × 64 | 509.5 | 127.5 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 441.5 | 110.4 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 550.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 840.0 | 210.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,200.5 | 1,300.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,800.5 | 1,200.0 | 4.00× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,610.0 | 900.0 | 4.01× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 917.0 | 228.5 | 4.01× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,975.1 | 990.0 | 4.02× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,285.1 | 3,555.0 | 4.02× faster |
| 3D vector subtraction | existing row, tuple as right operand | 452.6 | 112.6 | 4.02× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 420.0 | 4.02× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,179.1 | 3,026.0 | 4.02× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,410.1 | 3,565.1 | 4.04× faster |
| matmul | 1,024 elements | 897.2 | 221.8 | 4.05× faster |
| rad2deg | 1,024 elements | 1,178.6 | 290.9 | 4.05× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 447.9 | 109.9 | 4.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| Output reuse: var | 512 × 3, float64 | 14,355.2 | 3,510.0 | 4.09× faster |
| expand dims | 3 elements | 1,166.0 | 284.5 | 4.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,000.0 | 4.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 3,000.0 | 4.10× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,830.0 | 690.0 | 4.10× faster |
| repeat | 1,024 elements | 1,874.5 | 457.0 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,350.5 | 3,000.0 | 4.12× faster |
| expand dims | 1,024 elements | 1,176.5 | 284.5 | 4.14× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 51,378.9 | 12,420.6 | 4.14× faster |
| degrees | 1,024 elements | 1,246.7 | 300.0 | 4.16× faster |
| full | 3 elements | 477.5 | 114.5 | 4.17× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,970.1 | 950.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.5 | 4.18× faster |
| broadcast to | 1,024 elements | 1,591.0 | 379.5 | 4.19× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,672.6 | 3,258.0 | 4.20× faster |
| broadcast to | 3 elements | 1,601.5 | 381.5 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 3,000.0 | 4.20× faster |
| isposinf | 1,024 elements | 1,483.5 | 352.5 | 4.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,855.2 | 7,330.0 | 4.21× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,380.0 | 1,040.0 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.1 | 2,010.1 | 4.23× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,850.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| full like | 3 elements | 619.0 | 145.5 | 4.25× faster |
| 3D vector subtraction | existing row, tuple as left operand | 487.1 | 114.4 | 4.26× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,790.0 | 420.0 | 4.26× faster |
| ptp | 1,024 elements | 1,685.0 | 395.0 | 4.27× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,550.5 | 1,300.0 | 4.27× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,850.0 | 900.5 | 4.28× faster |
| unique: return index | 512 elements | 8,640.1 | 2,020.0 | 4.28× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,000.0 | 4.30× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,150.0 | 500.0 | 4.30× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,915.2 | 6,710.1 | 4.31× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,410.0 | 14,687.1 | 4.32× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,283.6 | 296.9 | 4.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 900.0 | 4.33× faster |
| meshgrid | two 3-element vectors | 7,171.1 | 1,651.5 | 4.34× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,887.7 | 5,018.2 | 4.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,800.0 | 1,100.0 | 4.36× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,920.0 | 440.0 | 4.36× faster |
| cumsum | 1,024 elements | 4,675.0 | 1,070.5 | 4.37× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,490.0 | 340.0 | 4.38× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 180.0 | 4.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 750.0 | 4.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,345.3 | 5,970.1 | 4.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 46,365.4 | 10,484.1 | 4.42× faster |
| linspace: endpoint=False | 512 samples | 3,010.1 | 680.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| clip | 1,024 elements | 1,600.8 | 360.1 | 4.45× faster |
| indices | 32 × 32 | 2,405.0 | 539.0 | 4.46× faster |
| Array protocol: iter | 1,024 int64 elements | 22,199.7 | 4,969.8 | 4.47× faster |
| Output reuse: stack | 512 × 3, float64 | 4,700.1 | 1,050.0 | 4.48× faster |
| Output reuse: prod | 512 × 3, float64 | 4,305.1 | 960.0 | 4.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,850.5 | 1,300.0 | 4.50× faster |
| repeat | 3 elements | 636.5 | 141.0 | 4.51× faster |
| split | 1,024 elements | 5,162.0 | 1,143.0 | 4.52× faster |
| operator.matmul | 3 elements | 437.0 | 96.0 | 4.55× faster |
| hypot | 1,024 elements | 4,246.0 | 932.2 | 4.55× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 5,315.5 | 1,167.0 | 4.55× faster |
| vecdot | 1,024 elements | 849.0 | 186.0 | 4.56× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,420.0 | 530.0 | 4.57× faster |
| distance | 1,024 elements | 1,720.5 | 376.5 | 4.57× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 1,030.1 | 4.58× faster |
| zeros like: dtype=float | 8 elements | 825.0 | 180.0 | 4.58× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,001.0 | 2,400.0 | 4.58× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,430.1 | 530.0 | 4.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 850.0 | 4.59× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,150.2 | 5,910.0 | 4.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 500.0 | 4.60× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,935.0 | 1,490.0 | 4.65× faster |
| around | 1,024 elements | 920.5 | 197.0 | 4.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,750.0 | 799.9 | 4.69× faster |
| zeros like: dtype=bool | 512 elements | 940.0 | 200.0 | 4.70× faster |
| dot | 3 elements | 345.4 | 73.4 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,320.0 | 280.0 | 4.71× faster |
| interp | 1,024 elements | 3,354.0 | 711.0 | 4.72× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,563.8 | 6,892.1 | 4.72× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 550.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 550.0 | 4.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,100.0 | 1,500.0 | 4.73× faster |
| 2D vector dot product | pre-existing rows | 346.6 | 73.2 | 4.73× faster |
| split | 3 elements | 4,950.0 | 1,043.0 | 4.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 799.9 | 4.75× faster |
| interp.unordered | 3 elements | 566.0 | 119.0 | 4.76× faster |
| zeros like: dtype=float | 512 elements | 1,000.0 | 210.0 | 4.76× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.1 | 380.0 | 4.76× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 381.5 | 80.0 | 4.77× faster |
| 3D vector dot product | pre-existing rows | 353.1 | 74.0 | 4.77× faster |
| 2D vector cross product | pre-existing rows | 349.8 | 73.3 | 4.77× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,295.0 | 480.0 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 2,300.0 | 4.78× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 384.0 | 80.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 800.0 | 4.81× faster |
| argwhere | 1,024 elements | 3,646.3 | 751.5 | 4.85× faster |
| interp | 3 elements | 566.0 | 116.5 | 4.86× faster |
| Output reuse: take | 512 × 3, float64 | 2,070.1 | 425.0 | 4.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 799.9 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.5 | 800.0 | 4.88× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,765.0 | 970.0 | 4.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,350.0 | 1,900.0 | 4.92× faster |
| operator.matmul | 1,024 elements | 874.5 | 177.5 | 4.93× faster |
| array split | 1,024 elements | 4,987.5 | 1,012.0 | 4.93× faster |
| round | 1,024 elements | 893.1 | 181.1 | 4.93× faster |
| Output reuse: round | 8 × 3, float64 | 790.0 | 160.0 | 4.94× faster |
| amax | 1,024 elements | 1,018.7 | 205.6 | 4.95× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,250.0 | 4.96× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 195.0 | 4.97× faster |
| prod | 1,024 elements | 2,325.5 | 467.0 | 4.98× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,745.0 | 350.0 | 4.99× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,000.0 | 595.0 | 5.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,300.0 | 5.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,895.0 | 970.0 | 5.05× faster |
| inner | 1,024 elements | 932.0 | 184.5 | 5.05× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,440.0 | 680.0 | 5.06× faster |
| take | 3 elements | 688.0 | 136.0 | 5.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,050.0 | 800.0 | 5.06× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,455.2 | 5,225.0 | 5.06× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,720.1 | 930.0 | 5.08× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,440.1 | 480.0 | 5.08× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 550.0 | 5.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| Array method: mean | 1,024 elements | 1,613.0 | 313.5 | 5.15× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,750.0 | 340.0 | 5.15× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 200.0 | 5.15× faster |
| inner | 3 elements | 472.0 | 91.5 | 5.16× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 700.0 | 5.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,150.0 | 5.22× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 320.0 | 5.22× faster |
| dot | 1,024 elements | 828.2 | 157.7 | 5.25× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,040.0 | 1,720.0 | 5.26× faster |
| bincount | 1,024 elements | 1,253.0 | 238.0 | 5.26× faster |
| squared length | 1,024 elements | 816.1 | 154.4 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.5 | 2,400.0 | 5.29× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,860.0 | 540.0 | 5.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 1,800.0 | 5.33× faster |
| 3D vector squared length | pre-existing rows | 379.0 | 71.0 | 5.34× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| squared length | 3 elements | 379.4 | 70.4 | 5.39× faster |
| amin | 1,024 elements | 1,062.6 | 196.5 | 5.41× faster |
| 2D vector squared length | pre-existing rows | 377.8 | 69.8 | 5.41× faster |
| Arguments: unique options | 512 elements | 16,515.1 | 3,050.0 | 5.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| nonzero | 1,024 elements | 2,304.0 | 423.5 | 5.44× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 180.0 | 5.44× faster |
| flatnonzero | 1,024 elements | 2,653.0 | 486.5 | 5.45× faster |
| determinant | 32 × 32 | 6,416.9 | 1,175.8 | 5.46× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,730.0 | 500.0 | 5.46× faster |
| linalg.det | 32 × 32 | 6,760.5 | 1,237.1 | 5.46× faster |
| array | 1,024 elements | 19,700.2 | 3,584.3 | 5.50× faster |
| diagflat | 32 elements | 2,505.0 | 455.5 | 5.50× faster |
| Output reuse: sum | 8 × 3, float64 | 1,320.0 | 240.0 | 5.50× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,160.3 | 6,387.0 | 5.50× faster |
| Output reuse: logical and | 8 × 3, float64 | 995.0 | 180.0 | 5.53× faster |
| Output reuse: isneginf | 8 × 3, float64 | 885.0 | 160.0 | 5.53× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,550.0 | 280.0 | 5.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,345.0 | 240.0 | 5.60× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,335.1 | 1,840.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| argmin | 1,024 elements | 1,069.5 | 189.5 | 5.64× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,765.6 | 1,198.5 | 5.65× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,810.1 | 2,960.0 | 5.68× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 7,182.1 | 1,258.0 | 5.71× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 550.0 | 5.73× faster |
| Array method: mean | 3 elements | 1,454.0 | 253.5 | 5.74× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 800.0 | 5.75× faster |
| hstack | 3 elements | 936.0 | 162.7 | 5.75× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,270.0 | 220.0 | 5.77× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 240.0 | 5.79× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,469.2 | 4,911.0 | 5.80× faster |
| Array protocol: contains | 1,024 int64 elements | 1,181.7 | 203.6 | 5.80× faster |
| Output reuse: prod | 8 × 3, float64 | 1,280.1 | 220.0 | 5.82× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,830.0 | 485.0 | 5.84× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,860.0 | 490.0 | 5.84× faster |
| Output reuse: take | 8 × 3, float64 | 1,110.0 | 190.0 | 5.84× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,400.0 | 750.0 | 5.87× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 800.0 | 5.88× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 170.0 | 5.88× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,950.1 | 1,180.0 | 5.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 320.0 | 5.91× faster |
| isclose | 1,024 elements | 10,470.6 | 1,772.0 | 5.91× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,005.1 | 1,690.0 | 5.92× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,210.1 | 880.0 | 5.92× faster |
| ravel multi index | 1,024 elements | 3,786.5 | 639.5 | 5.92× faster |
| Output reuse: all | 8 × 3, float64 | 1,310.0 | 220.0 | 5.95× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,435.0 | 240.0 | 5.98× faster |
| Output reuse: amin | 512 × 3, float64 | 8,500.1 | 1,420.0 | 5.99× faster |
| ones | 3 elements | 594.1 | 99.1 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,655.0 | 1,770.0 | 6.02× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,085.0 | 180.0 | 6.03× faster |
| Output reuse: any | 8 × 3, float64 | 1,330.0 | 220.0 | 6.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,880.0 | 475.0 | 6.06× faster |
| argmax | 3 elements | 779.0 | 128.0 | 6.09× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,745.0 | 450.0 | 6.10× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,950.0 | 6.10× faster |
| zeros like | 1,024 elements | 914.3 | 149.8 | 6.10× faster |
| unique: return index | 8 elements | 2,750.0 | 450.0 | 6.11× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,440.0 | 235.0 | 6.13× faster |
| Output reuse: amin | 8 × 3, float64 | 1,410.0 | 230.0 | 6.13× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,310.0 | 1,190.0 | 6.14× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,365.1 | 2,490.0 | 6.17× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,100.0 | 6.18× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,000.0 | 6.20× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,233.5 | 198.5 | 6.21× faster |
| random.uniform | 3 elements | 1,128.0 | 181.5 | 6.21× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,365.1 | 1,180.0 | 6.24× faster |
| ones like | 3 elements | 804.5 | 128.5 | 6.26× faster |
| argmin | 3 elements | 786.0 | 125.0 | 6.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,060.2 | 4,290.1 | 6.31× faster |
| around | 3 elements | 761.0 | 120.5 | 6.32× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,850.0 | 6.32× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,275.0 | 200.0 | 6.38× faster |
| linspace: dtype=float64 | 8 samples | 3,000.1 | 470.0 | 6.38× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 2,000.0 | 6.40× faster |
| outer | 3 elements | 1,060.0 | 165.5 | 6.40× faster |
| argsort | 3 elements, non-monotonic | 922.5 | 144.0 | 6.41× faster |
| sum | 1,024 elements | 1,109.0 | 172.8 | 6.42× faster |
| diagflat | 3 elements | 2,272.5 | 354.0 | 6.42× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,690.0 | 260.1 | 6.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| linspace: dtype=int64 | 8 samples | 3,455.0 | 530.0 | 6.52× faster |
| sort | 64 × 64, bool, strided axis 0 | 25,367.7 | 3,881.0 | 6.54× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 1,900.0 | 6.58× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,181.5 | 177.5 | 6.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,335.0 | 200.0 | 6.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.5 | 1,000.0 | 6.70× faster |
| searchsorted | 3 elements | 648.5 | 96.5 | 6.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,400.0 | 1,100.0 | 6.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,750.0 | 1,000.0 | 6.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 1,800.0 | 6.83× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,750.0 | 6.86× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,100.0 | 160.0 | 6.88× faster |
| linspace: dtype=bool | 8 samples | 3,240.0 | 470.0 | 6.89× faster |
| linspace: retstep=True | 8 samples | 2,780.0 | 400.0 | 6.95× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,685.5 | 242.5 | 6.95× faster |
| ptp | 3 elements | 1,436.0 | 205.0 | 7.00× faster |
| linspace | 1,024 elements | 3,319.2 | 473.8 | 7.01× faster |
| isneginf | 3 elements | 900.5 | 128.5 | 7.01× faster |
| round | 3 elements | 667.7 | 95.2 | 7.01× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,760.1 | 250.0 | 7.04× faster |
| tile | 1,024 elements | 2,254.0 | 318.5 | 7.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| allclose | 1,024 elements | 11,713.1 | 1,643.0 | 7.13× faster |
| linspace: endpoint=False | 8 samples | 2,570.0 | 360.1 | 7.14× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 503.5 | 70.5 | 7.14× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,150.0 | 1,000.0 | 7.15× faster |
| zeros like | 3 elements | 677.9 | 94.8 | 7.15× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,795.0 | 250.0 | 7.18× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,300.1 | 180.0 | 7.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,250.5 | 1,000.0 | 7.25× faster |
| interp.unordered | 1,024 elements | 43,706.9 | 6,026.0 | 7.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 550.0 | 7.27× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,305.1 | 450.0 | 7.34× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,333.0 | 180.5 | 7.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| cumsum | 3 elements | 1,108.5 | 149.5 | 7.41× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,195.3 | 3,660.0 | 7.43× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,070.3 | 3,640.1 | 7.44× faster |
| prod | 3 elements | 989.0 | 132.0 | 7.49× faster |
| Arguments: interp period | 8 elements | 6,040.0 | 800.0 | 7.55× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,465.2 | 3,440.0 | 7.69× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,000.2 | 3,500.0 | 7.71× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,390.0 | 180.0 | 7.72× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,831.0 | 237.0 | 7.73× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,550.0 | 7.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,495.2 | 3,410.1 | 7.77× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| any | 3 elements | 1,284.5 | 164.0 | 7.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,350.5 | 800.0 | 7.94× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,525.3 | 3,460.1 | 7.96× faster |
| indices | 2 × 2 | 1,657.5 | 207.5 | 7.99× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| cumprod | 3 elements | 949.4 | 118.2 | 8.03× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,160.2 | 3,630.0 | 8.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,500.0 | 800.0 | 8.12× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,744.5 | 214.5 | 8.13× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 225.0 | 8.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,350.0 | 900.0 | 8.17× faster |
| squared distance | 3 elements | 633.3 | 77.5 | 8.17× faster |
| amax | 3 elements | 908.4 | 110.1 | 8.25× faster |
| 2D vector squared distance | pre-existing rows | 605.0 | 73.0 | 8.29× faster |
| any | 1,024 elements | 1,377.5 | 165.5 | 8.32× faster |
| 3D vector squared distance | pre-existing rows | 608.9 | 72.9 | 8.35× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| amin | 3 elements | 958.9 | 114.4 | 8.38× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,504.5 | 179.0 | 8.41× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,950.5 | 700.0 | 8.50× faster |
| cross | 1,024 × 3 | 16,031.1 | 1,882.1 | 8.52× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,850.0 | 800.5 | 8.56× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,139.5 | 133.0 | 8.57× faster |
| sum | 3 elements | 941.0 | 109.6 | 8.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,900.0 | 220.0 | 8.64× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,905.0 | 220.0 | 8.66× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,400.1 | 1,540.0 | 8.70× faster |
| isposinf | 3 elements | 1,014.0 | 116.5 | 8.70× faster |
| mean | 1,024 elements | 1,999.5 | 229.5 | 8.71× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 457.0 | 52.0 | 8.79× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 463.0 | 52.5 | 8.82× faster |
| var | 1,024 elements | 5,730.1 | 649.5 | 8.82× faster |
| clip | 3 elements | 1,309.8 | 146.7 | 8.93× faster |
| 2D vector length (norm) | pre-existing rows | 748.1 | 83.6 | 8.95× faster |
| 3D vector length (norm) | pre-existing rows | 744.8 | 83.1 | 8.96× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,577.5 | 175.5 | 8.99× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 700.0 | 9.00× faster |
| interp.periodic | 3 elements | 5,797.0 | 640.5 | 9.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,350.0 | 700.0 | 9.07× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,640.0 | 180.0 | 9.11× faster |
| std | 1,024 elements | 6,087.6 | 664.0 | 9.17× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,310.1 | 250.0 | 9.24× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| Output reuse: any | 512 × 3, float64 | 4,900.1 | 520.0 | 9.42× faster |
| 3D vector distance | pre-existing rows | 1,021.3 | 108.1 | 9.45× faster |
| linalg.norm | 3 elements | 788.7 | 83.1 | 9.49× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,810.1 | 190.0 | 9.53× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,526.5 | 160.0 | 9.54× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 245.0 | 9.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 650.0 | 9.69× faster |
| 2D vector distance | pre-existing rows | 1,016.7 | 104.6 | 9.72× faster |
| fabs | 1,024 elements | 2,168.0 | 222.5 | 9.74× faster |
| distance | 3 elements | 1,019.6 | 104.1 | 9.79× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,530.1 | 870.1 | 9.80× faster |
| cos | 1,024 elements | 4,236.5 | 431.8 | 9.81× faster |
| all | 3 elements | 1,153.7 | 117.5 | 9.82× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,103.6 | 618.5 | 9.87× faster |
| roll | 1,024 elements | 4,951.0 | 500.0 | 9.90× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,421.5 | 242.0 | 10.01× faster |
| tan | 1,024 elements | 4,347.5 | 434.1 | 10.01× faster |
| sin | 1,024 elements | 4,193.2 | 409.7 | 10.23× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,995.7 | 1,907.0 | 10.49× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,300.0 | 600.0 | 10.50× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,400.0 | 600.0 | 10.67× faster |
| mean | 3 elements | 1,765.0 | 162.5 | 10.86× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,980.0 | 180.0 | 11.00× faster |
| Output reuse: all | 512 × 3, float64 | 5,310.0 | 480.0 | 11.06× faster |
| determinant | 3 × 3 | 1,498.0 | 133.5 | 11.22× faster |
| linalg.det | 3 × 3 | 1,485.5 | 132.0 | 11.25× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 600.0 | 11.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 270.0 | 11.41× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,934.2 | 1,653.0 | 11.45× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 600.0 | 11.50× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,677.5 | 145.5 | 11.53× faster |
| linspace | 3 elements | 2,428.4 | 209.3 | 11.60× faster |
| Output reuse: std | 8 × 3, float64 | 5,810.1 | 500.0 | 11.62× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,973.5 | 166.0 | 11.89× faster |
| normalize | 3 elements | 1,140.8 | 94.7 | 12.05× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,780.0 | 230.0 | 12.09× faster |
| random.randint | 3 elements | 2,793.5 | 228.5 | 12.23× faster |
| Output reuse: var | 8 × 3, float64 | 5,510.0 | 450.0 | 12.24× faster |
| unique: return counts | 8 elements | 5,035.0 | 410.0 | 12.28× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 94,865.8 | 7,648.1 | 12.40× faster |
| nansum | 1,024 elements, finite/NaN | 4,679.0 | 372.5 | 12.56× faster |
| Arguments: unique equal nan | 8 elements | 4,965.0 | 390.0 | 12.73× faster |
| argwhere | 3 elements | 1,564.7 | 122.5 | 12.77× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,890.1 | 1,000.0 | 12.89× faster |
| 2D vector normalization | pre-existing rows | 1,169.5 | 90.7 | 12.89× faster |
| 3D vector normalization | pre-existing rows | 1,177.1 | 90.5 | 13.01× faster |
| roll | 3 elements | 4,446.0 | 336.5 | 13.21× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,004.5 | 150.0 | 13.36× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,570.3 | 2,270.0 | 13.47× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,080.3 | 2,120.0 | 13.72× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,685.3 | 2,150.1 | 13.81× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,260.1 | 590.1 | 14.00× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,415.2 | 1,950.0 | 14.06× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,550.2 | 1,955.0 | 14.09× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,645.1 | 540.0 | 14.16× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,785.1 | 620.0 | 14.17× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,900.3 | 1,920.0 | 14.53× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,920.3 | 2,125.1 | 14.55× faster |
| tile | 3 elements | 2,012.5 | 137.5 | 14.64× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 59,325.5 | 4,005.5 | 14.81× faster |
| Arguments: var correction | 8 × 3, float64 | 5,335.0 | 360.0 | 14.82× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,670.1 | 380.0 | 14.92× faster |
| Arguments: unique options | 8 elements | 8,810.1 | 590.0 | 14.93× faster |
| Array protocol: contains | 3 int64 elements | 1,019.0 | 67.3 | 15.14× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,495.2 | 1,925.1 | 15.32× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,620.1 | 360.0 | 15.61× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,533.2 | 1,436.0 | 15.69× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,965.1 | 380.0 | 15.70× faster |
| nanmax | 3 elements, finite/NaN | 1,716.0 | 108.0 | 15.89× faster |
| Arguments: std correction | 8 × 3, float64 | 5,610.0 | 350.0 | 16.03× faster |
| nanmin | 3 elements, finite/NaN | 1,719.0 | 106.0 | 16.22× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,320.1 | 320.0 | 16.63× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,777.5 | 222.0 | 17.02× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,833.0 | 163.5 | 17.33× faster |
| unique | 1,024 elements | 8,129.7 | 465.3 | 17.47× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,085.3 | 1,540.0 | 17.59× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,190.1 | 920.0 | 17.60× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,860.2 | 1,460.0 | 17.71× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,690.2 | 1,420.0 | 18.80× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,540.2 | 1,410.0 | 18.82× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,728.0 | 197.0 | 18.92× faster |
| nansum | 3 elements, finite/NaN | 2,413.5 | 115.5 | 20.90× faster |
| unique | 3 elements | 5,000.0 | 223.3 | 22.39× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,420.2 | 680.0 | 28.56× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,000.2 | 750.0 | 30.67× faster |
| unique: axis=0, return index | 8 × 2 | 15,960.1 | 520.0 | 30.69× faster |
| unique: axis=0, return counts | 512 × 2 | 134,086.1 | 4,320.0 | 31.04× faster |
| isclose | 3 elements | 8,406.6 | 265.0 | 31.72× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 154,666.3 | 4,870.1 | 31.76× faster |
| unique: axis=0, return counts | 8 × 2 | 18,020.1 | 530.0 | 34.00× faster |
| std | 3 elements | 5,307.0 | 152.5 | 34.80× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,906.6 | 5,300.0 | 35.27× faster |
| unique: axis=0, return index | 512 × 2 | 139,056.2 | 3,870.0 | 35.93× faster |
| var | 3 elements | 4,828.0 | 115.0 | 41.98× faster |
| allclose | 3 elements | 9,532.6 | 143.5 | 66.43× faster |
| cross | 3 elements | 11,000.1 | 94.1 | 116.90× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,117.2 | 176.5 | 119.64× faster |
| 3D vector cross product | pre-existing rows | 11,310.6 | 94.3 | 119.94× faster |
| Array protocol: repr | 3 int64 elements | 13,168.1 | 106.6 | 123.53× faster |
| coplanar | 4 points | 13,545.1 | 50.5 | 268.22× faster |
| coplanar | 1,024 points | 734,037.2 | 976.5 | 751.70× faster |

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
