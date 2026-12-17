# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-16 20:19 MST on **fluffy**

**4422 benchmark measurements** · **2211 NumPy comparisons**

nvarray faster than NumPy: **2184/2211**
Median nvarray vs NumPy: **2.70× faster** · Average nvarray vs NumPy: **4.32× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 349.5 | 568.0 | 1.63× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 389.0 | 551.0 | 1.42× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 397.5 | 536.0 | 1.35× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 10,868.5 | 14,624.5 | 1.35× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 402.5 | 539.0 | 1.34× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,071.5 | 6,707.5 | 1.32× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 344.5 | 447.0 | 1.30× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,102.0 | 6,496.5 | 1.27× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 339.0 | 419.5 | 1.24× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 340.0 | 420.0 | 1.24× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 537.0 | 659.5 | 1.23× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 326.0 | 389.5 | 1.19× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 334.5 | 397.5 | 1.19× slower |
| Output reuse: sin **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 1,143.0 | 1,283.0 | 1.12× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 342.0 | 375.0 | 1.10× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 6,435.5 | 6,801.0 | 1.06× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,966.0 | 5,247.0 | 1.06× slower |
| Overlapping slice assignment **NumPy wins** | 8 × 31, stepped int64 | 426.0 | 442.0 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 55.4 | 1.04× slower |
| Output reuse: sin **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 223,043.5 | 230,819.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 65.5 | 67.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 66.0 | 68.0 | 1.03× slower |
| Overlapping slice assignment **NumPy wins** | 128 × 31, stepped int64 | 3,063.5 | 3,152.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 68.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.0 | 67.0 | 1.02× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,490.5 | 8,560.5 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.4 | 53.4 | same speed |
| Column-major output: invert | 128 × 256, int64, transposed | 6,182.5 | 6,175.5 | 1.00× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,563.0 | 8,548.0 | 1.00× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,507.5 | 8,492.5 | 1.00× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,499.5 | 8,463.0 | 1.00× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,054.0 | 6,023.5 | 1.01× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,765.5 | 10,701.5 | 1.01× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,737.5 | 5,699.0 | 1.01× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,552.0 | 8,464.5 | 1.01× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,616.5 | 8,513.0 | 1.01× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,807.0 | 5,730.0 | 1.01× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,103.0 | 6,018.0 | 1.01× faster |
| Column-major output: add | 128 × 256, int64, transposed | 9,193.5 | 9,063.5 | 1.01× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,787.0 | 8,562.5 | 1.03× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,355.5 | 6,148.5 | 1.03× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,334.0 | 6,127.5 | 1.03× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,357.0 | 6,142.0 | 1.04× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,383.5 | 6,142.0 | 1.04× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,368.0 | 6,124.5 | 1.04× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,395.5 | 6,144.0 | 1.04× faster |
| Array method: tolist | 1,024 elements | 16,256.0 | 15,461.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 213.0 | 202.2 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,398.0 | 69,356.5 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,207.0 | 83,382.0 | 1.07× faster |
| Array method: tolist | 3 elements | 135.7 | 126.7 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,089.0 | 65,669.5 | 1.10× faster |
| Array method: tobytes | 3 elements | 96.7 | 87.2 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 229.0 | 204.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 271.9 | 241.5 | 1.13× faster |
| Array method: reshape | 1,024 elements | 167.6 | 148.4 | 1.13× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,736.0 | 3,305.5 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,574.0 | 51,387.0 | 1.14× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,692.0 | 10,204.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| zeros | 1,024 elements | 200.2 | 173.4 | 1.15× faster |
| Array method: transpose | 3 elements | 194.0 | 167.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,210.5 | 1,039.0 | 1.17× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,450.0 | 8,934.0 | 1.17× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,486.5 | 2,958.5 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.5 | 120.0 | 1.18× faster |
| Array method: ravel | 3 elements | 113.6 | 95.4 | 1.19× faster |
| Array method: ravel | 1,024 elements | 113.6 | 94.8 | 1.20× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,968.0 | 4,145.0 | 1.20× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,927.0 | 4,103.0 | 1.20× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 12,493.5 | 10,148.0 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 640.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 799.9 | 1.25× faster |
| Array method: transpose | 1,024 elements | 192.5 | 153.0 | 1.26× faster |
| empty | 1,024 elements | 143.8 | 112.0 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,372.6 | 1,059.5 | 1.30× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 47,267.0 | 36,143.5 | 1.31× faster |
| Array method: reshape | 3 elements | 176.6 | 134.1 | 1.32× faster |
| nvarray | 3 elements | 129.3 | 98.0 | 1.32× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 329,910.0 | 246,733.0 | 1.34× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 441,509.5 | 329,779.0 | 1.34× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 4,842.5 | 3,584.5 | 1.35× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 4,789.0 | 3,538.5 | 1.35× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,211.5 | 6,044.0 | 1.36× faster |
| nvarray | 1,024 elements | 200.0 | 147.2 | 1.36× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 354.5 | 260.0 | 1.36× faster |
| Column-major output: add | 16 × 8, float64, transposed | 356.0 | 260.5 | 1.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,855.0 | 10,100.0 | 1.37× faster |
| sqrt | 1,024 elements | 578.3 | 419.7 | 1.38× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 357.0 | 258.0 | 1.38× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,231.0 | 1,599.5 | 1.39× faster |
| multiply | 1,024 elements | 455.7 | 323.6 | 1.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 850.0 | 600.0 | 1.42× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,032.5 | 1,433.5 | 1.42× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 310.0 | 1.42× faster |
| Column-major output: less | 16 × 8, float64, transposed | 339.0 | 238.5 | 1.42× faster |
| zeros | 3 elements | 128.9 | 90.5 | 1.42× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,015.0 | 9,835.0 | 1.43× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 340.0 | 238.5 | 1.43× faster |
| empty | 3 elements | 131.8 | 92.4 | 1.43× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 345.5 | 242.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 700.0 | 1.43× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 341.5 | 239.0 | 1.43× faster |
| integer subtract | 1,024 elements, int64 | 456.3 | 319.1 | 1.43× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 342.0 | 239.0 | 1.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,925.1 | 9,690.1 | 1.44× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,017.5 | 3,475.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 343.5 | 237.5 | 1.45× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 440.0 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,891.1 | 1,987.5 | 1.45× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 376,091.5 | 258,174.0 | 1.46× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 354.5 | 243.0 | 1.46× faster |
| integer greater | 1,024 elements, int64 | 398.6 | 273.1 | 1.46× faster |
| random.seed | seed value | 1,394.5 | 951.0 | 1.47× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,584.5 | 1,073.5 | 1.48× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 356.5 | 241.0 | 1.48× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 875.0 | 591.5 | 1.48× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 359.0 | 242.5 | 1.48× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,300.0 | 1.48× faster |
| Column-major output: add | 16 × 8, int64, transposed | 382.0 | 257.0 | 1.49× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| integer less equal | 1,024 elements, int64 | 407.8 | 273.6 | 1.49× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 435.0 | 1.49× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 359.5 | 240.5 | 1.49× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,320.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| radians | 3 elements | 216.0 | 144.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,957.5 | 3,282.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,300.0 | 1.52× faster |
| float64 | scalar 3 | 123.5 | 81.5 | 1.52× faster |
| array | 3 elements | 216.7 | 143.0 | 1.52× faster |
| integer operator.less equal | 1,024 elements, int64 | 412.7 | 272.3 | 1.52× faster |
| integer less | 1,024 elements, int64 | 416.3 | 273.7 | 1.52× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,234.5 | 10,000.0 | 1.52× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 482,993.5 | 316,493.0 | 1.53× faster |
| less equal | 1,024 elements | 417.1 | 272.9 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 395.8 | 258.8 | 1.53× faster |
| integer operator.greater equal | 1,024 elements, int64 | 414.8 | 271.0 | 1.53× faster |
| greater equal | 1,024 elements | 404.6 | 264.1 | 1.53× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,125.0 | 9,872.0 | 1.53× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 483.5 | 315.5 | 1.53× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| integer operator.greater | 1,024 elements, int64 | 416.2 | 271.4 | 1.53× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 365.0 | 1.53× faster |
| equal | 1,024 elements | 399.9 | 260.0 | 1.54× faster |
| remainder | 3 elements | 257.1 | 167.0 | 1.54× faster |
| float64 | scalar 1,024 | 124.0 | 80.5 | 1.54× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| squared length | 16,384 values, stepped bool | 5,116.5 | 3,305.0 | 1.55× faster |
| integer greater equal | 1,024 elements, int64 | 401.4 | 259.1 | 1.55× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| deg2rad | 3 elements | 215.4 | 137.9 | 1.56× faster |
| random.rand | 1,024 elements | 3,910.0 | 2,501.5 | 1.56× faster |
| Output reuse: maximum | 512 × 3, float64 | 830.0 | 530.0 | 1.57× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,266.5 | 5,262.5 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,810.1 | 3,690.0 | 1.57× faster |
| operator.xor | 1,024 elements | 478.8 | 303.8 | 1.58× faster |
| floor divide | 1,024 elements | 4,884.5 | 3,092.5 | 1.58× faster |
| Array protocol: unpickle | 3 int64 elements | 2,517.4 | 1,593.8 | 1.58× faster |
| integer not equal | 1,024 elements, int64 | 435.7 | 275.3 | 1.58× faster |
| arctan | 1,024 elements | 3,427.5 | 2,165.5 | 1.58× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.0 | 3,680.0 | 1.58× faster |
| mod | 3 elements | 263.6 | 166.3 | 1.59× faster |
| integer operator.equal | 1,024 elements, int64 | 432.0 | 272.2 | 1.59× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 295.0 | 1.59× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 6,150.0 | 1.59× faster |
| iterable | 3 elements | 110.0 | 69.0 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 9,700.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,159.0 | 3,837.5 | 1.60× faster |
| greater | 1,024 elements | 423.4 | 263.3 | 1.61× faster |
| integer multiply | 1,024 elements, int64 | 605.0 | 375.7 | 1.61× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 520.0 | 1.62× faster |
| integer operator.less | 1,024 elements, int64 | 417.6 | 258.3 | 1.62× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| Array method: copy | 3 elements | 177.7 | 109.6 | 1.62× faster |
| Array method: all | 1,024 elements | 828.6 | 510.2 | 1.62× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 430.0 | 1.63× faster |
| iterable | 1,024 elements | 112.5 | 69.0 | 1.63× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,810.0 | 3,561.0 | 1.63× faster |
| sin out | 8 elements | 310.0 | 190.0 | 1.63× faster |
| less | 1,024 elements | 431.1 | 263.9 | 1.63× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,506.0 | 8,256.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 899.9 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 497.3 | 303.2 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 285.0 | 1.65× faster |
| Array method: flatten | 1,024 elements | 320.0 | 193.8 | 1.65× faster |
| integer operator.subtract | 1,024 elements, int64 | 491.8 | 297.3 | 1.65× faster |
| integer operator.multiply | 1,024 elements, int64 | 629.0 | 380.0 | 1.66× faster |
| bitwise or | 1,024 elements | 511.7 | 308.2 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,270.5 | 1,961.5 | 1.67× faster |
| Array method: flatten | 3 elements | 174.1 | 104.3 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,350.0 | 5,600.0 | 1.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,545.0 | 6,275.0 | 1.68× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 345.0 | 1.68× faster |
| Array method: copy | 1,024 elements | 331.7 | 197.2 | 1.68× faster |
| true divide | 1,024 elements | 455.1 | 270.2 | 1.68× faster |
| floor divide | 3 elements | 252.6 | 149.7 | 1.69× faster |
| trunc | 3 elements | 240.5 | 142.5 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| Output reuse: ceil | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| integer add | 3 elements, int64 | 247.0 | 145.5 | 1.70× faster |
| arcsinh | 1,024 elements | 6,890.0 | 4,056.0 | 1.70× faster |
| bitwise xor | 1,024 elements | 498.3 | 293.2 | 1.70× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,400.0 | 13,180.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| Arguments: bincount weights | 512 elements | 935.0 | 550.0 | 1.70× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 595.0 | 350.0 | 1.70× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,245.0 | 730.0 | 1.71× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,390.0 | 1.71× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,450.0 | 2,015.5 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 699.9 | 1.71× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 699.9 | 1.71× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,852.0 | 6,912.0 | 1.71× faster |
| fabs | 3 elements | 235.0 | 137.0 | 1.72× faster |
| isinf | 1,024 elements | 386.0 | 225.0 | 1.72× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 868.0 | 505.5 | 1.72× faster |
| fromiter | 3 elements | 430.5 | 250.0 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,050.0 | 1,190.0 | 1.72× faster |
| isnan | 1,024 elements | 389.5 | 226.0 | 1.72× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 330.0 | 1.73× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| integer operator.not equal | 1,024 elements, int64 | 448.1 | 258.0 | 1.74× faster |
| not equal | 1,024 elements | 460.9 | 265.3 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,150.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,050.0 | 2,900.0 | 1.74× faster |
| true divide | 3 elements | 250.0 | 143.5 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 740.0 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,600.0 | 5,500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,500.0 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,220.4 | 2,417.8 | 1.75× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,640.0 | 1.75× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,470.5 | 13,989.0 | 1.75× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 490,205.0 | 280,126.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 400.0 | 1.75× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 385.0 | 220.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 599.9 | 1.75× faster |
| rad2deg | 3 elements | 217.4 | 124.2 | 1.75× faster |
| integer maximum | 1,024 elements, int64 | 440.2 | 251.4 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.5 | 400.0 | 1.75× faster |
| Output reuse: divmod | 8 × 3, float64 | 850.0 | 485.0 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 508.8 | 290.3 | 1.75× faster |
| logical and | 1,024 elements | 752.5 | 429.0 | 1.75× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 724.5 | 411.5 | 1.76× faster |
| logical or | 1,024 elements | 747.7 | 424.5 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| degrees | 3 elements | 216.6 | 122.3 | 1.77× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 220.0 | 1.77× faster |
| count nonzero | 16,384 values, packed bool | 813.0 | 458.5 | 1.77× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| integer subtract | 3 elements, int64 | 240.4 | 134.8 | 1.78× faster |
| divide | 1,024 elements | 464.2 | 260.0 | 1.79× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 470.0 | 1.79× faster |
| Output reuse: equal | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| integer minimum | 1,024 elements, int64 | 426.0 | 237.1 | 1.80× faster |
| empty like | 3 elements | 201.5 | 112.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 899.9 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| integer multiply | 3 elements, int64 | 240.2 | 133.4 | 1.80× faster |
| logical xor | 3 elements | 246.4 | 136.3 | 1.81× faster |
| isclose | 128 × 128, strided float64, broadcast column | 46,457.0 | 25,695.0 | 1.81× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 530.0 | 1.81× faster |
| divide | 3 elements | 247.1 | 136.4 | 1.81× faster |
| sinh | 3 elements | 250.0 | 138.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 215.0 | 1.81× faster |
| concatenate | 3 elements | 380.5 | 209.5 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| bitwise and | 1,024 elements | 557.8 | 306.7 | 1.82× faster |
| where(condition): 1d | 8 elements | 310.0 | 170.0 | 1.82× faster |
| arcsinh | 3 elements | 256.5 | 140.5 | 1.83× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| allclose | 128 × 128, strided float64, broadcast column | 47,217.0 | 25,744.5 | 1.83× faster |
| integer power | 3 elements, int64 | 245.6 | 133.9 | 1.83× faster |
| where(condition): 2d | 8 × 2 | 460.0 | 250.0 | 1.84× faster |
| concatenate | 1,024 elements | 721.0 | 391.5 | 1.84× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: clip | 512 × 3, float64 | 1,785.0 | 965.0 | 1.85× faster |
| Arguments: take clip | 512 × 3, float64 | 1,850.0 | 1,000.0 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 5,400.0 | 1.85× faster |
| arctan2 | 3 elements | 272.4 | 146.9 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 510.0 | 275.0 | 1.85× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,201.0 | 4,422.0 | 1.85× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: greater equal | 512 × 3, float64 | 595.0 | 320.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,900.0 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,100.0 | 1.86× faster |
| ndim | 1,024 elements | 160.5 | 86.0 | 1.87× faster |
| log10 | 3 elements | 244.5 | 131.0 | 1.87× faster |
| ndim | 3 elements | 161.0 | 86.0 | 1.87× faster |
| arcsin | 3 elements | 244.5 | 130.5 | 1.87× faster |
| log1p | 3 elements | 245.5 | 131.0 | 1.87× faster |
| exp | 1,024 elements | 3,223.5 | 1,720.0 | 1.87× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 750.0 | 400.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| expm1 | 3 elements | 241.5 | 128.5 | 1.88× faster |
| subtract | 1,024 elements | 452.5 | 240.5 | 1.88× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 3,880.0 | 1.89× faster |
| integer divmod | 3 elements, int64 | 542.2 | 286.4 | 1.89× faster |
| ceil | 1,024 elements | 362.0 | 190.7 | 1.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Output reuse: sqrt | 8 × 3, float64 | 285.0 | 150.0 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| integer pow | 3 elements, int64 | 240.6 | 126.5 | 1.90× faster |
| frombuffer.writable | 3 elements | 184.5 | 97.0 | 1.90× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 640.0 | 1.91× faster |
| left shift | 3 elements | 243.2 | 127.5 | 1.91× faster |
| operator.divmod | 3 elements | 576.8 | 302.0 | 1.91× faster |
| frombuffer.writable | 1,024 elements | 187.5 | 98.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| logical not | 1,024 elements | 674.8 | 352.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Array method: astype | 3 elements | 230.5 | 119.8 | 1.92× faster |
| random.uniform | 1,024 elements | 4,904.5 | 2,548.5 | 1.92× faster |
| arctan | 3 elements | 242.5 | 126.0 | 1.92× faster |
| right shift | 3 elements | 243.3 | 126.3 | 1.93× faster |
| hypot | 3 elements | 246.1 | 127.6 | 1.93× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: negative | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| log | 3 elements | 239.0 | 123.5 | 1.94× faster |
| maximum | 1,024 elements | 433.2 | 223.6 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 340.0 | 1.94× faster |
| Output reuse: tan | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| add | 1,024 elements | 428.5 | 219.8 | 1.95× faster |
| logical or | 3 elements | 259.5 | 133.1 | 1.95× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| exp | 3 elements | 241.0 | 123.0 | 1.96× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,350.0 | 6,300.0 | 1.96× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,200.0 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 260.0 | 1.96× faster |
| Array method: max | 1,024 elements | 462.5 | 235.4 | 1.96× faster |
| Output reuse: power | 8 × 3, float64 | 570.0 | 290.0 | 1.97× faster |
| Output reuse: positive | 8 × 3, float64 | 295.0 | 150.0 | 1.97× faster |
| log2 | 3 elements | 241.5 | 122.5 | 1.97× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 5,130.0 | 1.97× faster |
| expm1 | 1,024 elements | 3,837.0 | 1,944.5 | 1.97× faster |
| log1p | 1,024 elements | 5,000.0 | 2,532.5 | 1.97× faster |
| bitwise or | 3 elements | 254.3 | 128.7 | 1.98× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 2,950.0 | 1.98× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 381.5 | 193.0 | 1.98× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 450.0 | 1.98× faster |
| integer floor divide | 3 elements, int64 | 243.6 | 123.0 | 1.98× faster |
| Array method: astype | 1,024 elements | 450.5 | 226.9 | 1.99× faster |
| bitwise xor | 3 elements | 243.4 | 122.4 | 1.99× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 875.0 | 440.0 | 1.99× faster |
| integer less | 3 elements, int64 | 253.4 | 127.4 | 1.99× faster |
| integer operator.subtract | 3 elements, int64 | 267.0 | 134.1 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 235.5 | 118.0 | 2.00× faster |
| Array method: min | 1,024 elements | 474.6 | 237.4 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 999.9 | 500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,620.0 | 810.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 3 elements | 600.0 | 300.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,260.0 | 1,130.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: vecdot | 8 × 3, float64 | 580.0 | 290.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 320.0 | 160.0 | 2.00× faster |
| trunc | 1,024 elements | 429.5 | 214.5 | 2.00× faster |
| integer less equal | 3 elements, int64 | 241.3 | 120.4 | 2.00× faster |
| sin | 3 elements | 220.2 | 109.8 | 2.01× faster |
| integer operator.add | 3 elements, int64 | 263.6 | 131.3 | 2.01× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 50,374.0 | 25,088.5 | 2.01× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,258.0 | 1,622.5 | 2.01× faster |
| minimum | 1,024 elements | 444.6 | 221.2 | 2.01× faster |
| integer equal | 3 elements, int64 | 254.9 | 126.8 | 2.01× faster |
| integer not equal | 3 elements, int64 | 241.9 | 120.3 | 2.01× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,510.0 | 750.0 | 2.01× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,277.5 | 1,129.0 | 2.02× faster |
| invert | 3 elements | 216.9 | 107.5 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,800.0 | 2.02× faster |
| integer operator.negative | 1,024 elements, int64 | 385.2 | 190.7 | 2.02× faster |
| sign | 1,024 elements | 702.6 | 347.0 | 2.02× faster |
| bitwise and | 3 elements | 254.6 | 125.5 | 2.03× faster |
| integer negative | 1,024 elements, int64 | 389.5 | 191.8 | 2.03× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 935.0 | 460.0 | 2.03× faster |
| integer greater equal | 3 elements, int64 | 248.5 | 122.2 | 2.03× faster |
| fmax | 1,024 elements | 492.5 | 242.0 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 4,128.2 | 2,020.6 | 2.04× faster |
| integer greater | 3 elements, int64 | 246.0 | 120.4 | 2.04× faster |
| operator.right shift | 3 elements | 266.9 | 130.6 | 2.04× faster |
| fmin | 1,024 elements | 487.5 | 238.5 | 2.04× faster |
| integer maximum | 3 elements, int64 | 239.4 | 117.1 | 2.04× faster |
| floor | 1,024 elements | 362.0 | 176.7 | 2.05× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| integer operator.multiply | 3 elements, int64 | 264.3 | 128.9 | 2.05× faster |
| Output reuse: cos | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 180.0 | 2.06× faster |
| integer minimum | 3 elements, int64 | 239.4 | 116.4 | 2.06× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 350.0 | 2.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 510.0 | 2.06× faster |
| integer remainder | 3 elements, int64 | 240.1 | 116.4 | 2.06× faster |
| maximum | 3 elements | 249.4 | 120.9 | 2.06× faster |
| signbit | 3 elements | 237.5 | 115.0 | 2.07× faster |
| tan | 3 elements | 220.6 | 106.8 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| column stack | 1,024 elements | 1,733.0 | 836.5 | 2.07× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,450.0 | 2.07× faster |
| empty like | 1,024 elements | 235.5 | 113.5 | 2.07× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 400.0 | 2.08× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 400.0 | 2.08× faster |
| abs | 1,024 elements | 374.8 | 180.5 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| square | 1,024 elements | 425.0 | 204.5 | 2.08× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 510.0 | 2.08× faster |
| Output reuse: arccos | 8 × 3, float64 | 395.0 | 190.0 | 2.08× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.0 | 128.4 | 2.08× faster |
| copy | 1,024 elements | 482.5 | 232.0 | 2.08× faster |
| copy | 3 elements | 306.0 | 147.0 | 2.08× faster |
| cos | 3 elements | 232.2 | 111.5 | 2.08× faster |
| square | 3 elements | 238.5 | 114.5 | 2.08× faster |
| bitwise invert | 3 elements | 214.8 | 103.1 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,150.5 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,150.0 | 2.09× faster |
| equal | 3 elements | 247.1 | 118.4 | 2.09× faster |
| absolute | 1,024 elements | 391.5 | 187.3 | 2.09× faster |
| bitwise not | 3 elements | 224.5 | 107.4 | 2.09× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,100.0 | 7,700.0 | 2.09× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 671.5 | 321.0 | 2.09× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 215.0 | 2.09× faster |
| Arguments: transpose axes | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 5,200.0 | 2.10× faster |
| negative | 1,024 elements | 376.3 | 179.5 | 2.10× faster |
| greater | 3 elements | 250.0 | 119.2 | 2.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,476.0 | 703.5 | 2.10× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 2,630.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| isnan | 3 elements | 245.0 | 116.5 | 2.10× faster |
| integer operator.not equal | 3 elements, int64 | 264.7 | 125.7 | 2.11× faster |
| less equal | 3 elements | 249.3 | 118.2 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,400.0 | 2.11× faster |
| minimum | 3 elements | 244.8 | 115.8 | 2.11× faster |
| integer add | 1,024 elements, int64 | 456.0 | 215.7 | 2.11× faster |
| integer operator.power | 3 elements, int64 | 261.7 | 123.7 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 850.0 | 2.12× faster |
| unique: return counts | 512 elements | 7,550.1 | 3,565.0 | 2.12× faster |
| logical and | 3 elements | 265.8 | 125.5 | 2.12× faster |
| isinf | 3 elements | 244.0 | 115.0 | 2.12× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 4,850.0 | 2.12× faster |
| right shift | 1,024 elements | 565.6 | 266.2 | 2.12× faster |
| isfinite | 3 elements | 244.5 | 115.0 | 2.13× faster |
| operator.floordiv | 3 elements | 261.2 | 122.8 | 2.13× faster |
| integer negative | 3 elements, int64 | 215.5 | 101.3 | 2.13× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 390.0 | 2.13× faster |
| 2D vector component-wise division | pre-existing rows | 274.2 | 128.8 | 2.13× faster |
| integer operator.less | 3 elements, int64 | 266.3 | 125.0 | 2.13× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,234.5 | 9,480.0 | 2.13× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 409.5 | 191.5 | 2.14× faster |
| integer abs | 3 elements, int64 | 213.6 | 99.8 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: sinh | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 413.0 | 192.0 | 2.15× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 411.0 | 191.0 | 2.15× faster |
| isclose | 128 × 128, strided int64, broadcast column | 46,481.0 | 21,595.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| not equal | 3 elements | 255.6 | 118.5 | 2.16× faster |
| integer absolute | 3 elements, int64 | 212.4 | 98.4 | 2.16× faster |
| integer mod | 3 elements, int64 | 252.9 | 117.1 | 2.16× faster |
| 3D vector component-wise division | pre-existing rows | 277.0 | 128.2 | 2.16× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,060.0 | 1,414.5 | 2.16× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 488.0 | 225.5 | 2.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| rint | 1,024 elements | 423.0 | 195.0 | 2.17× faster |
| isscalar | 3 elements | 531.5 | 245.0 | 2.17× faster |
| greater equal | 3 elements | 256.9 | 118.4 | 2.17× faster |
| arccos | 3 elements | 231.1 | 106.5 | 2.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 216.8 | 99.9 | 2.17× faster |
| left shift | 1,024 elements | 514.9 | 237.0 | 2.17× faster |
| squared length | 16,384 values, packed bool | 818.0 | 376.5 | 2.17× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 230.0 | 2.17× faster |
| fmin.different | 1,024 elements | 457.0 | 210.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 4,800.0 | 2.19× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,210.0 | 1,010.0 | 2.19× faster |
| sqrt | 3 elements | 210.8 | 96.3 | 2.19× faster |
| less | 3 elements | 261.6 | 119.1 | 2.20× faster |
| absolute | 3 elements | 218.6 | 99.4 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,400.0 | 2.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,750.0 | 1,700.0 | 2.21× faster |
| signbit | 1,024 elements | 360.0 | 163.0 | 2.21× faster |
| isscalar | 1,024 elements | 540.0 | 244.5 | 2.21× faster |
| integer absolute | 1,024 elements, int64 | 437.6 | 198.1 | 2.21× faster |
| Output reuse: subtract | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| rint | 3 elements | 245.5 | 111.0 | 2.21× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.0 | 122.0 | 2.21× faster |
| operator.xor | 3 elements | 268.1 | 121.1 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,300.0 | 5,100.0 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,300.0 | 5,100.0 | 2.22× faster |
| isfinite | 1,024 elements | 379.0 | 171.0 | 2.22× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,030.0 | 4,970.0 | 2.22× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 378.5 | 170.5 | 2.22× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| Arguments: astype dtype | 512 × 3, float64 | 600.0 | 270.0 | 2.22× faster |
| size | 1,024 elements | 198.0 | 89.0 | 2.22× faster |
| integer operator.less equal | 3 elements, int64 | 264.6 | 118.8 | 2.23× faster |
| integer positive | 1,024 elements, int64 | 441.7 | 198.1 | 2.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,285.0 | 1,023.5 | 2.23× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,005.0 | 450.0 | 2.23× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 2,780.0 | 2.23× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,734.0 | 7,043.0 | 2.23× faster |
| integer operator.greater | 3 elements, int64 | 265.0 | 118.4 | 2.24× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,900.0 | 2.24× faster |
| operator.left shift | 3 elements | 283.7 | 126.5 | 2.24× faster |
| nanmax | 1,024 elements, finite/NaN | 1,861.5 | 830.0 | 2.24× faster |
| negative | 3 elements | 219.1 | 97.6 | 2.24× faster |
| sign | 3 elements | 232.7 | 103.5 | 2.25× faster |
| positive | 3 elements | 217.5 | 96.7 | 2.25× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| integer floor divide | 1,024 elements, int64 | 1,180.1 | 524.4 | 2.25× faster |
| arcsin | 1,024 elements | 4,133.5 | 1,836.5 | 2.25× faster |
| column stack | 3 elements | 1,138.0 | 505.0 | 2.25× faster |
| integer positive | 3 elements, int64 | 217.6 | 96.5 | 2.25× faster |
| abs | 3 elements | 218.5 | 96.7 | 2.26× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 2,850.0 | 2.26× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.0 | 1,700.0 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 4,900.0 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 4,900.0 | 2.27× faster |
| 2D vector absolute value | pre-existing rows | 216.5 | 95.5 | 2.27× faster |
| integer operator.remainder | 3 elements, int64 | 260.4 | 114.7 | 2.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,900.0 | 2.27× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,590.0 | 700.0 | 2.27× faster |
| pow | 1,024 elements | 6,815.4 | 2,993.9 | 2.28× faster |
| 3D vector absolute value | pre-existing rows | 228.1 | 100.2 | 2.28× faster |
| operator.left shift | 1,024 elements | 534.4 | 234.2 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 4,600.0 | 2.28× faster |
| Array method: max | 3 elements | 360.3 | 157.7 | 2.28× faster |
| nanmin | 1,024 elements, finite/NaN | 1,875.0 | 819.5 | 2.29× faster |
| Output reuse: add | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 14,752.5 | 6,432.0 | 2.29× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 14,734.0 | 6,421.5 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,400.0 | 2.30× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| copysign | 1,024 elements | 733.5 | 318.5 | 2.30× faster |
| size | 3 elements | 205.0 | 89.0 | 2.30× faster |
| bitwise not | 1,024 elements | 440.5 | 191.2 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,250.0 | 2.31× faster |
| arange | 3 elements | 273.2 | 118.4 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 531.5 | 230.0 | 2.31× faster |
| atleast 1d | 3 elements | 207.0 | 89.5 | 2.31× faster |
| atleast 1d | 1,024 elements | 206.0 | 89.0 | 2.31× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| logical not | 3 elements | 233.6 | 100.8 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,250.0 | 2.32× faster |
| integer operator.positive | 3 elements, int64 | 230.8 | 99.1 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.5 | 8,700.0 | 2.33× faster |
| integer operator.invert | 3 elements, int64 | 230.6 | 98.7 | 2.34× faster |
| integer operator.negative | 3 elements, int64 | 241.5 | 103.3 | 2.34× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,520.0 | 650.0 | 2.34× faster |
| integer operator.greater equal | 3 elements, int64 | 278.3 | 119.0 | 2.34× faster |
| copysign | 3 elements | 258.5 | 110.5 | 2.34× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 260.0 | 2.35× faster |
| atleast 2d | 3 elements | 382.5 | 163.0 | 2.35× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,840.0 | 1,210.0 | 2.35× faster |
| arccos | 1,024 elements | 4,296.9 | 1,830.7 | 2.35× faster |
| integer operator.equal | 3 elements, int64 | 278.9 | 118.8 | 2.35× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 340.0 | 2.35× faster |
| fmax | 3 elements | 269.5 | 114.5 | 2.35× faster |
| atleast 2d | 1,024 elements | 385.0 | 163.5 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,200.0 | 2.36× faster |
| integer operator.add | 1,024 elements, int64 | 508.7 | 215.3 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 730.0 | 307.5 | 2.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 950.0 | 400.0 | 2.38× faster |
| floor | 3 elements | 222.4 | 93.6 | 2.38× faster |
| operator.right shift | 1,024 elements | 599.5 | 252.2 | 2.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,900.0 | 2.38× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,050.0 | 2.38× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,575.0 | 3,178.5 | 2.38× faster |
| operator.divmod | 1,024 elements | 1,897.5 | 795.9 | 2.38× faster |
| power | 1,024 elements | 6,845.3 | 2,869.8 | 2.39× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,267.0 | 1,369.0 | 2.39× faster |
| bitwise invert | 1,024 elements | 439.0 | 183.8 | 2.39× faster |
| fmin | 3 elements | 269.0 | 112.5 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 5,100.0 | 2.39× faster |
| invert | 1,024 elements | 453.6 | 189.2 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 999.9 | 2.40× faster |
| integer divmod | 1,024 elements, int64 | 1,896.9 | 790.1 | 2.40× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 896.0 | 373.0 | 2.40× faster |
| divmod | 1,024 elements | 5,209.3 | 2,165.8 | 2.41× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,800.0 | 4,900.0 | 2.41× faster |
| result type | 3 elements | 165.3 | 68.6 | 2.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 5,100.0 | 2.41× faster |
| result type | 1,024 elements | 165.5 | 68.6 | 2.41× faster |
| vstack | 1,024 elements | 1,683.0 | 697.0 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,160.0 | 480.0 | 2.42× faster |
| bincount | 3 elements | 251.5 | 104.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 4,500.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,500.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 4,000.0 | 2.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 4,900.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,150.0 | 5,000.0 | 2.43× faster |
| unravel index | 3 elements | 519.0 | 213.5 | 2.43× faster |
| Array method: min | 3 elements | 383.5 | 157.5 | 2.43× faster |
| reshape | 1,024 elements | 519.0 | 213.0 | 2.44× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,000.0 | 410.0 | 2.44× faster |
| add | 3 elements | 245.3 | 100.5 | 2.44× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 2D vector unary plus | pre-existing rows | 232.3 | 95.0 | 2.45× faster |
| integer abs | 1,024 elements, int64 | 463.8 | 189.6 | 2.45× faster |
| integer operator.positive | 1,024 elements, int64 | 451.9 | 184.7 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.0 | 1,000.0 | 2.45× faster |
| integer operator.absolute | 3 elements, int64 | 235.0 | 95.9 | 2.45× faster |
| searchsorted | 1,024 elements | 9,263.5 | 3,764.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 444.5 | 180.5 | 2.46× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,060.0 | 430.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 4,500.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,500.0 | 2.47× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 320.0 | 2.47× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,250.5 | 8,200.0 | 2.47× faster |
| diag | 32 elements | 951.5 | 385.0 | 2.47× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,946.0 | 4,429.0 | 2.47× faster |
| operator.floordiv | 1,024 elements | 1,211.6 | 490.2 | 2.47× faster |
| integer operator.absolute | 1,024 elements, int64 | 477.1 | 193.0 | 2.47× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,360.0 | 550.0 | 2.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,050.0 | 2.48× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,660.0 | 670.0 | 2.48× faster |
| ceil | 3 elements | 227.7 | 91.9 | 2.48× faster |
| Output reuse: log | 512 × 3, float64 | 5,290.0 | 2,135.0 | 2.48× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,130.0 | 2.48× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 766.0 | 308.5 | 2.48× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,120.0 | 2,855.0 | 2.49× faster |
| frombuffer | 3 elements | 221.0 | 88.5 | 2.50× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,059.5 | 4,426.0 | 2.50× faster |
| 3D vector unary plus | pre-existing rows | 236.4 | 94.6 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 999.9 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 999.9 | 400.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,000.0 | 2,800.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,340.0 | 2.50× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,701.5 | 5,867.5 | 2.51× faster |
| frombuffer | 1,024 elements | 221.0 | 88.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,900.0 | 2.51× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,575.0 | 1,420.0 | 2.52× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,050.0 | 2.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,400.0 | 4,500.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 3,900.0 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,820.0 | 1,100.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,900.0 | 2.56× faster |
| around.decimals | 1,024 elements | 2,184.0 | 851.5 | 2.56× faster |
| 2D vector negation | pre-existing rows | 236.1 | 92.0 | 2.57× faster |
| power | 3 elements | 271.3 | 105.7 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,450.0 | 4,850.0 | 2.57× faster |
| bool | scalar 3 | 182.5 | 71.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.0 | 490.0 | 2.57× faster |
| array equiv | 1,024 elements | 1,292.5 | 502.5 | 2.57× faster |
| around.decimals | 3 elements | 1,572.0 | 611.0 | 2.57× faster |
| 3D vector negation | pre-existing rows | 237.6 | 92.3 | 2.57× faster |
| where(condition): 1d | 512 elements | 1,135.0 | 440.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,900.0 | 5,000.0 | 2.58× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,300.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| full | 1,024 elements | 727.5 | 281.5 | 2.58× faster |
| pow | 3 elements | 272.4 | 105.4 | 2.58× faster |
| subtract | 3 elements | 254.4 | 98.4 | 2.59× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 290.0 | 2.59× faster |
| diagonal | 1 × 3 | 521.5 | 201.5 | 2.59× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 4,400.0 | 2.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 880.0 | 2.59× faster |
| unravel index | 1,024 elements | 1,862.5 | 718.5 | 2.59× faster |
| shape | 1,024 elements | 181.5 | 70.0 | 2.59× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,090.0 | 420.0 | 2.60× faster |
| multiply | 3 elements | 256.0 | 98.6 | 2.60× faster |
| reshape | 3 elements | 503.0 | 193.5 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,750.0 | 2.60× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,120.0 | 430.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| bool | scalar 1,024 | 185.5 | 71.0 | 2.61× faster |
| round.decimals | 1,024 elements | 2,218.5 | 848.5 | 2.61× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 285.0 | 109.0 | 2.61× faster |
| log | 1,024 elements | 3,626.0 | 1,386.5 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| where(condition): 2d | 512 × 2 | 4,110.0 | 1,570.1 | 2.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 900.0 | 2.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 690.0 | 2.62× faster |
| round.decimals | 3 elements | 1,638.5 | 624.5 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| integer operator.invert | 1,024 elements, int64 | 463.7 | 176.6 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,650.0 | 4,800.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,774.0 | 7,121.0 | 2.64× faster |
| shape | 3 elements | 182.0 | 69.0 | 2.64× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 5,118.5 | 1,940.5 | 2.64× faster |
| vstack | 3 elements | 1,298.0 | 492.0 | 2.64× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,836.5 | 6,002.0 | 2.64× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,840.0 | 2,970.0 | 2.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,250.0 | 2.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| log2 | 1,024 elements | 3,674.0 | 1,387.0 | 2.65× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 690.0 | 2.65× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,130.0 | 425.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 450.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| diagonal | 32 × 32 | 535.5 | 200.5 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,060.0 | 6,380.0 | 2.67× faster |
| ones | 1,024 elements | 773.0 | 289.0 | 2.67× faster |
| sinh | 1,024 elements | 6,450.0 | 2,405.0 | 2.68× faster |
| logical xor | 1,024 elements | 853.7 | 318.2 | 2.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| nonzero | 3 elements | 437.5 | 162.5 | 2.69× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 103,789.0 | 38,525.0 | 2.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 850.0 | 2.69× faster |
| Array method: prod | 3 elements | 465.0 | 172.5 | 2.70× faster |
| array equal | 1,024 elements | 1,114.5 | 413.0 | 2.70× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,970.0 | 730.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,150.0 | 4,500.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,260.0 | 465.0 | 2.71× faster |
| transpose | 16 × 64 | 309.0 | 114.0 | 2.71× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,237.5 | 456.5 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 699.9 | 2.71× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 880.1 | 2.72× faster |
| diag | 3 elements | 776.0 | 285.5 | 2.72× faster |
| Output reuse: greater | 8 × 3, float64 | 435.0 | 160.0 | 2.72× faster |
| transpose | 1 × 3 | 310.0 | 114.0 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,149.5 | 4,100.0 | 2.72× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,250.0 | 2.72× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 345.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,650.0 | 2.73× faster |
| normalize | 1,024 elements | 1,843.9 | 675.4 | 2.73× faster |
| sin out | 512 elements | 2,240.0 | 820.0 | 2.73× faster |
| divmod | 3 elements | 541.0 | 198.0 | 2.73× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 300.0 | 2.73× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,200.0 | 1,900.0 | 2.74× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,291.5 | 835.0 | 2.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| arctan2 | 1,024 elements | 8,464.0 | 3,072.7 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,000.0 | 4,350.0 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,150.0 | 4,400.0 | 2.76× faster |
| eye | 32 × 32 | 1,017.5 | 367.5 | 2.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,400.0 | 2.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,000.0 | 2.78× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D vector addition | pre-existing rows | 263.7 | 94.6 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,350.0 | 1,200.0 | 2.79× faster |
| 3D vector addition | pre-existing rows | 265.8 | 95.1 | 2.79× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 17,029.0 | 6,089.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| Arguments: unique equal nan | 512 elements | 7,310.0 | 2,610.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 4,450.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 750.0 | 2.81× faster |
| Output reuse: sum | 512 × 3, float64 | 4,840.0 | 1,720.0 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 850.0 | 2.82× faster |
| outer | 1,024 elements | 6,437.5 | 2,278.5 | 2.83× faster |
| array equiv | 3 elements | 1,034.5 | 366.0 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,600.0 | 4,100.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| Output reuse: stack | 8 × 3, float64 | 1,675.0 | 590.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,550.0 | 4,400.0 | 2.85× faster |
| stack | 1,024 elements | 1,776.8 | 622.5 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 5,500.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,050.0 | 2.86× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,337.8 | 467.3 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 4,400.0 | 2.86× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,155.0 | 1,450.0 | 2.87× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 820.0 | 2.87× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 5,700.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| count nonzero | 3 elements | 235.5 | 81.5 | 2.89× faster |
| full like | 1,024 elements | 868.0 | 300.0 | 2.89× faster |
| Array method: any | 3 elements | 744.5 | 257.0 | 2.90× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 390.0 | 134.5 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,200.0 | 2.92× faster |
| flip | 1,024 elements | 347.5 | 119.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| fmin.different | 3 elements | 240.0 | 82.0 | 2.93× faster |
| 3D vector subtraction | pre-existing rows | 264.7 | 90.1 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| 2D vector subtraction | pre-existing rows | 264.2 | 89.7 | 2.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| sort | 3 elements, non-monotonic | 577.0 | 195.5 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| eye | 2 × 2 | 806.0 | 272.0 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,150.0 | 1,400.0 | 2.96× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 280.0 | 2.96× faster |
| all | 1,024 elements | 1,327.3 | 446.9 | 2.97× faster |
| flip | 3 elements | 353.5 | 119.0 | 2.97× faster |
| integer operator.power | 1,024 elements, int64 | 1,514.0 | 509.5 | 2.97× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,600.0 | 2.97× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,668.5 | 558.0 | 2.99× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,000.0 | 5,350.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 400.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 170.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 999.9 | 3.00× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 14,558.5 | 4,852.0 | 3.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,925.0 | 640.0 | 3.01× faster |
| Output reuse: std | 512 × 3, float64 | 14,775.0 | 4,910.0 | 3.01× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 14,581.5 | 4,843.0 | 3.01× faster |
| frombuffer.offset | 3 elements | 405.5 | 134.5 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 5,000.0 | 3.02× faster |
| Array protocol: iter | 3 int64 elements | 449.5 | 148.8 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,350.0 | 2,100.0 | 3.02× faster |
| Array method: sum | 1,024 elements | 504.5 | 166.8 | 3.02× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 165.0 | 3.03× faster |
| arange | 1,024 elements | 622.8 | 205.5 | 3.03× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,250.0 | 1,400.0 | 3.04× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 260.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 900.0 | 3.06× faster |
| intp | scalar 1,024 | 214.0 | 70.0 | 3.06× faster |
| squeeze | 1 × 3 | 231.0 | 75.5 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 4,900.0 | 3.06× faster |
| trace | 32 × 32 | 819.5 | 267.5 | 3.06× faster |
| integer pow | 1,024 elements, int64 | 1,489.8 | 486.0 | 3.07× faster |
| frombuffer.offset | 1,024 elements | 413.0 | 134.5 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,100.0 | 3.07× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 140.0 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 4,850.0 | 3.07× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,120.0 | 690.0 | 3.07× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 270.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 650.0 | 3.08× faster |
| interp.periodic | 1,024 elements | 24,916.5 | 8,082.5 | 3.08× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,500.0 | 3.09× faster |
| Arguments: index range | 8 × 3, float64 | 1,420.0 | 460.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,020.0 | 330.0 | 3.09× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 165.0 | 3.09× faster |
| intp | scalar 3 | 218.0 | 70.5 | 3.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 3,600.0 | 3.10× faster |
| int64 | scalar 1,024 | 218.5 | 70.5 | 3.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,350.0 | 3.11× faster |
| trace | 1 × 3 | 801.5 | 258.0 | 3.11× faster |
| 3D vector component-wise multiplication | pre-existing rows | 281.2 | 90.5 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: interp period | 512 elements | 9,500.0 | 3,050.0 | 3.11× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,264.0 | 1,047.0 | 3.12× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,810.0 | 4,750.0 | 3.12× faster |
| Output reuse: clip | 8 × 3, float64 | 1,500.0 | 480.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Arguments: std correction | 512 × 3, float64 | 14,785.0 | 4,730.0 | 3.13× faster |
| int64 | scalar 3 | 219.0 | 70.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| fliplr | 3 elements | 272.5 | 87.0 | 3.13× faster |
| array equal | 3 elements | 860.0 | 274.5 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| integer remainder | 1,024 elements, int64 | 1,622.7 | 517.0 | 3.14× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,950.0 | 4,760.0 | 3.14× faster |
| 2D vector component-wise multiplication | pre-existing rows | 283.1 | 90.1 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 650.0 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 4,850.0 | 3.15× faster |
| ix  | 1,024 elements | 1,699.7 | 537.3 | 3.16× faster |
| integer power | 1,024 elements, int64 | 1,578.1 | 498.6 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,070.0 | 2,220.0 | 3.18× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.1 | 700.0 | 3.19× faster |
| positive | 1,024 elements | 598.9 | 187.8 | 3.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,575.0 | 2,360.0 | 3.21× faster |
| count nonzero | 1,024 elements | 532.0 | 165.5 | 3.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 50,909.5 | 15,797.5 | 3.22× faster |
| Array protocol: repr | 1,024 int64 elements | 17,497.1 | 5,428.3 | 3.22× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 750.0 | 3.23× faster |
| random.randint | 1,024 elements | 8,939.5 | 2,770.0 | 3.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 4,800.0 | 3.23× faster |
| vecdot | 3 elements | 408.5 | 126.5 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 600.0 | 3.23× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,230.0 | 380.0 | 3.24× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,050.0 | 3.24× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 670.0 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,550.0 | 4,800.0 | 3.24× faster |
| linspace: dtype=float64 | 512 samples | 3,240.0 | 1,000.0 | 3.24× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 250.0 | 3.24× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,450.0 | 3.24× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 2,200.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| matmul | 3 elements | 461.0 | 141.0 | 3.27× faster |
| stack | 3 elements | 1,395.9 | 426.6 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,068.0 | 631.5 | 3.27× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,775.0 | 540.0 | 3.29× faster |
| isneginf | 1,024 elements | 1,153.0 | 350.5 | 3.29× faster |
| broadcast arrays | 3 elements | 919.5 | 279.5 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,250.0 | 680.0 | 3.31× faster |
| fliplr | 1,024 elements | 290.0 | 87.5 | 3.31× faster |
| broadcast arrays | 1,024 elements | 925.5 | 279.0 | 3.32× faster |
| integer mod | 1,024 elements, int64 | 1,616.1 | 486.0 | 3.33× faster |
| squared length | 128 values, stepped bool | 223.0 | 67.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 493.5 | 148.0 | 3.33× faster |
| ix  | 3 elements | 1,652.1 | 494.3 | 3.34× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,155.1 | 640.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 508.0 | 150.8 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,413.4 | 1,305.9 | 3.38× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,323.0 | 3,348.5 | 3.38× faster |
| diff | 1,024 elements | 1,593.0 | 471.0 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 650.0 | 3.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 900.0 | 3.39× faster |
| Array method: prod | 1,024 elements | 1,712.0 | 505.0 | 3.39× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,654.7 | 487.3 | 3.40× faster |
| Array method: sum | 3 elements | 354.4 | 104.3 | 3.40× faster |
| remainder | 1,024 elements | 4,931.3 | 1,451.0 | 3.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 1,470.0 | 3.40× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 290.0 | 3.41× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 530.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D vector addition | indexed row, tuple as left operand | 509.1 | 148.8 | 3.42× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,095.0 | 320.0 | 3.42× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 507.6 | 148.3 | 3.42× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,334.0 | 3,310.0 | 3.42× faster |
| flatnonzero | 3 elements | 794.5 | 231.0 | 3.44× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| argmax | 1,024 elements | 1,064.0 | 309.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,550.0 | 1,900.0 | 3.45× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 290.0 | 3.45× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 350.0 | 3.46× faster |
| Array method: any | 1,024 elements | 899.0 | 260.0 | 3.46× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 514.8 | 148.8 | 3.46× faster |
| integer true divide | 3 elements, int64 | 508.1 | 146.6 | 3.47× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 750.0 | 3.47× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 551.3 | 158.8 | 3.47× faster |
| Arguments: full like shape | 8 × 3, float64 | 870.0 | 250.0 | 3.48× faster |
| rollaxis | 1 × 3 | 503.5 | 144.5 | 3.48× faster |
| 3D vector addition | indexed row, tuple as left operand | 522.1 | 149.8 | 3.49× faster |
| identity | 32 × 32 | 1,378.0 | 395.0 | 3.49× faster |
| moveaxis | 1 × 3 | 2,039.5 | 584.5 | 3.49× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 528.0 | 150.9 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 599.9 | 3.50× faster |
| where | 3 elements | 492.2 | 140.6 | 3.50× faster |
| log10 | 1,024 elements | 5,282.5 | 1,507.0 | 3.51× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 545.1 | 155.5 | 3.51× faster |
| diff | 3 elements | 1,365.0 | 389.0 | 3.51× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 521.9 | 148.7 | 3.51× faster |
| meshgrid | two 32-element vectors | 7,949.0 | 2,261.0 | 3.52× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 4,991.5 | 1,419.5 | 3.52× faster |
| moveaxis | 16 × 64 | 2,054.0 | 583.5 | 3.52× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 515.0 | 146.1 | 3.52× faster |
| 2D vector addition | indexed row, tuple as right operand | 524.7 | 148.5 | 3.53× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 531.4 | 150.0 | 3.54× faster |
| Arguments: fromiter count | 512 Python integers | 6,945.0 | 1,960.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 1,000.0 | 3.55× faster |
| count nonzero | 128 values, packed bool | 193.5 | 54.5 | 3.55× faster |
| mod | 1,024 elements | 4,940.8 | 1,390.6 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| take | 1,024 elements | 1,448.5 | 407.0 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 520.5 | 145.9 | 3.57× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,530.0 | 1,550.0 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| 2D vector subtraction | existing row, tuple as left operand | 427.6 | 119.5 | 3.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 950.0 | 3.58× faster |
| Output reuse: round | 512 × 3, float64 | 1,005.0 | 280.0 | 3.59× faster |
| random.rand | 3 elements | 460.0 | 128.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 776.5 | 215.0 | 3.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,300.0 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 800.0 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| integer divide | 3 elements, int64 | 537.6 | 147.8 | 3.64× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,110.0 | 580.0 | 3.64× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,710.0 | 470.0 | 3.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,990.0 | 2,470.0 | 3.64× faster |
| 2D vector subtraction | existing row, tuple as right operand | 430.5 | 118.2 | 3.64× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 460.0 | 3.65× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,790.0 | 490.0 | 3.65× faster |
| squared distance | 1,024 elements | 1,259.4 | 344.2 | 3.66× faster |
| 3D vector addition | indexed row, tuple as right operand | 542.5 | 148.2 | 3.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| Arguments: searchsorted right | 8 elements | 735.0 | 200.0 | 3.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,050.0 | 1,100.0 | 3.68× faster |
| Output reuse: argmax | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 600.0 | 3.68× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 830.0 | 3.69× faster |
| Array method: all | 3 elements | 611.5 | 165.7 | 3.69× faster |
| squared length | 128 values, packed bool | 196.0 | 53.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D vector addition | existing row, tuple as left operand | 427.8 | 115.4 | 3.71× faster |
| linspace: dtype=bool | 512 samples | 3,560.1 | 960.0 | 3.71× faster |
| identity | 2 × 2 | 1,105.5 | 298.0 | 3.71× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 210.0 | 3.71× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 555.3 | 149.3 | 3.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 424.3 | 113.8 | 3.73× faster |
| ones like | 1,024 elements | 1,060.0 | 284.0 | 3.73× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 881.0 | 236.0 | 3.73× faster |
| 2D vector addition | existing row, tuple as right operand | 443.4 | 118.6 | 3.74× faster |
| linspace: dtype=int64 | 512 samples | 3,970.0 | 1,060.0 | 3.75× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,600.5 | 1,227.5 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 600.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: argmin | 8 × 3, float64 | 825.0 | 220.0 | 3.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.5 | 800.0 | 3.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,250.0 | 3.76× faster |
| linalg.norm | 1,024 elements | 1,259.4 | 334.8 | 3.76× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 176,757.5 | 46,929.0 | 3.77× faster |
| 3D vector addition | existing row, tuple as right operand | 445.6 | 118.1 | 3.77× faster |
| where | 1,024 elements | 1,069.1 | 283.3 | 3.77× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 429.7 | 113.8 | 3.78× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 450.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| ravel multi index | 3 elements | 640.5 | 169.5 | 3.78× faster |
| broadcast shapes | 1,024 elements | 879.5 | 232.5 | 3.78× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 430.9 | 113.7 | 3.79× faster |
| 3D vector subtraction | existing row, tuple as right operand | 447.8 | 118.1 | 3.79× faster |
| fromiter | 1,024 elements | 13,447.0 | 3,545.0 | 3.79× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,316.0 | 5,880.5 | 3.79× faster |
| hstack | 1,024 elements | 1,334.7 | 351.4 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,050.0 | 800.0 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 550.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| in-place mod | 1,024 elements | 2,100.0 | 550.0 | 3.82× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 177,185.0 | 46,357.5 | 3.82× faster |
| radians | 1,024 elements | 1,189.7 | 310.8 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| integer operator.true divide | 3 elements, int64 | 528.5 | 137.8 | 3.84× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,720.0 | 1,230.0 | 3.84× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 440.0 | 3.84× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,955.0 | 1,810.0 | 3.84× faster |
| integer operator.matmul | 3 elements, int64 | 482.1 | 125.2 | 3.85× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,501.0 | 5,839.0 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 810.0 | 210.0 | 3.86× faster |
| broadcast shapes | 3 elements | 893.5 | 231.5 | 3.86× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,740.0 | 450.0 | 3.87× faster |
| rollaxis | 16 × 64 | 499.0 | 129.0 | 3.87× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 440.6 | 113.8 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 800.0 | 3.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| deg2rad | 1,024 elements | 1,244.8 | 320.9 | 3.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 850.0 | 3.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,216.9 | 313.2 | 3.89× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,034.0 | 6,696.5 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 950.0 | 3.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 950.0 | 3.89× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,100.0 | 3.91× faster |
| Output reuse: var | 512 × 3, float64 | 14,315.0 | 3,655.0 | 3.92× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 443.0 | 113.0 | 3.92× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 443.1 | 113.0 | 3.92× faster |
| matmul | 1,024 elements | 888.2 | 226.1 | 3.93× faster |
| 3D vector addition | existing row, tuple as left operand | 469.4 | 118.9 | 3.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,950.0 | 1,000.0 | 3.95× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,126.0 | 3,069.5 | 3.95× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,550.0 | 1,400.0 | 3.96× faster |
| 3D vector subtraction | existing row, tuple as left operand | 448.3 | 112.9 | 3.97× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 445.5 | 112.1 | 3.97× faster |
| rad2deg | 1,024 elements | 1,181.9 | 297.3 | 3.98× faster |
| integer divide | 1,024 elements, int64 | 1,206.6 | 303.0 | 3.98× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 16,917.0 | 4,247.0 | 3.98× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 873.0 | 218.5 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,680.0 | 420.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,010.0 | 1,250.0 | 4.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 446.7 | 111.3 | 4.01× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,490.0 | 370.0 | 4.03× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,040.0 | 1,250.0 | 4.03× faster |
| Arguments: var correction | 512 × 3, float64 | 14,270.0 | 3,530.0 | 4.04× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,580.0 | 885.0 | 4.05× faster |
| degrees | 1,024 elements | 1,180.2 | 291.5 | 4.05× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,270.0 | 560.0 | 4.05× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,502.5 | 3,075.0 | 4.07× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 476.5 | 117.0 | 4.07× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,430.0 | 3,540.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| Output reuse: mean | 512 × 3, float64 | 6,430.0 | 1,570.0 | 4.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,000.0 | 4.10× faster |
| expand dims | 3 elements | 1,172.0 | 285.5 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| repeat | 1,024 elements | 1,879.5 | 457.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| expand dims | 1,024 elements | 1,183.0 | 286.5 | 4.13× faster |
| broadcast to | 3 elements | 1,584.5 | 383.5 | 4.13× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,400.0 | 3,485.0 | 4.13× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,076.5 | 6,294.5 | 4.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,970.0 | 955.0 | 4.16× faster |
| broadcast to | 1,024 elements | 1,592.5 | 383.0 | 4.16× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,250.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,005.0 | 960.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,900.0 | 4.17× faster |
| integer true divide | 1,024 elements, int64 | 1,263.8 | 302.7 | 4.18× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 103,558.5 | 24,800.5 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 2,800.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,000.6 | 5,232.4 | 4.20× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 190.0 | 4.21× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,560.0 | 845.0 | 4.21× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,508.5 | 1,069.5 | 4.22× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.0 | 2,010.0 | 4.23× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,800.0 | 4.25× faster |
| isposinf | 1,024 elements | 1,493.0 | 350.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| ravel multi index | 1,024 elements | 3,780.5 | 882.0 | 4.29× faster |
| linspace: endpoint=False | 512 samples | 2,830.1 | 660.0 | 4.29× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 62,892.5 | 14,648.0 | 4.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 500.0 | 4.30× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,840.1 | 660.0 | 4.30× faster |
| full like | 3 elements | 603.0 | 139.5 | 4.32× faster |
| array split | 1,024 elements | 4,387.5 | 1,015.0 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,393.5 | 3,090.0 | 4.33× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,901.0 | 438.5 | 4.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,650.0 | 1,300.0 | 4.35× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,300.0 | 4.35× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,915.0 | 440.0 | 4.35× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,480.0 | 340.0 | 4.35× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,050.0 | 470.0 | 4.36× faster |
| zeros like: dtype=int | 8 elements | 830.0 | 190.0 | 4.37× faster |
| around | 1,024 elements | 914.5 | 209.0 | 4.38× faster |
| cumsum | 1,024 elements | 4,458.5 | 1,015.5 | 4.39× faster |
| repeat | 3 elements | 623.5 | 142.0 | 4.39× faster |
| zeros like: dtype=float | 8 elements | 835.0 | 190.0 | 4.39× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 750.0 | 4.40× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 54,426.0 | 12,361.5 | 4.40× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 640.0 | 145.0 | 4.41× faster |
| ptp | 1,024 elements | 1,639.5 | 371.0 | 4.42× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 190.0 | 4.42× faster |
| meshgrid | two 3-element vectors | 7,109.5 | 1,595.0 | 4.46× faster |
| split | 1,024 elements | 4,883.5 | 1,091.0 | 4.48× faster |
| indices | 32 × 32 | 2,423.0 | 541.0 | 4.48× faster |
| interp.unordered | 3 elements | 582.5 | 130.0 | 4.48× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| array split | 3 elements | 3,816.5 | 848.0 | 4.50× faster |
| interp | 3 elements | 568.5 | 126.0 | 4.51× faster |
| Output reuse: take | 512 × 3, float64 | 1,990.0 | 440.0 | 4.52× faster |
| unique: return index | 512 elements | 8,500.0 | 1,870.0 | 4.55× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 550.0 | 4.55× faster |
| operator.matmul | 3 elements | 432.0 | 95.0 | 4.55× faster |
| Array protocol: iter | 1,024 int64 elements | 22,617.1 | 4,962.1 | 4.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 800.0 | 4.56× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| split | 3 elements | 4,332.0 | 939.5 | 4.61× faster |
| Output reuse: stack | 512 × 3, float64 | 4,750.0 | 1,030.0 | 4.61× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,590.0 | 995.0 | 4.61× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,885.0 | 1,490.0 | 4.62× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,496.0 | 2,920.0 | 4.62× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 48,014.0 | 10,388.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,415.1 | 520.0 | 4.64× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,558.5 | 333.0 | 4.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,750.0 | 800.0 | 4.69× faster |
| full | 3 elements | 535.0 | 114.0 | 4.69× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,500.0 | 2,450.0 | 4.69× faster |
| clip | 1,024 elements | 1,688.8 | 358.4 | 4.71× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,154.5 | 5,550.5 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| dot | 3 elements | 346.7 | 73.5 | 4.72× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,290.0 | 485.0 | 4.72× faster |
| Output reuse: prod | 512 × 3, float64 | 4,540.0 | 960.0 | 4.73× faster |
| argwhere | 1,024 elements | 3,491.9 | 736.9 | 4.74× faster |
| round | 1,024 elements | 841.2 | 176.1 | 4.78× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 980.0 | 4.79× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,340.0 | 280.0 | 4.79× faster |
| dot | 1,024 elements | 788.7 | 164.5 | 4.79× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,250.0 | 1,300.0 | 4.81× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,830.0 | 380.0 | 4.82× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,555.2 | 5,720.0 | 4.82× faster |
| vecdot | 1,024 elements | 877.5 | 182.0 | 4.82× faster |
| 2D vector cross product | pre-existing rows | 348.4 | 72.1 | 4.83× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,600.0 | 2,400.0 | 4.83× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,740.0 | 360.0 | 4.83× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 394.5 | 81.5 | 4.84× faster |
| hypot | 1,024 elements | 4,437.8 | 915.9 | 4.85× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,330.0 | 480.0 | 4.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 1,400.0 | 4.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D vector dot product | pre-existing rows | 355.7 | 73.1 | 4.87× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,595.1 | 5,670.1 | 4.87× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 387.5 | 79.5 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| array | 1,024 elements | 18,522.0 | 3,795.2 | 4.88× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 2,000.0 | 4.90× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,760.0 | 970.0 | 4.91× faster |
| take | 3 elements | 670.5 | 136.5 | 4.91× faster |
| operator.matmul | 1,024 elements | 867.0 | 176.5 | 4.91× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,765.0 | 970.0 | 4.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| zeros like: dtype=float | 512 elements | 985.0 | 200.0 | 4.92× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 206,937.5 | 41,968.5 | 4.93× faster |
| amax | 1,024 elements | 1,007.1 | 204.1 | 4.93× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,519.5 | 6,583.5 | 4.94× faster |
| distance | 1,024 elements | 1,827.2 | 369.6 | 4.94× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,666.5 | 337.0 | 4.95× faster |
| prod | 1,024 elements | 2,241.5 | 450.5 | 4.98× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,692.5 | 340.0 | 4.98× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,693.0 | 340.0 | 4.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,750.0 | 350.0 | 5.00× faster |
| 3D vector dot product | pre-existing rows | 370.6 | 73.9 | 5.01× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 205.0 | 5.02× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,698.0 | 335.5 | 5.06× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,550.0 | 700.0 | 5.07× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,010.2 | 5,720.0 | 5.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 2,400.0 | 5.08× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,010.0 | 590.0 | 5.10× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,420.1 | 670.0 | 5.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 6,017.0 | 1,167.5 | 5.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 1,900.0 | 5.16× faster |
| inner | 3 elements | 474.5 | 91.5 | 5.19× faster |
| amin | 1,024 elements | 1,011.8 | 195.0 | 5.19× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 750.0 | 5.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 750.0 | 5.20× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 200.0 | 5.20× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,205.1 | 5,980.0 | 5.22× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,560.0 | 490.0 | 5.22× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,050.0 | 2,300.0 | 5.24× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,020.0 | 1,720.0 | 5.24× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,285.0 | 245.0 | 5.24× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,680.0 | 510.0 | 5.25× faster |
| bincount | 1,024 elements | 1,252.5 | 238.0 | 5.26× faster |
| inner | 1,024 elements | 931.5 | 177.0 | 5.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| interp | 1,024 elements | 3,400.5 | 642.0 | 5.30× faster |
| determinant | 32 × 32 | 6,262.4 | 1,177.9 | 5.32× faster |
| squared length | 1,024 elements | 829.0 | 155.1 | 5.34× faster |
| 3D vector squared length | pre-existing rows | 393.6 | 73.6 | 5.35× faster |
| Array method: mean | 3 elements | 1,383.5 | 258.5 | 5.35× faster |
| Output reuse: round | 8 × 3, float64 | 805.0 | 150.0 | 5.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 200.0 | 5.40× faster |
| flatnonzero | 1,024 elements | 2,812.5 | 520.0 | 5.41× faster |
| Output reuse: sum | 8 × 3, float64 | 1,300.0 | 240.0 | 5.42× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 180.0 | 5.44× faster |
| nonzero | 1,024 elements | 2,429.5 | 446.0 | 5.45× faster |
| Array protocol: contains | 1,024 int64 elements | 1,183.6 | 216.3 | 5.47× faster |
| hstack | 3 elements | 947.6 | 172.7 | 5.49× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 700.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 180.0 | 5.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,770.0 | 320.0 | 5.53× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,160.0 | 930.0 | 5.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 1,800.0 | 5.56× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 205,529.0 | 36,948.5 | 5.56× faster |
| linalg.det | 32 × 32 | 6,619.2 | 1,189.4 | 5.57× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,883.5 | 1,224.5 | 5.62× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,732.0 | 1,193.0 | 5.64× faster |
| 2D vector squared length | pre-existing rows | 397.5 | 70.4 | 5.65× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,955.1 | 520.0 | 5.68× faster |
| argmin | 1,024 elements | 1,077.0 | 188.5 | 5.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 220.0 | 5.73× faster |
| squared length | 3 elements | 406.6 | 70.8 | 5.74× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,270.0 | 220.0 | 5.77× faster |
| ones | 3 elements | 565.3 | 97.6 | 5.79× faster |
| Array method: mean | 1,024 elements | 1,860.5 | 321.0 | 5.80× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,630.0 | 280.0 | 5.82× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 37,582.0 | 6,429.0 | 5.85× faster |
| diagflat | 32 elements | 2,722.0 | 465.5 | 5.85× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,785.1 | 2,870.0 | 5.85× faster |
| Arguments: unique options | 512 elements | 16,620.0 | 2,840.0 | 5.85× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,370.0 | 1,765.0 | 5.88× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 170.0 | 5.88× faster |
| isclose | 1,024 elements | 10,441.5 | 1,770.5 | 5.90× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 490.0 | 5.90× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| Output reuse: all | 8 × 3, float64 | 1,310.0 | 220.0 | 5.95× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,810.0 | 470.0 | 5.98× faster |
| Output reuse: amin | 512 × 3, float64 | 8,495.0 | 1,420.0 | 5.98× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,900.0 | 6.00× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,721.5 | 4,785.0 | 6.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,715.0 | 1,780.0 | 6.02× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,840.1 | 470.0 | 6.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,000.0 | 6.05× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,750.1 | 1,775.0 | 6.06× faster |
| Output reuse: isneginf | 8 × 3, float64 | 910.0 | 150.0 | 6.07× faster |
| zeros like | 1,024 elements | 911.3 | 149.6 | 6.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 2,000.0 | 6.10× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,040.0 | 170.0 | 6.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,600.0 | 750.0 | 6.13× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,895.0 | 1,120.0 | 6.16× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,180.0 | 835.0 | 6.20× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,000.0 | 320.0 | 6.25× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,690.0 | 270.0 | 6.26× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,255.0 | 200.0 | 6.28× faster |
| around | 3 elements | 750.0 | 119.5 | 6.28× faster |
| argmax | 3 elements | 784.0 | 124.5 | 6.30× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,450.0 | 230.0 | 6.30× faster |
| argmin | 3 elements | 793.0 | 125.5 | 6.32× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,455.0 | 230.0 | 6.33× faster |
| Output reuse: amin | 8 × 3, float64 | 1,400.0 | 220.0 | 6.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,273.0 | 198.5 | 6.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 700.0 | 6.43× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 200.0 | 6.45× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,265.0 | 2,360.0 | 6.47× faster |
| linspace: dtype=int64 | 8 samples | 3,300.0 | 510.0 | 6.47× faster |
| linspace: dtype=float64 | 8 samples | 2,850.0 | 440.0 | 6.48× faster |
| Output reuse: any | 8 × 3, float64 | 1,425.0 | 220.0 | 6.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 500.0 | 6.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| sum | 1,024 elements | 1,118.0 | 171.9 | 6.50× faster |
| sort | 64 × 64, bool, strided axis 0 | 25,309.5 | 3,882.5 | 6.52× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,700.0 | 6.53× faster |
| ones like | 3 elements | 768.0 | 117.5 | 6.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| random.uniform | 3 elements | 1,165.5 | 177.0 | 6.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,650.0 | 1,000.0 | 6.65× faster |
| outer | 3 elements | 1,114.0 | 167.5 | 6.65× faster |
| diagflat | 3 elements | 2,455.5 | 369.0 | 6.65× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| linspace | 1,024 elements | 3,281.6 | 490.4 | 6.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| unique: return index | 8 elements | 2,750.0 | 410.0 | 6.71× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,165.0 | 173.0 | 6.73× faster |
| searchsorted | 3 elements | 658.5 | 97.0 | 6.79× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,600.0 | 1,700.0 | 6.82× faster |
| argsort | 3 elements, non-monotonic | 950.5 | 139.0 | 6.84× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.0 | 1,000.0 | 6.85× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,685.0 | 1,120.0 | 6.86× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,660.0 | 241.5 | 6.87× faster |
| round | 3 elements | 669.1 | 97.2 | 6.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,100.0 | 6.91× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,677.5 | 241.5 | 6.95× faster |
| linspace: retstep=True | 8 samples | 2,640.0 | 380.0 | 6.95× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,360.1 | 3,650.0 | 6.95× faster |
| linspace: dtype=bool | 8 samples | 3,070.0 | 440.0 | 6.98× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,880.0 | 1,120.0 | 7.04× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,840.0 | 260.0 | 7.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,800.0 | 1,100.0 | 7.09× faster |
| tile | 1,024 elements | 2,508.5 | 353.5 | 7.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| allclose | 1,024 elements | 11,741.0 | 1,644.0 | 7.14× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: endpoint=False | 8 samples | 2,450.0 | 340.0 | 7.21× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,465.0 | 480.0 | 7.22× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,300.0 | 180.0 | 7.22× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,700.0 | 1,750.0 | 7.26× faster |
| cumsum | 3 elements | 1,024.5 | 141.0 | 7.27× faster |
| ptp | 3 elements | 1,416.0 | 194.5 | 7.28× faster |
| isneginf | 3 elements | 824.0 | 113.0 | 7.29× faster |
| Arguments: interp period | 8 elements | 5,780.0 | 790.0 | 7.32× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 516.0 | 70.5 | 7.32× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,110.0 | 150.0 | 7.40× faster |
| any | 3 elements | 1,223.0 | 164.0 | 7.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,375.2 | 3,440.0 | 7.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,050.2 | 3,520.1 | 7.68× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,391.0 | 181.0 | 7.69× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,035.1 | 3,500.0 | 7.72× faster |
| zeros like | 3 elements | 724.2 | 93.5 | 7.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,425.1 | 3,410.0 | 7.75× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,870.0 | 240.0 | 7.79× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,165.1 | 3,485.0 | 7.79× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 500.0 | 7.80× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,375.0 | 175.0 | 7.86× faster |
| amax | 3 elements | 910.9 | 115.3 | 7.90× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,555.1 | 3,470.0 | 7.94× faster |
| prod | 3 elements | 981.5 | 123.5 | 7.95× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,435.0 | 180.0 | 7.97× faster |
| indices | 2 × 2 | 1,673.0 | 209.5 | 7.99× faster |
| cumprod | 3 elements | 951.9 | 119.2 | 7.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,850.0 | 1,600.0 | 8.03× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.0 | 850.0 | 8.06× faster |
| std | 1,024 elements | 6,043.0 | 741.5 | 8.15× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,810.0 | 220.0 | 8.23× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,824.0 | 221.0 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 750.0 | 8.40× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,100.1 | 3,450.0 | 8.43× faster |
| amin | 3 elements | 959.7 | 113.7 | 8.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 3D vector squared distance | pre-existing rows | 620.8 | 72.8 | 8.53× faster |
| 2D vector squared distance | pre-existing rows | 621.9 | 72.8 | 8.54× faster |
| mean | 1,024 elements | 1,867.0 | 217.5 | 8.58× faster |
| sum | 3 elements | 935.6 | 108.9 | 8.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| squared distance | 3 elements | 622.1 | 72.0 | 8.64× faster |
| any | 1,024 elements | 1,426.5 | 165.0 | 8.65× faster |
| interp.periodic | 3 elements | 5,577.0 | 644.5 | 8.65× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,910.0 | 220.0 | 8.68× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,488.5 | 169.0 | 8.81× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,035.1 | 1,590.1 | 8.83× faster |
| isposinf | 3 elements | 1,005.5 | 113.5 | 8.86× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 459.5 | 51.5 | 8.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,150.0 | 800.0 | 8.94× faster |
| clip | 3 elements | 1,331.4 | 148.9 | 8.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 700.0 | 9.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,985.0 | 220.0 | 9.02× faster |
| linalg.norm | 3 elements | 749.8 | 83.0 | 9.03× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 700.0 | 9.07× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 468.0 | 51.5 | 9.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.0 | 200.0 | 9.15× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,473.5 | 161.0 | 9.15× faster |
| roll | 1,024 elements | 4,503.0 | 491.0 | 9.17× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,161.0 | 126.5 | 9.18× faster |
| var | 1,024 elements | 5,869.0 | 638.0 | 9.20× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,310.0 | 250.0 | 9.24× faster |
| 2D vector length (norm) | pre-existing rows | 742.5 | 79.9 | 9.29× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| cross | 1,024 × 3 | 16,866.0 | 1,802.2 | 9.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 800.0 | 9.38× faster |
| Output reuse: any | 512 × 3, float64 | 4,895.0 | 520.0 | 9.41× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,640.0 | 170.0 | 9.65× faster |
| interp.unordered | 1,024 elements | 46,073.0 | 4,739.0 | 9.72× faster |
| Output reuse: mean | 8 × 3, float64 | 2,335.0 | 240.0 | 9.73× faster |
| fabs | 1,024 elements | 2,154.0 | 221.0 | 9.75× faster |
| distance | 3 elements | 1,076.1 | 108.6 | 9.91× faster |
| 3D vector length (norm) | pre-existing rows | 792.4 | 79.6 | 9.95× faster |
| sin | 1,024 elements | 4,055.4 | 405.7 | 10.00× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,900.5 | 587.5 | 10.04× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,875.1 | 870.0 | 10.20× faster |
| tan | 1,024 elements | 4,379.2 | 424.5 | 10.32× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,693.0 | 1,890.5 | 10.42× faster |
| Output reuse: all | 512 × 3, float64 | 5,020.0 | 480.0 | 10.46× faster |
| cos | 1,024 elements | 4,261.3 | 406.8 | 10.48× faster |
| 2D vector distance | pre-existing rows | 1,088.8 | 102.7 | 10.60× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,400.0 | 600.0 | 10.67× faster |
| 3D vector distance | pre-existing rows | 1,101.7 | 103.1 | 10.69× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,597.5 | 243.0 | 10.69× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,500.0 | 600.0 | 10.83× faster |
| all | 3 elements | 1,218.3 | 112.3 | 10.85× faster |
| linalg.det | 3 × 3 | 1,471.9 | 135.5 | 10.86× faster |
| mean | 3 elements | 1,670.0 | 153.5 | 10.88× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 280.0 | 10.96× faster |
| determinant | 3 × 3 | 1,475.9 | 134.1 | 11.01× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,734.5 | 157.5 | 11.01× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.0 | 180.0 | 11.11× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,683.0 | 145.5 | 11.57× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,190.0 | 1,658.0 | 11.57× faster |
| Output reuse: var | 8 × 3, float64 | 5,520.0 | 470.0 | 11.74× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,100.0 | 600.0 | 11.83× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,760.0 | 230.0 | 12.00× faster |
| random.randint | 3 elements | 2,796.5 | 232.5 | 12.03× faster |
| Output reuse: std | 8 × 3, float64 | 5,790.0 | 480.0 | 12.06× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,250.0 | 600.0 | 12.08× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 93,768.0 | 7,703.0 | 12.17× faster |
| nansum | 1,024 elements, finite/NaN | 4,430.0 | 354.0 | 12.51× faster |
| normalize | 3 elements | 1,161.7 | 91.2 | 12.74× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,900.0 | 1,010.0 | 12.77× faster |
| 3D vector normalization | pre-existing rows | 1,225.6 | 94.8 | 12.93× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 114,773.0 | 8,873.5 | 12.93× faster |
| 2D vector normalization | pre-existing rows | 1,243.9 | 95.9 | 12.97× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,800.1 | 600.0 | 13.00× faster |
| linspace | 3 elements | 2,608.0 | 199.7 | 13.06× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,962.0 | 149.5 | 13.12× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,375.1 | 2,160.1 | 13.14× faster |
| roll | 3 elements | 4,219.0 | 316.5 | 13.33× faster |
| sum | 128 values, packed bool | 1,330.0 | 99.5 | 13.37× faster |
| argwhere | 3 elements | 1,570.6 | 117.0 | 13.42× faster |
| unique: return counts | 8 elements | 5,050.0 | 370.0 | 13.65× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,380.0 | 390.0 | 13.79× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,660.0 | 550.0 | 13.93× faster |
| Arguments: unique equal nan | 8 elements | 4,985.0 | 355.0 | 14.04× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,570.1 | 2,170.0 | 14.09× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,750.1 | 610.0 | 14.34× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,256.5 | 3,856.0 | 14.59× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,915.1 | 2,240.0 | 14.69× faster |
| Arguments: var correction | 8 × 3, float64 | 5,295.0 | 360.0 | 14.71× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,740.0 | 380.0 | 15.11× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,410.0 | 821.5 | 15.11× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,350.1 | 1,810.0 | 15.11× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 32,045.1 | 2,120.0 | 15.12× faster |
| Array protocol: contains | 3 int64 elements | 1,005.2 | 64.6 | 15.56× faster |
| nanmin | 3 elements, finite/NaN | 1,690.5 | 108.0 | 15.65× faster |
| Arguments: unique options | 8 elements | 8,865.0 | 560.0 | 15.83× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,605.0 | 350.0 | 16.01× faster |
| nanmax | 3 elements, finite/NaN | 1,715.5 | 107.0 | 16.03× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,545.1 | 1,710.0 | 16.11× faster |
| Arguments: std correction | 8 × 3, float64 | 5,600.0 | 340.0 | 16.47× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,823.5 | 170.0 | 16.61× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,455.1 | 1,770.0 | 16.64× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,335.0 | 320.0 | 16.67× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,530.1 | 1,770.0 | 16.68× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,131.0 | 663.5 | 16.78× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,230.1 | 1,550.0 | 17.57× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,720.1 | 1,450.0 | 17.74× faster |
| unique | 1,024 elements | 8,131.6 | 449.3 | 18.10× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,744.5 | 201.5 | 18.58× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,170.0 | 870.0 | 18.59× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,015.1 | 1,500.0 | 18.68× faster |
| sum | 16,384 values, packed bool | 8,041.0 | 426.0 | 18.88× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,175.1 | 1,430.0 | 19.00× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,385.0 | 544.5 | 20.91× faster |
| tile | 3 elements | 3,161.0 | 148.0 | 21.36× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,245.5 | 197.5 | 21.50× faster |
| nansum | 3 elements, finite/NaN | 2,384.0 | 109.5 | 21.77× faster |
| unique | 3 elements | 4,700.0 | 190.4 | 24.68× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,676.5 | 899.5 | 25.21× faster |
| unique: axis=0, return index | 8 × 2 | 15,930.1 | 520.0 | 30.63× faster |
| unique: axis=0, return counts | 512 × 2 | 133,365.6 | 4,310.0 | 30.94× faster |
| isclose | 3 elements | 8,347.5 | 264.5 | 31.56× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,825.1 | 690.0 | 31.63× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,510.0 | 610.0 | 31.98× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 146,855.7 | 4,510.0 | 32.56× faster |
| std | 3 elements | 5,777.0 | 172.5 | 33.49× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,009.9 | 5,579.9 | 33.51× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 73,185.0 | 2,060.5 | 35.52× faster |
| unique: axis=0, return counts | 8 × 2 | 18,140.1 | 510.0 | 35.57× faster |
| unique: axis=0, return index | 512 × 2 | 138,810.6 | 3,885.0 | 35.73× faster |
| var | 3 elements | 4,757.5 | 115.0 | 41.37× faster |
| allclose | 3 elements | 9,533.0 | 143.0 | 66.66× faster |
| 3D vector cross product | pre-existing rows | 10,922.0 | 95.0 | 114.97× faster |
| cross | 3 elements | 11,037.5 | 96.0 | 114.97× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,096.5 | 174.0 | 121.24× faster |
| Array protocol: repr | 3 int64 elements | 13,523.1 | 110.9 | 121.94× faster |
| coplanar | 4 points | 13,525.0 | 50.0 | 270.50× faster |
| coplanar | 1,024 points | 714,327.1 | 977.5 | 730.77× faster |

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
