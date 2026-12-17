# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-16 19:39 MST on **fluffy**

**4406 benchmark measurements** · **2203 NumPy comparisons**

nvarray faster than NumPy: **2177/2203**
Median nvarray vs NumPy: **2.75× faster** · Average nvarray vs NumPy: **4.38× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Typed indices: take **NumPy wins** | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,303.0 | 5,733.0 | 2.49× slower |
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 345.0 | 567.0 | 1.64× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 399.0 | 551.5 | 1.38× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 10,859.5 | 14,630.5 | 1.35× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 398.0 | 536.0 | 1.35× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 407.0 | 536.5 | 1.32× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,067.0 | 6,615.0 | 1.31× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,078.0 | 6,565.5 | 1.29× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 326.5 | 414.0 | 1.27× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 541.0 | 666.5 | 1.23× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 328.5 | 396.5 | 1.21× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 330.5 | 394.0 | 1.19× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 325.5 | 387.5 | 1.19× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 327.0 | 383.5 | 1.17× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 337.0 | 372.0 | 1.10× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,652.5 | 9,381.0 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.0 | 71.0 | 1.04× slower |
| Output reuse: sin **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 224,241.4 | 232,962.4 | 1.04× slower |
| Output reuse: sin **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 1,216.0 | 1,261.5 | 1.04× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,956.5 | 5,130.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 69.0 | 70.5 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 69.0 | 70.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 69.5 | 70.0 | 1.01× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,614.5 | 8,666.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.7 | 1.01× slower |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,039.6 | 72,978.5 | 1.00× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,756.5 | 5,740.0 | 1.00× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,732.5 | 10,675.5 | 1.01× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,708.0 | 5,677.5 | 1.01× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,362.0 | 6,314.0 | 1.01× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,722.5 | 8,643.5 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 54.0 | 53.5 | 1.01× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,126.5 | 6,069.5 | 1.01× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,732.0 | 8,641.5 | 1.01× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,327.0 | 6,202.5 | 1.02× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,875.5 | 5,723.0 | 1.03× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,911.0 | 8,635.5 | 1.03× faster |
| Array method: tolist | 3 elements | 131.4 | 127.3 | 1.03× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,836.0 | 5,651.0 | 1.03× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,369.5 | 6,158.0 | 1.03× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,707.5 | 8,401.0 | 1.04× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,392.0 | 6,164.5 | 1.04× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,757.0 | 8,425.0 | 1.04× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,716.0 | 8,330.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,690.1 | 81,606.6 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 226.4 | 213.3 | 1.06× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,580.0 | 6,163.5 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,597.0 | 6,141.5 | 1.07× faster |
| Array method: tolist | 1,024 elements | 16,854.0 | 15,547.5 | 1.08× faster |
| Array method: tobytes | 3 elements | 102.0 | 93.3 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,338.0 | 64,145.0 | 1.10× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,708.0 | 3,326.5 | 1.11× faster |
| Array method: transpose | 3 elements | 181.0 | 159.5 | 1.13× faster |
| Array method: transpose | 1,024 elements | 182.5 | 160.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,338.5 | 50,536.0 | 1.15× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,714.0 | 10,137.0 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 234.0 | 201.5 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,209.3 | 1,039.1 | 1.16× faster |
| zeros | 1,024 elements | 202.7 | 172.5 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.5 | 119.5 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 267.4 | 226.9 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 155.0 | 130.0 | 1.19× faster |
| Array method: reshape | 1,024 elements | 168.4 | 141.2 | 1.19× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,915.0 | 4,108.0 | 1.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,940.5 | 4,097.5 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,556.5 | 2,894.5 | 1.23× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,486.5 | 10,129.0 | 1.23× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,075.5 | 5,562.0 | 1.27× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 352.0 | 275.5 | 1.28× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 46,974.5 | 36,640.0 | 1.28× faster |
| Array method: ravel | 3 elements | 114.1 | 87.7 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,456.7 | 1,110.2 | 1.31× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,050.1 | 9,930.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 114.9 | 87.4 | 1.31× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,701.0 | 5,062.5 | 1.32× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,645.0 | 10,175.0 | 1.34× faster |
| Column-major output: add | 16 × 8, float64, transposed | 382.0 | 283.5 | 1.35× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,130.5 | 6,019.0 | 1.35× faster |
| Output reuse: sqrt | 512 × 3, float64 | 840.0 | 620.0 | 1.35× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 359.5 | 264.0 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 799.9 | 1.38× faster |
| Array method: reshape | 3 elements | 168.0 | 121.8 | 1.38× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 449,560.8 | 325,811.4 | 1.38× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,751.0 | 3,441.0 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,950.0 | 10,100.0 | 1.38× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,151.0 | 3,719.0 | 1.39× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 342.5 | 246.0 | 1.39× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,911.0 | 3,523.5 | 1.39× faster |
| Output reuse: isfinite | 512 × 3, float64 | 450.1 | 320.0 | 1.41× faster |
| empty | 1,024 elements | 142.0 | 100.6 | 1.41× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 338.5 | 239.0 | 1.42× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Column-major output: less | 16 × 8, float64, transposed | 338.5 | 238.5 | 1.42× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,257.5 | 1,589.0 | 1.42× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 352.5 | 247.5 | 1.42× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,109.5 | 1,480.5 | 1.42× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 440.0 | 1.43× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 345.0 | 239.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,788.6 | 1,924.9 | 1.45× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 11,151.0 | 7,686.5 | 1.45× faster |
| random.seed | seed value | 1,380.5 | 951.0 | 1.45× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,603.0 | 1,100.5 | 1.46× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 347.0 | 237.5 | 1.46× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 330,341.7 | 225,469.6 | 1.47× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 353.0 | 239.0 | 1.48× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 445.0 | 1.48× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 475.0 | 320.0 | 1.48× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 380.5 | 255.5 | 1.49× faster |
| nvarray | 3 elements | 130.0 | 87.1 | 1.49× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 361.0 | 241.5 | 1.49× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| nvarray | 1,024 elements | 203.7 | 135.7 | 1.50× faster |
| float64 | scalar 1,024 | 124.0 | 82.5 | 1.50× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,820.0 | 3,870.0 | 1.50× faster |
| Column-major output: add | 16 × 8, int64, transposed | 362.5 | 240.0 | 1.51× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 358.0 | 237.0 | 1.51× faster |
| integer less | 1,024 elements, int64 | 398.9 | 264.0 | 1.51× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,287.5 | 10,116.5 | 1.51× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,974.0 | 3,283.0 | 1.52× faster |
| sqrt | 1,024 elements | 605.2 | 399.4 | 1.52× faster |
| float64 | scalar 3 | 124.5 | 82.0 | 1.52× faster |
| integer equal | 1,024 elements, int64 | 398.4 | 261.6 | 1.52× faster |
| zeros | 3 elements | 135.8 | 89.0 | 1.53× faster |
| empty | 3 elements | 131.0 | 85.5 | 1.53× faster |
| random.rand | 1,024 elements | 3,777.5 | 2,462.5 | 1.53× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| squared length | 16,384 values, stepped bool | 5,102.5 | 3,309.0 | 1.54× faster |
| sqrt out | 512 elements | 480.0 | 310.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,607.5 | 10,027.0 | 1.56× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 690.5 | 443.0 | 1.56× faster |
| arctan | 1,024 elements | 3,460.5 | 2,215.5 | 1.56× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 383,516.2 | 245,333.4 | 1.56× faster |
| equal | 1,024 elements | 412.6 | 263.7 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| iterable | 3 elements | 114.0 | 72.5 | 1.57× faster |
| multiply | 1,024 elements | 447.5 | 283.4 | 1.58× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,510.0 | 3,487.5 | 1.58× faster |
| Output reuse: multiply | 512 × 3, float64 | 680.0 | 430.0 | 1.58× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,820.0 | 3,670.0 | 1.59× faster |
| integer greater equal | 1,024 elements, int64 | 406.3 | 255.7 | 1.59× faster |
| Array method: copy | 3 elements | 178.5 | 112.3 | 1.59× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 195.0 | 1.59× faster |
| iterable | 1,024 elements | 114.5 | 72.0 | 1.59× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 489,983.8 | 307,564.9 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| less equal | 1,024 elements | 405.2 | 250.1 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| deg2rad | 3 elements | 218.6 | 134.5 | 1.63× faster |
| integer greater | 1,024 elements, int64 | 406.3 | 249.7 | 1.63× faster |
| integer operator.equal | 1,024 elements, int64 | 426.1 | 261.6 | 1.63× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 13,266.5 | 8,134.0 | 1.63× faster |
| floor divide | 1,024 elements | 4,840.6 | 2,967.5 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 478.8 | 292.9 | 1.63× faster |
| Array method: all | 1,024 elements | 833.1 | 509.6 | 1.63× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| Output reuse: square | 512 × 3, float64 | 500.0 | 305.0 | 1.64× faster |
| trunc | 3 elements | 238.0 | 145.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| greater | 1,024 elements | 412.4 | 250.8 | 1.64× faster |
| fabs | 3 elements | 233.0 | 141.5 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 493,137.8 | 299,355.5 | 1.65× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,186.0 | 3,747.0 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 5,600.0 | 1.65× faster |
| Output reuse: isinf | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| Array protocol: unpickle | 3 int64 elements | 2,529.1 | 1,526.3 | 1.66× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,220.0 | 3,150.0 | 1.66× faster |
| integer less equal | 1,024 elements, int64 | 415.4 | 249.8 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 889.5 | 533.5 | 1.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 438.0 | 261.7 | 1.67× faster |
| isnan | 1,024 elements | 385.0 | 229.5 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| radians | 3 elements | 217.5 | 129.5 | 1.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| integer not equal | 1,024 elements, int64 | 440.6 | 262.0 | 1.68× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| integer multiply | 1,024 elements, int64 | 616.1 | 366.2 | 1.68× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 455.0 | 270.0 | 1.69× faster |
| isinf | 1,024 elements | 382.5 | 226.5 | 1.69× faster |
| array | 3 elements | 229.2 | 135.7 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| integer operator.greater | 1,024 elements, int64 | 426.8 | 252.2 | 1.69× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 926.0 | 547.0 | 1.69× faster |
| less | 1,024 elements | 425.9 | 251.2 | 1.70× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 730.0 | 430.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| sin out | 8 elements | 340.0 | 200.0 | 1.70× faster |
| integer operator.less | 1,024 elements, int64 | 425.4 | 250.1 | 1.70× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,507.0 | 2,058.5 | 1.70× faster |
| integer operator.subtract | 1,024 elements, int64 | 509.9 | 298.9 | 1.71× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 205.0 | 1.71× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 14,292.5 | 8,358.5 | 1.71× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,114.7 | 2,404.3 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,514.0 | 14,297.5 | 1.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,300.0 | 1.72× faster |
| bitwise and | 1,024 elements | 491.8 | 286.4 | 1.72× faster |
| logical and | 1,024 elements | 751.3 | 436.8 | 1.72× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,091.5 | 4,698.5 | 1.72× faster |
| mod | 3 elements | 251.9 | 146.2 | 1.72× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,579.0 | 13,099.0 | 1.72× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| bitwise or | 1,024 elements | 488.2 | 282.7 | 1.73× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| remainder | 3 elements | 252.5 | 146.0 | 1.73× faster |
| fromiter | 3 elements | 431.5 | 249.0 | 1.73× faster |
| integer operator.less equal | 1,024 elements, int64 | 438.7 | 253.0 | 1.73× faster |
| Array method: flatten | 1,024 elements | 327.7 | 188.5 | 1.74× faster |
| operator.xor | 1,024 elements | 487.2 | 280.2 | 1.74× faster |
| count nonzero | 16,384 values, packed bool | 801.0 | 460.0 | 1.74× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| not equal | 1,024 elements | 438.7 | 250.6 | 1.75× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 499.0 | 285.0 | 1.75× faster |
| integer operator.multiply | 1,024 elements, int64 | 659.2 | 376.3 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 491.6 | 280.2 | 1.75× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,300.0 | 740.0 | 1.76× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 710.0 | 1.76× faster |
| arcsinh | 1,024 elements | 7,167.5 | 4,066.5 | 1.76× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 5,960.0 | 1.77× faster |
| isclose | 128 × 128, strided float64, broadcast column | 47,474.5 | 26,867.5 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| arcsinh | 3 elements | 250.0 | 141.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,100.0 | 1.77× faster |
| bitwise xor | 1,024 elements | 503.4 | 283.2 | 1.78× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| exp | 1,024 elements | 3,205.0 | 1,793.0 | 1.79× faster |
| Output reuse: abs | 512 × 3, float64 | 510.0 | 285.0 | 1.79× faster |
| Output reuse: sign | 8 × 3, float64 | 305.0 | 170.0 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 10,050.0 | 5,600.0 | 1.79× faster |
| ndim | 3 elements | 161.0 | 89.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Array method: flatten | 3 elements | 175.7 | 97.2 | 1.81× faster |
| Output reuse: divmod | 8 × 3, float64 | 850.0 | 470.0 | 1.81× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 210.0 | 1.81× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| Arguments: fromiter count | 8 Python integers | 580.0 | 320.0 | 1.81× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| logical or | 1,024 elements | 747.2 | 412.2 | 1.81× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| ndim | 1,024 elements | 160.0 | 88.0 | 1.82× faster |
| sinh | 3 elements | 251.0 | 138.0 | 1.82× faster |
| divide | 1,024 elements | 457.5 | 251.3 | 1.82× faster |
| Output reuse: negative | 512 × 3, float64 | 510.0 | 280.0 | 1.82× faster |
| log10 | 3 elements | 258.0 | 141.5 | 1.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,200.0 | 1.83× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,960.0 | 1,070.1 | 1.83× faster |
| greater equal | 1,024 elements | 461.8 | 252.1 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 600.0 | 1.83× faster |
| arctan | 3 elements | 236.0 | 128.5 | 1.84× faster |
| true divide | 1,024 elements | 460.0 | 249.9 | 1.84× faster |
| sqrt out | 8 elements | 295.0 | 160.0 | 1.84× faster |
| Output reuse: less | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| Output reuse: greater equal | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 650.0 | 1.85× faster |
| integer operator.not equal | 1,024 elements, int64 | 462.1 | 249.8 | 1.85× faster |
| empty like | 3 elements | 210.0 | 113.5 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| log | 3 elements | 242.5 | 130.5 | 1.86× faster |
| divide | 3 elements | 238.5 | 128.1 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,100.0 | 1.86× faster |
| true divide | 3 elements | 238.1 | 127.7 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| Arguments: bincount weights | 512 elements | 990.0 | 530.0 | 1.87× faster |
| where(condition): 1d | 8 elements | 300.0 | 160.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 750.0 | 400.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| rad2deg | 3 elements | 215.8 | 114.9 | 1.88× faster |
| random.uniform | 1,024 elements | 4,725.5 | 2,513.5 | 1.88× faster |
| expm1 | 3 elements | 251.0 | 133.5 | 1.88× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 395.0 | 210.0 | 1.88× faster |
| concatenate | 1,024 elements | 745.0 | 396.0 | 1.88× faster |
| concatenate | 3 elements | 397.0 | 211.0 | 1.88× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,450.1 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| subtract | 1,024 elements | 428.8 | 227.6 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 830.0 | 440.0 | 1.89× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 899.9 | 1.89× faster |
| Output reuse: tan | 512 × 3, float64 | 6,110.0 | 3,230.0 | 1.89× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 370.0 | 1.89× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| frombuffer.writable | 3 elements | 185.0 | 97.5 | 1.90× faster |
| trunc | 1,024 elements | 410.0 | 216.0 | 1.90× faster |
| integer add | 3 elements, int64 | 247.9 | 130.6 | 1.90× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,540.0 | 810.0 | 1.90× faster |
| degrees | 3 elements | 217.7 | 114.5 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.5 | 1.90× faster |
| Array method: astype | 3 elements | 224.7 | 118.1 | 1.90× faster |
| Output reuse: trunc | 8 × 3, float64 | 295.0 | 155.0 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 315.0 | 1.90× faster |
| log1p | 3 elements | 260.0 | 136.5 | 1.90× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 375.5 | 197.0 | 1.91× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| Output reuse: abs | 8 × 3, float64 | 305.0 | 160.0 | 1.91× faster |
| Output reuse: concatenate | 8 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| frombuffer.writable | 1,024 elements | 184.0 | 96.5 | 1.91× faster |
| arcsin | 3 elements | 260.5 | 136.5 | 1.91× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 550.0 | 1.91× faster |
| Output reuse: signbit | 512 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| Output reuse: power | 512 × 3, float64 | 10,110.0 | 5,280.0 | 1.91× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 3,820.0 | 1.92× faster |
| allclose | 128 × 128, strided float64, broadcast column | 49,687.5 | 25,861.5 | 1.92× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 615.0 | 320.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: cos | 8 × 3, float64 | 385.0 | 200.0 | 1.93× faster |
| Output reuse: expm1 | 8 × 3, float64 | 385.0 | 200.0 | 1.93× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 830.0 | 430.0 | 1.93× faster |
| expm1 | 1,024 elements | 3,962.0 | 2,048.0 | 1.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| integer maximum | 1,024 elements, int64 | 441.4 | 227.8 | 1.94× faster |
| log2 | 3 elements | 253.0 | 130.5 | 1.94× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,262.0 | 2,713.5 | 1.94× faster |
| integer multiply | 3 elements, int64 | 240.5 | 123.8 | 1.94× faster |
| fmin | 1,024 elements | 468.0 | 240.5 | 1.95× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 200.0 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 400.0 | 1.95× faster |
| integer subtract | 3 elements, int64 | 245.9 | 125.8 | 1.95× faster |
| Output reuse: clip | 512 × 3, float64 | 1,840.0 | 940.0 | 1.96× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| exp | 3 elements | 243.5 | 123.5 | 1.97× faster |
| fmax | 1,024 elements | 476.5 | 241.0 | 1.98× faster |
| copy | 1,024 elements | 473.0 | 239.0 | 1.98× faster |
| Arguments: take clip | 512 × 3, float64 | 1,970.0 | 990.0 | 1.99× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,290.0 | 1,150.0 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 235.0 | 118.0 | 1.99× faster |
| floor divide | 3 elements | 265.5 | 133.3 | 1.99× faster |
| integer minimum | 1,024 elements, int64 | 460.6 | 230.8 | 2.00× faster |
| arctan2 | 3 elements | 260.2 | 130.3 | 2.00× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,244.5 | 1,624.5 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 799.9 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 999.9 | 500.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,300.0 | 7,650.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,150.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 650.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 195.0 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 285.0 | 2.00× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 800.0 | 400.0 | 2.00× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 499.9 | 2.00× faster |
| Output reuse: sign | 512 × 3, float64 | 1,005.0 | 500.0 | 2.01× faster |
| Array method: max | 1,024 elements | 455.4 | 225.8 | 2.02× faster |
| logical not | 1,024 elements | 700.7 | 346.7 | 2.02× faster |
| logical xor | 3 elements | 246.9 | 122.1 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 3,843.5 | 1,897.3 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| square | 1,024 elements | 443.0 | 218.0 | 2.03× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 290.0 | 2.03× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,296.0 | 1,126.0 | 2.04× faster |
| unique: return counts | 512 elements | 7,200.0 | 3,520.1 | 2.05× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 900.0 | 440.0 | 2.05× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 890.0 | 435.0 | 2.05× faster |
| isnan | 3 elements | 243.5 | 119.0 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,796.0 | 877.5 | 2.05× faster |
| floor | 1,024 elements | 371.4 | 181.4 | 2.05× faster |
| right shift | 3 elements | 253.9 | 123.8 | 2.05× faster |
| signbit | 3 elements | 240.0 | 117.0 | 2.05× faster |
| maximum | 1,024 elements | 436.1 | 212.4 | 2.05× faster |
| integer negative | 1,024 elements, int64 | 387.2 | 188.4 | 2.06× faster |
| 3D vector component-wise division | pre-existing rows | 258.4 | 125.5 | 2.06× faster |
| column stack | 1,024 elements | 1,741.0 | 845.0 | 2.06× faster |
| log | 1,024 elements | 3,895.0 | 1,887.0 | 2.06× faster |
| square | 3 elements | 250.0 | 121.0 | 2.07× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 150.0 | 2.07× faster |
| sign | 1,024 elements | 699.7 | 338.5 | 2.07× faster |
| isfinite | 3 elements | 245.0 | 118.5 | 2.07× faster |
| integer add | 1,024 elements, int64 | 465.9 | 225.3 | 2.07× faster |
| integer divmod | 3 elements, int64 | 551.3 | 265.9 | 2.07× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 2,810.0 | 2.07× faster |
| bitwise or | 3 elements | 252.5 | 121.6 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 730.0 | 350.0 | 2.09× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,295.0 | 620.0 | 2.09× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 450.0 | 2.09× faster |
| isinf | 3 elements | 246.0 | 117.5 | 2.09× faster |
| abs | 1,024 elements | 372.1 | 177.7 | 2.09× faster |
| Array method: min | 1,024 elements | 470.8 | 224.8 | 2.09× faster |
| ceil | 1,024 elements | 370.1 | 176.5 | 2.10× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 472.0 | 225.0 | 2.10× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 686.5 | 327.0 | 2.10× faster |
| in-place bitwise or | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| fmin.different | 1,024 elements | 444.0 | 211.0 | 2.10× faster |
| size | 3 elements | 197.0 | 93.5 | 2.11× faster |
| minimum | 1,024 elements | 452.7 | 214.6 | 2.11× faster |
| log1p | 1,024 elements | 5,282.5 | 2,502.5 | 2.11× faster |
| squared length | 16,384 values, packed bool | 803.0 | 380.0 | 2.11× faster |
| copy | 3 elements | 315.0 | 149.0 | 2.11× faster |
| integer pow | 3 elements, int64 | 241.7 | 114.3 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,300.0 | 2.12× faster |
| integer power | 3 elements, int64 | 241.5 | 114.1 | 2.12× faster |
| bitwise xor | 3 elements | 244.0 | 115.2 | 2.12× faster |
| operator.divmod | 3 elements | 594.7 | 280.3 | 2.12× faster |
| integer operator.negative | 1,024 elements, int64 | 385.6 | 181.6 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| absolute | 1,024 elements | 370.2 | 174.2 | 2.13× faster |
| empty like | 1,024 elements | 244.5 | 115.0 | 2.13× faster |
| add | 1,024 elements | 456.1 | 214.5 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 243.8 | 114.6 | 2.13× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,497.5 | 703.0 | 2.13× faster |
| rint | 3 elements | 233.5 | 109.5 | 2.13× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 713.5 | 334.5 | 2.13× faster |
| bitwise and | 3 elements | 255.7 | 119.7 | 2.14× faster |
| integer minimum | 3 elements, int64 | 244.4 | 114.4 | 2.14× faster |
| left shift | 3 elements | 258.6 | 121.0 | 2.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,090.0 | 510.0 | 2.14× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,384.0 | 9,530.0 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.5 | 2.14× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,700.0 | 6,400.0 | 2.14× faster |
| negative | 1,024 elements | 390.8 | 182.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| logical or | 3 elements | 261.7 | 121.9 | 2.15× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| isscalar | 3 elements | 530.5 | 246.5 | 2.15× faster |
| rint | 1,024 elements | 413.5 | 192.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| isfinite | 1,024 elements | 375.0 | 174.0 | 2.16× faster |
| size | 1,024 elements | 200.5 | 93.0 | 2.16× faster |
| integer less equal | 3 elements, int64 | 254.6 | 118.0 | 2.16× faster |
| integer operator.add | 3 elements, int64 | 266.1 | 123.0 | 2.16× faster |
| integer less | 3 elements, int64 | 244.4 | 112.9 | 2.16× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 413.5 | 191.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: not equal | 512 × 3, float64 | 685.0 | 315.0 | 2.17× faster |
| isscalar | 1,024 elements | 537.5 | 247.0 | 2.18× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 415.0 | 190.5 | 2.18× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 374.0 | 171.5 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| hypot | 3 elements | 244.5 | 112.0 | 2.18× faster |
| arccos | 3 elements | 220.0 | 100.6 | 2.19× faster |
| tan | 3 elements | 220.6 | 100.6 | 2.19× faster |
| right shift | 1,024 elements | 541.2 | 246.8 | 2.19× faster |
| cos | 3 elements | 219.7 | 100.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| 3D vector absolute value | pre-existing rows | 216.3 | 98.2 | 2.20× faster |
| integer greater | 3 elements, int64 | 246.2 | 111.7 | 2.20× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 418.0 | 189.5 | 2.21× faster |
| logical and | 3 elements | 248.9 | 112.7 | 2.21× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 394.5 | 178.5 | 2.21× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| integer operator.multiply | 3 elements, int64 | 277.3 | 125.4 | 2.21× faster |
| integer negative | 3 elements, int64 | 216.4 | 97.8 | 2.21× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| integer maximum | 3 elements, int64 | 242.7 | 109.4 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 4,900.0 | 2.22× faster |
| integer remainder | 3 elements, int64 | 241.6 | 108.6 | 2.22× faster |
| 2D vector absolute value | pre-existing rows | 216.5 | 97.3 | 2.23× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,516.5 | 6,968.0 | 2.23× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 220.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,114.0 | 947.5 | 2.23× faster |
| not equal | 3 elements | 247.9 | 111.1 | 2.23× faster |
| less | 3 elements | 252.4 | 113.1 | 2.23× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 924.5 | 414.0 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 6,000.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,950.0 | 4,900.0 | 2.23× faster |
| integer greater equal | 3 elements, int64 | 250.4 | 112.0 | 2.24× faster |
| signbit | 1,024 elements | 367.0 | 164.0 | 2.24× faster |
| sin | 3 elements | 229.6 | 102.6 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| arcsin | 1,024 elements | 4,341.0 | 1,933.5 | 2.25× faster |
| minimum | 3 elements | 248.6 | 110.7 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,260.0 | 560.0 | 2.25× faster |
| atleast 1d | 3 elements | 207.5 | 92.0 | 2.26× faster |
| Array method: astype | 1,024 elements | 479.7 | 212.6 | 2.26× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,260.0 | 1,000.0 | 2.26× faster |
| equal | 3 elements | 251.5 | 111.2 | 2.26× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 420.0 | 2.26× faster |
| greater equal | 3 elements | 251.1 | 111.0 | 2.26× faster |
| bitwise invert | 3 elements | 218.1 | 96.4 | 2.26× faster |
| bitwise not | 3 elements | 217.9 | 96.3 | 2.26× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,540.0 | 680.0 | 2.26× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 14,652.0 | 6,461.5 | 2.27× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 260.0 | 2.27× faster |
| integer mod | 3 elements, int64 | 254.1 | 111.8 | 2.27× faster |
| less equal | 3 elements | 252.3 | 111.0 | 2.27× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,525.0 | 670.0 | 2.28× faster |
| atleast 1d | 1,024 elements | 210.0 | 92.0 | 2.28× faster |
| left shift | 1,024 elements | 540.8 | 236.9 | 2.28× faster |
| copysign | 3 elements | 257.0 | 112.5 | 2.28× faster |
| arccos | 1,024 elements | 4,345.9 | 1,902.1 | 2.28× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 14,668.5 | 6,418.0 | 2.29× faster |
| negative | 3 elements | 221.7 | 97.0 | 2.29× faster |
| in-place bitwise or | 3 elements | 800.0 | 350.0 | 2.29× faster |
| integer equal | 3 elements, int64 | 255.9 | 111.9 | 2.29× faster |
| greater | 3 elements | 254.9 | 111.4 | 2.29× faster |
| integer not equal | 3 elements, int64 | 256.4 | 112.0 | 2.29× faster |
| sign | 3 elements | 221.8 | 96.8 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 4,400.0 | 2.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 222.4 | 96.6 | 2.30× faster |
| operator.right shift | 3 elements | 282.3 | 122.6 | 2.30× faster |
| integer absolute | 3 elements, int64 | 226.4 | 98.3 | 2.30× faster |
| logical not | 3 elements | 229.3 | 99.4 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| vstack | 1,024 elements | 1,645.5 | 713.0 | 2.31× faster |
| integer abs | 3 elements, int64 | 216.2 | 93.5 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| invert | 3 elements | 222.7 | 96.3 | 2.31× faster |
| sqrt | 3 elements | 213.7 | 92.3 | 2.32× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| operator.right shift | 1,024 elements | 591.5 | 255.3 | 2.32× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,250.0 | 2.32× faster |
| column stack | 3 elements | 1,131.0 | 487.5 | 2.32× faster |
| isclose | 128 × 128, strided int64, broadcast column | 53,037.5 | 22,832.0 | 2.32× faster |
| Output reuse: cos | 512 × 3, float64 | 5,820.0 | 2,500.0 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,350.0 | 8,299.9 | 2.33× faster |
| absolute | 3 elements | 219.7 | 94.2 | 2.33× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,244.0 | 1,390.5 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| fmin | 3 elements | 266.0 | 114.0 | 2.33× faster |
| operator.left shift | 3 elements | 284.0 | 121.6 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,030.0 | 4,720.0 | 2.34× faster |
| integer operator.power | 3 elements, int64 | 273.2 | 116.8 | 2.34× faster |
| operator.left shift | 1,024 elements | 561.1 | 239.6 | 2.34× faster |
| maximum | 3 elements | 254.4 | 108.6 | 2.34× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 2,650.0 | 2.34× faster |
| copysign | 1,024 elements | 739.5 | 315.5 | 2.34× faster |
| integer operator.subtract | 3 elements, int64 | 279.2 | 119.1 | 2.34× faster |
| Arguments: astype dtype | 512 × 3, float64 | 610.0 | 260.0 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 1,000.0 | 2.35× faster |
| reshape | 1,024 elements | 503.0 | 213.5 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D vector component-wise division | pre-existing rows | 274.6 | 116.4 | 2.36× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,110.0 | 470.0 | 2.36× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 544.5 | 230.5 | 2.36× faster |
| integer operator.less equal | 3 elements, int64 | 271.2 | 114.8 | 2.36× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,042.0 | 441.0 | 2.36× faster |
| operator.xor | 3 elements | 266.8 | 112.6 | 2.37× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,018.5 | 429.5 | 2.37× faster |
| fmax | 3 elements | 268.0 | 113.0 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| integer operator.add | 1,024 elements, int64 | 489.4 | 206.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,750.0 | 4,100.0 | 2.38× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 340.0 | 2.38× faster |
| abs | 3 elements | 222.2 | 93.2 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,300.0 | 2.38× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.1 | 113.1 | 2.39× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| positive | 3 elements | 228.9 | 95.8 | 2.39× faster |
| integer operator.greater equal | 3 elements, int64 | 264.4 | 110.6 | 2.39× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 435.0 | 2.39× faster |
| integer positive | 3 elements, int64 | 218.2 | 91.2 | 2.39× faster |
| operator.floordiv | 3 elements | 271.3 | 113.3 | 2.39× faster |
| Array method: prod | 3 elements | 441.0 | 184.0 | 2.40× faster |
| integer abs | 1,024 elements, int64 | 445.5 | 185.8 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| integer operator.remainder | 3 elements, int64 | 261.8 | 109.0 | 2.40× faster |
| Output reuse: sum | 512 × 3, float64 | 5,200.0 | 2,160.0 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| atleast 2d | 1,024 elements | 391.0 | 161.5 | 2.42× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,761.5 | 3,203.5 | 2.42× faster |
| integer operator.positive | 1,024 elements, int64 | 460.6 | 190.1 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,000.0 | 2.43× faster |
| integer operator.equal | 3 elements, int64 | 268.3 | 110.6 | 2.43× faster |
| integer operator.greater | 3 elements, int64 | 266.4 | 109.6 | 2.43× faster |
| integer operator.bitwise or | 3 elements, int64 | 278.4 | 114.5 | 2.43× faster |
| atleast 2d | 3 elements | 394.0 | 162.0 | 2.43× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 3,000.0 | 2.43× faster |
| integer absolute | 1,024 elements, int64 | 443.8 | 182.2 | 2.44× faster |
| divmod | 1,024 elements | 5,317.0 | 2,178.0 | 2.44× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| pow | 1,024 elements | 6,870.3 | 2,809.7 | 2.45× faster |
| around.decimals | 1,024 elements | 2,120.5 | 866.5 | 2.45× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 465.0 | 190.0 | 2.45× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 773.5 | 316.0 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| vstack | 3 elements | 1,242.0 | 506.5 | 2.45× faster |
| result type | 1,024 elements | 167.0 | 68.1 | 2.45× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 420.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 1,100.0 | 2.45× faster |
| operator.floordiv | 1,024 elements | 1,209.5 | 492.3 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,550.0 | 4,700.0 | 2.46× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,925.0 | 1,190.0 | 2.46× faster |
| frombuffer | 3 elements | 219.0 | 89.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| unravel index | 3 elements | 515.0 | 209.0 | 2.46× faster |
| integer operator.less | 3 elements, int64 | 274.8 | 111.5 | 2.46× faster |
| bitwise not | 1,024 elements | 454.4 | 184.3 | 2.47× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,090.0 | 2.47× faster |
| bincount | 3 elements | 255.5 | 103.5 | 2.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,250.0 | 2.47× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,830.0 | 1,955.0 | 2.47× faster |
| log2 | 1,024 elements | 3,813.5 | 1,543.5 | 2.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 4,450.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,400.0 | 3,800.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,200.0 | 2.48× faster |
| bool | scalar 3 | 184.5 | 74.5 | 2.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,192.2 | 481.2 | 2.48× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 460.0 | 2.48× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,250.0 | 2.48× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 10,994.5 | 4,433.0 | 2.48× faster |
| bool | scalar 1,024 | 184.0 | 74.0 | 2.49× faster |
| integer operator.not equal | 3 elements, int64 | 275.9 | 110.9 | 2.49× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,013.0 | 4,418.0 | 2.49× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,770.0 | 2,710.0 | 2.50× faster |
| invert | 1,024 elements | 438.3 | 175.4 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| power | 3 elements | 261.4 | 104.4 | 2.50× faster |
| integer positive | 1,024 elements, int64 | 458.3 | 182.7 | 2.51× faster |
| nanmin | 1,024 elements, finite/NaN | 1,800.5 | 717.5 | 2.51× faster |
| frombuffer | 1,024 elements | 221.0 | 88.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,100.0 | 2.51× faster |
| operator.divmod | 1,024 elements | 1,931.3 | 768.2 | 2.51× faster |
| integer operator.invert | 3 elements, int64 | 232.9 | 92.6 | 2.52× faster |
| where(condition): 2d | 512 × 2 | 4,105.0 | 1,630.0 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 4,600.0 | 2.52× faster |
| round.decimals | 3 elements | 1,593.0 | 631.5 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,200.0 | 2.52× faster |
| result type | 3 elements | 173.9 | 68.9 | 2.52× faster |
| Array method: min | 3 elements | 359.6 | 142.4 | 2.53× faster |
| unravel index | 1,024 elements | 1,827.5 | 723.5 | 2.53× faster |
| Array method: max | 3 elements | 375.4 | 148.6 | 2.53× faster |
| round.decimals | 1,024 elements | 2,157.5 | 854.0 | 2.53× faster |
| bitwise invert | 1,024 elements | 445.6 | 175.8 | 2.53× faster |
| floor | 3 elements | 220.0 | 86.7 | 2.54× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,570.0 | 2,195.0 | 2.54× faster |
| diag | 32 elements | 985.0 | 388.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 4,200.0 | 2.55× faster |
| integer divmod | 1,024 elements, int64 | 1,897.8 | 744.3 | 2.55× faster |
| shape | 1,024 elements | 182.5 | 71.5 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| power | 1,024 elements | 7,175.7 | 2,805.1 | 2.56× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,955.0 | 5,836.5 | 2.56× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,155.0 | 2,790.0 | 2.56× faster |
| subtract | 3 elements | 244.0 | 95.1 | 2.57× faster |
| shape | 3 elements | 183.5 | 71.5 | 2.57× faster |
| integer operator.absolute | 3 elements, int64 | 243.1 | 94.7 | 2.57× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,460.0 | 2,900.0 | 2.57× faster |
| full | 1,024 elements | 717.0 | 278.5 | 2.57× faster |
| ceil | 3 elements | 217.9 | 84.6 | 2.58× faster |
| around.decimals | 3 elements | 1,561.5 | 604.5 | 2.58× faster |
| arange | 3 elements | 273.4 | 105.8 | 2.58× faster |
| searchsorted | 1,024 elements | 9,651.5 | 3,732.5 | 2.59× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 610.0 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 4,200.0 | 2.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,300.0 | 4,350.0 | 2.60× faster |
| Arguments: unique equal nan | 512 elements | 6,910.0 | 2,660.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 999.9 | 2.60× faster |
| 2D vector unary plus | pre-existing rows | 232.7 | 89.3 | 2.61× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,150.0 | 6,194.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,600.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,800.0 | 4,500.0 | 2.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,800.0 | 4,500.0 | 2.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,800.0 | 4,500.0 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 4,150.0 | 2.63× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 103,135.0 | 39,237.0 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,800.0 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,250.0 | 2.64× faster |
| reshape | 3 elements | 512.0 | 193.5 | 2.65× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 4,400.0 | 2.66× faster |
| pow | 3 elements | 266.0 | 100.0 | 2.66× faster |
| arctan2 | 1,024 elements | 8,394.0 | 3,149.3 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,360.0 | 885.0 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| in-place right shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,120.0 | 420.0 | 2.67× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 420.0 | 2.67× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,120.0 | 420.0 | 2.67× faster |
| count nonzero | 3 elements | 239.0 | 89.5 | 2.67× faster |
| sin out | 512 elements | 2,245.0 | 840.0 | 2.67× faster |
| eye | 32 × 32 | 1,035.0 | 387.0 | 2.67× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 415.0 | 2.67× faster |
| add | 3 elements | 249.7 | 93.3 | 2.68× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 2,800.0 | 2.68× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,750.0 | 1,400.0 | 2.68× faster |
| array equiv | 1,024 elements | 1,474.0 | 550.0 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,020.1 | 6,350.0 | 2.68× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 350.0 | 2.69× faster |
| nonzero | 3 elements | 431.5 | 160.5 | 2.69× faster |
| integer operator.invert | 1,024 elements, int64 | 475.0 | 176.5 | 2.69× faster |
| multiply | 3 elements | 256.0 | 95.1 | 2.69× faster |
| diagonal | 1 × 3 | 533.0 | 198.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,300.0 | 2.69× faster |
| integer operator.positive | 3 elements, int64 | 242.4 | 90.0 | 2.69× faster |
| integer operator.absolute | 1,024 elements, int64 | 503.8 | 187.0 | 2.69× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 460.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,600.0 | 4,300.5 | 2.70× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,970.0 | 730.0 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 4,150.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 800.0 | 2.70× faster |
| integer operator.negative | 3 elements, int64 | 247.5 | 91.6 | 2.70× faster |
| transpose | 16 × 64 | 311.0 | 115.0 | 2.70× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,550.0 | 3,900.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,850.0 | 4,750.0 | 2.71× faster |
| Output reuse: greater | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| diag | 3 elements | 779.5 | 288.0 | 2.71× faster |
| array equal | 1,024 elements | 1,186.5 | 437.5 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 3D vector unary plus | pre-existing rows | 245.0 | 89.9 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,550.0 | 4,600.0 | 2.73× faster |
| transpose | 1 × 3 | 312.5 | 114.5 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,300.0 | 2.73× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 17,424.0 | 6,377.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,500.0 | 2.73× faster |
| Arguments: reshape copy | 8 × 3, float64 | 820.0 | 300.0 | 2.73× faster |
| 3D vector negation | pre-existing rows | 238.2 | 87.1 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 4,600.0 | 2.74× faster |
| Output reuse: log | 512 × 3, float64 | 5,570.0 | 2,030.0 | 2.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,700.0 | 2.76× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,700.0 | 2.76× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 670.0 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,600.0 | 4,200.0 | 2.76× faster |
| eye | 2 × 2 | 755.5 | 273.5 | 2.76× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,500.0 | 3,800.0 | 2.76× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: sin | 512 × 3, float64 | 6,170.0 | 2,230.0 | 2.77× faster |
| 2D vector negation | pre-existing rows | 238.4 | 86.1 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 155.0 | 2.77× faster |
| array equiv | 3 elements | 1,101.5 | 397.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,500.0 | 4,500.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.5 | 4,300.0 | 2.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,900.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 4,500.0 | 2.80× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 650.0 | 2.80× faster |
| Array method: any | 3 elements | 742.5 | 265.0 | 2.80× faster |
| diagonal | 32 × 32 | 535.5 | 190.5 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| flip | 3 elements | 347.0 | 123.0 | 2.82× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,400.0 | 2.82× faster |
| Output reuse: not equal | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| full like | 1,024 elements | 868.5 | 307.5 | 2.82× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,081.5 | 6,754.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 4,600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 4,100.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.1 | 790.0 | 2.84× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,185.0 | 770.0 | 2.84× faster |
| flip | 1,024 elements | 345.0 | 121.5 | 2.84× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 297.0 | 104.5 | 2.84× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,000.0 | 4,550.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 699.9 | 2.86× faster |
| 3D vector addition | pre-existing rows | 272.7 | 94.9 | 2.87× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,640.0 | 570.0 | 2.88× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,130.0 | 740.0 | 2.88× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,295.0 | 3,565.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 450.0 | 2.89× faster |
| Output reuse: right shift | 512 × 3, int64 | 840.0 | 290.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,100.0 | 2.90× faster |
| int64 | scalar 1,024 | 213.5 | 73.5 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 4,300.0 | 2.91× faster |
| fmin.different | 3 elements | 237.0 | 81.5 | 2.91× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,100.0 | 2.91× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 285.0 | 2.91× faster |
| outer | 1,024 elements | 6,801.0 | 2,334.5 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,200.0 | 2.92× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 14,485.5 | 4,959.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,400.0 | 1,500.0 | 2.93× faster |
| 3D vector component-wise multiplication | pre-existing rows | 264.6 | 89.8 | 2.95× faster |
| sort | 3 elements, non-monotonic | 576.5 | 195.5 | 2.95× faster |
| ones | 1,024 elements | 822.3 | 278.5 | 2.95× faster |
| trace | 32 × 32 | 794.0 | 268.5 | 2.96× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 14,447.0 | 4,876.5 | 2.96× faster |
| int64 | scalar 3 | 213.5 | 72.0 | 2.97× faster |
| Output reuse: positive | 512 × 3, float64 | 860.0 | 290.0 | 2.97× faster |
| intp | scalar 1,024 | 216.5 | 73.0 | 2.97× faster |
| logical xor | 1,024 elements | 853.3 | 287.7 | 2.97× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,250.5 | 1,093.0 | 2.97× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,920.0 | 980.0 | 2.98× faster |
| sinh | 1,024 elements | 7,157.5 | 2,401.5 | 2.98× faster |
| 2D vector addition | pre-existing rows | 264.6 | 88.7 | 2.98× faster |
| Output reuse: std | 512 × 3, float64 | 15,760.0 | 5,280.0 | 2.98× faster |
| intp | scalar 3 | 215.5 | 72.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 810.0 | 270.0 | 3.00× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,260.0 | 420.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 699.9 | 3.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.7 | 88.1 | 3.00× faster |
| Array method: sum | 1,024 elements | 508.1 | 167.7 | 3.03× faster |
| normalize | 1,024 elements | 1,900.1 | 626.9 | 3.03× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,676.5 | 553.0 | 3.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,450.0 | 4,100.0 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 5,000.0 | 3.04× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 1,000.0 | 3.05× faster |
| divmod | 3 elements | 557.2 | 182.4 | 3.05× faster |
| all | 1,024 elements | 1,345.3 | 440.3 | 3.06× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,182.5 | 1,040.5 | 3.06× faster |
| arange | 1,024 elements | 630.2 | 205.7 | 3.06× faster |
| interp.periodic | 1,024 elements | 24,776.5 | 8,079.5 | 3.07× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,769.0 | 1,229.0 | 3.07× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,210.0 | 720.0 | 3.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 384.3 | 125.1 | 3.07× faster |
| trace | 1 × 3 | 745.0 | 242.5 | 3.07× faster |
| frombuffer.offset | 3 elements | 413.5 | 134.5 | 3.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.5 | 3.07× faster |
| Arguments: std correction | 512 × 3, float64 | 15,810.0 | 5,135.0 | 3.08× faster |
| Array protocol: repr | 1,024 int64 elements | 17,755.5 | 5,759.7 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| fliplr | 1,024 elements | 274.5 | 89.0 | 3.08× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,376.5 | 446.2 | 3.08× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,875.0 | 5,140.0 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,450.0 | 5,000.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,430.0 | 785.0 | 3.10× faster |
| squeeze | 1 × 3 | 235.5 | 76.0 | 3.10× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,110.0 | 5,190.0 | 3.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 899.9 | 3.11× faster |
| integer power | 1,024 elements, int64 | 1,489.5 | 478.6 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,200.0 | 5,200.0 | 3.12× faster |
| count nonzero | 1,024 elements | 543.0 | 174.0 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,050.0 | 3.12× faster |
| frombuffer.offset | 1,024 elements | 415.5 | 133.0 | 3.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| 3D vector subtraction | pre-existing rows | 265.8 | 85.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| integer pow | 1,024 elements, int64 | 1,566.7 | 499.6 | 3.14× faster |
| fliplr | 3 elements | 274.5 | 87.5 | 3.14× faster |
| array equal | 3 elements | 912.5 | 290.5 | 3.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,800.0 | 4,700.0 | 3.15× faster |
| Output reuse: clip | 8 × 3, float64 | 1,480.0 | 470.0 | 3.15× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| stack | 1,024 elements | 1,769.1 | 559.1 | 3.16× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,060.0 | 2,230.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 540.0 | 170.0 | 3.18× faster |
| integer operator.power | 1,024 elements, int64 | 1,516.0 | 475.4 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,700.0 | 3.19× faster |
| random.randint | 1,024 elements | 8,836.5 | 2,766.5 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,350.0 | 2,300.0 | 3.20× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,215.0 | 380.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 999.9 | 3.20× faster |
| Output reuse: mean | 512 × 3, float64 | 6,455.0 | 2,010.0 | 3.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 2,000.0 | 3.23× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 1,100.0 | 3.23× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.0 | 570.0 | 3.23× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,650.0 | 3,605.5 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 4,600.0 | 3.24× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,450.0 | 3.24× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,850.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| squared length | 128 values, stepped bool | 221.0 | 68.0 | 3.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 4,900.0 | 3.27× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,550.0 | 2,000.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| Array protocol: iter | 3 int64 elements | 441.1 | 134.2 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 4,500.0 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 999.9 | 3.30× faster |
| Output reuse: stack | 8 × 3, float64 | 1,750.0 | 530.0 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,300.0 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 2,300.0 | 3.30× faster |
| isneginf | 1,024 elements | 1,178.5 | 356.0 | 3.31× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,510.0 | 4,680.0 | 3.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| Array method: any | 1,024 elements | 887.5 | 267.0 | 3.32× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,130.0 | 640.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 240.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.5 | 600.0 | 3.33× faster |
| broadcast arrays | 3 elements | 920.5 | 275.5 | 3.34× faster |
| integer remainder | 1,024 elements, int64 | 1,636.5 | 489.1 | 3.35× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 500.0 | 149.4 | 3.35× faster |
| 2D vector subtraction | pre-existing rows | 279.2 | 83.4 | 3.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,300.0 | 3.35× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,990.0 | 2,380.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,414.8 | 1,311.1 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| mod | 1,024 elements | 4,866.5 | 1,442.6 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: right shift | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| linspace: dtype=float64 | 512 samples | 3,280.0 | 970.0 | 3.38× faster |
| Output reuse: var | 512 × 3, float64 | 15,315.0 | 4,525.0 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,050.0 | 899.9 | 3.39× faster |
| Array method: prod | 1,024 elements | 1,683.5 | 496.5 | 3.39× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| argmax | 1,024 elements | 1,048.5 | 309.0 | 3.39× faster |
| Array method: sum | 3 elements | 357.7 | 105.3 | 3.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,632.6 | 479.4 | 3.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 850.0 | 3.41× faster |
| Arguments: interp period | 512 elements | 10,100.0 | 2,960.0 | 3.41× faster |
| take | 1,024 elements | 1,366.0 | 400.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,250.0 | 950.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| moveaxis | 1 × 3 | 1,986.5 | 580.5 | 3.42× faster |
| Output reuse: round | 512 × 3, float64 | 960.0 | 280.0 | 3.43× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 610.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,602.5 | 3,366.5 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| moveaxis | 16 × 64 | 2,001.0 | 580.0 | 3.45× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,245.0 | 650.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| integer mod | 1,024 elements, int64 | 1,709.4 | 494.1 | 3.46× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,745.0 | 1,370.0 | 3.46× faster |
| Arguments: var correction | 512 × 3, float64 | 15,290.0 | 4,410.0 | 3.47× faster |
| Arguments: fromiter count | 512 Python integers | 6,955.0 | 2,005.0 | 3.47× faster |
| diff | 1,024 elements | 1,637.0 | 471.5 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,250.0 | 1,800.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 285.0 | 3.47× faster |
| meshgrid | two 32-element vectors | 7,898.5 | 2,272.0 | 3.48× faster |
| matmul | 3 elements | 482.1 | 138.6 | 3.48× faster |
| flatnonzero | 3 elements | 797.0 | 229.0 | 3.48× faster |
| random.rand | 3 elements | 439.5 | 126.0 | 3.49× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 610.0 | 3.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| positive | 1,024 elements | 640.4 | 182.9 | 3.50× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,345.0 | 4,380.0 | 3.50× faster |
| count nonzero | 128 values, packed bool | 194.5 | 55.5 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,050.5 | 3.51× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,245.5 | 639.0 | 3.51× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,230.0 | 350.0 | 3.51× faster |
| log10 | 1,024 elements | 5,577.0 | 1,586.0 | 3.52× faster |
| diff | 3 elements | 1,365.0 | 387.0 | 3.53× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,980.0 | 1,410.0 | 3.53× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,750.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 550.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,950.0 | 550.0 | 3.55× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 220.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| ones like | 1,024 elements | 1,022.5 | 286.5 | 3.57× faster |
| squared length | 128 values, packed bool | 193.0 | 54.0 | 3.57× faster |
| broadcast arrays | 1,024 elements | 1,002.0 | 280.0 | 3.58× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 290.0 | 3.59× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 524.5 | 146.2 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 750.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 504.8 | 139.6 | 3.62× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,100.0 | 580.0 | 3.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 4,500.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| identity | 32 × 32 | 1,416.0 | 389.5 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 767.0 | 210.5 | 3.64× faster |
| 2D vector addition | indexed row, tuple as left operand | 509.2 | 139.7 | 3.64× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 511.5 | 140.3 | 3.65× faster |
| Arguments: searchsorted right | 8 elements | 730.0 | 200.0 | 3.65× faster |
| Arguments: index range | 8 × 3, float64 | 1,535.0 | 420.0 | 3.65× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,830.0 | 500.0 | 3.66× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 528.9 | 144.5 | 3.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| in-place mod | 1,024 elements | 2,200.0 | 600.0 | 3.67× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,005.0 | 2,455.0 | 3.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 513.0 | 139.7 | 3.67× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 505.0 | 137.5 | 3.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,855.0 | 505.0 | 3.67× faster |
| identity | 2 × 2 | 1,117.0 | 304.0 | 3.67× faster |
| stack | 3 elements | 1,314.0 | 357.3 | 3.68× faster |
| ix  | 3 elements | 1,734.1 | 470.6 | 3.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,035.0 | 550.0 | 3.70× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 955.0 | 258.0 | 3.70× faster |
| 3D vector addition | indexed row, tuple as left operand | 522.0 | 140.5 | 3.72× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 525.1 | 141.1 | 3.72× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 900.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 516.1 | 138.4 | 3.73× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,795.0 | 480.0 | 3.74× faster |
| ix  | 1,024 elements | 1,739.0 | 465.0 | 3.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.9 | 146.6 | 3.74× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 175,808.3 | 46,950.1 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,250.0 | 600.0 | 3.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 3D vector addition | indexed row, tuple as right operand | 530.9 | 141.3 | 3.76× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,900.0 | 1,570.0 | 3.76× faster |
| vecdot | 3 elements | 423.5 | 112.5 | 3.76× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 850.0 | 3.76× faster |
| linalg.norm | 1,024 elements | 1,189.7 | 315.9 | 3.77× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,645.5 | 1,233.5 | 3.77× faster |
| 2D vector addition | existing row, tuple as right operand | 427.2 | 113.4 | 3.77× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 527.5 | 140.0 | 3.77× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,550.0 | 2,000.0 | 3.77× faster |
| ravel multi index | 3 elements | 638.0 | 169.0 | 3.78× faster |
| remainder | 1,024 elements | 5,132.6 | 1,358.9 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| 2D vector addition | indexed row, tuple as right operand | 531.9 | 140.7 | 3.78× faster |
| fromiter | 1,024 elements | 13,462.5 | 3,559.5 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 421.0 | 111.1 | 3.79× faster |
| broadcast shapes | 1,024 elements | 892.5 | 235.5 | 3.79× faster |
| deg2rad | 1,024 elements | 1,177.5 | 310.6 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,750.0 | 460.0 | 3.80× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 52,061.5 | 13,671.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,465.5 | 5,889.0 | 3.81× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 550.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| Arguments: ones like shape | 8 × 3, float64 | 920.0 | 240.0 | 3.83× faster |
| rollaxis | 1 × 3 | 496.5 | 129.5 | 3.83× faster |
| where | 3 elements | 496.1 | 129.3 | 3.84× faster |
| linspace: retstep=True | 512 samples | 3,070.0 | 800.0 | 3.84× faster |
| rollaxis | 16 × 64 | 498.5 | 129.5 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| linspace: dtype=bool | 512 samples | 3,780.0 | 980.0 | 3.86× faster |
| matmul | 1,024 elements | 886.5 | 229.8 | 3.86× faster |
| Array method: copy | 1,024 elements | 770.7 | 199.6 | 3.86× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,662.5 | 430.0 | 3.87× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 890.0 | 230.0 | 3.87× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.0 | 230.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| squared distance | 1,024 elements | 1,325.0 | 341.7 | 3.88× faster |
| integer operator.matmul | 3 elements, int64 | 457.4 | 117.9 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 850.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 999.9 | 3.90× faster |
| where | 1,024 elements | 1,130.2 | 289.3 | 3.91× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 435.6 | 111.2 | 3.92× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,427.5 | 5,722.0 | 3.92× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,432.5 | 3,171.5 | 3.92× faster |
| integer true divide | 3 elements, int64 | 538.0 | 137.1 | 3.92× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,060.0 | 270.0 | 3.93× faster |
| linspace: dtype=int64 | 512 samples | 4,045.1 | 1,030.0 | 3.93× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 546.3 | 139.1 | 3.93× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 280.0 | 3.93× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 461.5 | 117.0 | 3.94× faster |
| hstack | 1,024 elements | 1,350.2 | 341.7 | 3.95× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 185,309.8 | 46,875.1 | 3.95× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,105.0 | 530.0 | 3.97× faster |
| 2D vector subtraction | existing row, tuple as right operand | 432.6 | 108.9 | 3.97× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,470.0 | 370.0 | 3.97× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 446.5 | 112.1 | 3.98× faster |
| radians | 1,024 elements | 1,181.3 | 296.5 | 3.98× faster |
| 3D vector addition | existing row, tuple as right operand | 451.2 | 112.9 | 4.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 750.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 840.0 | 210.0 | 4.00× faster |
| integer true divide | 1,024 elements, int64 | 1,215.6 | 303.5 | 4.01× faster |
| integer divide | 3 elements, int64 | 536.4 | 133.2 | 4.03× faster |
| Output reuse: radians | 512 × 3, float64 | 1,775.0 | 440.0 | 4.03× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,594.5 | 4,339.0 | 4.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| ptp | 1,024 elements | 1,631.5 | 402.0 | 4.06× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 464.8 | 114.3 | 4.07× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 436.5 | 107.3 | 4.07× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,790.0 | 440.0 | 4.07× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,185.0 | 1,765.0 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| broadcast shapes | 3 elements | 963.0 | 236.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,150.0 | 4.09× faster |
| 3D vector addition | existing row, tuple as left operand | 464.4 | 113.6 | 4.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,100.0 | 4.09× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,085.0 | 1,240.0 | 4.10× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,090.0 | 1,240.0 | 4.10× faster |
| 3D vector subtraction | existing row, tuple as right operand | 448.7 | 109.1 | 4.11× faster |
| 2D vector addition | existing row, tuple as left operand | 453.9 | 110.1 | 4.12× faster |
| unique: return index | 512 elements | 8,585.1 | 2,080.0 | 4.13× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 51,757.0 | 12,506.5 | 4.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 956.0 | 230.5 | 4.15× faster |
| expand dims | 1,024 elements | 1,174.5 | 283.0 | 4.15× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 442.0 | 106.4 | 4.15× faster |
| full | 3 elements | 474.5 | 114.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,744.0 | 5,204.1 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 2,800.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,177.0 | 6,261.5 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 550.0 | 4.18× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 550.0 | 4.18× faster |
| expand dims | 3 elements | 1,184.0 | 283.0 | 4.18× faster |
| full like | 3 elements | 618.0 | 147.5 | 4.19× faster |
| 3D vector subtraction | existing row, tuple as left operand | 452.1 | 107.7 | 4.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 200.0 | 4.20× faster |
| 2D vector subtraction | existing row, tuple as left operand | 452.0 | 107.4 | 4.21× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 190.0 | 4.21× faster |
| integer divide | 1,024 elements, int64 | 1,288.3 | 305.7 | 4.21× faster |
| rad2deg | 1,024 elements | 1,186.8 | 281.5 | 4.22× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,523.5 | 1,072.5 | 4.22× faster |
| Output reuse: amax | 512 × 3, float64 | 8,480.0 | 2,010.0 | 4.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,773.0 | 3,023.5 | 4.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,650.0 | 1,100.0 | 4.23× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 635.0 | 150.0 | 4.23× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,780.0 | 420.0 | 4.24× faster |
| degrees | 1,024 elements | 1,247.7 | 294.4 | 4.24× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,800.0 | 4.25× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 62,615.0 | 14,723.5 | 4.25× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,670.0 | 860.0 | 4.27× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,256.8 | 293.4 | 4.28× faster |
| broadcast to | 1,024 elements | 1,651.5 | 385.5 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 444.9 | 103.8 | 4.29× faster |
| Array method: all | 3 elements | 633.5 | 147.8 | 4.29× faster |
| broadcast to | 3 elements | 1,649.0 | 383.5 | 4.30× faster |
| isposinf | 1,024 elements | 1,612.0 | 374.5 | 4.30× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 446.0 | 103.6 | 4.31× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.5 | 2,800.0 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| interp.unordered | 3 elements | 556.0 | 128.0 | 4.34× faster |
| cumsum | 1,024 elements | 4,443.5 | 1,020.5 | 4.35× faster |
| indices | 32 × 32 | 2,356.0 | 538.5 | 4.38× faster |
| repeat | 1,024 elements | 2,005.5 | 458.0 | 4.38× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,635.0 | 830.0 | 4.38× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,995.0 | 910.0 | 4.39× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,715.0 | 390.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| repeat | 3 elements | 633.5 | 143.0 | 4.43× faster |
| Array protocol: iter | 1,024 int64 elements | 22,992.0 | 5,184.7 | 4.43× faster |
| hypot | 1,024 elements | 4,209.8 | 947.0 | 4.45× faster |
| interp | 3 elements | 554.5 | 124.5 | 4.45× faster |
| meshgrid | two 3-element vectors | 7,218.0 | 1,618.5 | 4.46× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,250.0 | 280.0 | 4.46× faster |
| operator.matmul | 3 elements | 436.5 | 97.5 | 4.48× faster |
| array split | 3 elements | 3,779.5 | 843.5 | 4.48× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,370.0 | 975.0 | 4.48× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| array split | 1,024 elements | 4,685.0 | 1,038.5 | 4.51× faster |
| linspace: endpoint=False | 512 samples | 2,850.0 | 630.0 | 4.52× faster |
| split | 1,024 elements | 4,950.0 | 1,091.5 | 4.54× faster |
| Output reuse: prod | 512 × 3, float64 | 4,310.0 | 950.0 | 4.54× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,900.0 | 2,400.0 | 4.54× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 550.0 | 4.55× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,000.0 | 880.0 | 4.55× faster |
| vecdot | 1,024 elements | 846.5 | 186.0 | 4.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,430.5 | 2,937.0 | 4.57× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,200.0 | 4.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| split | 3 elements | 4,513.0 | 979.5 | 4.61× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,815.0 | 610.0 | 4.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 405.5 | 87.5 | 4.63× faster |
| around | 1,024 elements | 914.5 | 197.0 | 4.64× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 170.0 | 4.65× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,470.0 | 530.0 | 4.66× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 47,251.0 | 10,077.5 | 4.69× faster |
| clip | 1,024 elements | 1,630.5 | 346.6 | 4.70× faster |
| 3D vector dot product | pre-existing rows | 350.3 | 74.4 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| dot | 3 elements | 350.2 | 74.1 | 4.73× faster |
| 2D vector dot product | pre-existing rows | 347.4 | 73.5 | 4.73× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 410.0 | 4.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 2,000.0 | 4.75× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,310.0 | 5,526.5 | 4.76× faster |
| argwhere | 1,024 elements | 3,628.0 | 761.8 | 4.76× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,910.0 | 400.0 | 4.78× faster |
| integer operator.true divide | 3 elements, int64 | 575.1 | 120.3 | 4.78× faster |
| 2D vector cross product | pre-existing rows | 352.4 | 73.7 | 4.78× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,580.0 | 330.0 | 4.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 420.0 | 87.5 | 4.80× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,830.0 | 380.0 | 4.82× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,650.0 | 342.0 | 4.82× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,300.0 | 4.83× faster |
| operator.matmul | 1,024 elements | 871.0 | 180.0 | 4.84× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,601.0 | 330.0 | 4.85× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 207,303.4 | 42,727.1 | 4.85× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,020.0 | 210.0 | 4.86× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,310.0 | 5,415.0 | 4.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,450.0 | 500.0 | 4.90× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,450.0 | 500.0 | 4.90× faster |
| dot | 1,024 elements | 787.0 | 160.1 | 4.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,660.0 | 337.5 | 4.92× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,611.0 | 5,393.5 | 4.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,950.0 | 800.0 | 4.94× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,740.0 | 960.0 | 4.94× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 33,408.0 | 6,760.5 | 4.94× faster |
| Array method: mean | 1,024 elements | 1,587.0 | 321.0 | 4.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 1,900.0 | 4.95× faster |
| Output reuse: logical and | 8 × 3, float64 | 940.0 | 190.0 | 4.95× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,655.5 | 333.0 | 4.97× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,830.0 | 970.0 | 4.98× faster |
| distance | 1,024 elements | 1,805.2 | 361.6 | 4.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| zeros like: dtype=int | 8 elements | 850.0 | 170.0 | 5.00× faster |
| Output reuse: round | 8 × 3, float64 | 800.0 | 160.0 | 5.00× faster |
| Output reuse: stack | 512 × 3, float64 | 5,000.0 | 1,000.0 | 5.00× faster |
| Output reuse: take | 512 × 3, float64 | 2,150.0 | 430.0 | 5.00× faster |
| linalg.det | 32 × 32 | 6,240.5 | 1,247.5 | 5.00× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,684.0 | 336.5 | 5.00× faster |
| round | 1,024 elements | 857.4 | 171.1 | 5.01× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,435.0 | 1,480.0 | 5.02× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,940.0 | 5,360.0 | 5.03× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,245.0 | 6,015.1 | 5.03× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,250.0 | 5.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,300.0 | 5.04× faster |
| prod | 1,024 elements | 2,259.0 | 447.5 | 5.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 750.0 | 5.07× faster |
| inner | 1,024 elements | 915.5 | 179.5 | 5.10× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 190.0 | 5.11× faster |
| inner | 3 elements | 475.0 | 93.0 | 5.11× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 5,015.0 | 980.0 | 5.12× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 1,150.0 | 5.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Output reuse: sum | 8 × 3, float64 | 1,340.0 | 260.0 | 5.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,490.0 | 480.0 | 5.19× faster |
| interp | 1,024 elements | 3,341.5 | 643.5 | 5.19× faster |
| Output reuse: logical xor | 8 × 3, float64 | 995.0 | 190.0 | 5.24× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,840.0 | 350.0 | 5.26× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,630.0 | 500.0 | 5.26× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,300.0 | 5.26× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,775.0 | 5,650.0 | 5.27× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 320.0 | 5.28× faster |
| bincount | 1,024 elements | 1,257.0 | 238.0 | 5.28× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,035.0 | 1,710.0 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| squared length | 1,024 elements | 822.6 | 155.5 | 5.29× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,440.0 | 460.0 | 5.30× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,010.0 | 190.0 | 5.32× faster |
| determinant | 32 × 32 | 6,302.2 | 1,185.1 | 5.32× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,870.0 | 350.0 | 5.34× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| zeros like: dtype=int | 512 elements | 1,020.0 | 190.0 | 5.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| array | 1,024 elements | 19,166.0 | 3,564.3 | 5.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| squared length | 3 elements | 384.0 | 70.5 | 5.45× faster |
| take | 3 elements | 714.0 | 131.0 | 5.45× faster |
| amax | 1,024 elements | 1,019.0 | 185.7 | 5.49× faster |
| Array method: mean | 3 elements | 1,462.5 | 266.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| nonzero | 1,024 elements | 2,471.0 | 449.0 | 5.50× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,477.3 | 37,329.1 | 5.50× faster |
| flatnonzero | 1,024 elements | 2,827.5 | 513.5 | 5.51× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 36,919.5 | 6,699.0 | 5.51× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.0 | 230.0 | 5.52× faster |
| 2D vector squared length | pre-existing rows | 385.5 | 69.6 | 5.54× faster |
| argmin | 1,024 elements | 1,058.5 | 191.0 | 5.54× faster |
| amin | 1,024 elements | 1,032.4 | 185.9 | 5.55× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 250.0 | 5.56× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,560.0 | 460.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,560.0 | 280.0 | 5.57× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,950.0 | 3,020.0 | 5.61× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,740.0 | 1,199.5 | 5.62× faster |
| Output reuse: isneginf | 8 × 3, float64 | 900.0 | 160.0 | 5.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 1,700.0 | 5.65× faster |
| 3D vector squared length | pre-existing rows | 403.1 | 71.3 | 5.65× faster |
| Arguments: unique options | 512 elements | 16,410.0 | 2,860.0 | 5.74× faster |
| diagflat | 32 elements | 2,623.0 | 454.5 | 5.77× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,715.0 | 470.0 | 5.78× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,330.0 | 230.0 | 5.78× faster |
| Output reuse: any | 8 × 3, float64 | 1,330.0 | 230.0 | 5.78× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,455.0 | 940.0 | 5.80× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,160.0 | 540.0 | 5.85× faster |
| Array protocol: contains | 1,024 int64 elements | 1,200.9 | 204.3 | 5.88× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,945.0 | 1,181.0 | 5.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,120.0 | 190.0 | 5.89× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 220.0 | 5.91× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 320.0 | 5.94× faster |
| ravel multi index | 1,024 elements | 3,812.0 | 641.0 | 5.95× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,065.0 | 1,690.0 | 5.96× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,430.0 | 240.0 | 5.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 750.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,900.0 | 6.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 1,900.0 | 6.00× faster |
| argmax | 3 elements | 764.5 | 127.0 | 6.02× faster |
| ones | 3 elements | 541.9 | 90.0 | 6.02× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,440.0 | 570.0 | 6.04× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,350.0 | 1,710.0 | 6.05× faster |
| Output reuse: take | 8 × 3, float64 | 1,150.0 | 190.0 | 6.05× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,430.0 | 235.0 | 6.09× faster |
| Output reuse: amin | 8 × 3, float64 | 1,400.0 | 230.0 | 6.09× faster |
| isclose | 1,024 elements | 10,757.0 | 1,766.0 | 6.09× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,322.5 | 4,802.5 | 6.11× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,015.0 | 1,640.0 | 6.11× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,320.0 | 215.0 | 6.14× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,870.5 | 4,049.0 | 6.14× faster |
| random.uniform | 3 elements | 1,109.5 | 179.5 | 6.18× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,247.5 | 201.0 | 6.21× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 1,900.0 | 6.21× faster |
| around | 3 elements | 738.5 | 118.5 | 6.23× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,210.0 | 830.0 | 6.28× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,985.0 | 1,110.0 | 6.29× faster |
| Output reuse: amin | 512 × 3, float64 | 8,955.0 | 1,415.0 | 6.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,870.0 | 450.0 | 6.38× faster |
| zeros like | 1,024 elements | 923.5 | 144.7 | 6.38× faster |
| ones like | 3 elements | 767.5 | 120.0 | 6.40× faster |
| outer | 3 elements | 1,153.5 | 179.5 | 6.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 700.0 | 6.43× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,136.5 | 176.5 | 6.44× faster |
| argmin | 3 elements | 824.5 | 127.5 | 6.47× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 1,900.0 | 6.47× faster |
| hstack | 3 elements | 941.3 | 145.4 | 6.47× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,050.0 | 470.0 | 6.49× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,700.0 | 6.53× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,340.0 | 205.0 | 6.54× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,880.0 | 440.0 | 6.55× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,330.0 | 1,110.0 | 6.60× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,710.0 | 410.0 | 6.61× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,540.0 | 2,330.0 | 6.67× faster |
| linspace | 1,024 elements | 3,346.7 | 501.2 | 6.68× faster |
| searchsorted | 3 elements | 648.5 | 97.0 | 6.69× faster |
| ptp | 3 elements | 1,353.5 | 200.5 | 6.75× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,642.5 | 243.0 | 6.76× faster |
| diagflat | 3 elements | 2,379.0 | 351.5 | 6.77× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,390.0 | 1,090.0 | 6.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 600.0 | 6.83× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,780.0 | 260.0 | 6.85× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,150.0 | 600.0 | 6.92× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,800.0 | 260.0 | 6.92× faster |
| unique: return index | 8 elements | 2,770.0 | 400.0 | 6.92× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 495.5 | 71.5 | 6.93× faster |
| tile | 1,024 elements | 2,219.0 | 320.0 | 6.93× faster |
| argsort | 3 elements, non-monotonic | 905.5 | 130.5 | 6.94× faster |
| sum | 1,024 elements | 1,183.6 | 170.1 | 6.96× faster |
| allclose | 1,024 elements | 11,853.5 | 1,701.5 | 6.97× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,120.0 | 160.0 | 7.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 160.0 | 7.06× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,725.0 | 242.5 | 7.11× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 1,700.0 | 7.12× faster |
| isneginf | 3 elements | 832.5 | 116.5 | 7.15× faster |
| linspace: dtype=int64 | 8 samples | 3,360.0 | 470.0 | 7.15× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 180.0 | 7.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,800.0 | 250.0 | 7.20× faster |
| round | 3 elements | 700.8 | 97.0 | 7.22× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,980.0 | 4,010.0 | 7.23× faster |
| linspace: dtype=float64 | 8 samples | 2,895.0 | 400.0 | 7.24× faster |
| any | 3 elements | 1,207.5 | 166.0 | 7.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| cumsum | 3 elements | 1,033.0 | 140.0 | 7.38× faster |
| linspace: endpoint=False | 8 samples | 2,510.0 | 340.0 | 7.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| zeros like | 3 elements | 708.0 | 94.0 | 7.53× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,440.0 | 190.0 | 7.58× faster |
| prod | 3 elements | 949.5 | 124.5 | 7.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,650.0 | 1,000.0 | 7.65× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,395.5 | 182.0 | 7.67× faster |
| linspace: retstep=True | 8 samples | 2,690.0 | 350.0 | 7.69× faster |
| 3D vector squared distance | pre-existing rows | 602.9 | 78.2 | 7.71× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,394.5 | 180.5 | 7.73× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 30,040.0 | 3,835.0 | 7.83× faster |
| indices | 2 × 2 | 1,656.5 | 210.0 | 7.89× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,500.0 | 7.93× faster |
| linspace: dtype=bool | 8 samples | 3,275.0 | 410.0 | 7.99× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| squared distance | 3 elements | 620.8 | 77.6 | 8.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,370.0 | 170.0 | 8.06× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 800.0 | 8.06× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,310.0 | 410.0 | 8.07× faster |
| 2D vector squared distance | pre-existing rows | 604.7 | 74.9 | 8.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,777.0 | 214.0 | 8.30× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,910.0 | 230.0 | 8.30× faster |
| Arguments: interp period | 8 elements | 5,830.0 | 700.0 | 8.33× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 28,535.0 | 3,420.0 | 8.34× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 439.5 | 52.5 | 8.37× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 444.0 | 53.0 | 8.38× faster |
| amax | 3 elements | 903.6 | 105.7 | 8.55× faster |
| cumprod | 3 elements | 955.2 | 111.1 | 8.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,875.1 | 3,470.0 | 8.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,880.0 | 3,440.0 | 8.69× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 31,575.0 | 3,630.0 | 8.70× faster |
| any | 1,024 elements | 1,444.0 | 166.0 | 8.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 700.0 | 8.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 210.0 | 8.71× faster |
| isposinf | 3 elements | 1,048.5 | 119.0 | 8.81× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 30,060.1 | 3,410.0 | 8.82× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,142.5 | 129.5 | 8.82× faster |
| sum | 3 elements | 996.2 | 112.6 | 8.85× faster |
| amin | 3 elements | 964.5 | 108.8 | 8.86× faster |
| cross | 1,024 × 3 | 16,755.0 | 1,889.0 | 8.87× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,410.0 | 1,510.0 | 8.88× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 30,120.0 | 3,390.0 | 8.88× faster |
| mean | 1,024 elements | 1,930.5 | 217.0 | 8.90× faster |
| 2D vector length (norm) | pre-existing rows | 756.7 | 84.9 | 8.91× faster |
| interp.periodic | 3 elements | 5,702.5 | 638.0 | 8.94× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| var | 1,024 elements | 5,604.5 | 621.5 | 9.02× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,479.0 | 164.0 | 9.02× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,547.5 | 170.5 | 9.08× faster |
| roll | 1,024 elements | 4,553.0 | 501.5 | 9.08× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,638.5 | 2,163.0 | 9.08× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.0 | 200.0 | 9.15× faster |
| fabs | 1,024 elements | 2,203.0 | 239.5 | 9.20× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,030.0 | 220.0 | 9.23× faster |
| std | 1,024 elements | 6,123.5 | 659.0 | 9.29× faster |
| linalg.norm | 3 elements | 745.9 | 80.0 | 9.32× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,345.0 | 250.0 | 9.38× faster |
| 3D vector distance | pre-existing rows | 1,018.6 | 108.2 | 9.41× faster |
| Output reuse: mean | 8 × 3, float64 | 2,360.0 | 250.0 | 9.44× faster |
| 2D vector distance | pre-existing rows | 1,024.7 | 108.1 | 9.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,650.0 | 700.0 | 9.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,854.0 | 609.5 | 9.60× faster |
| Output reuse: any | 512 × 3, float64 | 4,910.0 | 510.0 | 9.63× faster |
| clip | 3 elements | 1,312.4 | 135.8 | 9.66× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,740.0 | 180.0 | 9.67× faster |
| interp.unordered | 1,024 elements | 46,449.6 | 4,801.5 | 9.67× faster |
| sin | 1,024 elements | 3,929.4 | 394.3 | 9.97× faster |
| 3D vector length (norm) | pre-existing rows | 810.1 | 80.5 | 10.06× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,150.0 | 600.0 | 10.25× faster |
| distance | 3 elements | 1,117.8 | 108.7 | 10.28× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| cos | 1,024 elements | 4,185.2 | 402.9 | 10.39× faster |
| all | 3 elements | 1,200.3 | 115.2 | 10.42× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,612.0 | 250.5 | 10.43× faster |
| tan | 1,024 elements | 4,392.7 | 417.3 | 10.53× faster |
| Output reuse: all | 512 × 3, float64 | 5,050.0 | 470.0 | 10.74× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,731.0 | 159.0 | 10.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,455.0 | 770.0 | 10.98× faster |
| mean | 3 elements | 1,714.5 | 153.5 | 11.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,757.0 | 1,672.5 | 11.21× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 600.0 | 11.50× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,900.0 | 600.0 | 11.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,225.0 | 280.0 | 11.52× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,770.1 | 240.0 | 11.54× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,110.0 | 180.0 | 11.72× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,758.5 | 147.0 | 11.96× faster |
| Output reuse: var | 8 × 3, float64 | 5,540.0 | 460.0 | 12.04× faster |
| random.randint | 3 elements | 2,754.0 | 227.0 | 12.13× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 94,328.6 | 7,694.5 | 12.26× faster |
| Output reuse: std | 8 × 3, float64 | 5,835.0 | 470.0 | 12.41× faster |
| nansum | 1,024 elements, finite/NaN | 4,386.5 | 353.0 | 12.43× faster |
| linalg.det | 3 × 3 | 1,484.3 | 117.1 | 12.68× faster |
| determinant | 3 × 3 | 1,569.1 | 123.2 | 12.74× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,931.0 | 151.5 | 12.75× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,225.0 | 940.0 | 13.01× faster |
| sum | 128 values, packed bool | 1,302.0 | 100.0 | 13.02× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,870.0 | 2,190.0 | 13.18× faster |
| roll | 3 elements | 4,192.5 | 316.5 | 13.25× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,230.0 | 2,120.0 | 13.32× faster |
| linspace | 3 elements | 2,496.2 | 181.0 | 13.79× faster |
| normalize | 3 elements | 1,214.4 | 87.9 | 13.82× faster |
| 3D vector normalization | pre-existing rows | 1,223.4 | 88.4 | 13.84× faster |
| argwhere | 3 elements | 1,587.5 | 113.6 | 13.97× faster |
| tile | 3 elements | 1,964.5 | 140.5 | 13.98× faster |
| 2D vector normalization | pre-existing rows | 1,248.1 | 87.2 | 14.31× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,085.1 | 2,240.0 | 14.32× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,835.1 | 540.0 | 14.51× faster |
| Arguments: unique equal nan | 8 elements | 5,255.0 | 360.0 | 14.60× faster |
| Array protocol: contains | 3 int64 elements | 1,001.3 | 67.9 | 14.75× faster |
| unique: return counts | 8 elements | 5,315.1 | 360.0 | 14.76× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,630.1 | 2,200.0 | 14.83× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,790.0 | 590.0 | 14.90× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 58,662.0 | 3,889.5 | 15.08× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,800.0 | 380.0 | 15.26× faster |
| nanmax | 3 elements, finite/NaN | 1,703.0 | 109.0 | 15.62× faster |
| nanmin | 3 elements, finite/NaN | 1,671.0 | 106.5 | 15.69× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,710.0 | 360.0 | 15.86× faster |
| Arguments: unique options | 8 elements | 8,770.0 | 550.0 | 15.95× faster |
| Arguments: var correction | 8 × 3, float64 | 5,665.0 | 355.0 | 15.96× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,075.0 | 500.0 | 16.15× faster |
| allclose | 16 × 16, strided float64, broadcast column | 13,307.5 | 818.0 | 16.27× faster |
| Arguments: std correction | 8 × 3, float64 | 5,935.0 | 355.0 | 16.72× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,775.0 | 1,780.0 | 16.73× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,920.1 | 1,780.0 | 16.81× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,820.5 | 167.0 | 16.89× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 23,043.0 | 1,357.5 | 16.97× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,945.0 | 350.0 | 16.99× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,390.0 | 667.0 | 17.08× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,600.1 | 1,640.0 | 17.44× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,640.0 | 320.0 | 17.62× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,280.1 | 1,660.0 | 17.64× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,002.0 | 221.0 | 18.11× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,795.0 | 1,460.0 | 18.35× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,736.0 | 201.0 | 18.59× faster |
| sum | 16,384 values, packed bool | 7,983.5 | 429.5 | 18.59× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,405.0 | 1,420.0 | 18.60× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,245.0 | 870.0 | 18.67× faster |
| unique | 1,024 elements | 8,553.4 | 443.1 | 19.30× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,285.1 | 1,410.0 | 19.35× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,290.0 | 1,380.0 | 19.78× faster |
| isclose | 16 × 16, strided int64, broadcast column | 12,173.5 | 595.5 | 20.44× faster |
| nansum | 3 elements, finite/NaN | 2,303.0 | 108.5 | 21.23× faster |
| unique | 3 elements | 4,900.0 | 206.1 | 23.77× faster |
| isclose | 3 elements | 8,491.0 | 278.5 | 30.49× faster |
| unique: axis=0, return counts | 512 × 2 | 134,930.2 | 4,285.0 | 31.49× faster |
| std | 3 elements | 5,095.0 | 157.0 | 32.45× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,725.2 | 4,540.0 | 32.98× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,305.0 | 610.0 | 33.29× faster |
| unique: axis=0, return index | 8 × 2 | 16,860.0 | 500.0 | 33.72× faster |
| unique: axis=0, return index | 512 × 2 | 139,945.2 | 4,100.0 | 34.13× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,910.1 | 620.0 | 35.34× faster |
| unique: axis=0, return counts | 8 × 2 | 18,220.0 | 470.0 | 38.77× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 195,945.1 | 5,010.0 | 39.11× faster |
| var | 3 elements | 4,751.0 | 118.0 | 40.26× faster |
| allclose | 3 elements | 9,587.0 | 150.0 | 63.91× faster |
| 3D vector cross product | pre-existing rows | 11,500.0 | 96.6 | 119.05× faster |
| cross | 3 elements | 11,079.5 | 92.2 | 120.17× faster |
| Array protocol: repr | 3 int64 elements | 13,009.0 | 105.1 | 123.78× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,269.5 | 165.5 | 134.56× faster |
| coplanar | 4 points | 13,522.0 | 51.0 | 265.14× faster |
| coplanar | 1,024 points | 719,454.3 | 972.5 | 739.80× faster |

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
