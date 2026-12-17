# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-16 21:36 MST on **fluffy**

**4462 benchmark measurements** · **2231 NumPy comparisons**

nvarray faster than NumPy: **2204/2231**
Median nvarray vs NumPy: **2.75× faster** · Average nvarray vs NumPy: **4.41× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 328.0 | 707.0 | 2.16× slower |
| Column-major output: equal **NumPy wins** | 128 × 256, float64, transposed | 6,400.5 | 10,567.0 | 1.65× slower |
| Output reuse: negative **NumPy wins** | 4 × 4 × 8, reversed float64 input and stepped output | 471.0 | 625.0 | 1.33× slower |
| Output reuse: absolute **NumPy wins** | 4 × 4 × 8, reversed int64 input and stepped output | 516.0 | 643.0 | 1.25× slower |
| Output reuse: positive **NumPy wins** | 4 × 4 × 8, reversed float64 input and stepped output | 502.5 | 616.0 | 1.23× slower |
| Output reuse: invert **NumPy wins** | 4 × 4 × 8, reversed bool input and stepped output | 508.0 | 618.5 | 1.22× slower |
| Output reuse: invert **NumPy wins** | 4 × 4 × 8, reversed int64 input and stepped output | 514.0 | 619.0 | 1.20× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 543.5 | 611.5 | 1.13× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,630.5 | 3,911.5 | 1.08× slower |
| Output reuse: sin **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 1,181.0 | 1,269.0 | 1.07× slower |
| Column-major output: not equal **NumPy wins** | 128 × 256, float64, transposed | 6,697.5 | 7,185.5 | 1.07× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,660.0 | 3,858.5 | 1.05× slower |
| Overlapping slice assignment **NumPy wins** | 128 × 31, stepped int64 | 3,076.0 | 3,239.0 | 1.05× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.6 | 56.2 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 71.0 | 73.5 | 1.04× slower |
| Column-major output: greater **NumPy wins** | 128 × 256, float64, transposed | 6,696.5 | 6,930.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 72.0 | 74.5 | 1.03× slower |
| Column-major output: absolute **NumPy wins** | 128 × 256, float64, transposed | 5,739.5 | 5,937.5 | 1.03× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 6,720.0 | 6,900.0 | 1.03× slower |
| Array method: tolist **NumPy wins** | 1,024 elements | 16,316.0 | 16,733.0 | 1.03× slower |
| Column-major output: invert **NumPy wins** | 128 × 256, int64, transposed | 5,853.5 | 5,939.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 72.5 | 73.5 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 72.5 | 73.5 | 1.01× slower |
| Output reuse: sin **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 243,102.0 | 246,088.0 | 1.01× slower |
| Overlapping slice assignment **NumPy wins** | 8 × 31, stepped int64 | 426.0 | 430.5 | 1.01× slower |
| Strided predicates: signbit **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,643.0 | 3,680.5 | 1.01× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 8,562.0 | 8,629.0 | 1.01× slower |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,615.5 | 8,555.0 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 56.2 | 55.7 | 1.01× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,675.0 | 8,595.5 | 1.01× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,746.0 | 6,675.0 | 1.01× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,925.0 | 8,823.0 | 1.01× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,665.5 | 11,379.5 | 1.03× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,335.5 | 6,140.0 | 1.03× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,075.0 | 5,882.0 | 1.03× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 9,063.5 | 8,770.0 | 1.03× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,757.5 | 5,559.0 | 1.04× faster |
| Arguments: asarray copy | 512 × 3, float64 | 145.0 | 140.0 | 1.04× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,593.0 | 3,466.5 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 221.4 | 213.6 | 1.04× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,377.5 | 6,129.5 | 1.04× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,598.5 | 8,264.0 | 1.04× faster |
| Array method: tolist | 3 elements | 134.6 | 128.7 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,185.0 | 71,251.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,231.0 | 85,433.0 | 1.07× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,884.0 | 67,119.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,974.5 | 8,353.5 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,968.0 | 8,325.0 | 1.08× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,124.0 | 5,562.0 | 1.10× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,716.5 | 3,334.0 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 228.0 | 201.0 | 1.13× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: transpose | 3 elements | 184.5 | 159.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 183.5 | 158.0 | 1.16× faster |
| Array method: tobytes | 3 elements | 101.9 | 87.5 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,193.5 | 51,403.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,300.6 | 1,104.2 | 1.18× faster |
| Array method: reshape | 1,024 elements | 176.1 | 148.8 | 1.18× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,097.0 | 4,300.0 | 1.19× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 14,813.0 | 12,482.0 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 276.1 | 229.5 | 1.20× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 46,405.5 | 38,407.5 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 150.0 | 123.0 | 1.22× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,574.0 | 2,911.0 | 1.23× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,037.5 | 4,047.5 | 1.24× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,766.5 | 3,820.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 640.0 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,462.2 | 1,110.0 | 1.32× faster |
| Array method: ravel | 1,024 elements | 119.7 | 90.7 | 1.32× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,136.5 | 6,092.0 | 1.34× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 11,553.0 | 8,648.0 | 1.34× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,363.5 | 4,012.5 | 1.34× faster |
| zeros | 1,024 elements | 213.7 | 159.2 | 1.34× faster |
| Array method: ravel | 3 elements | 119.2 | 88.3 | 1.35× faster |
| Array method: reshape | 3 elements | 168.5 | 124.4 | 1.35× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,200.5 | 1,618.5 | 1.36× faster |
| Column-major output: add | 16 × 8, float64, transposed | 352.5 | 259.0 | 1.36× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.0 | 400.0 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,295.0 | 9,600.0 | 1.38× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 358.5 | 258.5 | 1.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,020.0 | 9,365.0 | 1.39× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,980.0 | 9,325.0 | 1.39× faster |
| sqrt | 1,024 elements | 590.6 | 424.1 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,030.5 | 5,017.0 | 1.40× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,511.0 | 7,496.0 | 1.40× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 364.0 | 258.5 | 1.41× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 11,573.5 | 8,210.5 | 1.41× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,048.5 | 1,451.5 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 10,888.5 | 7,700.5 | 1.41× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 342.5 | 241.5 | 1.42× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,240.0 | 3,693.0 | 1.42× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 455,524.0 | 320,785.0 | 1.42× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 362.5 | 255.0 | 1.42× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 342.0 | 240.0 | 1.43× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 362.5 | 254.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 4,928.5 | 3,443.5 | 1.43× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,460.0 | 1.43× faster |
| Column-major output: less | 16 × 8, float64, transposed | 346.0 | 240.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,608.0 | 1,107.0 | 1.45× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,166.0 | 3,553.5 | 1.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 3,300.0 | 1.45× faster |
| random.seed | seed value | 1,386.5 | 951.5 | 1.46× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,926.5 | 3,380.0 | 1.46× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 366.5 | 251.0 | 1.46× faster |
| Column-major output: add | 16 × 8, int64, transposed | 373.0 | 255.0 | 1.46× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 353.5 | 241.5 | 1.46× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 343,954.0 | 234,654.0 | 1.47× faster |
| empty | 1,024 elements | 149.1 | 101.7 | 1.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 410.5 | 278.0 | 1.48× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 851.0 | 574.0 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,858.1 | 1,924.2 | 1.49× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 377.0 | 253.5 | 1.49× faster |
| nvarray | 3 elements | 129.1 | 86.5 | 1.49× faster |
| nvarray | 1,024 elements | 204.8 | 137.2 | 1.49× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 378.5 | 253.5 | 1.49× faster |
| empty | 3 elements | 125.1 | 83.6 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,835.0 | 3,890.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 339.5 | 226.0 | 1.50× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 387.5 | 256.5 | 1.51× faster |
| float64 | scalar 1,024 | 124.0 | 82.0 | 1.51× faster |
| Output reuse: isnan | 512 × 3, float64 | 455.0 | 300.0 | 1.52× faster |
| float64 | scalar 3 | 124.0 | 81.5 | 1.52× faster |
| Arguments: empty like shape | 8 × 3, float64 | 335.0 | 220.0 | 1.52× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,383.5 | 3,522.5 | 1.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 850.0 | 1.53× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 395.5 | 258.5 | 1.53× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 480.0 | 313.5 | 1.53× faster |
| arctan | 1,024 elements | 3,407.5 | 2,223.0 | 1.53× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 13,435.5 | 8,755.5 | 1.53× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 415.0 | 1.54× faster |
| squared length | 16,384 values, stepped bool | 5,372.0 | 3,480.5 | 1.54× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 384,876.0 | 249,176.0 | 1.54× faster |
| Output reuse: square | 512 × 3, float64 | 465.0 | 300.0 | 1.55× faster |
| Output reuse: isfinite | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 428.0 | 275.5 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,900.0 | 1.56× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 16,069.5 | 10,292.5 | 1.56× faster |
| iterable | 3 elements | 118.0 | 75.5 | 1.56× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,829.0 | 10,120.0 | 1.56× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 328.5 | 210.0 | 1.56× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 343.5 | 219.0 | 1.57× faster |
| Array method: all | 1,024 elements | 789.8 | 503.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| iterable | 1,024 elements | 119.5 | 76.0 | 1.57× faster |
| multiply | 1,024 elements | 472.7 | 300.5 | 1.57× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 852.0 | 538.5 | 1.58× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,840.0 | 3,690.0 | 1.58× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| integer greater equal | 1,024 elements, int64 | 420.9 | 265.4 | 1.59× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 327.0 | 206.0 | 1.59× faster |
| radians | 3 elements | 224.2 | 140.8 | 1.59× faster |
| sqrt out | 512 elements | 510.0 | 320.0 | 1.59× faster |
| integer less | 1,024 elements, int64 | 402.1 | 252.1 | 1.60× faster |
| zeros | 3 elements | 135.3 | 84.8 | 1.60× faster |
| integer subtract | 1,024 elements, int64 | 485.7 | 303.7 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 415.2 | 259.5 | 1.60× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 337.0 | 210.5 | 1.60× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 428.5 | 267.0 | 1.60× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 502,650.5 | 313,011.0 | 1.61× faster |
| less equal | 1,024 elements | 405.4 | 251.0 | 1.62× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 238.5 | 147.5 | 1.62× faster |
| integer equal | 1,024 elements, int64 | 405.9 | 250.9 | 1.62× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,650.0 | 9,600.0 | 1.63× faster |
| integer less equal | 1,024 elements, int64 | 408.7 | 250.7 | 1.63× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,922.0 | 7,301.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| fabs | 3 elements | 246.0 | 150.0 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 609.1 | 371.0 | 1.64× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| operator.xor | 1,024 elements | 482.4 | 293.6 | 1.64× faster |
| trunc | 3 elements | 237.5 | 144.5 | 1.64× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| arcsinh | 1,024 elements | 7,242.0 | 4,389.0 | 1.65× faster |
| less | 1,024 elements | 411.4 | 249.3 | 1.65× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,266.5 | 1,977.0 | 1.65× faster |
| equal | 1,024 elements | 424.7 | 257.0 | 1.65× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,628.5 | 14,895.0 | 1.65× faster |
| Output reuse: negative | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 13,311.0 | 8,012.0 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 750.0 | 450.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 424.5 | 254.7 | 1.67× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 599.9 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 599.9 | 1.67× faster |
| greater | 1,024 elements | 443.5 | 265.7 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 418.1 | 250.4 | 1.67× faster |
| Array protocol: unpickle | 3 int64 elements | 2,482.2 | 1,484.5 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,800.0 | 1.67× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,240.0 | 740.0 | 1.68× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 6,280.0 | 1.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 419.2 | 249.9 | 1.68× faster |
| random.rand | 1,024 elements | 4,184.0 | 2,493.0 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| floor divide | 1,024 elements | 5,085.9 | 3,026.4 | 1.68× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 242.0 | 144.0 | 1.68× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,403.5 | 3,810.0 | 1.68× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| integer operator.greater | 1,024 elements, int64 | 422.0 | 250.4 | 1.69× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 480.0 | 1.69× faster |
| array | 3 elements | 218.8 | 129.4 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,800.0 | 1.71× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 14,251.0 | 8,330.5 | 1.71× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,447.5 | 2,014.5 | 1.71× faster |
| Array method: copy | 1,024 elements | 323.3 | 188.9 | 1.71× faster |
| isnan | 1,024 elements | 385.5 | 225.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 350.0 | 1.71× faster |
| fromiter | 3 elements | 429.0 | 250.0 | 1.72× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 504,789.0 | 294,146.5 | 1.72× faster |
| Output reuse: tan | 512 × 3, float64 | 5,820.0 | 3,390.0 | 1.72× faster |
| integer operator.subtract | 1,024 elements, int64 | 501.5 | 292.1 | 1.72× faster |
| Arguments: bincount weights | 512 elements | 980.0 | 570.0 | 1.72× faster |
| count nonzero | 16,384 values, packed bool | 848.0 | 492.5 | 1.72× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 522.6 | 303.3 | 1.72× faster |
| Array method: flatten | 1,024 elements | 328.7 | 190.3 | 1.73× faster |
| deg2rad | 3 elements | 224.4 | 129.9 | 1.73× faster |
| greater equal | 1,024 elements | 433.4 | 250.3 | 1.73× faster |
| integer not equal | 1,024 elements, int64 | 460.2 | 265.7 | 1.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| integer operator.multiply | 1,024 elements, int64 | 627.0 | 361.1 | 1.74× faster |
| sin out | 8 elements | 330.0 | 190.0 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,150.0 | 1.74× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 243.0 | 139.5 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,327.5 | 2,479.1 | 1.75× faster |
| bitwise or | 1,024 elements | 492.3 | 281.6 | 1.75× faster |
| isinf | 1,024 elements | 392.5 | 224.5 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 599.9 | 1.75× faster |
| bitwise xor | 1,024 elements | 499.4 | 284.7 | 1.75× faster |
| bitwise and | 1,024 elements | 518.3 | 295.2 | 1.76× faster |
| Output reuse: divide | 512 × 3, float64 | 720.0 | 410.0 | 1.76× faster |
| logical or | 1,024 elements | 753.7 | 427.5 | 1.76× faster |
| mod | 3 elements | 250.6 | 141.7 | 1.77× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,600.0 | 1.77× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 726.5 | 408.5 | 1.78× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 860.0 | 1.78× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,300.0 | 730.0 | 1.78× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 320.0 | 1.78× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 499.9 | 280.4 | 1.78× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 1,080.0 | 1.79× faster |
| ndim | 3 elements | 169.0 | 94.5 | 1.79× faster |
| not equal | 1,024 elements | 447.6 | 249.9 | 1.79× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 23,443.0 | 13,079.0 | 1.79× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 1,040.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 500.0 | 1.80× faster |
| ndim | 1,024 elements | 168.5 | 93.5 | 1.80× faster |
| integer operator.less equal | 1,024 elements, int64 | 451.9 | 250.6 | 1.80× faster |
| Array method: copy | 3 elements | 182.8 | 101.3 | 1.80× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 320.0 | 1.81× faster |
| arcsinh | 3 elements | 269.5 | 148.5 | 1.81× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 550.0 | 1.82× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 235.0 | 129.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| divide | 1,024 elements | 460.4 | 252.1 | 1.83× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 530.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 599.9 | 1.83× faster |
| arcsin | 3 elements | 239.5 | 130.5 | 1.84× faster |
| sinh | 3 elements | 252.5 | 137.5 | 1.84× faster |
| Output reuse: vecdot | 8 × 3, float64 | 570.0 | 310.0 | 1.84× faster |
| logical and | 1,024 elements | 754.5 | 410.2 | 1.84× faster |
| concatenate | 1,024 elements | 762.0 | 414.0 | 1.84× faster |
| remainder | 3 elements | 263.3 | 142.9 | 1.84× faster |
| isclose | 128 × 128, strided float64, broadcast column | 47,072.5 | 25,538.0 | 1.84× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| integer operator.not equal | 1,024 elements, int64 | 465.5 | 252.4 | 1.84× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.0 | 260.0 | 1.85× faster |
| log10 | 3 elements | 245.0 | 132.5 | 1.85× faster |
| concatenate | 3 elements | 417.0 | 225.5 | 1.85× faster |
| Array method: flatten | 3 elements | 187.8 | 101.5 | 1.85× faster |
| true divide | 1,024 elements | 487.5 | 262.8 | 1.86× faster |
| true divide | 3 elements | 237.8 | 128.1 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 210.0 | 1.86× faster |
| integer maximum | 1,024 elements, int64 | 437.0 | 234.9 | 1.86× faster |
| empty like | 3 elements | 220.5 | 118.5 | 1.86× faster |
| divide | 3 elements | 237.0 | 127.2 | 1.86× faster |
| exp | 1,024 elements | 3,219.5 | 1,722.5 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,250.0 | 1,200.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| integer add | 3 elements, int64 | 253.6 | 135.2 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| where(condition): 1d | 8 elements | 320.0 | 170.0 | 1.88× faster |
| log2 | 3 elements | 250.0 | 132.5 | 1.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 455.0 | 1.89× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,335.0 | 3,880.0 | 1.89× faster |
| floor divide | 3 elements | 251.9 | 133.2 | 1.89× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 370.0 | 1.89× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 370.0 | 1.89× faster |
| allclose | 128 × 128, strided float64, broadcast column | 51,200.5 | 27,017.0 | 1.90× faster |
| log | 3 elements | 240.0 | 126.5 | 1.90× faster |
| expm1 | 3 elements | 244.0 | 128.5 | 1.90× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| log1p | 3 elements | 259.5 | 136.5 | 1.90× faster |
| Output reuse: less | 512 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 210.0 | 1.90× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 620.0 | 325.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: log1p | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: minimum | 512 × 3, float64 | 955.0 | 500.0 | 1.91× faster |
| frombuffer.writable | 1,024 elements | 193.0 | 101.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,150.0 | 1.91× faster |
| integer multiply | 3 elements, int64 | 242.3 | 126.6 | 1.91× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 470.0 | 1.91× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| arctan | 3 elements | 242.0 | 126.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 130.0 | 1.92× faster |
| trunc | 1,024 elements | 418.5 | 217.0 | 1.93× faster |
| subtract | 1,024 elements | 442.4 | 229.3 | 1.93× faster |
| frombuffer.writable | 3 elements | 194.0 | 100.5 | 1.93× faster |
| operator.divmod | 3 elements | 583.1 | 301.8 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 160.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| column stack | 1,024 elements | 1,790.5 | 922.0 | 1.94× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 200.0 | 1.95× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 400.0 | 1.95× faster |
| logical not | 1,024 elements | 694.4 | 354.9 | 1.96× faster |
| random.uniform | 1,024 elements | 5,022.0 | 2,566.5 | 1.96× faster |
| logical xor | 3 elements | 257.2 | 131.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| Output reuse: logical not | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 244.5 | 124.0 | 1.97× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 400.0 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 8,100.0 | 1.98× faster |
| integer greater equal | 3 elements, int64 | 246.3 | 124.6 | 1.98× faster |
| Array method: astype | 3 elements | 222.8 | 112.5 | 1.98× faster |
| fmin | 1,024 elements | 477.0 | 240.5 | 1.98× faster |
| exp | 3 elements | 243.5 | 122.5 | 1.99× faster |
| logical or | 3 elements | 246.5 | 124.0 | 1.99× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,845.0 | 2,935.0 | 1.99× faster |
| arctan2 | 3 elements | 259.0 | 130.0 | 1.99× faster |
| arccos | 3 elements | 223.1 | 111.9 | 1.99× faster |
| expm1 | 1,024 elements | 3,834.0 | 1,921.5 | 2.00× faster |
| degrees | 3 elements | 228.4 | 114.4 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,807.6 | 1,906.2 | 2.00× faster |
| rad2deg | 3 elements | 227.1 | 113.6 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 650.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: clip | 512 × 3, float64 | 1,880.0 | 940.0 | 2.00× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 499.9 | 2.00× faster |
| integer subtract | 3 elements, int64 | 251.7 | 125.7 | 2.00× faster |
| integer minimum | 1,024 elements, int64 | 462.4 | 230.7 | 2.00× faster |
| log1p | 1,024 elements | 5,251.0 | 2,614.0 | 2.01× faster |
| copy | 1,024 elements | 496.5 | 247.0 | 2.01× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 378.0 | 188.0 | 2.01× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,268.0 | 1,623.0 | 2.01× faster |
| fmax | 1,024 elements | 487.0 | 241.5 | 2.02× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,313.0 | 1,143.5 | 2.02× faster |
| unique: return counts | 512 elements | 7,125.0 | 3,520.0 | 2.02× faster |
| Array method: max | 1,024 elements | 459.1 | 226.6 | 2.03× faster |
| abs | 1,024 elements | 371.7 | 183.3 | 2.03× faster |
| square | 3 elements | 235.0 | 115.5 | 2.03× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 280.0 | 2.04× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| integer less equal | 3 elements, int64 | 243.3 | 119.3 | 2.04× faster |
| square | 1,024 elements | 418.5 | 205.0 | 2.04× faster |
| integer pow | 3 elements, int64 | 246.4 | 120.5 | 2.04× faster |
| Output reuse: fmin | 512 × 3, float64 | 880.0 | 430.0 | 2.05× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,900.0 | 10,700.0 | 2.05× faster |
| isnan | 3 elements | 237.5 | 116.0 | 2.05× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 205.0 | 2.05× faster |
| signbit | 3 elements | 230.5 | 112.5 | 2.05× faster |
| add | 1,024 elements | 442.0 | 215.5 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,800.5 | 877.5 | 2.05× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| integer operator.negative | 1,024 elements, int64 | 374.1 | 181.5 | 2.06× faster |
| Output reuse: sign | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,465.0 | 710.0 | 2.06× faster |
| integer not equal | 3 elements, int64 | 245.7 | 118.9 | 2.07× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,450.0 | 2.07× faster |
| Output reuse: fmax | 512 × 3, float64 | 890.0 | 430.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,400.0 | 5,500.0 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 238.5 | 114.8 | 2.08× faster |
| integer less | 3 elements, int64 | 244.2 | 117.3 | 2.08× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,250.0 | 600.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| floor | 1,024 elements | 377.3 | 180.9 | 2.09× faster |
| Array method: astype | 1,024 elements | 463.1 | 221.7 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,500.0 | 2.09× faster |
| empty like | 1,024 elements | 253.5 | 121.0 | 2.10× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,473.0 | 703.0 | 2.10× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 310.0 | 2.10× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 53,001.0 | 25,269.0 | 2.10× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,290.0 | 615.0 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: signbit | 8 × 3, float64 | 315.0 | 150.0 | 2.10× faster |
| rint | 3 elements | 236.5 | 112.5 | 2.10× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,620.0 | 2.10× faster |
| copy | 3 elements | 326.0 | 155.0 | 2.10× faster |
| negative | 1,024 elements | 385.9 | 183.4 | 2.10× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| fmin.different | 1,024 elements | 448.5 | 213.0 | 2.11× faster |
| left shift | 3 elements | 245.8 | 116.7 | 2.11× faster |
| sign | 1,024 elements | 711.3 | 337.1 | 2.11× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 270.0 | 2.11× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 9,865.5 | 4,664.0 | 2.12× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,546.5 | 9,692.5 | 2.12× faster |
| bitwise xor | 3 elements | 246.3 | 116.0 | 2.12× faster |
| isfinite | 3 elements | 245.5 | 115.5 | 2.13× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 692.5 | 325.5 | 2.13× faster |
| Array method: min | 1,024 elements | 475.5 | 223.5 | 2.13× faster |
| sin | 3 elements | 226.2 | 106.3 | 2.13× faster |
| isinf | 3 elements | 244.0 | 114.5 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| integer negative | 1,024 elements, int64 | 391.0 | 183.3 | 2.13× faster |
| Output reuse: negative | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| integer divmod | 3 elements, int64 | 577.5 | 270.3 | 2.14× faster |
| isfinite | 1,024 elements | 380.5 | 178.0 | 2.14× faster |
| Output reuse: log2 | 8 × 3, float64 | 385.0 | 180.0 | 2.14× faster |
| size | 3 elements | 207.5 | 97.0 | 2.14× faster |
| rint | 1,024 elements | 415.0 | 194.0 | 2.14× faster |
| operator.right shift | 1,024 elements | 571.2 | 266.6 | 2.14× faster |
| squared length | 16,384 values, packed bool | 853.0 | 397.5 | 2.15× faster |
| bitwise or | 3 elements | 247.6 | 115.3 | 2.15× faster |
| integer maximum | 3 elements, int64 | 242.6 | 112.9 | 2.15× faster |
| isscalar | 1,024 elements | 534.0 | 248.5 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 4,700.0 | 2.15× faster |
| right shift | 1,024 elements | 546.1 | 254.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| right shift | 3 elements | 251.2 | 116.6 | 2.15× faster |
| integer operator.add | 3 elements, int64 | 265.8 | 123.3 | 2.16× faster |
| cos | 3 elements | 220.2 | 102.1 | 2.16× faster |
| integer greater | 3 elements, int64 | 248.3 | 115.1 | 2.16× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,270.0 | 1,050.0 | 2.16× faster |
| Output reuse: sin | 8 × 3, float64 | 400.0 | 185.0 | 2.16× faster |
| isscalar | 3 elements | 532.0 | 246.0 | 2.16× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 480.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| ceil | 1,024 elements | 379.1 | 174.8 | 2.17× faster |
| integer add | 1,024 elements, int64 | 471.5 | 217.4 | 2.17× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 410.0 | 2.17× faster |
| 2D vector component-wise division | pre-existing rows | 259.0 | 119.3 | 2.17× faster |
| hypot | 3 elements | 243.9 | 112.3 | 2.17× faster |
| logical and | 3 elements | 245.9 | 113.2 | 2.17× faster |
| greater | 3 elements | 248.6 | 114.3 | 2.17× faster |
| Output reuse: power | 512 × 3, float64 | 10,870.0 | 4,990.0 | 2.18× faster |
| integer equal | 3 elements, int64 | 254.6 | 116.8 | 2.18× faster |
| Output reuse: floor divide | 8 × 3, float64 | 545.0 | 250.0 | 2.18× faster |
| minimum | 1,024 elements | 466.5 | 213.9 | 2.18× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 220.0 | 2.18× faster |
| size | 1,024 elements | 210.0 | 96.0 | 2.19× faster |
| bitwise and | 3 elements | 249.5 | 113.9 | 2.19× faster |
| 3D vector component-wise division | pre-existing rows | 261.2 | 119.2 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 4,700.0 | 2.19× faster |
| integer minimum | 3 elements, int64 | 254.1 | 115.9 | 2.19× faster |
| tan | 3 elements | 221.9 | 101.2 | 2.19× faster |
| integer power | 3 elements, int64 | 252.3 | 115.0 | 2.19× faster |
| greater equal | 3 elements | 263.1 | 119.9 | 2.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| maximum | 1,024 elements | 471.0 | 213.9 | 2.20× faster |
| absolute | 1,024 elements | 402.0 | 182.4 | 2.20× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,400.0 | 8,800.0 | 2.20× faster |
| integer operator.multiply | 3 elements, int64 | 264.0 | 119.3 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| integer mod | 3 elements, int64 | 240.5 | 108.4 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,450.0 | 4,700.0 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,450.0 | 1,100.0 | 2.23× faster |
| bitwise not | 3 elements | 226.2 | 101.5 | 2.23× faster |
| signbit | 1,024 elements | 359.0 | 161.0 | 2.23× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 2,780.0 | 2.23× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| integer negative | 3 elements, int64 | 214.8 | 96.2 | 2.23× faster |
| not equal | 3 elements | 248.4 | 111.0 | 2.24× faster |
| equal | 3 elements | 261.4 | 116.7 | 2.24× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,300.0 | 580.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,900.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 4,500.0 | 2.24× faster |
| less equal | 3 elements | 262.2 | 116.8 | 2.24× faster |
| sqrt | 3 elements | 215.9 | 96.1 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 800.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: remainder | 8 × 3, float64 | 540.0 | 240.0 | 2.25× faster |
| operator.left shift | 1,024 elements | 539.8 | 239.9 | 2.25× faster |
| arcsin | 1,024 elements | 4,350.0 | 1,931.5 | 2.25× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 534.0 | 237.0 | 2.25× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,850.0 | 2.26× faster |
| atleast 1d | 1,024 elements | 216.0 | 95.5 | 2.26× faster |
| invert | 3 elements | 228.1 | 100.6 | 2.27× faster |
| integer operator.subtract | 3 elements, int64 | 272.8 | 120.3 | 2.27× faster |
| isclose | 128 × 128, strided int64, broadcast column | 49,606.5 | 21,843.0 | 2.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,900.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,219.0 | 975.0 | 2.28× faster |
| less | 3 elements | 255.7 | 112.3 | 2.28× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.5 | 101.2 | 2.28× faster |
| minimum | 3 elements | 247.1 | 108.4 | 2.28× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 140.1 | 2.28× faster |
| left shift | 1,024 elements | 523.3 | 229.1 | 2.28× faster |
| sign | 3 elements | 221.5 | 96.9 | 2.29× faster |
| maximum | 3 elements | 248.4 | 108.6 | 2.29× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 14,982.5 | 6,539.0 | 2.29× faster |
| column stack | 3 elements | 1,190.5 | 519.5 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,200.0 | 2.29× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,540.0 | 670.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| integer operator.greater equal | 3 elements, int64 | 265.5 | 114.9 | 2.31× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,039.0 | 449.5 | 2.31× faster |
| absolute | 3 elements | 222.4 | 96.2 | 2.31× faster |
| atleast 1d | 3 elements | 218.5 | 94.5 | 2.31× faster |
| diag | 32 elements | 992.0 | 429.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| integer abs | 3 elements, int64 | 217.4 | 93.7 | 2.32× faster |
| Output reuse: positive | 8 × 3, float64 | 325.0 | 140.0 | 2.32× faster |
| copysign | 1,024 elements | 739.0 | 318.0 | 2.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 460.0 | 2.33× faster |
| negative | 3 elements | 221.7 | 95.3 | 2.33× faster |
| 3D vector absolute value | pre-existing rows | 221.9 | 95.3 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| operator.xor | 3 elements | 267.8 | 114.7 | 2.33× faster |
| operator.floordiv | 3 elements | 263.4 | 112.7 | 2.34× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,950.0 | 2.34× faster |
| integer remainder | 3 elements, int64 | 253.4 | 108.3 | 2.34× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,596.0 | 3,244.0 | 2.34× faster |
| 2D vector absolute value | pre-existing rows | 221.4 | 94.4 | 2.35× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 476.5 | 203.0 | 2.35× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 16,406.5 | 6,989.5 | 2.35× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,940.0 | 1,250.0 | 2.35× faster |
| atleast 2d | 1,024 elements | 397.5 | 169.0 | 2.35× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 340.0 | 2.35× faster |
| integer operator.power | 3 elements, int64 | 265.6 | 112.8 | 2.35× faster |
| bitwise invert | 3 elements | 227.8 | 96.7 | 2.36× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 140.0 | 2.36× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| integer operator.less | 3 elements, int64 | 263.4 | 111.3 | 2.37× faster |
| integer operator.invert | 3 elements, int64 | 230.9 | 97.5 | 2.37× faster |
| fmax | 3 elements | 270.0 | 114.0 | 2.37× faster |
| copysign | 3 elements | 265.5 | 112.0 | 2.37× faster |
| operator.left shift | 3 elements | 284.3 | 119.8 | 2.37× faster |
| atleast 2d | 3 elements | 400.0 | 168.5 | 2.37× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| fmin | 3 elements | 268.5 | 113.0 | 2.38× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,032.5 | 434.5 | 2.38× faster |
| integer positive | 3 elements, int64 | 214.9 | 90.3 | 2.38× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,708.5 | 4,069.5 | 2.39× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.4 | 112.7 | 2.39× faster |
| Output reuse: log | 512 × 3, float64 | 5,290.0 | 2,210.0 | 2.39× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| integer operator.greater | 3 elements, int64 | 264.3 | 110.1 | 2.40× faster |
| integer operator.less equal | 3 elements, int64 | 278.1 | 115.8 | 2.40× faster |
| vstack | 1,024 elements | 1,781.0 | 739.5 | 2.41× faster |
| reshape | 1,024 elements | 538.5 | 223.5 | 2.41× faster |
| integer absolute | 3 elements, int64 | 225.8 | 93.7 | 2.41× faster |
| result type | 1,024 elements | 165.6 | 68.7 | 2.41× faster |
| around.decimals | 3 elements | 1,655.0 | 686.0 | 2.41× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,475.0 | 1,439.5 | 2.41× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.7 | 112.1 | 2.41× faster |
| logical not | 3 elements | 224.4 | 92.9 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| integer operator.not equal | 3 elements, int64 | 267.4 | 110.5 | 2.42× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 893.0 | 369.0 | 2.42× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| pow | 1,024 elements | 7,174.5 | 2,957.2 | 2.43× faster |
| result type | 3 elements | 165.6 | 68.2 | 2.43× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 420.0 | 2.43× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,170.0 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,150.0 | 2.43× faster |
| abs | 3 elements | 222.4 | 91.3 | 2.44× faster |
| integer abs | 1,024 elements, int64 | 467.4 | 191.8 | 2.44× faster |
| bincount | 3 elements | 270.5 | 111.0 | 2.44× faster |
| operator.right shift | 3 elements | 281.6 | 115.5 | 2.44× faster |
| unravel index | 3 elements | 514.5 | 211.0 | 2.44× faster |
| integer operator.equal | 3 elements, int64 | 268.0 | 109.8 | 2.44× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 755.0 | 308.5 | 2.45× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 420.0 | 2.45× faster |
| frombuffer | 3 elements | 227.0 | 92.5 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| frombuffer | 1,024 elements | 228.5 | 93.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,200.0 | 2.46× faster |
| divmod | 1,024 elements | 5,205.7 | 2,112.8 | 2.46× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,450.0 | 1,400.0 | 2.46× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,962.5 | 4,444.0 | 2.47× faster |
| arccos | 1,024 elements | 4,520.8 | 1,832.6 | 2.47× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,090.0 | 2.47× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,630.0 | 4,710.0 | 2.47× faster |
| where(condition): 1d | 512 elements | 1,210.0 | 490.0 | 2.47× faster |
| invert | 1,024 elements | 449.9 | 182.1 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,000.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,000.0 | 2.48× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,050.0 | 2.48× faster |
| integer divmod | 1,024 elements, int64 | 1,930.5 | 779.5 | 2.48× faster |
| integer absolute | 1,024 elements, int64 | 452.8 | 182.8 | 2.48× faster |
| integer positive | 1,024 elements, int64 | 448.5 | 181.0 | 2.48× faster |
| integer operator.add | 1,024 elements, int64 | 522.6 | 210.9 | 2.48× faster |
| operator.floordiv | 1,024 elements | 1,209.1 | 487.6 | 2.48× faster |
| positive | 3 elements | 228.0 | 91.9 | 2.48× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 103,885.5 | 41,858.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 2,900.0 | 2.48× faster |
| bool | scalar 1,024 | 182.5 | 73.5 | 2.48× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,844.0 | 1,950.5 | 2.48× faster |
| operator.divmod | 1,024 elements | 2,004.3 | 806.5 | 2.49× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,362.0 | 3,765.5 | 2.49× faster |
| transpose | 16 × 64 | 308.5 | 124.0 | 2.49× faster |
| arange | 3 elements | 270.8 | 108.8 | 2.49× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,019.0 | 4,425.5 | 2.49× faster |
| integer operator.positive | 1,024 elements, int64 | 446.9 | 178.9 | 2.50× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,345.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 4,400.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 4,400.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| pow | 3 elements | 260.3 | 103.8 | 2.51× faster |
| bitwise invert | 1,024 elements | 462.2 | 184.2 | 2.51× faster |
| transpose | 1 × 3 | 312.5 | 124.5 | 2.51× faster |
| floor | 3 elements | 218.4 | 87.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,900.0 | 2.51× faster |
| bool | scalar 3 | 183.5 | 73.0 | 2.51× faster |
| round.decimals | 3 elements | 1,690.0 | 672.0 | 2.51× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,445.0 | 2,960.0 | 2.52× faster |
| sinh | 1,024 elements | 6,499.5 | 2,581.0 | 2.52× faster |
| integer floor divide | 1,024 elements, int64 | 1,194.5 | 474.2 | 2.52× faster |
| Arguments: unique equal nan | 512 elements | 6,985.0 | 2,770.0 | 2.52× faster |
| nanmin | 1,024 elements, finite/NaN | 1,810.0 | 717.5 | 2.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 440.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,200.0 | 2.52× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 210.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,000.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,000.0 | 2.52× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,517.0 | 6,532.0 | 2.53× faster |
| power | 1,024 elements | 7,127.2 | 2,817.8 | 2.53× faster |
| vstack | 3 elements | 1,320.5 | 522.0 | 2.53× faster |
| array equiv | 1,024 elements | 1,302.0 | 514.5 | 2.53× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 15,423.0 | 6,088.5 | 2.53× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,090.0 | 430.0 | 2.53× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,400.0 | 2.54× faster |
| integer operator.absolute | 1,024 elements, int64 | 449.5 | 177.2 | 2.54× faster |
| unravel index | 1,024 elements | 1,827.5 | 720.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| integer operator.remainder | 3 elements, int64 | 275.0 | 108.0 | 2.55× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Array method: prod | 3 elements | 434.5 | 170.0 | 2.56× faster |
| ceil | 3 elements | 221.9 | 86.8 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,250.0 | 2.56× faster |
| full | 1,024 elements | 765.0 | 298.5 | 2.56× faster |
| Array method: min | 3 elements | 361.7 | 141.1 | 2.56× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,565.0 | 610.0 | 2.57× faster |
| shape | 1,024 elements | 192.5 | 75.0 | 2.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 4,400.0 | 2.57× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 4,400.0 | 2.57× faster |
| diagonal | 32 × 32 | 509.5 | 198.0 | 2.57× faster |
| integer operator.positive | 3 elements, int64 | 238.8 | 92.8 | 2.57× faster |
| Array method: max | 3 elements | 375.1 | 145.6 | 2.58× faster |
| bitwise not | 1,024 elements | 464.9 | 180.3 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,800.0 | 2.58× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,300.0 | 2.58× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 430.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 4,100.0 | 2.59× faster |
| reshape | 3 elements | 527.5 | 204.0 | 2.59× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,200.0 | 7,800.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,100.0 | 2.59× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 415.0 | 160.0 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 4,200.0 | 2.60× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,760.0 | 3,760.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,000.0 | 2.60× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 300.0 | 2.60× faster |
| diag | 3 elements | 763.5 | 293.5 | 2.60× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 16,736.0 | 6,429.5 | 2.60× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 480.0 | 2.60× faster |
| log | 1,024 elements | 3,668.0 | 1,408.5 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 4,300.0 | 2.60× faster |
| add | 3 elements | 243.5 | 93.4 | 2.61× faster |
| shape | 3 elements | 193.0 | 74.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,400.0 | 3,600.0 | 2.61× faster |
| Output reuse: copysign | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| around.decimals | 1,024 elements | 2,323.5 | 886.5 | 2.62× faster |
| Output reuse: power | 8 × 3, float64 | 630.0 | 240.0 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,050.0 | 4,200.0 | 2.63× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,080.0 | 410.0 | 2.63× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,100.0 | 2.64× faster |
| log2 | 1,024 elements | 3,880.0 | 1,471.5 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,150.0 | 4,600.0 | 2.64× faster |
| integer operator.absolute | 3 elements, int64 | 235.9 | 89.3 | 2.64× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| integer operator.invert | 1,024 elements, int64 | 454.4 | 171.8 | 2.64× faster |
| integer operator.negative | 3 elements, int64 | 246.8 | 93.3 | 2.65× faster |
| round.decimals | 1,024 elements | 2,384.0 | 901.0 | 2.65× faster |
| Output reuse: add | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| power | 3 elements | 265.2 | 99.7 | 2.66× faster |
| 3D vector negation | pre-existing rows | 234.2 | 88.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 899.9 | 2.67× faster |
| where(condition): 2d | 512 × 2 | 4,150.0 | 1,550.0 | 2.68× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,750.0 | 4,000.0 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,070.0 | 6,350.0 | 2.69× faster |
| subtract | 3 elements | 244.4 | 90.9 | 2.69× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 286.5 | 106.5 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| multiply | 3 elements | 243.0 | 90.2 | 2.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 3,700.0 | 2.70× faster |
| Array method: any | 3 elements | 735.5 | 272.0 | 2.70× faster |
| 2D vector negation | pre-existing rows | 235.3 | 87.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 4,250.0 | 2.71× faster |
| Output reuse: subtract | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 565.0 | 2.71× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,025.0 | 2.71× faster |
| sin out | 512 elements | 2,360.0 | 870.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 699.9 | 2.71× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,383.7 | 509.4 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,150.0 | 4,100.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 4,300.0 | 2.72× faster |
| nonzero | 3 elements | 430.5 | 158.0 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 4,400.0 | 2.73× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,400.0 | 880.0 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,500.0 | 2.73× faster |
| arctan2 | 1,024 elements | 8,402.5 | 3,072.1 | 2.74× faster |
| eye | 2 × 2 | 787.0 | 287.5 | 2.74× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,205.0 | 440.0 | 2.74× faster |
| 2D vector unary plus | pre-existing rows | 244.6 | 89.3 | 2.74× faster |
| array equiv | 3 elements | 1,027.5 | 375.0 | 2.74× faster |
| searchsorted | 1,024 elements | 10,629.5 | 3,878.5 | 2.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,350.0 | 2.74× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 270.0 | 2.74× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| eye | 32 × 32 | 1,049.5 | 381.0 | 2.75× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,155.0 | 780.0 | 2.76× faster |
| Output reuse: multiply | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: maximum | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: minimum | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: positive | 512 × 3, float64 | 830.0 | 300.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,900.0 | 4,300.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 4,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| fmin.different | 3 elements | 242.5 | 87.5 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,400.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,400.0 | 2.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 660.0 | 2.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 660.0 | 2.77× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 387.0 | 139.5 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,302.5 | 828.0 | 2.78× faster |
| array equal | 1,024 elements | 1,154.5 | 414.5 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 4,200.0 | 2.79× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,930.0 | 1,410.0 | 2.79× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.0 | 805.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,200.0 | 2.79× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,610.0 | 2,720.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| interp.periodic | 1,024 elements | 24,900.5 | 8,888.5 | 2.80× faster |
| full like | 1,024 elements | 918.0 | 327.5 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,650.0 | 4,500.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,350.0 | 2.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| 3D vector unary plus | pre-existing rows | 249.6 | 88.4 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 600.0 | 2.83× faster |
| diagonal | 1 × 3 | 530.5 | 187.0 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 950.0 | 2.84× faster |
| Output reuse: equal | 8 × 3, float64 | 455.0 | 160.0 | 2.84× faster |
| outer | 1,024 elements | 6,476.0 | 2,274.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,000.0 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 4,100.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 4,200.0 | 2.86× faster |
| count nonzero | 3 elements | 227.5 | 79.5 | 2.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 750.0 | 2.87× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 735.0 | 2.87× faster |
| Output reuse: less | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: greater | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: greater equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| flip | 3 elements | 361.5 | 125.5 | 2.88× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,180.5 | 1,101.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 450.0 | 2.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: left shift | 512 × 3, int64 | 780.0 | 270.0 | 2.89× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 270.0 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,400.0 | 6,000.0 | 2.90× faster |
| logical xor | 1,024 elements | 856.5 | 295.2 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,100.0 | 2.90× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,090.0 | 720.0 | 2.90× faster |
| Output reuse: sum | 512 × 3, float64 | 4,950.0 | 1,705.0 | 2.90× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 389.5 | 134.0 | 2.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.0 | 4,300.0 | 2.91× faster |
| log10 | 1,024 elements | 5,278.5 | 1,813.0 | 2.91× faster |
| ones | 1,024 elements | 804.6 | 276.3 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| 3D vector addition | pre-existing rows | 263.5 | 90.1 | 2.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,400.0 | 1,500.0 | 2.93× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,677.5 | 571.5 | 2.94× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,235.0 | 760.0 | 2.94× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| 2D vector addition | pre-existing rows | 265.2 | 90.1 | 2.94× faster |
| sort | 3 elements, non-monotonic | 575.5 | 195.5 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| flip | 1,024 elements | 372.0 | 126.0 | 2.95× faster |
| Array method: sum | 1,024 elements | 513.2 | 173.6 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| all | 1,024 elements | 1,333.8 | 449.4 | 2.97× faster |
| Output reuse: logical not | 512 × 3, float64 | 950.0 | 320.0 | 2.97× faster |
| int64 | scalar 1,024 | 217.0 | 73.0 | 2.97× faster |
| trace | 32 × 32 | 834.5 | 279.5 | 2.99× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 19,962.0 | 6,673.0 | 2.99× faster |
| int64 | scalar 3 | 212.5 | 71.0 | 2.99× faster |
| normalize | 1,024 elements | 1,844.1 | 616.0 | 2.99× faster |
| Arguments: std correction | 512 × 3, float64 | 14,865.0 | 4,960.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| Output reuse: stack | 8 × 3, float64 | 1,650.0 | 550.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 999.9 | 3.00× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 14,555.5 | 4,839.5 | 3.01× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,980.0 | 4,975.0 | 3.01× faster |
| intp | scalar 3 | 217.0 | 72.0 | 3.01× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 18,010.5 | 5,975.0 | 3.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 396.7 | 131.1 | 3.03× faster |
| intp | scalar 1,024 | 215.5 | 71.0 | 3.04× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,686.5 | 6,471.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| Arguments: interp period | 512 elements | 9,590.0 | 3,140.0 | 3.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| integer power | 1,024 elements, int64 | 1,507.3 | 493.1 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,900.0 | 3.06× faster |
| Output reuse: left shift | 8 × 3, int64 | 490.0 | 160.0 | 3.06× faster |
| frombuffer.offset | 3 elements | 427.0 | 139.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 4,900.0 | 3.08× faster |
| squeeze | 1 × 3 | 245.0 | 79.5 | 3.08× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,600.0 | 3.08× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 3,600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 460.0 | 3.09× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,300.0 | 3.09× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,300.0 | 3.09× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| Output reuse: right shift | 8 × 3, int64 | 495.0 | 160.0 | 3.09× faster |
| random.randint | 1,024 elements | 8,796.0 | 2,840.5 | 3.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 4,100.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 4,900.0 | 3.10× faster |
| 2D vector component-wise multiplication | pre-existing rows | 263.8 | 84.9 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| divmod | 3 elements | 542.8 | 174.4 | 3.11× faster |
| fliplr | 3 elements | 289.5 | 93.0 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,200.0 | 3.11× faster |
| 2D vector subtraction | pre-existing rows | 264.1 | 84.8 | 3.11× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,322.0 | 1,066.0 | 3.12× faster |
| 3D vector component-wise multiplication | pre-existing rows | 267.7 | 85.9 | 3.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,090.0 | 670.0 | 3.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,250.0 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,700.0 | 5,000.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,870.0 | 4,730.0 | 3.14× faster |
| stack | 1,024 elements | 1,858.2 | 590.8 | 3.15× faster |
| fliplr | 1,024 elements | 288.0 | 91.5 | 3.15× faster |
| integer pow | 1,024 elements, int64 | 1,505.7 | 478.2 | 3.15× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 580.0 | 3.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,150.0 | 4,800.0 | 3.16× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 505.0 | 160.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 900.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 900.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 599.9 | 3.17× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 378.5 | 119.5 | 3.17× faster |
| count nonzero | 1,024 elements | 510.0 | 161.0 | 3.17× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,086.0 | 658.5 | 3.17× faster |
| arange | 1,024 elements | 631.2 | 198.8 | 3.18× faster |
| 3D vector subtraction | pre-existing rows | 270.8 | 85.2 | 3.18× faster |
| Arguments: index range | 8 × 3, float64 | 1,420.0 | 445.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 4,700.0 | 3.19× faster |
| Output reuse: std | 512 × 3, float64 | 15,685.0 | 4,910.0 | 3.19× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 4,700.0 | 3.21× faster |
| positive | 1,024 elements | 616.3 | 191.8 | 3.21× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,090.0 | 650.0 | 3.22× faster |
| trace | 1 × 3 | 833.5 | 259.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 900.0 | 3.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 2,200.0 | 3.23× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,230.0 | 380.0 | 3.24× faster |
| linspace: dtype=float64 | 512 samples | 3,270.0 | 1,010.0 | 3.24× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.0 | 2,340.0 | 3.24× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,450.0 | 3.24× faster |
| array equal | 3 elements | 919.0 | 283.5 | 3.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 2,200.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| Array protocol: repr | 1,024 int64 elements | 17,675.5 | 5,433.7 | 3.25× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 11,693.5 | 3,577.0 | 3.27× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 740.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| frombuffer.offset | 1,024 elements | 455.0 | 139.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,794.5 | 547.0 | 3.28× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,020.0 | 310.0 | 3.29× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 240.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,000.0 | 3.30× faster |
| squared length | 128 values, stepped bool | 236.0 | 71.5 | 3.30× faster |
| integer operator.power | 1,024 elements, int64 | 1,556.2 | 469.6 | 3.31× faster |
| integer mod | 1,024 elements, int64 | 1,634.4 | 493.0 | 3.32× faster |
| Array method: prod | 1,024 elements | 1,683.5 | 507.5 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 4,700.0 | 3.32× faster |
| integer remainder | 1,024 elements, int64 | 1,629.1 | 489.4 | 3.33× faster |
| take | 1,024 elements | 1,400.0 | 420.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 280.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,045.0 | 310.0 | 3.37× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 240.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 45,296.5 | 13,347.0 | 3.39× faster |
| remainder | 1,024 elements | 4,903.4 | 1,443.2 | 3.40× faster |
| Array method: sum | 3 elements | 371.4 | 109.3 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 250.0 | 3.40× faster |
| broadcast arrays | 3 elements | 981.0 | 288.5 | 3.40× faster |
| flatnonzero | 3 elements | 748.5 | 220.0 | 3.40× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,150.0 | 1,800.0 | 3.42× faster |
| broadcast arrays | 1,024 elements | 979.0 | 286.5 | 3.42× faster |
| cumprod | 1,024 elements | 4,479.7 | 1,305.7 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,550.0 | 2,200.0 | 3.43× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,025.0 | 590.0 | 3.43× faster |
| argmax | 1,024 elements | 1,149.0 | 334.5 | 3.43× faster |
| matmul | 3 elements | 478.3 | 139.2 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 620.0 | 3.45× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,100.0 | 3.45× faster |
| moveaxis | 16 × 64 | 1,994.0 | 577.0 | 3.46× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,115.0 | 610.0 | 3.47× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,005.0 | 575.0 | 3.49× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,776.0 | 3,376.0 | 3.49× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 507.0 | 145.0 | 3.50× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,692.5 | 3,342.5 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,225.0 | 350.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 999.9 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 799.9 | 3.50× faster |
| Array protocol: iter | 3 int64 elements | 470.2 | 134.3 | 3.50× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 12,493.0 | 3,566.5 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,850.0 | 3.51× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 513.0 | 145.8 | 3.52× faster |
| ix  | 1,024 elements | 1,665.6 | 472.1 | 3.53× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 850.0 | 3.53× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,025.0 | 290.0 | 3.53× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 17,066.0 | 4,827.0 | 3.54× faster |
| diff | 3 elements | 1,474.5 | 417.0 | 3.54× faster |
| diff | 1,024 elements | 1,682.5 | 475.5 | 3.54× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,950.0 | 3.54× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 240.0 | 3.54× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 516.8 | 145.9 | 3.54× faster |
| count nonzero | 128 values, packed bool | 202.0 | 57.0 | 3.54× faster |
| moveaxis | 1 × 3 | 2,058.0 | 580.5 | 3.55× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 220.0 | 3.55× faster |
| meshgrid | two 32-element vectors | 7,972.5 | 2,245.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 900.0 | 3.56× faster |
| 3D vector addition | indexed row, tuple as left operand | 520.5 | 146.3 | 3.56× faster |
| mod | 1,024 elements | 4,869.5 | 1,364.0 | 3.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,100.0 | 3.57× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,690.0 | 471.2 | 3.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,570.0 | 2,110.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| Arguments: fromiter count | 512 Python integers | 7,325.0 | 2,040.0 | 3.59× faster |
| identity | 32 × 32 | 1,485.0 | 413.5 | 3.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D vector addition | indexed row, tuple as left operand | 510.4 | 141.4 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 4,700.0 | 3.62× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 500.0 | 3.62× faster |
| squared distance | 1,024 elements | 1,263.8 | 348.7 | 3.62× faster |
| ones like | 1,024 elements | 1,091.0 | 301.0 | 3.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 240.0 | 3.62× faster |
| 2D vector addition | indexed row, tuple as right operand | 512.7 | 141.3 | 3.63× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 526.6 | 145.1 | 3.63× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,153.0 | 1,419.0 | 3.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Output reuse: mean | 512 × 3, float64 | 6,230.0 | 1,710.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,150.0 | 3.65× faster |
| stack | 3 elements | 1,313.3 | 359.1 | 3.66× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 470.0 | 128.5 | 3.66× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,050.0 | 1,380.0 | 3.66× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 560.0 | 3.66× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 530.7 | 144.9 | 3.66× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 536.9 | 146.5 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| in-place mod | 1,024 elements | 2,200.0 | 600.0 | 3.67× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 270.0 | 3.67× faster |
| squared length | 128 values, packed bool | 204.0 | 55.5 | 3.68× faster |
| Output reuse: argmax | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 768.0 | 208.5 | 3.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 950.0 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,865.0 | 1,590.0 | 3.69× faster |
| ravel multi index | 3 elements | 635.0 | 172.0 | 3.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,300.0 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 521.6 | 141.2 | 3.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 999.9 | 3.70× faster |
| linspace: dtype=int64 | 512 samples | 3,925.0 | 1,060.0 | 3.70× faster |
| vecdot | 3 elements | 415.5 | 112.0 | 3.71× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 515.7 | 138.9 | 3.71× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 519.2 | 139.8 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,900.0 | 1,050.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,750.0 | 3.71× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,900.0 | 510.0 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 550.0 | 3.73× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 950.0 | 3.74× faster |
| identity | 2 × 2 | 1,178.0 | 315.0 | 3.74× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,187.0 | 6,195.0 | 3.74× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 880.5 | 235.0 | 3.75× faster |
| ix  | 3 elements | 1,671.4 | 446.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,250.0 | 600.0 | 3.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.0 | 142.9 | 3.76× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,623.5 | 1,229.0 | 3.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 450.0 | 3.78× faster |
| integer operator.matmul | 3 elements, int64 | 474.9 | 125.7 | 3.78× faster |
| broadcast shapes | 3 elements | 941.5 | 248.5 | 3.79× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,270.0 | 1,390.0 | 3.79× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| where | 1,024 elements | 1,060.7 | 277.8 | 3.82× faster |
| 3D vector addition | indexed row, tuple as right operand | 534.7 | 140.0 | 3.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 541.8 | 141.8 | 3.82× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 187,943.0 | 49,182.0 | 3.82× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,800.0 | 470.0 | 3.83× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,450.0 | 900.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| linspace: retstep=True | 512 samples | 3,220.0 | 840.0 | 3.83× faster |
| broadcast shapes | 1,024 elements | 949.0 | 247.5 | 3.83× faster |
| Arguments: searchsorted right | 8 elements | 730.0 | 190.0 | 3.84× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,666.5 | 433.0 | 3.85× faster |
| 2D vector addition | existing row, tuple as left operand | 432.3 | 112.3 | 3.85× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 905.5 | 235.0 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: radians | 512 × 3, float64 | 1,775.0 | 460.0 | 3.86× faster |
| deg2rad | 1,024 elements | 1,188.2 | 307.7 | 3.86× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,700.0 | 440.0 | 3.86× faster |
| Array method: any | 1,024 elements | 1,080.5 | 279.5 | 3.87× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 457.0 | 118.0 | 3.87× faster |
| integer divide | 3 elements, int64 | 527.2 | 136.1 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 800.0 | 3.88× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,505.0 | 2,450.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| expand dims | 1,024 elements | 1,174.0 | 301.5 | 3.89× faster |
| fromiter | 1,024 elements | 13,893.5 | 3,563.5 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 553.1 | 141.8 | 3.90× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 605.0 | 155.0 | 3.90× faster |
| linalg.norm | 1,024 elements | 1,237.3 | 316.6 | 3.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 188,008.5 | 48,010.0 | 3.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| where | 3 elements | 496.8 | 126.8 | 3.92× faster |
| linspace: dtype=bool | 512 samples | 3,765.0 | 960.0 | 3.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,400.0 | 3.93× faster |
| Output reuse: argmin | 8 × 3, float64 | 825.0 | 210.0 | 3.93× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 436.4 | 110.7 | 3.94× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 200.0 | 3.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,150.0 | 1,050.0 | 3.95× faster |
| random.rand | 3 elements | 622.5 | 157.5 | 3.95× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,960.0 | 1,760.0 | 3.95× faster |
| rollaxis | 16 × 64 | 505.0 | 127.5 | 3.96× faster |
| rollaxis | 1 × 3 | 506.5 | 127.5 | 3.97× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,452.0 | 3,130.5 | 3.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,480.0 | 370.0 | 4.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 530.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 800.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,660.0 | 910.0 | 4.02× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 426.1 | 105.9 | 4.02× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,796.0 | 5,907.0 | 4.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,050.0 | 1,000.0 | 4.05× faster |
| Arguments: var correction | 512 × 3, float64 | 14,325.0 | 3,535.0 | 4.05× faster |
| 3D vector addition | existing row, tuple as left operand | 450.3 | 111.1 | 4.05× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 448.0 | 110.5 | 4.05× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,480.0 | 3,570.0 | 4.06× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 454.0 | 111.9 | 4.06× faster |
| radians | 1,024 elements | 1,187.2 | 292.6 | 4.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| hstack | 1,024 elements | 1,387.8 | 341.6 | 4.06× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 28,064.0 | 6,902.5 | 4.07× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,830.0 | 450.0 | 4.07× faster |
| matmul | 1,024 elements | 890.5 | 218.5 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 55,150.5 | 13,526.5 | 4.08× faster |
| 2D vector subtraction | existing row, tuple as right operand | 454.7 | 111.5 | 4.08× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 461.3 | 113.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D vector addition | existing row, tuple as right operand | 441.1 | 107.8 | 4.09× faster |
| integer true divide | 3 elements, int64 | 529.6 | 129.3 | 4.10× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 3,000.0 | 4.10× faster |
| rad2deg | 1,024 elements | 1,191.2 | 290.5 | 4.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| repeat | 1,024 elements | 1,881.0 | 457.5 | 4.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,000.0 | 4.13× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,550.0 | 1,100.0 | 4.14× faster |
| full like | 3 elements | 648.0 | 156.5 | 4.14× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 108,918.5 | 26,300.0 | 4.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,610.0 | 870.0 | 4.15× faster |
| 3D vector addition | existing row, tuple as right operand | 448.8 | 108.1 | 4.15× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,314.0 | 3,200.0 | 4.16× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,674.0 | 1,123.0 | 4.16× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,450.0 | 4.16× faster |
| expand dims | 3 elements | 1,180.5 | 283.5 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 800.0 | 4.19× faster |
| broadcast to | 3 elements | 1,684.0 | 402.0 | 4.19× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 65,038.5 | 15,501.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 3,000.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| 2D vector subtraction | existing row, tuple as left operand | 453.9 | 107.8 | 4.21× faster |
| Array method: all | 3 elements | 643.1 | 152.7 | 4.21× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 447.8 | 106.3 | 4.21× faster |
| full | 3 elements | 514.0 | 122.0 | 4.21× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 213,419.0 | 50,490.5 | 4.23× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 1,300.0 | 4.23× faster |
| interp.unordered | 3 elements | 555.0 | 131.0 | 4.24× faster |
| diagflat | 32 elements | 2,980.5 | 702.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 799.9 | 4.25× faster |
| Output reuse: amax | 512 × 3, float64 | 8,505.0 | 2,000.0 | 4.25× faster |
| degrees | 1,024 elements | 1,198.7 | 281.7 | 4.26× faster |
| broadcast to | 1,024 elements | 1,709.0 | 401.5 | 4.26× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 750.0 | 4.27× faster |
| ptp | 1,024 elements | 1,681.0 | 393.5 | 4.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,385.0 | 1,025.0 | 4.28× faster |
| indices | 32 × 32 | 2,324.5 | 542.5 | 4.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: var | 512 × 3, float64 | 15,095.0 | 3,520.0 | 4.29× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,760.0 | 410.0 | 4.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 458.8 | 106.8 | 4.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,450.0 | 800.0 | 4.31× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.8 | 108.1 | 4.32× faster |
| integer true divide | 1,024 elements, int64 | 1,244.4 | 287.7 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,390.0 | 3,320.0 | 4.33× faster |
| integer operator.true divide | 3 elements, int64 | 536.5 | 123.5 | 4.34× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,300.0 | 4.35× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 13,073.0 | 3,000.5 | 4.36× faster |
| array split | 1,024 elements | 4,395.0 | 1,007.0 | 4.36× faster |
| 3D vector subtraction | existing row, tuple as right operand | 465.7 | 106.2 | 4.39× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 180.0 | 4.39× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 180.0 | 4.39× faster |
| 3D vector subtraction | existing row, tuple as left operand | 470.5 | 107.1 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 2,900.0 | 4.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Array protocol: reversed | 1,024 int64 elements | 23,044.0 | 5,200.0 | 4.43× faster |
| Array protocol: iter | 1,024 int64 elements | 22,123.5 | 4,987.9 | 4.44× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,995.1 | 900.0 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| integer divide | 1,024 elements, int64 | 1,286.1 | 289.2 | 4.45× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 27,538.0 | 6,155.0 | 4.47× faster |
| meshgrid | two 3-element vectors | 7,133.0 | 1,593.0 | 4.48× faster |
| interp | 3 elements | 570.0 | 127.0 | 4.49× faster |
| operator.matmul | 3 elements | 438.5 | 97.5 | 4.50× faster |
| repeat | 3 elements | 647.0 | 143.5 | 4.51× faster |
| linspace: endpoint=False | 512 samples | 2,980.0 | 660.0 | 4.52× faster |
| Output reuse: prod | 512 × 3, float64 | 4,290.0 | 950.0 | 4.52× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,734.5 | 383.5 | 4.52× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 2,100.0 | 4.52× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,270.0 | 280.0 | 4.54× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,282.0 | 2,923.0 | 4.54× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,500.0 | 330.0 | 4.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 900.0 | 4.56× faster |
| zeros like: dtype=bool | 512 elements | 820.0 | 180.0 | 4.56× faster |
| array split | 3 elements | 3,825.5 | 839.5 | 4.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,980.0 | 870.0 | 4.57× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,313.1 | 286.2 | 4.59× faster |
| clip | 1,024 elements | 1,617.5 | 351.5 | 4.60× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,735.0 | 1,025.0 | 4.62× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 160.0 | 4.62× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,685.0 | 1,225.0 | 4.64× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 170.0 | 4.65× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,835.0 | 610.0 | 4.65× faster |
| Output reuse: take | 512 × 3, float64 | 2,005.0 | 430.0 | 4.66× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,425.0 | 520.0 | 4.66× faster |
| Output reuse: stack | 512 × 3, float64 | 4,695.0 | 1,005.0 | 4.67× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 385.5 | 82.5 | 4.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 384.5 | 82.0 | 4.69× faster |
| vecdot | 1,024 elements | 865.5 | 184.5 | 4.69× faster |
| around | 1,024 elements | 1,006.5 | 214.5 | 4.69× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,681.5 | 358.0 | 4.70× faster |
| split | 3 elements | 4,331.0 | 922.0 | 4.70× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,557.5 | 331.5 | 4.70× faster |
| hypot | 1,024 elements | 4,269.7 | 908.3 | 4.70× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,634.5 | 10,526.0 | 4.72× faster |
| 2D vector cross product | pre-existing rows | 346.3 | 73.4 | 4.72× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,935.0 | 410.0 | 4.72× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,890.0 | 400.0 | 4.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 800.0 | 4.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 800.0 | 4.75× faster |
| dot | 3 elements | 373.7 | 78.4 | 4.77× faster |
| split | 1,024 elements | 5,177.0 | 1,077.5 | 4.80× faster |
| argwhere | 1,024 elements | 3,531.8 | 734.1 | 4.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 800.0 | 4.81× faster |
| distance | 1,024 elements | 1,726.2 | 358.3 | 4.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,800.0 | 1,200.0 | 4.83× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,815.0 | 375.0 | 4.84× faster |
| operator.matmul | 1,024 elements | 870.0 | 179.5 | 4.85× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,668.5 | 344.0 | 4.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 1,400.0 | 4.86× faster |
| unique: return index | 512 elements | 8,530.0 | 1,750.0 | 4.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 34,148.5 | 6,935.0 | 4.92× faster |
| round | 1,024 elements | 915.4 | 185.7 | 4.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 750.0 | 4.93× faster |
| 2D vector dot product | pre-existing rows | 367.7 | 74.5 | 4.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,950.0 | 799.9 | 4.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 1,900.0 | 4.95× faster |
| prod | 1,024 elements | 2,333.0 | 470.5 | 4.96× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,686.5 | 339.5 | 4.97× faster |
| linalg.det | 32 × 32 | 6,218.6 | 1,250.5 | 4.97× faster |
| 3D vector dot product | pre-existing rows | 373.8 | 75.1 | 4.98× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,310.0 | 5,670.0 | 4.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,565.0 | 510.0 | 5.03× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,200.0 | 5.05× faster |
| array | 1,024 elements | 18,524.0 | 3,661.9 | 5.06× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,705.0 | 930.0 | 5.06× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,900.0 | 5,710.0 | 5.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 750.0 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 700.0 | 5.07× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 190.0 | 5.11× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,750.0 | 2,300.0 | 5.11× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,740.0 | 340.0 | 5.12× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,690.0 | 5,410.0 | 5.12× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,875.0 | 5,248.0 | 5.12× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 205.0 | 5.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 2,400.0 | 5.12× faster |
| ravel multi index | 1,024 elements | 3,764.0 | 734.0 | 5.13× faster |
| Array method: mean | 1,024 elements | 1,641.5 | 320.0 | 5.13× faster |
| determinant | 32 × 32 | 6,659.5 | 1,298.0 | 5.13× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,750.0 | 340.0 | 5.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 1,900.0 | 5.16× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,005.0 | 970.0 | 5.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| inner | 1,024 elements | 921.0 | 177.5 | 5.19× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,450.0 | 5,670.0 | 5.19× faster |
| amin | 1,024 elements | 1,045.2 | 201.2 | 5.19× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,290.0 | 440.0 | 5.20× faster |
| Array method: mean | 3 elements | 1,379.5 | 264.5 | 5.22× faster |
| dot | 1,024 elements | 826.0 | 157.4 | 5.25× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,940.0 | 560.0 | 5.25× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 320.0 | 5.25× faster |
| inner | 3 elements | 480.5 | 91.5 | 5.25× faster |
| squared length | 1,024 elements | 824.5 | 156.1 | 5.28× faster |
| bincount | 1,024 elements | 1,357.5 | 257.0 | 5.28× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 2,400.0 | 5.29× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,085.0 | 1,710.0 | 5.31× faster |
| interp | 1,024 elements | 3,448.0 | 647.0 | 5.33× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,345.0 | 440.0 | 5.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 750.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| zeros like: dtype=int | 512 elements | 1,020.0 | 190.0 | 5.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| argmin | 1,024 elements | 1,113.0 | 205.5 | 5.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,250.0 | 230.0 | 5.43× faster |
| amax | 1,024 elements | 1,081.9 | 198.1 | 5.46× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,905.0 | 1,260.0 | 5.48× faster |
| squared length | 3 elements | 409.3 | 74.5 | 5.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| flatnonzero | 1,024 elements | 2,707.0 | 490.5 | 5.52× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 37,230.5 | 6,707.0 | 5.55× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,560.0 | 280.0 | 5.57× faster |
| nonzero | 1,024 elements | 2,364.5 | 424.0 | 5.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 1,700.0 | 5.59× faster |
| Arguments: prod dtype | 512 × 3, float64 | 6,710.0 | 1,200.0 | 5.59× faster |
| 3D vector squared length | pre-existing rows | 418.0 | 74.7 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 217,767.5 | 38,880.5 | 5.60× faster |
| Arguments: unique options | 512 elements | 16,525.0 | 2,940.0 | 5.62× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,784.5 | 1,205.5 | 5.63× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 841.0 | 149.0 | 5.64× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,020.0 | 180.0 | 5.67× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 6,683.0 | 1,169.0 | 5.72× faster |
| isneginf | 1,024 elements | 1,150.0 | 200.5 | 5.74× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,530.0 | 440.0 | 5.75× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 7,243.0 | 1,259.5 | 5.75× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,680.0 | 465.0 | 5.76× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,270.0 | 565.0 | 5.79× faster |
| Output reuse: take | 8 × 3, float64 | 1,100.0 | 190.0 | 5.79× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,275.0 | 220.0 | 5.80× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,045.0 | 180.0 | 5.81× faster |
| 2D vector squared length | pre-existing rows | 417.2 | 70.8 | 5.89× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.0 | 150.0 | 5.93× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,365.0 | 230.0 | 5.93× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,457.5 | 4,795.0 | 5.93× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 320.0 | 5.94× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| argmax | 3 elements | 808.5 | 136.0 | 5.94× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,175.0 | 870.0 | 5.95× faster |
| isclose | 1,024 elements | 11,276.0 | 1,893.5 | 5.96× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 230.0 | 5.96× faster |
| random.uniform | 3 elements | 1,167.0 | 195.0 | 5.98× faster |
| Array protocol: contains | 1,024 int64 elements | 1,263.6 | 211.1 | 5.99× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,900.0 | 6.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,050.0 | 1,670.0 | 6.02× faster |
| Output reuse: sum | 8 × 3, float64 | 1,385.0 | 230.0 | 6.02× faster |
| Output reuse: prod | 8 × 3, float64 | 1,325.0 | 220.0 | 6.02× faster |
| Output reuse: amin | 512 × 3, float64 | 8,500.0 | 1,410.0 | 6.03× faster |
| cumsum | 1,024 elements | 6,470.5 | 1,071.5 | 6.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,000.0 | 6.05× faster |
| hstack | 3 elements | 912.6 | 150.8 | 6.05× faster |
| around | 3 elements | 759.5 | 125.5 | 6.05× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,317.5 | 217.5 | 6.06× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,745.0 | 2,760.0 | 6.07× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,320.0 | 1,690.0 | 6.11× faster |
| argmin | 3 elements | 830.5 | 136.0 | 6.11× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,040.0 | 170.0 | 6.12× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,040.0 | 1,640.0 | 6.12× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,830.0 | 460.0 | 6.15× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,800.0 | 6.17× faster |
| ones | 3 elements | 571.4 | 92.2 | 6.20× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 1,900.0 | 6.21× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,340.0 | 2,460.0 | 6.24× faster |
| zeros like | 1,024 elements | 953.2 | 152.6 | 6.25× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,940.0 | 1,110.0 | 6.25× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,690.0 | 270.0 | 6.26× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,300.0 | 1,160.0 | 6.29× faster |
| Output reuse: amax | 8 × 3, float64 | 1,460.0 | 230.0 | 6.35× faster |
| argsort | 3 elements, non-monotonic | 877.5 | 138.0 | 6.36× faster |
| diagflat | 3 elements | 2,290.0 | 358.5 | 6.39× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,965.0 | 3,879.5 | 6.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| ones like | 3 elements | 824.5 | 126.5 | 6.52× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,740.0 | 420.0 | 6.52× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,880.0 | 440.0 | 6.55× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| sum | 1,024 elements | 1,170.1 | 178.1 | 6.57× faster |
| Output reuse: all | 8 × 3, float64 | 1,390.0 | 210.0 | 6.62× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,715.0 | 410.0 | 6.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,300.0 | 800.0 | 6.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 1,800.0 | 6.67× faster |
| linspace | 1,024 elements | 3,228.9 | 484.1 | 6.67× faster |
| Output reuse: amin | 8 × 3, float64 | 1,470.0 | 220.0 | 6.68× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 1,900.0 | 6.74× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 190.0 | 6.74× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 600.0 | 6.75× faster |
| Output reuse: any | 8 × 3, float64 | 1,420.0 | 210.0 | 6.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,673.5 | 243.0 | 6.89× faster |
| tile | 1,024 elements | 2,320.0 | 336.5 | 6.89× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,200.0 | 750.0 | 6.93× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,689.0 | 243.5 | 6.94× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,320.0 | 190.0 | 6.95× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 496.0 | 71.0 | 6.99× faster |
| outer | 3 elements | 1,176.5 | 167.5 | 7.02× faster |
| ptp | 3 elements | 1,466.5 | 208.0 | 7.05× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,870.0 | 1,110.0 | 7.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,645.0 | 4,030.0 | 7.11× faster |
| searchsorted | 3 elements | 734.0 | 103.0 | 7.13× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 150.0 | 7.13× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 180.0 | 7.17× faster |
| any | 3 elements | 1,265.5 | 176.5 | 7.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| isposinf | 1,024 elements | 1,470.0 | 204.0 | 7.21× faster |
| cumsum | 3 elements | 1,066.5 | 148.0 | 7.21× faster |
| allclose | 1,024 elements | 12,506.0 | 1,730.5 | 7.23× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 1,700.0 | 7.24× faster |
| linspace: dtype=int64 | 8 samples | 3,280.0 | 450.0 | 7.29× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,033.0 | 141.5 | 7.30× faster |
| linspace: dtype=float64 | 8 samples | 2,855.0 | 390.0 | 7.32× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,760.0 | 240.0 | 7.33× faster |
| round | 3 elements | 672.5 | 91.7 | 7.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 800.0 | 7.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| isneginf | 3 elements | 831.0 | 112.0 | 7.42× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,710.0 | 3,440.0 | 7.47× faster |
| unique: return index | 8 elements | 2,770.0 | 370.0 | 7.49× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,600.0 | 7.50× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,715.0 | 3,420.0 | 7.52× faster |
| linspace: endpoint=False | 8 samples | 2,560.0 | 335.0 | 7.64× faster |
| zeros like | 3 elements | 682.1 | 89.1 | 7.66× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.0 | 230.0 | 7.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,790.0 | 3,590.0 | 7.74× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 800.0 | 7.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 899.9 | 7.78× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,850.0 | 3,565.0 | 7.81× faster |
| linspace: retstep=True | 8 samples | 2,825.0 | 360.0 | 7.85× faster |
| any | 1,024 elements | 1,464.0 | 186.0 | 7.87× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,685.0 | 3,620.0 | 7.92× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,848.0 | 231.5 | 7.98× faster |
| indices | 2 × 2 | 1,670.5 | 209.0 | 7.99× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,441.0 | 180.0 | 8.01× faster |
| prod | 3 elements | 1,070.0 | 133.5 | 8.01× faster |
| cumprod | 3 elements | 942.1 | 117.1 | 8.05× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,310.0 | 410.0 | 8.07× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,390.0 | 170.0 | 8.18× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,500.0 | 3,470.0 | 8.21× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,750.0 | 1,550.0 | 8.23× faster |
| Arguments: interp period | 8 elements | 5,825.0 | 700.0 | 8.32× faster |
| interp.periodic | 3 elements | 5,552.5 | 664.5 | 8.36× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,141.5 | 135.0 | 8.46× faster |
| 3D vector squared distance | pre-existing rows | 618.1 | 72.6 | 8.51× faster |
| sum | 3 elements | 962.4 | 112.3 | 8.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,455.0 | 3,410.0 | 8.64× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,815.0 | 210.0 | 8.64× faster |
| amax | 3 elements | 925.3 | 106.9 | 8.66× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 800.0 | 8.69× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 447.5 | 51.5 | 8.69× faster |
| mean | 1,024 elements | 2,018.5 | 231.5 | 8.72× faster |
| 2D vector squared distance | pre-existing rows | 639.1 | 73.1 | 8.74× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,930.0 | 220.0 | 8.77× faster |
| isposinf | 3 elements | 1,001.0 | 114.0 | 8.78× faster |
| amin | 3 elements | 960.6 | 109.3 | 8.79× faster |
| squared distance | 3 elements | 637.9 | 72.4 | 8.81× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,147.0 | 130.0 | 8.82× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 454.5 | 51.5 | 8.83× faster |
| roll | 1,024 elements | 4,850.0 | 547.0 | 8.87× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,511.0 | 170.0 | 8.89× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,576.5 | 176.0 | 8.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 700.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| linspace: dtype=bool | 8 samples | 3,705.0 | 410.0 | 9.04× faster |
| 3D vector length (norm) | pre-existing rows | 759.0 | 83.9 | 9.05× faster |
| 2D vector length (norm) | pre-existing rows | 762.8 | 83.8 | 9.10× faster |
| std | 1,024 elements | 6,005.0 | 658.5 | 9.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,840.0 | 200.0 | 9.20× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 180.0 | 9.22× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,905.0 | 960.0 | 9.28× faster |
| take | 3 elements | 1,234.0 | 133.0 | 9.28× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,320.0 | 250.0 | 9.28× faster |
| var | 1,024 elements | 5,702.0 | 613.5 | 9.29× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,395.0 | 1,440.0 | 9.30× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,335.0 | 250.0 | 9.34× faster |
| 2D vector distance | pre-existing rows | 1,030.0 | 110.1 | 9.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,550.0 | 700.0 | 9.36× faster |
| interp.unordered | 1,024 elements | 44,298.5 | 4,699.0 | 9.43× faster |
| linalg.norm | 3 elements | 745.8 | 79.1 | 9.43× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,990.0 | 210.0 | 9.48× faster |
| cross | 1,024 × 3 | 17,117.5 | 1,794.5 | 9.54× faster |
| Output reuse: any | 512 × 3, float64 | 4,880.0 | 510.0 | 9.57× faster |
| 3D vector distance | pre-existing rows | 1,022.0 | 106.7 | 9.58× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,182.5 | 625.0 | 9.89× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,352.0 | 136.0 | 9.94× faster |
| sin | 1,024 elements | 3,977.8 | 397.0 | 10.02× faster |
| distance | 3 elements | 1,030.5 | 101.9 | 10.11× faster |
| clip | 3 elements | 1,385.4 | 135.2 | 10.25× faster |
| fabs | 1,024 elements | 2,335.0 | 226.5 | 10.31× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,499.5 | 238.0 | 10.50× faster |
| cos | 1,024 elements | 4,263.5 | 403.7 | 10.56× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 290.0 | 10.62× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,972.0 | 1,873.5 | 10.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| Output reuse: mean | 8 × 3, float64 | 2,460.0 | 230.0 | 10.70× faster |
| all | 3 elements | 1,195.7 | 111.7 | 10.70× faster |
| mean | 3 elements | 1,791.0 | 165.5 | 10.82× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 600.0 | 10.83× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.0 | 180.0 | 11.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,460.0 | 760.0 | 11.13× faster |
| tan | 1,024 elements | 4,583.2 | 411.3 | 11.14× faster |
| random.randint | 3 elements | 2,799.5 | 247.0 | 11.33× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,880.0 | 164.5 | 11.43× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,884.5 | 1,647.5 | 11.46× faster |
| determinant | 3 × 3 | 1,503.3 | 128.0 | 11.74× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,050.0 | 600.0 | 11.75× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,810.5 | 153.5 | 11.79× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 97,018.5 | 8,142.0 | 11.92× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,250.0 | 600.0 | 12.08× faster |
| Output reuse: var | 8 × 3, float64 | 5,270.0 | 430.0 | 12.26× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,150.0 | 500.0 | 12.30× faster |
| nansum | 1,024 elements, finite/NaN | 4,598.5 | 373.5 | 12.31× faster |
| Output reuse: all | 512 × 3, float64 | 5,835.0 | 470.0 | 12.41× faster |
| roll | 3 elements | 4,434.5 | 350.5 | 12.65× faster |
| linalg.det | 3 × 3 | 1,495.8 | 117.9 | 12.69× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 115,212.5 | 8,947.0 | 12.88× faster |
| Output reuse: std | 8 × 3, float64 | 5,565.0 | 430.0 | 12.94× faster |
| normalize | 3 elements | 1,141.5 | 87.7 | 13.02× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,947.5 | 149.5 | 13.03× faster |
| linspace | 3 elements | 2,548.9 | 195.2 | 13.06× faster |
| sum | 128 values, packed bool | 1,362.5 | 104.0 | 13.10× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,995.0 | 2,200.0 | 13.18× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,900.0 | 220.0 | 13.18× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,145.0 | 2,130.0 | 13.21× faster |
| 2D vector normalization | pre-existing rows | 1,178.3 | 88.7 | 13.28× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,275.0 | 910.0 | 13.49× faster |
| 3D vector normalization | pre-existing rows | 1,233.9 | 88.7 | 13.91× faster |
| tile | 3 elements | 2,069.5 | 147.5 | 14.03× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,635.0 | 540.0 | 14.14× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,595.0 | 2,120.0 | 14.43× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,570.5 | 3,819.5 | 14.81× faster |
| Arguments: var correction | 8 × 3, float64 | 5,350.0 | 360.0 | 14.86× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,200.0 | 550.0 | 14.91× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,270.0 | 2,090.0 | 14.96× faster |
| argwhere | 3 elements | 1,626.6 | 108.7 | 14.96× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,415.0 | 360.0 | 15.04× faster |
| nanmax | 3 elements, finite/NaN | 1,673.5 | 109.5 | 15.28× faster |
| unique: return counts | 8 elements | 5,065.0 | 330.0 | 15.35× faster |
| Arguments: unique equal nan | 8 elements | 4,915.0 | 320.0 | 15.36× faster |
| nanmin | 3 elements, finite/NaN | 1,669.0 | 108.0 | 15.45× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,625.0 | 350.0 | 16.07× faster |
| Arguments: std correction | 8 × 3, float64 | 5,630.0 | 350.0 | 16.09× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,810.0 | 1,780.0 | 16.19× faster |
| allclose | 16 × 16, strided float64, broadcast column | 13,576.5 | 837.5 | 16.21× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,710.0 | 350.0 | 16.31× faster |
| Array protocol: contains | 3 int64 elements | 1,067.1 | 65.2 | 16.37× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,685.0 | 530.0 | 16.39× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,535.0 | 1,680.0 | 16.39× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,335.0 | 320.0 | 16.67× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,254.0 | 668.0 | 16.85× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,290.0 | 1,660.0 | 17.04× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,826.0 | 164.5 | 17.18× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,375.0 | 1,650.0 | 17.20× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,395.0 | 1,500.0 | 17.60× faster |
| Arguments: unique options | 8 elements | 8,750.0 | 490.0 | 17.86× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,740.0 | 1,430.0 | 18.00× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,460.5 | 635.5 | 18.03× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,190.0 | 870.0 | 18.61× faster |
| sum | 16,384 values, packed bool | 8,390.0 | 448.0 | 18.73× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,740.5 | 196.5 | 19.04× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,820.0 | 1,460.0 | 19.05× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,775.0 | 1,390.0 | 19.98× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,766.0 | 187.0 | 20.14× faster |
| unique | 1,024 elements | 8,302.0 | 402.9 | 20.61× faster |
| nansum | 3 elements, finite/NaN | 2,477.5 | 115.5 | 21.45× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 24,220.5 | 917.0 | 26.41× faster |
| unique | 3 elements | 4,700.0 | 171.6 | 27.39× faster |
| unique: axis=0, return counts | 512 × 2 | 140,970.0 | 4,560.0 | 30.91× faster |
| isclose | 3 elements | 8,928.5 | 281.0 | 31.77× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 189,975.0 | 5,810.0 | 32.70× faster |
| std | 3 elements | 5,122.5 | 153.5 | 33.37× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 159,420.0 | 4,730.0 | 33.70× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,215.0 | 550.0 | 34.94× faster |
| unique: axis=0, return index | 8 × 2 | 15,945.0 | 450.0 | 35.43× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 77,808.0 | 2,182.0 | 35.66× faster |
| unique: axis=0, return index | 512 × 2 | 146,255.0 | 4,100.0 | 35.67× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,845.0 | 630.0 | 36.26× faster |
| unique: axis=0, return counts | 8 × 2 | 19,135.0 | 490.0 | 39.05× faster |
| var | 3 elements | 4,920.5 | 114.5 | 42.97× faster |
| allclose | 3 elements | 10,252.5 | 160.5 | 63.88× faster |
| cross | 3 elements | 11,214.0 | 95.9 | 116.93× faster |
| 3D vector cross product | pre-existing rows | 11,479.0 | 93.7 | 122.51× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,188.0 | 170.5 | 124.27× faster |
| Array protocol: repr | 3 int64 elements | 13,266.5 | 105.9 | 125.27× faster |
| coplanar | 4 points | 14,612.0 | 53.5 | 273.12× faster |
| coplanar | 1,024 points | 739,972.5 | 974.5 | 759.34× faster |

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
