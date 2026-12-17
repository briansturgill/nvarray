# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-16 21:13 MST on **fluffy**

**4462 benchmark measurements** · **2231 NumPy comparisons**

nvarray faster than NumPy: **2208/2231**
Median nvarray vs NumPy: **2.77× faster** · Average nvarray vs NumPy: **4.42× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: sqrt **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 10,873.9 | 15,212.1 | 1.40× slower |
| Output reuse: negative **NumPy wins** | 4 × 4 × 8, reversed float64 input and stepped output | 476.5 | 631.0 | 1.32× slower |
| Output reuse: invert **NumPy wins** | 4 × 4 × 8, reversed bool input and stepped output | 484.0 | 614.0 | 1.27× slower |
| Output reuse: sqrt **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 538.5 | 665.5 | 1.24× slower |
| Output reuse: absolute **NumPy wins** | 4 × 4 × 8, reversed int64 input and stepped output | 520.5 | 637.5 | 1.22× slower |
| Output reuse: positive **NumPy wins** | 4 × 4 × 8, reversed float64 input and stepped output | 505.5 | 618.0 | 1.22× slower |
| Output reuse: invert **NumPy wins** | 4 × 4 × 8, reversed int64 input and stepped output | 506.5 | 616.5 | 1.22× slower |
| Output reuse: sin **NumPy wins** | 4 × 512 × 8, stepped int64 input and float64 output | 220,636.7 | 237,868.9 | 1.08× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,597.1 | 3,855.2 | 1.07× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 3,647.6 | 3,883.2 | 1.06× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 8,725.8 | 9,211.9 | 1.06× slower |
| Column-major output: less **NumPy wins** | 128 × 256, float64, transposed | 6,329.7 | 6,648.8 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 65.5 | 68.0 | 1.04× slower |
| Output reuse: sin **NumPy wins** | 4 × 4 × 8, stepped int64 input and float64 output | 1,208.0 | 1,241.1 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 68.0 | 1.02× slower |
| Column-major output: add **NumPy wins** | 128 × 256, float64, transposed | 9,199.9 | 9,279.9 | 1.01× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 9,028.9 | 9,103.9 | 1.01× slower |
| Overlapping slice assignment **NumPy wins** | 128 × 31, stepped int64 | 3,113.1 | 3,138.6 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 67.5 | 1.01× slower |
| argsort **NumPy wins** | 16 × 64, finite float64, strided axis 0 | 6,503.8 | 6,545.8 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.5 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 53.5 | 53.5 | same speed |
| Array method: tobytes | 3 elements | 98.1 | 97.9 | 1.00× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,566.8 | 8,481.3 | 1.01× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,541.3 | 8,452.8 | 1.01× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,556.8 | 8,461.8 | 1.01× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,781.9 | 10,564.4 | 1.02× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,569.3 | 8,393.3 | 1.02× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,346.3 | 6,208.2 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,435.9 | 85,337.8 | 1.02× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,559.3 | 8,347.3 | 1.03× faster |
| Array method: tolist | 3 elements | 136.3 | 132.3 | 1.03× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,336.2 | 6,139.2 | 1.03× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,732.2 | 5,553.7 | 1.03× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,407.8 | 6,199.7 | 1.03× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,362.8 | 6,149.7 | 1.03× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,765.7 | 5,562.2 | 1.04× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,386.3 | 6,153.2 | 1.04× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,746.7 | 5,518.7 | 1.04× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,805.2 | 5,550.7 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,899.9 | 70,093.7 | 1.05× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,595.6 | 3,406.6 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 228.5 | 216.1 | 1.06× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,863.2 | 5,535.7 | 1.06× faster |
| Array method: tolist | 1,024 elements | 17,281.0 | 16,298.0 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,833.1 | 3,465.6 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 229.0 | 207.0 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,884.3 | 65,588.1 | 1.11× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,685.1 | 3,307.6 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,982.3 | 51,394.0 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 498.0 | 429.5 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,208.7 | 1,041.0 | 1.16× faster |
| Array method: transpose | 3 elements | 191.5 | 163.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 192.0 | 163.0 | 1.18× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,521.6 | 2,970.6 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 272.6 | 226.7 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.5 | 119.0 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 14,720.6 | 11,937.0 | 1.23× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 4,993.2 | 4,033.2 | 1.24× faster |
| Array method: reshape | 1,024 elements | 176.2 | 142.0 | 1.24× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,030.2 | 4,019.7 | 1.25× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 10,722.9 | 8,481.8 | 1.26× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 46,280.8 | 36,266.9 | 1.28× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,641.2 | 3,633.1 | 1.28× faster |
| zeros | 1,024 elements | 210.9 | 163.9 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 840.0 | 650.0 | 1.29× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,052.8 | 5,456.7 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 113.6 | 86.2 | 1.32× faster |
| Array method: ravel | 3 elements | 119.7 | 90.6 | 1.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Column-major output: add | 16 × 8, float64, transposed | 368.0 | 275.5 | 1.34× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,040.0 | 9,695.0 | 1.35× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,179.6 | 1,617.6 | 1.35× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,260.0 | 9,830.0 | 1.35× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,171.8 | 6,038.7 | 1.35× faster |
| Array method: reshape | 3 elements | 167.9 | 123.5 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,436.0 | 1,054.0 | 1.36× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 371.0 | 271.5 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 400.0 | 1.38× faster |
| in-place power | 3 elements | 550.0 | 400.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,045.0 | 9,470.0 | 1.38× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 355.0 | 257.5 | 1.38× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 355.5 | 257.5 | 1.38× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 452,220.4 | 325,838.9 | 1.39× faster |
| sqrt | 1,024 elements | 579.1 | 417.0 | 1.39× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 4,883.2 | 3,439.6 | 1.42× faster |
| Column-major output: less | 16 × 8, float64, transposed | 340.5 | 239.0 | 1.42× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 11,580.0 | 8,106.8 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 300.0 | 1.43× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 376,930.5 | 262,240.9 | 1.44× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,312.7 | 3,679.6 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 349.0 | 241.5 | 1.45× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 350.0 | 242.0 | 1.45× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,083.6 | 1,437.6 | 1.45× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 345.0 | 238.0 | 1.45× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 348.0 | 238.5 | 1.46× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,927.7 | 3,368.1 | 1.46× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,565.0 | 1,067.5 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,741.7 | 1,865.8 | 1.47× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 350.0 | 238.0 | 1.47× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 333,424.3 | 226,615.0 | 1.47× faster |
| nvarray | 3 elements | 135.9 | 91.5 | 1.49× faster |
| empty | 3 elements | 129.7 | 86.8 | 1.49× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 328.0 | 219.5 | 1.49× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 335.5 | 224.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 599.9 | 400.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 600.0 | 400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 900.0 | 1.50× faster |
| nvarray | 1,024 elements | 202.5 | 135.0 | 1.50× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 391.0 | 260.5 | 1.50× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 11,150.9 | 7,417.8 | 1.50× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,548.2 | 3,687.6 | 1.50× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 360.5 | 239.0 | 1.51× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 360.5 | 238.5 | 1.51× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 365.0 | 241.0 | 1.51× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,998.5 | 3,297.0 | 1.52× faster |
| random.rand | 1,024 elements | 3,740.6 | 2,460.1 | 1.52× faster |
| float64 | scalar 1,024 | 124.0 | 81.5 | 1.52× faster |
| Column-major output: add | 16 × 8, int64, transposed | 366.0 | 240.5 | 1.52× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 399.0 | 261.5 | 1.53× faster |
| Column-major output: square | 16 × 8, float64, transposed | 329.0 | 215.0 | 1.53× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,229.1 | 9,938.4 | 1.53× faster |
| float64 | scalar 3 | 123.5 | 80.5 | 1.53× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 324.0 | 211.0 | 1.54× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,230.0 | 1.54× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,417.7 | 3,514.1 | 1.54× faster |
| arctan | 1,024 elements | 3,487.5 | 2,261.0 | 1.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 850.0 | 550.0 | 1.55× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 369.5 | 239.0 | 1.55× faster |
| less | 1,024 elements | 406.2 | 262.5 | 1.55× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 490,466.9 | 316,947.0 | 1.55× faster |
| Array method: all | 1,024 elements | 799.4 | 516.3 | 1.55× faster |
| empty | 1,024 elements | 155.8 | 100.3 | 1.55× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| sqrt out | 512 elements | 475.0 | 305.0 | 1.56× faster |
| squared length | 16,384 values, stepped bool | 5,109.2 | 3,277.1 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,950.0 | 1.56× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 483.0 | 309.5 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| multiply | 1,024 elements | 446.5 | 284.1 | 1.57× faster |
| integer subtract | 1,024 elements, int64 | 467.9 | 297.6 | 1.57× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,790.0 | 3,680.0 | 1.57× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 330.0 | 209.5 | 1.58× faster |
| less equal | 1,024 elements | 426.2 | 270.1 | 1.58× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,810.0 | 3,680.0 | 1.58× faster |
| integer less | 1,024 elements, int64 | 396.7 | 250.0 | 1.59× faster |
| integer multiply | 1,024 elements, int64 | 607.0 | 381.3 | 1.59× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,321.6 | 9,621.9 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 399.9 | 250.7 | 1.60× faster |
| iterable | 3 elements | 111.0 | 69.5 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 332.5 | 208.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: subtract | 512 × 3, float64 | 680.0 | 425.0 | 1.60× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 238.0 | 148.5 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 399.9 | 249.5 | 1.60× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,079.0 | 3,789.0 | 1.60× faster |
| zeros | 3 elements | 135.0 | 84.1 | 1.61× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 881.5 | 549.0 | 1.61× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| integer equal | 1,024 elements, int64 | 416.5 | 258.7 | 1.61× faster |
| integer greater equal | 1,024 elements, int64 | 401.7 | 249.3 | 1.61× faster |
| iterable | 1,024 elements | 112.0 | 69.5 | 1.61× faster |
| array | 3 elements | 223.7 | 138.4 | 1.62× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 400.0 | 247.0 | 1.62× faster |
| greater equal | 1,024 elements | 428.5 | 264.3 | 1.62× faster |
| greater | 1,024 elements | 422.8 | 260.3 | 1.62× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,507.5 | 15,081.6 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 650.0 | 400.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 2,442.7 | 1,494.4 | 1.63× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| equal | 1,024 elements | 408.3 | 249.5 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| integer operator.subtract | 1,024 elements, int64 | 496.5 | 299.8 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 13,243.5 | 7,966.8 | 1.66× faster |
| integer operator.equal | 1,024 elements, int64 | 419.8 | 252.5 | 1.66× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,150.0 | 5,500.0 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 413.4 | 248.0 | 1.67× faster |
| bitwise and | 1,024 elements | 491.6 | 294.5 | 1.67× faster |
| Array method: copy | 1,024 elements | 328.5 | 196.6 | 1.67× faster |
| trunc | 3 elements | 240.5 | 143.5 | 1.68× faster |
| random.seed | seed value | 1,596.1 | 951.5 | 1.68× faster |
| deg2rad | 3 elements | 213.8 | 127.4 | 1.68× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,272.6 | 1,945.6 | 1.68× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 12,571.5 | 7,473.8 | 1.68× faster |
| radians | 3 elements | 225.1 | 133.7 | 1.68× faster |
| integer operator.greater | 1,024 elements, int64 | 418.1 | 248.3 | 1.68× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 950.0 | 1.68× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 240.5 | 142.5 | 1.69× faster |
| arcsinh | 1,024 elements | 6,878.5 | 4,074.0 | 1.69× faster |
| Output reuse: abs | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 442.4 | 261.8 | 1.69× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| isnan | 1,024 elements | 386.0 | 227.0 | 1.70× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 489,373.8 | 287,399.3 | 1.70× faster |
| operator.xor | 1,024 elements | 489.4 | 287.2 | 1.70× faster |
| floor divide | 1,024 elements | 5,081.4 | 2,974.8 | 1.71× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,500.0 | 1.71× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 275.0 | 1.71× faster |
| fabs | 3 elements | 234.5 | 137.0 | 1.71× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 745.0 | 435.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| isinf | 1,024 elements | 388.5 | 226.5 | 1.72× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,582.0 | 7,914.3 | 1.72× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,650.9 | 13,188.0 | 1.72× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,506.1 | 2,033.1 | 1.72× faster |
| Output reuse: multiply | 512 × 3, float64 | 690.0 | 400.0 | 1.72× faster |
| sin out | 8 elements | 320.0 | 185.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 1,300.0 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| bitwise or | 1,024 elements | 514.2 | 296.3 | 1.74× faster |
| integer operator.multiply | 1,024 elements, int64 | 626.3 | 360.1 | 1.74× faster |
| integer not equal | 1,024 elements, int64 | 432.2 | 248.2 | 1.74× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,600.0 | 5,500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 730.0 | 1.75× faster |
| Array method: flatten | 1,024 elements | 345.0 | 196.7 | 1.75× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 205.0 | 1.76× faster |
| not equal | 1,024 elements | 439.0 | 249.7 | 1.76× faster |
| fromiter | 3 elements | 430.5 | 244.5 | 1.76× faster |
| Array method: copy | 3 elements | 174.5 | 98.9 | 1.76× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 244.5 | 138.5 | 1.77× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,525.0 | 5,960.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 260.0 | 1.77× faster |
| bitwise xor | 1,024 elements | 517.0 | 292.2 | 1.77× faster |
| integer operator.less | 1,024 elements, int64 | 438.9 | 247.9 | 1.77× faster |
| count nonzero | 16,384 values, packed bool | 815.0 | 457.5 | 1.78× faster |
| Output reuse: divmod | 8 × 3, float64 | 840.0 | 470.0 | 1.79× faster |
| Output reuse: negative | 512 × 3, float64 | 520.0 | 290.0 | 1.79× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 521.6 | 290.7 | 1.79× faster |
| Output reuse: maximum | 512 × 3, float64 | 880.0 | 490.0 | 1.80× faster |
| isclose | 128 × 128, strided float64, broadcast column | 49,492.9 | 27,551.1 | 1.80× faster |
| Output reuse: minimum | 512 × 3, float64 | 890.0 | 495.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 899.9 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 6,110.0 | 3,390.0 | 1.80× faster |
| remainder | 3 elements | 252.4 | 139.8 | 1.81× faster |
| logical or | 1,024 elements | 749.3 | 414.8 | 1.81× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 236.0 | 130.5 | 1.81× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,270.0 | 700.0 | 1.81× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 501.3 | 275.9 | 1.82× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,201.5 | 2,312.1 | 1.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,945.0 | 1,070.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| arcsinh | 3 elements | 255.5 | 140.0 | 1.83× faster |
| empty like | 3 elements | 205.5 | 112.5 | 1.83× faster |
| sinh | 3 elements | 253.0 | 138.5 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 452.0 | 247.4 | 1.83× faster |
| logical and | 1,024 elements | 749.9 | 410.3 | 1.83× faster |
| divide | 1,024 elements | 461.3 | 252.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 599.9 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 599.9 | 1.83× faster |
| logical xor | 3 elements | 244.7 | 133.3 | 1.84× faster |
| random.uniform | 1,024 elements | 4,754.7 | 2,587.1 | 1.84× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 961.0 | 521.5 | 1.84× faster |
| integer minimum | 1,024 elements, int64 | 444.1 | 240.7 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| integer add | 3 elements, int64 | 242.4 | 130.9 | 1.85× faster |
| mod | 3 elements | 262.2 | 141.5 | 1.85× faster |
| Output reuse: exp | 512 × 3, float64 | 4,605.0 | 2,485.0 | 1.85× faster |
| Array method: flatten | 3 elements | 188.6 | 101.7 | 1.85× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| frombuffer.writable | 1,024 elements | 188.5 | 101.5 | 1.86× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 595.0 | 320.0 | 1.86× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,163.0 | 4,390.0 | 1.86× faster |
| ndim | 1,024 elements | 159.0 | 85.5 | 1.86× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,000.0 | 1.86× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 665.5 | 357.5 | 1.86× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| ndim | 3 elements | 158.5 | 85.0 | 1.86× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 375.0 | 1.87× faster |
| Arguments: fromiter count | 8 Python integers | 580.0 | 310.0 | 1.87× faster |
| expm1 | 3 elements | 239.5 | 128.0 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 5,100.0 | 1.87× faster |
| where(condition): 1d | 8 elements | 300.0 | 160.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: divide | 512 × 3, float64 | 750.0 | 400.0 | 1.88× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,520.0 | 810.0 | 1.88× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,600.0 | 1.88× faster |
| log1p | 3 elements | 243.5 | 129.5 | 1.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| arcsin | 3 elements | 241.5 | 128.0 | 1.89× faster |
| Arguments: bincount weights | 512 elements | 1,000.0 | 530.0 | 1.89× faster |
| divide | 3 elements | 240.6 | 127.4 | 1.89× faster |
| concatenate | 1,024 elements | 749.0 | 396.5 | 1.89× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,147.5 | 6,429.3 | 1.89× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 605.0 | 320.0 | 1.89× faster |
| concatenate | 3 elements | 396.5 | 209.0 | 1.90× faster |
| log10 | 3 elements | 245.0 | 129.0 | 1.90× faster |
| true divide | 3 elements | 242.6 | 127.7 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| rad2deg | 3 elements | 216.2 | 113.7 | 1.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| degrees | 3 elements | 217.2 | 114.0 | 1.91× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 550.0 | 1.91× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 550.0 | 1.91× faster |
| allclose | 128 × 128, strided float64, broadcast column | 50,105.0 | 26,216.0 | 1.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 360.0 | 1.92× faster |
| frombuffer.writable | 3 elements | 185.0 | 96.5 | 1.92× faster |
| integer maximum | 1,024 elements, int64 | 439.2 | 228.9 | 1.92× faster |
| integer multiply | 3 elements, int64 | 251.1 | 130.8 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 500.0 | 1.92× faster |
| subtract | 1,024 elements | 441.6 | 229.7 | 1.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,600.0 | 1.92× faster |
| Arguments: bincount weights | 8 elements | 385.0 | 200.0 | 1.93× faster |
| integer subtract | 3 elements, int64 | 241.2 | 124.9 | 1.93× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 375.0 | 194.0 | 1.93× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: positive | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| exp | 1,024 elements | 3,241.5 | 1,675.0 | 1.94× faster |
| Output reuse: clip | 512 × 3, float64 | 1,840.0 | 950.0 | 1.94× faster |
| logical or | 3 elements | 247.2 | 127.6 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| floor divide | 3 elements | 259.5 | 133.8 | 1.94× faster |
| trunc | 1,024 elements | 417.5 | 215.0 | 1.94× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,225.6 | 1,143.0 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 200.0 | 1.95× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 400.0 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 232.5 | 119.0 | 1.95× faster |
| arctan | 3 elements | 242.5 | 124.0 | 1.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| log2 | 3 elements | 241.0 | 123.0 | 1.96× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.0 | 7,700.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 280.0 | 1.96× faster |
| fmin | 1,024 elements | 474.5 | 241.5 | 1.96× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 300.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| log1p | 1,024 elements | 4,963.0 | 2,504.0 | 1.98× faster |
| true divide | 1,024 elements | 506.0 | 255.0 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,345.0 | 3,685.0 | 1.99× faster |
| Array method: astype | 3 elements | 222.4 | 111.5 | 1.99× faster |
| add | 1,024 elements | 431.5 | 216.0 | 2.00× faster |
| expm1 | 1,024 elements | 3,879.0 | 1,941.5 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 999.9 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 999.9 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 999.9 | 500.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: less | 512 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Output reuse: less equal | 512 × 3, float64 | 630.0 | 315.0 | 2.00× faster |
| Output reuse: greater | 512 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 499.9 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 399.9 | 2.00× faster |
| fmax | 1,024 elements | 477.5 | 238.0 | 2.01× faster |
| exp | 3 elements | 248.5 | 123.5 | 2.01× faster |
| unique: return counts | 512 elements | 7,170.0 | 3,560.0 | 2.01× faster |
| logical not | 1,024 elements | 707.9 | 351.2 | 2.02× faster |
| Output reuse: equal | 512 × 3, float64 | 625.0 | 310.0 | 2.02× faster |
| arctan2 | 3 elements | 260.0 | 128.8 | 2.02× faster |
| square | 1,024 elements | 415.5 | 205.5 | 2.02× faster |
| operator.divmod | 3 elements | 573.1 | 283.4 | 2.02× faster |
| Array method: min | 1,024 elements | 453.7 | 224.2 | 2.02× faster |
| integer divmod | 3 elements, int64 | 572.5 | 282.4 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| minimum | 1,024 elements | 459.6 | 226.1 | 2.03× faster |
| log | 3 elements | 247.0 | 121.5 | 2.03× faster |
| column stack | 1,024 elements | 1,711.0 | 836.5 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 1,100.0 | 2.05× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 900.0 | 440.0 | 2.05× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 900.0 | 440.0 | 2.05× faster |
| Output reuse: fmin | 512 × 3, float64 | 880.0 | 430.0 | 2.05× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 200.0 | 2.05× faster |
| isnan | 3 elements | 236.0 | 115.0 | 2.05× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,329.6 | 1,619.6 | 2.06× faster |
| Array method: max | 1,024 elements | 458.8 | 222.4 | 2.06× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 51,769.0 | 25,080.5 | 2.06× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: fmax | 512 × 3, float64 | 890.0 | 430.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 3,818.7 | 1,843.0 | 2.07× faster |
| Output reuse: power | 512 × 3, float64 | 10,660.0 | 5,140.0 | 2.07× faster |
| copy | 1,024 elements | 481.5 | 232.0 | 2.08× faster |
| copy | 3 elements | 300.0 | 144.5 | 2.08× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| signbit | 3 elements | 235.0 | 113.0 | 2.08× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| square | 3 elements | 238.5 | 114.5 | 2.08× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| sign | 1,024 elements | 697.6 | 334.7 | 2.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,380.0 | 1,140.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| nanmax | 1,024 elements, finite/NaN | 1,816.1 | 866.0 | 2.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 2,780.0 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| in-place bitwise xor | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 580.0 | 2.10× faster |
| bitwise or | 3 elements | 252.0 | 119.8 | 2.10× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 6,400.0 | 2.11× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 270.0 | 2.11× faster |
| maximum | 1,024 elements | 452.9 | 214.5 | 2.11× faster |
| left shift | 3 elements | 243.7 | 115.4 | 2.11× faster |
| integer floor divide | 3 elements, int64 | 253.3 | 119.9 | 2.11× faster |
| rint | 3 elements | 229.5 | 108.5 | 2.12× faster |
| integer equal | 3 elements, int64 | 243.3 | 114.9 | 2.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| empty like | 1,024 elements | 238.5 | 112.5 | 2.12× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 955.0 | 450.0 | 2.12× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,489.1 | 701.5 | 2.12× faster |
| integer operator.add | 3 elements, int64 | 278.9 | 131.3 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 240.0 | 2.12× faster |
| fmin.different | 1,024 elements | 446.5 | 210.0 | 2.13× faster |
| isfinite | 3 elements | 247.0 | 116.0 | 2.13× faster |
| floor | 1,024 elements | 368.8 | 173.0 | 2.13× faster |
| abs | 1,024 elements | 374.6 | 175.7 | 2.13× faster |
| negative | 1,024 elements | 376.1 | 176.4 | 2.13× faster |
| Output reuse: isinf | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| isinf | 3 elements | 247.5 | 116.0 | 2.13× faster |
| integer less | 3 elements, int64 | 242.5 | 113.5 | 2.14× faster |
| sin | 3 elements | 220.1 | 103.0 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| bitwise and | 3 elements | 246.0 | 114.8 | 2.14× faster |
| bitwise xor | 3 elements | 255.6 | 119.1 | 2.15× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,750.0 | 5,000.0 | 2.15× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| right shift | 1,024 elements | 539.5 | 250.1 | 2.16× faster |
| Output reuse: not equal | 512 × 3, float64 | 680.0 | 315.0 | 2.16× faster |
| isscalar | 1,024 elements | 532.5 | 246.5 | 2.16× faster |
| isscalar | 3 elements | 530.5 | 245.5 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 910.0 | 420.0 | 2.17× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| Output reuse: sinh | 8 × 3, float64 | 455.0 | 210.0 | 2.17× faster |
| squared length | 16,384 values, packed bool | 817.5 | 377.0 | 2.17× faster |
| Arguments: astype dtype | 512 × 3, float64 | 565.0 | 260.0 | 2.17× faster |
| integer pow | 3 elements, int64 | 252.3 | 116.0 | 2.17× faster |
| Array method: astype | 1,024 elements | 455.9 | 209.6 | 2.18× faster |
| integer power | 3 elements, int64 | 252.1 | 115.9 | 2.18× faster |
| absolute | 1,024 elements | 378.7 | 174.0 | 2.18× faster |
| 3D vector component-wise division | pre-existing rows | 261.5 | 120.0 | 2.18× faster |
| integer not equal | 3 elements, int64 | 242.0 | 111.0 | 2.18× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 220.0 | 2.18× faster |
| integer add | 1,024 elements, int64 | 482.9 | 221.0 | 2.19× faster |
| integer operator.multiply | 3 elements, int64 | 265.1 | 121.2 | 2.19× faster |
| integer negative | 1,024 elements, int64 | 404.9 | 185.1 | 2.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 480.0 | 2.19× faster |
| 2D vector component-wise division | pre-existing rows | 271.2 | 123.8 | 2.19× faster |
| integer minimum | 3 elements, int64 | 240.8 | 109.9 | 2.19× faster |
| right shift | 3 elements | 255.7 | 116.6 | 2.19× faster |
| bitwise not | 3 elements | 213.6 | 97.3 | 2.20× faster |
| Output reuse: cos | 512 × 3, float64 | 5,800.0 | 2,640.0 | 2.20× faster |
| integer operator.negative | 1,024 elements, int64 | 391.8 | 178.3 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 5,000.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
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
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 499.9 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 499.9 | 2.20× faster |
| size | 3 elements | 196.0 | 89.0 | 2.20× faster |
| ceil | 1,024 elements | 375.9 | 170.6 | 2.20× faster |
| signbit | 1,024 elements | 356.0 | 161.5 | 2.20× faster |
| isfinite | 1,024 elements | 382.5 | 173.5 | 2.20× faster |
| integer negative | 3 elements, int64 | 214.8 | 97.3 | 2.21× faster |
| size | 1,024 elements | 196.5 | 89.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| Output reuse: arccos | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,700.0 | 2.21× faster |
| integer greater equal | 3 elements, int64 | 244.6 | 110.5 | 2.21× faster |
| operator.left shift | 1,024 elements | 524.8 | 236.9 | 2.22× faster |
| cos | 3 elements | 221.9 | 100.1 | 2.22× faster |
| integer greater | 3 elements, int64 | 245.4 | 110.7 | 2.22× faster |
| integer less equal | 3 elements, int64 | 249.5 | 112.5 | 2.22× faster |
| integer remainder | 3 elements, int64 | 241.4 | 108.8 | 2.22× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 22,064.4 | 9,944.4 | 2.22× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 534.5 | 240.5 | 2.22× faster |
| not equal | 3 elements | 247.6 | 111.3 | 2.22× faster |
| integer mod | 3 elements, int64 | 253.4 | 113.9 | 2.22× faster |
| equal | 3 elements | 246.4 | 110.5 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| rint | 1,024 elements | 415.0 | 186.0 | 2.23× faster |
| bitwise invert | 3 elements | 216.8 | 97.0 | 2.24× faster |
| greater equal | 3 elements | 261.1 | 116.8 | 2.24× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,639.6 | 6,978.8 | 2.24× faster |
| invert | 3 elements | 217.4 | 97.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 4,500.0 | 2.24× faster |
| operator.floordiv | 3 elements | 277.0 | 123.4 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,450.0 | 2.25× faster |
| less | 3 elements | 254.0 | 113.0 | 2.25× faster |
| operator.right shift | 3 elements | 270.1 | 120.1 | 2.25× faster |
| less equal | 3 elements | 250.6 | 111.4 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| Output reuse: negative | 8 × 3, float64 | 315.0 | 140.0 | 2.25× faster |
| integer maximum | 3 elements, int64 | 244.4 | 108.5 | 2.25× faster |
| hypot | 3 elements | 257.9 | 114.4 | 2.25× faster |
| arcsin | 1,024 elements | 4,134.0 | 1,832.0 | 2.26× faster |
| integer operator.subtract | 3 elements, int64 | 283.4 | 125.2 | 2.26× faster |
| logical and | 3 elements | 258.8 | 114.3 | 2.26× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,540.0 | 680.0 | 2.26× faster |
| minimum | 3 elements | 247.8 | 109.4 | 2.27× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 218.0 | 96.2 | 2.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,800.0 | 3,000.0 | 2.27× faster |
| atleast 1d | 3 elements | 203.0 | 89.5 | 2.27× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,520.0 | 670.0 | 2.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,300.0 | 2.27× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,900.0 | 2.27× faster |
| greater | 3 elements | 261.7 | 115.1 | 2.27× faster |
| column stack | 3 elements | 1,106.5 | 486.5 | 2.27× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 500.0 | 2.28× faster |
| tan | 3 elements | 227.5 | 99.7 | 2.28× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 14,679.1 | 6,431.3 | 2.28× faster |
| integer absolute | 3 elements, int64 | 215.6 | 94.3 | 2.29× faster |
| pow | 1,024 elements | 6,814.9 | 2,974.8 | 2.29× faster |
| sign | 3 elements | 220.2 | 96.1 | 2.29× faster |
| left shift | 1,024 elements | 527.8 | 230.3 | 2.29× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 14,700.1 | 6,407.3 | 2.29× faster |
| integer abs | 3 elements, int64 | 215.8 | 93.9 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| maximum | 3 elements | 248.8 | 108.0 | 2.30× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 460.0 | 2.30× faster |
| arccos | 3 elements | 232.2 | 100.7 | 2.31× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| integer operator.greater equal | 3 elements, int64 | 264.9 | 114.5 | 2.31× faster |
| sqrt | 3 elements | 211.8 | 91.5 | 2.31× faster |
| copysign | 3 elements | 258.5 | 111.5 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,250.0 | 8,300.0 | 2.32× faster |
| copysign | 1,024 elements | 733.5 | 316.0 | 2.32× faster |
| atleast 1d | 1,024 elements | 205.5 | 88.5 | 2.32× faster |
| isclose | 128 × 128, strided int64, broadcast column | 49,810.5 | 21,438.8 | 2.32× faster |
| integer operator.remainder | 3 elements, int64 | 261.0 | 112.3 | 2.32× faster |
| operator.right shift | 1,024 elements | 568.6 | 244.3 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| atleast 2d | 1,024 elements | 374.0 | 160.0 | 2.34× faster |
| fmin | 3 elements | 266.0 | 113.5 | 2.34× faster |
| atleast 2d | 3 elements | 374.5 | 159.5 | 2.35× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 474.5 | 202.0 | 2.35× faster |
| integer operator.power | 3 elements, int64 | 262.3 | 111.4 | 2.35× faster |
| result type | 1,024 elements | 165.3 | 70.2 | 2.35× faster |
| reshape | 1,024 elements | 506.5 | 215.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 2,630.0 | 2.36× faster |
| result type | 3 elements | 164.9 | 69.6 | 2.37× faster |
| integer operator.add | 1,024 elements, int64 | 517.9 | 218.2 | 2.37× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 736.0 | 310.0 | 2.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 890.5 | 374.5 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,770.0 | 2,845.0 | 2.38× faster |
| integer positive | 3 elements, int64 | 224.9 | 94.5 | 2.38× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,360.0 | 990.0 | 2.38× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,039.5 | 434.5 | 2.39× faster |
| fmax | 3 elements | 269.5 | 112.5 | 2.40× faster |
| operator.left shift | 3 elements | 271.9 | 113.5 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 994.0 | 413.5 | 2.40× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 420.0 | 2.40× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,262.6 | 1,356.6 | 2.40× faster |
| integer operator.less | 3 elements, int64 | 262.5 | 109.1 | 2.41× faster |
| operator.xor | 3 elements | 265.7 | 110.4 | 2.41× faster |
| abs | 3 elements | 219.3 | 91.0 | 2.41× faster |
| negative | 3 elements | 220.3 | 91.4 | 2.41× faster |
| integer operator.less equal | 3 elements, int64 | 263.7 | 109.4 | 2.41× faster |
| clip | 64 × 64, int64, broadcast array bounds | 8,339.8 | 3,457.1 | 2.41× faster |
| vstack | 1,024 elements | 1,689.0 | 700.0 | 2.41× faster |
| arccos | 1,024 elements | 4,364.5 | 1,807.9 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,150.0 | 4,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| positive | 3 elements | 217.5 | 90.0 | 2.42× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 435.0 | 180.0 | 2.42× faster |
| absolute | 3 elements | 220.8 | 91.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 761.5 | 313.5 | 2.43× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.8 | 110.4 | 2.43× faster |
| integer operator.greater | 3 elements, int64 | 263.5 | 108.2 | 2.44× faster |
| divmod | 1,024 elements | 5,185.8 | 2,129.3 | 2.44× faster |
| integer operator.not equal | 3 elements, int64 | 266.1 | 109.2 | 2.44× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 205.0 | 2.44× faster |
| Array method: prod | 3 elements | 433.0 | 177.5 | 2.44× faster |
| integer abs | 1,024 elements, int64 | 446.6 | 183.0 | 2.44× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,670.0 | 1,090.0 | 2.45× faster |
| unravel index | 3 elements | 521.0 | 212.5 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 240.0 | 2.46× faster |
| integer operator.bitwise or | 3 elements, int64 | 276.8 | 112.5 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,850.0 | 4,000.0 | 2.46× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,600.0 | 4,710.0 | 2.46× faster |
| searchsorted | 1,024 elements | 9,700.4 | 3,937.2 | 2.46× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,060.0 | 430.0 | 2.47× faster |
| 3D vector absolute value | pre-existing rows | 230.0 | 93.1 | 2.47× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| floor | 3 elements | 217.3 | 87.9 | 2.47× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,360.0 | 550.0 | 2.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,186.1 | 479.2 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 4,400.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,400.0 | 2.48× faster |
| Arguments: tobytes order | 512 × 3, float64 | 830.0 | 335.0 | 2.48× faster |
| integer absolute | 1,024 elements, int64 | 479.0 | 193.0 | 2.48× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,957.9 | 4,414.7 | 2.48× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,884.3 | 3,573.1 | 2.49× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 635.0 | 2.49× faster |
| bincount | 3 elements | 270.0 | 108.5 | 2.49× faster |
| bitwise invert | 1,024 elements | 456.7 | 183.1 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,000.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Output reuse: log10 | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| frombuffer | 3 elements | 220.0 | 88.0 | 2.50× faster |
| frombuffer | 1,024 elements | 220.0 | 88.0 | 2.50× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.1 | 180.0 | 2.50× faster |
| operator.divmod | 1,024 elements | 1,990.3 | 795.3 | 2.50× faster |
| 2D vector absolute value | pre-existing rows | 228.1 | 91.1 | 2.50× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,932.2 | 1,968.1 | 2.51× faster |
| integer positive | 1,024 elements, int64 | 454.9 | 181.5 | 2.51× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,018.9 | 4,389.7 | 2.51× faster |
| Array method: min | 3 elements | 352.5 | 140.4 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,900.0 | 2.51× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,560.1 | 5,789.2 | 2.52× faster |
| power | 1,024 elements | 7,110.6 | 2,824.6 | 2.52× faster |
| Array method: max | 3 elements | 361.6 | 143.4 | 2.52× faster |
| around.decimals | 3 elements | 1,563.6 | 619.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,800.0 | 2.53× faster |
| Output reuse: copysign | 8 × 3, float64 | 455.0 | 180.0 | 2.53× faster |
| invert | 1,024 elements | 446.7 | 176.7 | 2.53× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 3D vector unary plus | pre-existing rows | 236.0 | 93.3 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,750.0 | 3,850.0 | 2.53× faster |
| arange | 3 elements | 270.5 | 106.8 | 2.53× faster |
| logical not | 3 elements | 246.8 | 97.4 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,650.0 | 4,200.0 | 2.54× faster |
| integer operator.absolute | 1,024 elements, int64 | 447.9 | 176.6 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| ceil | 3 elements | 218.1 | 85.9 | 2.54× faster |
| unravel index | 1,024 elements | 1,865.1 | 734.5 | 2.54× faster |
| round.decimals | 3 elements | 1,566.6 | 615.5 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| diag | 32 elements | 984.0 | 386.5 | 2.55× faster |
| integer operator.equal | 3 elements, int64 | 277.3 | 108.9 | 2.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,950.0 | 4,300.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 4,200.0 | 2.55× faster |
| integer operator.negative | 3 elements, int64 | 232.9 | 91.3 | 2.55× faster |
| around.decimals | 1,024 elements | 2,151.6 | 843.0 | 2.55× faster |
| integer operator.invert | 3 elements, int64 | 234.8 | 91.9 | 2.55× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| integer operator.positive | 1,024 elements, int64 | 452.8 | 177.0 | 2.56× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,560.0 | 1,390.0 | 2.56× faster |
| bool | scalar 3 | 184.5 | 72.0 | 2.56× faster |
| reshape | 3 elements | 505.0 | 197.0 | 2.56× faster |
| log2 | 1,024 elements | 3,665.5 | 1,426.5 | 2.57× faster |
| nanmin | 1,024 elements, finite/NaN | 1,849.6 | 719.5 | 2.57× faster |
| 3D vector negation | pre-existing rows | 236.2 | 91.6 | 2.58× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,465.0 | 2,890.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| full | 1,024 elements | 721.0 | 278.5 | 2.59× faster |
| power | 3 elements | 274.0 | 105.8 | 2.59× faster |
| pow | 3 elements | 261.0 | 100.7 | 2.59× faster |
| 2D vector unary plus | pre-existing rows | 236.9 | 91.4 | 2.59× faster |
| round.decimals | 1,024 elements | 2,207.6 | 850.0 | 2.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 499.9 | 2.60× faster |
| bool | scalar 1,024 | 186.0 | 71.5 | 2.60× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 4,150.0 | 2.60× faster |
| Output reuse: log | 512 × 3, float64 | 5,565.0 | 2,135.0 | 2.61× faster |
| add | 3 elements | 244.3 | 93.7 | 2.61× faster |
| bitwise not | 1,024 elements | 457.4 | 175.4 | 2.61× faster |
| log | 1,024 elements | 3,692.5 | 1,414.5 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,600.0 | 2.61× faster |
| shape | 1,024 elements | 181.5 | 69.5 | 2.61× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,020.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| vstack | 3 elements | 1,272.5 | 486.0 | 2.62× faster |
| shape | 3 elements | 182.0 | 69.5 | 2.62× faster |
| array equiv | 1,024 elements | 1,333.0 | 508.5 | 2.62× faster |
| sinh | 1,024 elements | 6,485.0 | 2,471.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,450.0 | 3,600.0 | 2.62× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 950.0 | 2.63× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,080.0 | 1,170.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,100.0 | 2.64× faster |
| Output reuse: sin | 512 × 3, float64 | 6,170.0 | 2,340.0 | 2.64× faster |
| diagonal | 1 × 3 | 495.5 | 187.5 | 2.64× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 280.5 | 106.0 | 2.65× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,000.0 | 2.65× faster |
| arctan2 | 1,024 elements | 8,379.3 | 3,161.0 | 2.65× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,476.0 | 933.0 | 2.65× faster |
| transpose | 1 × 3 | 312.0 | 117.5 | 2.66× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 103,209.1 | 38,846.0 | 2.66× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,823.6 | 5,955.7 | 2.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 4,100.0 | 2.66× faster |
| diag | 3 elements | 758.5 | 284.5 | 2.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,350.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| in-place bitwise and | 3 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise or | 3 elements | 800.0 | 300.0 | 2.67× faster |
| in-place right shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| operator.floordiv | 1,024 elements | 1,274.6 | 477.8 | 2.67× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,095.0 | 410.0 | 2.67× faster |
| where(condition): 2d | 512 × 2 | 4,115.0 | 1,540.0 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,380.0 | 890.0 | 2.67× faster |
| Array method: any | 3 elements | 717.0 | 268.0 | 2.68× faster |
| count nonzero | 3 elements | 223.5 | 83.5 | 2.68× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 280.0 | 2.68× faster |
| integer operator.absolute | 3 elements, int64 | 244.1 | 91.1 | 2.68× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 410.0 | 2.68× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,100.0 | 410.0 | 2.68× faster |
| diagonal | 32 × 32 | 502.5 | 187.0 | 2.69× faster |
| 2D vector negation | pre-existing rows | 237.9 | 88.5 | 2.69× faster |
| subtract | 3 elements | 243.6 | 90.6 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| multiply | 3 elements | 244.2 | 90.7 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 4,150.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 4,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,900.0 | 4,400.0 | 2.70× faster |
| Output reuse: not equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: less | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: greater | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,500.0 | 2.71× faster |
| logical xor | 1,024 elements | 851.9 | 314.1 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| integer operator.positive | 3 elements, int64 | 235.5 | 86.7 | 2.72× faster |
| integer divmod | 1,024 elements, int64 | 1,991.6 | 732.9 | 2.72× faster |
| array equal | 1,024 elements | 1,111.5 | 409.0 | 2.72× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 14,500.1 | 5,335.2 | 2.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,300.0 | 2.73× faster |
| sin out | 512 elements | 2,240.0 | 820.0 | 2.73× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,276.1 | 832.5 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 950.0 | 2.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,560.0 | 2.74× faster |
| transpose | 16 × 64 | 309.5 | 113.0 | 2.74× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,000.0 | 730.0 | 2.74× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,676.4 | 3,527.1 | 2.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| nonzero | 3 elements | 414.0 | 150.0 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.5 | 4,200.0 | 2.76× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,900.0 | 1,410.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 780.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,300.0 | 4,800.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,400.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 4,000.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 44,230.8 | 15,910.1 | 2.78× faster |
| eye | 2 × 2 | 752.5 | 270.5 | 2.78× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 4,200.0 | 2.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 280.0 | 2.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 660.0 | 2.79× faster |
| Output reuse: less equal | 8 × 3, float64 | 460.0 | 165.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,300.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,300.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 4,400.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,260.0 | 450.0 | 2.80× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,984.7 | 6,047.2 | 2.81× faster |
| integer operator.invert | 1,024 elements, int64 | 470.8 | 167.4 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 440.0 | 2.82× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 660.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,850.0 | 4,200.0 | 2.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 4,500.0 | 2.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 4,250.0 | 2.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 850.0 | 2.82× faster |
| ones | 1,024 elements | 770.0 | 272.4 | 2.83× faster |
| eye | 32 × 32 | 1,018.5 | 360.0 | 2.83× faster |
| Array method: sum | 1,024 elements | 504.2 | 178.2 | 2.83× faster |
| array equiv | 3 elements | 1,044.5 | 369.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,550.0 | 900.0 | 2.83× faster |
| Arguments: index range | 512 × 3, float64 | 18,000.0 | 6,350.0 | 2.83× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 980.0 | 2.84× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 392.5 | 138.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,950.0 | 4,200.0 | 2.85× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 790.0 | 2.85× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 330.0 | 2.85× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,520.0 | 2,640.0 | 2.85× faster |
| fmin.different | 3 elements | 236.5 | 83.0 | 2.85× faster |
| outer | 1,024 elements | 6,546.0 | 2,295.5 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 4,100.0 | 2.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,630.0 | 570.0 | 2.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 755.0 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| Output reuse: positive | 512 × 3, float64 | 860.0 | 300.0 | 2.87× faster |
| Arguments: unique equal nan | 512 elements | 7,345.0 | 2,560.0 | 2.87× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 275.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 800.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,250.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 900.0 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 4,000.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| full like | 1,024 elements | 890.0 | 306.5 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| flip | 1,024 elements | 346.5 | 118.5 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 4,100.0 | 2.93× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 385.0 | 131.5 | 2.93× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,058.1 | 1,044.5 | 2.93× faster |
| Arguments: reshape copy | 8 × 3, float64 | 850.0 | 290.0 | 2.93× faster |
| 3D vector addition | pre-existing rows | 268.2 | 91.4 | 2.93× faster |
| flip | 3 elements | 348.0 | 118.5 | 2.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D vector addition | pre-existing rows | 265.9 | 90.4 | 2.94× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,053.8 | 6,468.3 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,000.0 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| normalize | 1,024 elements | 1,840.1 | 621.8 | 2.96× faster |
| Output reuse: std | 512 × 3, float64 | 14,780.0 | 4,970.0 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,250.0 | 4,100.0 | 2.99× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,400.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,400.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 4,000.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| trace | 32 × 32 | 762.5 | 254.0 | 3.00× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,225.0 | 740.0 | 3.01× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 14,586.6 | 4,845.7 | 3.01× faster |
| sort | 3 elements, non-monotonic | 576.5 | 191.5 | 3.01× faster |
| squeeze | 1 × 3 | 228.0 | 75.5 | 3.02× faster |
| Array protocol: iter | 3 int64 elements | 439.1 | 145.3 | 3.02× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,671.6 | 552.5 | 3.03× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 155.0 | 3.03× faster |
| 2D vector component-wise multiplication | pre-existing rows | 265.7 | 87.5 | 3.04× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 396.5 | 130.5 | 3.04× faster |
| 2D vector subtraction | pre-existing rows | 273.4 | 89.8 | 3.04× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 730.0 | 3.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| all | 1,024 elements | 1,363.1 | 446.0 | 3.06× faster |
| Output reuse: sum | 512 × 3, float64 | 5,230.0 | 1,710.0 | 3.06× faster |
| intp | scalar 3 | 218.0 | 71.0 | 3.07× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,244.1 | 1,056.5 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 3,450.0 | 3.07× faster |
| count nonzero | 1,024 elements | 507.5 | 165.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 3D vector component-wise multiplication | pre-existing rows | 269.0 | 87.4 | 3.08× faster |
| intp | scalar 1,024 | 217.0 | 70.5 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 5,000.0 | 3.08× faster |
| trace | 1 × 3 | 743.0 | 241.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| integer pow | 1,024 elements, int64 | 1,492.5 | 482.1 | 3.10× faster |
| divmod | 3 elements | 540.2 | 174.3 | 3.10× faster |
| integer power | 1,024 elements, int64 | 1,481.6 | 477.4 | 3.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 3,400.0 | 3.12× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| 3D vector subtraction | pre-existing rows | 282.6 | 90.5 | 3.12× faster |
| fliplr | 1,024 elements | 275.0 | 88.0 | 3.12× faster |
| fliplr | 3 elements | 275.5 | 88.0 | 3.13× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,000.0 | 5,100.0 | 3.14× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 378.5 | 120.5 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| int64 | scalar 1,024 | 220.0 | 70.0 | 3.14× faster |
| frombuffer.offset | 1,024 elements | 410.5 | 130.5 | 3.15× faster |
| interp.periodic | 1,024 elements | 25,044.5 | 7,953.8 | 3.15× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,800.0 | 4,700.0 | 3.15× faster |
| Output reuse: clip | 8 × 3, float64 | 1,480.0 | 470.0 | 3.15× faster |
| int64 | scalar 3 | 220.5 | 70.0 | 3.15× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 394.5 | 125.0 | 3.16× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,352.5 | 428.5 | 3.16× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| frombuffer.offset | 3 elements | 412.5 | 130.5 | 3.16× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,965.0 | 4,730.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 5,000.0 | 3.18× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,380.0 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| random.randint | 1,024 elements | 8,747.8 | 2,747.1 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,700.0 | 3.19× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| array equal | 3 elements | 859.5 | 268.5 | 3.20× faster |
| arange | 1,024 elements | 626.5 | 195.6 | 3.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 4,700.0 | 3.21× faster |
| Array protocol: repr | 1,024 int64 elements | 17,702.0 | 5,502.4 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,000.0 | 3.23× faster |
| integer remainder | 1,024 elements, int64 | 1,617.1 | 501.2 | 3.23× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,230.0 | 380.0 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,050.0 | 1,250.0 | 3.24× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,450.0 | 3.24× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,850.0 | 570.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| Output reuse: right shift | 8 × 3, int64 | 520.0 | 160.0 | 3.25× faster |
| Output reuse: stack | 8 × 3, float64 | 1,755.0 | 540.0 | 3.25× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 11,669.5 | 3,587.6 | 3.25× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,120.0 | 650.0 | 3.26× faster |
| integer operator.power | 1,024 elements, int64 | 1,508.4 | 462.4 | 3.26× faster |
| stack | 1,024 elements | 1,834.8 | 561.2 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,130.0 | 650.0 | 3.28× faster |
| squared length | 128 values, stepped bool | 221.5 | 67.5 | 3.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 4,500.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 4,500.0 | 3.31× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,700.0 | 4,740.0 | 3.31× faster |
| Arguments: index range | 8 × 3, float64 | 1,425.0 | 430.0 | 3.31× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,210.6 | 665.5 | 3.32× faster |
| Array method: sum | 3 elements | 355.7 | 107.0 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,650.0 | 2,000.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| broadcast arrays | 3 elements | 915.0 | 274.5 | 3.33× faster |
| Array method: prod | 1,024 elements | 1,688.6 | 505.5 | 3.34× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,300.0 | 3.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,150.0 | 3.35× faster |
| broadcast arrays | 1,024 elements | 931.5 | 278.0 | 3.35× faster |
| positive | 1,024 elements | 611.1 | 182.2 | 3.35× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,400.0 | 3.36× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 280.0 | 3.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 2,200.0 | 3.36× faster |
| diff | 1,024 elements | 1,601.0 | 475.5 | 3.37× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| integer mod | 1,024 elements, int64 | 1,630.3 | 482.1 | 3.38× faster |
| linspace: dtype=float64 | 512 samples | 3,250.0 | 960.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| Arguments: std correction | 512 × 3, float64 | 16,100.0 | 4,750.0 | 3.39× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| diff | 3 elements | 1,362.5 | 400.5 | 3.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,750.0 | 1,100.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 950.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| cumprod | 1,024 elements | 4,697.8 | 1,371.7 | 3.42× faster |
| matmul | 3 elements | 452.5 | 132.1 | 3.43× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,535.0 | 740.0 | 3.43× faster |
| Arguments: interp period | 512 elements | 10,190.0 | 2,965.0 | 3.44× faster |
| take | 1,024 elements | 1,412.6 | 411.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| log10 | 1,024 elements | 5,390.5 | 1,560.5 | 3.45× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,729.0 | 3,383.1 | 3.47× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| flatnonzero | 3 elements | 747.5 | 215.0 | 3.48× faster |
| random.rand | 3 elements | 437.0 | 125.5 | 3.48× faster |
| moveaxis | 16 × 64 | 2,032.5 | 583.0 | 3.49× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 12,542.0 | 3,588.6 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 800.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 545.0 | 3.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,035.0 | 580.0 | 3.51× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 506.7 | 144.3 | 3.51× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,795.0 | 510.0 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 2,100.0 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,050.0 | 2,000.0 | 3.52× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,726.0 | 3,312.6 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| stack | 3 elements | 1,318.7 | 371.7 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 1,000.0 | 3.55× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,455.0 | 2,100.0 | 3.55× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 290.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 499.8 | 140.5 | 3.56× faster |
| Arguments: take wrap | 8 × 3, float64 | 820.0 | 230.0 | 3.57× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,031.2 | 1,408.6 | 3.57× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,145.0 | 600.0 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| count nonzero | 128 values, packed bool | 195.5 | 54.5 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 504.0 | 140.3 | 3.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| remainder | 1,024 elements | 5,132.0 | 1,423.4 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,720.6 | 476.4 | 3.61× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 515.6 | 142.6 | 3.62× faster |
| mod | 1,024 elements | 4,919.9 | 1,360.0 | 3.62× faster |
| ix  | 1,024 elements | 1,675.6 | 463.0 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,050.0 | 3.62× faster |
| fromiter | 1,024 elements | 13,475.5 | 3,720.1 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| vecdot | 3 elements | 405.5 | 111.5 | 3.64× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.0 | 500.0 | 3.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| Arguments: searchsorted right | 8 elements | 730.0 | 200.0 | 3.65× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 560.0 | 3.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| in-place mod | 1,024 elements | 2,200.0 | 600.0 | 3.67× faster |
| Output reuse: argmax | 8 × 3, float64 | 825.0 | 225.0 | 3.67× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,010.0 | 2,450.0 | 3.68× faster |
| argmax | 1,024 elements | 1,193.1 | 324.0 | 3.68× faster |
| Output reuse: mean | 512 × 3, float64 | 6,265.0 | 1,700.0 | 3.69× faster |
| ones like | 1,024 elements | 1,054.5 | 285.5 | 3.69× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 230.0 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,650.0 | 3.70× faster |
| meshgrid | two 32-element vectors | 8,141.8 | 2,200.6 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,550.0 | 1,500.0 | 3.70× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 270.0 | 3.70× faster |
| Arguments: searchsorted right | 512 elements | 815.0 | 220.0 | 3.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,050.0 | 3.71× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D vector addition | indexed row, tuple as left operand | 507.8 | 136.7 | 3.71× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 532.8 | 143.4 | 3.72× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,265.0 | 340.0 | 3.72× faster |
| squared length | 128 values, packed bool | 195.5 | 52.5 | 3.72× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.0 | 290.0 | 3.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: argmin | 8 × 3, float64 | 820.0 | 220.0 | 3.73× faster |
| squared distance | 1,024 elements | 1,258.4 | 337.5 | 3.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 750.0 | 3.73× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,130.0 | 570.0 | 3.74× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,560.9 | 6,030.2 | 3.74× faster |
| identity | 32 × 32 | 1,480.0 | 395.0 | 3.75× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| ravel multi index | 3 elements | 645.5 | 172.0 | 3.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,730.0 | 460.0 | 3.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 850.0 | 3.76× faster |
| array split | 1,024 elements | 4,417.5 | 1,171.5 | 3.77× faster |
| where | 1,024 elements | 1,055.0 | 279.3 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| Arguments: fromiter count | 512 Python integers | 7,330.0 | 1,940.0 | 3.78× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,615.5 | 1,221.0 | 3.78× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,255.0 | 1,390.0 | 3.78× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 230.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 700.0 | 3.79× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 510.8 | 134.6 | 3.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 178,122.0 | 46,858.8 | 3.80× faster |
| ix  | 3 elements | 1,668.1 | 438.8 | 3.80× faster |
| linalg.norm | 1,024 elements | 1,190.7 | 312.5 | 3.81× faster |
| 3D vector addition | indexed row, tuple as left operand | 523.9 | 137.4 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 799.9 | 3.81× faster |
| 2D vector addition | indexed row, tuple as right operand | 515.2 | 135.0 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| Array method: any | 1,024 elements | 1,054.0 | 276.0 | 3.82× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 516.2 | 135.1 | 3.82× faster |
| linspace: retstep=True | 512 samples | 3,020.0 | 790.0 | 3.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 526.8 | 137.8 | 3.82× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 177,066.0 | 46,258.3 | 3.83× faster |
| identity | 2 × 2 | 1,128.5 | 294.5 | 3.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 525.1 | 136.6 | 3.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| linspace: dtype=int64 | 512 samples | 3,890.0 | 1,010.0 | 3.85× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 951.5 | 247.0 | 3.85× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,850.0 | 480.0 | 3.85× faster |
| 3D vector addition | indexed row, tuple as right operand | 526.6 | 136.6 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| broadcast shapes | 1,024 elements | 902.5 | 233.5 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| matmul | 1,024 elements | 887.3 | 228.6 | 3.88× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 534.5 | 137.7 | 3.88× faster |
| broadcast shapes | 3 elements | 911.0 | 234.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 950.0 | 3.89× faster |
| rollaxis | 16 × 64 | 501.0 | 128.5 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 3,000.0 | 3.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 999.9 | 3.90× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 205.0 | 3.90× faster |
| repeat | 1,024 elements | 1,875.5 | 480.5 | 3.90× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 430.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,100.0 | 3.91× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 515.0 | 131.7 | 3.91× faster |
| rad2deg | 1,024 elements | 1,188.0 | 303.5 | 3.91× faster |
| rollaxis | 1 × 3 | 507.0 | 129.0 | 3.93× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,690.1 | 430.0 | 3.93× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 51,836.1 | 13,174.5 | 3.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 160.0 | 3.94× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 455.0 | 115.5 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 900.0 | 3.94× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,750.0 | 1,200.0 | 3.96× faster |
| 2D vector addition | existing row, tuple as right operand | 432.9 | 109.3 | 3.96× faster |
| Output reuse: var | 512 × 3, float64 | 14,225.0 | 3,590.0 | 3.96× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,070.0 | 270.0 | 3.96× faster |
| integer operator.matmul | 3 elements, int64 | 468.8 | 117.9 | 3.98× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,967.9 | 5,767.7 | 3.98× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 818.0 | 205.0 | 3.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 530.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,200.0 | 1,300.0 | 4.00× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,240.5 | 3,055.0 | 4.01× faster |
| hstack | 1,024 elements | 1,380.9 | 344.5 | 4.01× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,685.0 | 420.0 | 4.01× faster |
| 2D vector addition | existing row, tuple as left operand | 441.2 | 109.7 | 4.02× faster |
| deg2rad | 1,024 elements | 1,181.3 | 293.7 | 4.02× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,730.0 | 430.0 | 4.02× faster |
| 3D vector addition | existing row, tuple as left operand | 449.9 | 111.3 | 4.04× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 877.5 | 216.5 | 4.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,650.0 | 900.0 | 4.06× faster |
| where | 3 elements | 496.8 | 122.4 | 4.06× faster |
| 2D vector subtraction | existing row, tuple as right operand | 431.1 | 106.1 | 4.06× faster |
| integer true divide | 3 elements, int64 | 522.1 | 128.2 | 4.07× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 104,287.6 | 25,606.0 | 4.07× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,350.0 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| Array method: all | 3 elements | 643.6 | 157.8 | 4.08× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,490.0 | 365.0 | 4.08× faster |
| 3D vector addition | existing row, tuple as right operand | 443.9 | 108.5 | 4.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 424.5 | 103.5 | 4.10× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,900.0 | 4.10× faster |
| radians | 1,024 elements | 1,246.6 | 303.7 | 4.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 950.0 | 4.11× faster |
| linspace: dtype=bool | 512 samples | 3,780.0 | 920.0 | 4.11× faster |
| expand dims | 1,024 elements | 1,175.5 | 286.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 432.5 | 105.2 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 899.9 | 4.11× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,456.0 | 4,240.0 | 4.12× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,437.7 | 1,077.5 | 4.12× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,945.0 | 1,200.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| moveaxis | 1 × 3 | 2,405.0 | 583.0 | 4.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| expand dims | 3 elements | 1,174.5 | 283.5 | 4.14× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,081.5 | 14,732.5 | 4.15× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,039.5 | 6,263.2 | 4.16× faster |
| broadcast to | 1,024 elements | 1,596.5 | 384.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| integer true divide | 1,024 elements, int64 | 1,255.6 | 301.3 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 550.0 | 4.18× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 437.3 | 104.4 | 4.19× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,335.0 | 1,750.0 | 4.19× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| degrees | 1,024 elements | 1,187.2 | 281.9 | 4.21× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,729.3 | 1,597.6 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 1,300.0 | 4.23× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,640.0 | 860.0 | 4.23× faster |
| integer divide | 1,024 elements, int64 | 1,216.7 | 287.2 | 4.24× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 429.7 | 101.4 | 4.24× faster |
| full like | 3 elements | 609.0 | 143.5 | 4.24× faster |
| full | 3 elements | 477.5 | 112.5 | 4.24× faster |
| integer divide | 3 elements, int64 | 549.0 | 129.2 | 4.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 450.2 | 105.9 | 4.25× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,405.0 | 3,380.0 | 4.26× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,284.0 | 3,110.1 | 4.27× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 581.6 | 135.8 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as left operand | 455.1 | 105.5 | 4.31× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| broadcast to | 3 elements | 1,636.5 | 378.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 390.0 | 4.33× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 462.8 | 106.8 | 4.33× faster |
| 3D vector subtraction | existing row, tuple as right operand | 459.3 | 105.9 | 4.34× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,335.0 | 1,230.0 | 4.34× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 446.1 | 102.4 | 4.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,929.0 | 5,019.0 | 4.37× faster |
| interp | 3 elements | 566.5 | 129.5 | 4.37× faster |
| ptp | 1,024 elements | 1,637.5 | 373.5 | 4.38× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| interp.unordered | 3 elements | 576.5 | 130.0 | 4.43× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 180.0 | 4.44× faster |
| repeat | 3 elements | 621.0 | 139.0 | 4.47× faster |
| Output reuse: amax | 512 × 3, float64 | 8,940.0 | 2,000.0 | 4.47× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 477.5 | 106.8 | 4.47× faster |
| meshgrid | two 3-element vectors | 7,189.8 | 1,608.1 | 4.47× faster |
| integer operator.true divide | 3 elements, int64 | 538.5 | 120.0 | 4.49× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,008.5 | 2,897.1 | 4.49× faster |
| clip | 1,024 elements | 1,686.3 | 375.3 | 4.49× faster |
| split | 1,024 elements | 4,909.5 | 1,091.5 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 500.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,260.0 | 280.0 | 4.50× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,354.6 | 3,184.6 | 4.51× faster |
| indices | 32 × 32 | 2,455.6 | 543.0 | 4.52× faster |
| linspace: endpoint=False | 512 samples | 2,805.0 | 620.0 | 4.52× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 46,808.9 | 10,332.4 | 4.53× faster |
| operator.matmul | 3 elements | 462.5 | 102.0 | 4.53× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,700.0 | 2,800.0 | 4.54× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,105.0 | 3,330.0 | 4.54× faster |
| Array protocol: iter | 1,024 int64 elements | 23,578.0 | 5,187.5 | 4.55× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,955.0 | 870.0 | 4.55× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,253.6 | 273.9 | 4.58× faster |
| 2D vector cross product | pre-existing rows | 335.9 | 73.3 | 4.58× faster |
| vecdot | 1,024 elements | 847.0 | 184.5 | 4.59× faster |
| around | 1,024 elements | 944.0 | 205.5 | 4.59× faster |
| array split | 3 elements | 3,864.0 | 841.0 | 4.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| Arguments: var correction | 512 × 3, float64 | 15,435.0 | 3,355.0 | 4.60× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 382.0 | 83.0 | 4.60× faster |
| 3D vector subtraction | existing row, tuple as left operand | 489.2 | 106.2 | 4.61× faster |
| hypot | 1,024 elements | 4,204.1 | 911.7 | 4.61× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,557.0 | 337.5 | 4.61× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.0 | 495.0 | 4.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,810.0 | 820.0 | 4.65× faster |
| Output reuse: stack | 512 × 3, float64 | 4,710.0 | 1,010.0 | 4.66× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 180.0 | 4.67× faster |
| unique: return index | 512 elements | 8,485.0 | 1,810.0 | 4.69× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,600.0 | 980.0 | 4.69× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,785.0 | 380.0 | 4.70× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 383.0 | 81.5 | 4.70× faster |
| 3D vector dot product | pre-existing rows | 347.7 | 73.9 | 4.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 850.0 | 4.71× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 170.0 | 4.71× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 170.0 | 4.71× faster |
| argwhere | 1,024 elements | 3,454.3 | 733.7 | 4.71× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,570.0 | 970.0 | 4.71× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,830.0 | 600.0 | 4.72× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,104.0 | 5,533.7 | 4.72× faster |
| zeros like: dtype=float | 512 elements | 945.0 | 200.0 | 4.73× faster |
| split | 3 elements | 4,414.5 | 931.5 | 4.74× faster |
| cumsum | 1,024 elements | 4,817.0 | 1,016.0 | 4.74× faster |
| dot | 3 elements | 351.1 | 73.9 | 4.75× faster |
| Output reuse: prod | 512 × 3, float64 | 4,520.0 | 950.0 | 4.76× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 2,300.0 | 4.78× faster |
| 2D vector dot product | pre-existing rows | 349.4 | 72.9 | 4.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 1,500.0 | 4.80× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,920.0 | 400.0 | 4.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 500.0 | 4.80× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 211,320.3 | 43,990.2 | 4.80× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,800.0 | 1,200.0 | 4.83× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,265.0 | 880.0 | 4.85× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,655.0 | 960.0 | 4.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,310.0 | 5,400.0 | 4.87× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 33,428.5 | 6,860.5 | 4.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| Output reuse: round | 8 × 3, float64 | 780.0 | 160.0 | 4.88× faster |
| Output reuse: take | 512 × 3, float64 | 2,050.0 | 420.0 | 4.88× faster |
| distance | 1,024 elements | 1,791.0 | 366.3 | 4.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,350.0 | 1,900.0 | 4.92× faster |
| take | 3 elements | 664.5 | 135.0 | 4.92× faster |
| operator.matmul | 1,024 elements | 929.5 | 188.5 | 4.93× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,835.0 | 980.0 | 4.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,950.0 | 800.0 | 4.94× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,760.0 | 960.0 | 4.96× faster |
| dot | 1,024 elements | 785.1 | 158.2 | 4.96× faster |
| array | 1,024 elements | 18,522.0 | 3,729.4 | 4.97× faster |
| prod | 1,024 elements | 2,205.5 | 443.5 | 4.97× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,900.0 | 380.0 | 5.00× faster |
| Array method: mean | 1,024 elements | 1,600.1 | 319.5 | 5.01× faster |
| round | 1,024 elements | 857.9 | 171.1 | 5.01× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,691.6 | 336.5 | 5.03× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,560.0 | 310.0 | 5.03× faster |
| squared length | 1,024 elements | 814.0 | 161.6 | 5.04× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,200.0 | 5.05× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,840.0 | 5,705.0 | 5.06× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,120.0 | 5,360.0 | 5.06× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,692.6 | 334.0 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,701.6 | 335.5 | 5.07× faster |
| argsort | 64 × 64, bool, strided axis 0 | 28,375.1 | 5,565.7 | 5.10× faster |
| determinant | 32 × 32 | 6,350.6 | 1,245.3 | 5.10× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 190.0 | 5.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 750.0 | 5.13× faster |
| inner | 1,024 elements | 917.0 | 178.5 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Output reuse: logical and | 8 × 3, float64 | 980.0 | 190.0 | 5.16× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,255.0 | 5,660.0 | 5.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,950.0 | 1,150.0 | 5.17× faster |
| interp | 1,024 elements | 3,336.6 | 642.5 | 5.19× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 200.0 | 5.20× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,746.1 | 335.0 | 5.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 700.0 | 5.21× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 320.0 | 5.22× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,465.0 | 470.0 | 5.24× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,010.0 | 1,715.0 | 5.25× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,200.0 | 5.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,330.0 | 440.0 | 5.30× faster |
| bincount | 1,024 elements | 1,337.1 | 250.5 | 5.34× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,325.0 | 435.0 | 5.34× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| Array method: mean | 3 elements | 1,381.6 | 257.5 | 5.37× faster |
| squared length | 3 elements | 377.6 | 70.3 | 5.37× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,250.0 | 5.38× faster |
| zeros like | 1,024 elements | 913.9 | 169.7 | 5.39× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| inner | 3 elements | 491.5 | 91.0 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,775.0 | 6,558.0 | 5.46× faster |
| flatnonzero | 1,024 elements | 2,699.0 | 492.5 | 5.48× faster |
| linalg.det | 32 × 32 | 6,503.9 | 1,185.0 | 5.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| amax | 1,024 elements | 1,056.8 | 191.7 | 5.51× faster |
| 3D vector squared length | pre-existing rows | 389.9 | 70.6 | 5.52× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,550.0 | 280.0 | 5.54× faster |
| nonzero | 1,024 elements | 2,351.0 | 424.5 | 5.54× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,285.0 | 230.0 | 5.59× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 1,700.0 | 5.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| amin | 1,024 elements | 1,051.3 | 186.6 | 5.63× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 797.5 | 141.0 | 5.66× faster |
| 2D vector squared length | pre-existing rows | 393.7 | 69.6 | 5.66× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,660.0 | 470.0 | 5.66× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 6,611.8 | 1,168.1 | 5.66× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 210,050.3 | 37,092.5 | 5.66× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,756.5 | 1,192.0 | 5.67× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,820.0 | 320.0 | 5.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 500.0 | 5.70× faster |
| Output reuse: sum | 8 × 3, float64 | 1,400.0 | 245.0 | 5.71× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,260.0 | 570.0 | 5.72× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,860.0 | 325.0 | 5.72× faster |
| isneginf | 1,024 elements | 1,171.0 | 203.0 | 5.77× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,520.0 | 955.0 | 5.78× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,045.0 | 180.0 | 5.81× faster |
| diagflat | 32 elements | 2,575.5 | 443.5 | 5.81× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,560.0 | 440.0 | 5.82× faster |
| Array protocol: contains | 1,024 int64 elements | 1,248.3 | 213.8 | 5.84× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,330.0 | 1,255.0 | 5.84× faster |
| argmin | 1,024 elements | 1,154.5 | 197.5 | 5.85× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,119.1 | 4,781.7 | 5.88× faster |
| ravel multi index | 1,024 elements | 3,760.1 | 639.0 | 5.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 320.0 | 5.91× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,070.0 | 180.0 | 5.94× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,155.0 | 530.0 | 5.95× faster |
| Output reuse: isneginf | 8 × 3, float64 | 895.0 | 150.0 | 5.97× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,335.0 | 1,710.0 | 6.04× faster |
| Output reuse: prod | 8 × 3, float64 | 1,330.0 | 220.0 | 6.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| Output reuse: take | 8 × 3, float64 | 1,150.0 | 190.0 | 6.05× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,840.0 | 2,780.0 | 6.06× faster |
| isclose | 1,024 elements | 11,942.5 | 1,970.0 | 6.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| Output reuse: amax | 8 × 3, float64 | 1,465.0 | 240.0 | 6.10× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,100.0 | 1,650.0 | 6.12× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,075.0 | 1,640.0 | 6.14× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,850.0 | 6.16× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 600.0 | 6.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,420.0 | 230.0 | 6.17× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,750.0 | 1,900.0 | 6.18× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 7,630.0 | 1,230.0 | 6.20× faster |
| hstack | 3 elements | 901.7 | 144.9 | 6.22× faster |
| ones | 3 elements | 538.9 | 86.2 | 6.25× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,815.0 | 450.0 | 6.26× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,250.0 | 199.5 | 6.27× faster |
| Output reuse: all | 8 × 3, float64 | 1,380.0 | 220.0 | 6.27× faster |
| around | 3 elements | 749.5 | 118.5 | 6.32× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,460.0 | 230.0 | 6.35× faster |
| Output reuse: amin | 512 × 3, float64 | 8,970.0 | 1,410.0 | 6.36× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,340.0 | 210.0 | 6.38× faster |
| random.uniform | 3 elements | 1,146.0 | 179.0 | 6.40× faster |
| argsort | 3 elements, non-monotonic | 881.5 | 137.5 | 6.41× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 1,900.0 | 6.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 700.0 | 6.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 700.0 | 6.43× faster |
| Output reuse: any | 8 × 3, float64 | 1,415.0 | 220.0 | 6.43× faster |
| Output reuse: amin | 8 × 3, float64 | 1,480.0 | 230.0 | 6.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,100.0 | 6.45× faster |
| sort | 64 × 64, bool, strided axis 0 | 25,686.0 | 3,966.7 | 6.48× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 445.0 | 6.49× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,040.0 | 160.0 | 6.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,700.0 | 6.53× faster |
| ones like | 3 elements | 779.0 | 119.0 | 6.55× faster |
| diagflat | 3 elements | 2,282.0 | 345.5 | 6.60× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,715.0 | 410.0 | 6.62× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,325.0 | 200.0 | 6.62× faster |
| argmin | 3 elements | 864.0 | 130.0 | 6.65× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,675.0 | 400.0 | 6.69× faster |
| argmax | 3 elements | 906.0 | 134.5 | 6.74× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 190.0 | 6.74× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,690.0 | 250.0 | 6.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 999.9 | 6.80× faster |
| round | 3 elements | 663.0 | 97.3 | 6.81× faster |
| searchsorted | 3 elements | 687.0 | 100.5 | 6.84× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,590.0 | 1,110.0 | 6.84× faster |
| linspace | 1,024 elements | 3,159.7 | 461.4 | 6.85× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,175.0 | 3,960.0 | 6.86× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 550.0 | 6.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 550.0 | 6.91× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,654.6 | 239.0 | 6.92× faster |
| sum | 1,024 elements | 1,174.4 | 169.1 | 6.95× faster |
| Arguments: unique options | 512 elements | 17,620.0 | 2,530.0 | 6.96× faster |
| tile | 1,024 elements | 2,222.0 | 319.0 | 6.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| ptp | 3 elements | 1,372.5 | 195.5 | 7.02× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,670.0 | 1,090.0 | 7.04× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,265.0 | 2,310.0 | 7.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 950.0 | 7.05× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 501.5 | 71.0 | 7.06× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,275.0 | 180.0 | 7.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 999.9 | 7.10× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,860.0 | 260.0 | 7.15× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,700.0 | 7.18× faster |
| outer | 3 elements | 1,191.5 | 166.0 | 7.18× faster |
| linspace: dtype=int64 | 8 samples | 3,270.0 | 450.0 | 7.27× faster |
| cumsum | 3 elements | 1,014.0 | 139.5 | 7.27× faster |
| any | 3 elements | 1,193.0 | 164.0 | 7.27× faster |
| isposinf | 1,024 elements | 1,485.5 | 203.5 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,733.6 | 237.0 | 7.31× faster |
| linspace: dtype=float64 | 8 samples | 2,860.0 | 390.0 | 7.33× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,035.5 | 141.0 | 7.34× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,110.0 | 150.0 | 7.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,660.0 | 3,440.0 | 7.46× faster |
| allclose | 1,024 elements | 12,924.5 | 1,728.6 | 7.48× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,300.0 | 1,110.0 | 7.48× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,685.0 | 3,420.0 | 7.51× faster |
| isneginf | 3 elements | 847.0 | 112.5 | 7.53× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,550.0 | 1,000.0 | 7.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| prod | 3 elements | 946.5 | 123.5 | 7.66× faster |
| unique: return index | 8 elements | 2,765.0 | 360.0 | 7.68× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,675.0 | 3,590.0 | 7.71× faster |
| linspace: retstep=True | 8 samples | 2,630.0 | 340.0 | 7.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,445.0 | 3,410.0 | 7.76× faster |
| linspace: dtype=bool | 8 samples | 3,070.0 | 395.0 | 7.77× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,990.0 | 3,470.0 | 7.78× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,870.0 | 240.0 | 7.79× faster |
| zeros like | 3 elements | 719.5 | 92.3 | 7.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 500.0 | 7.80× faster |
| linspace: endpoint=False | 8 samples | 2,420.0 | 310.0 | 7.81× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,465.0 | 3,390.0 | 7.81× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,414.6 | 180.5 | 7.84× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,275.0 | 415.0 | 7.89× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,500.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,475.0 | 3,430.0 | 8.01× faster |
| interp.periodic | 3 elements | 5,839.7 | 720.5 | 8.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| indices | 2 × 2 | 1,696.6 | 208.5 | 8.14× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,810.0 | 219.5 | 8.25× faster |
| squared distance | 3 elements | 601.8 | 72.3 | 8.32× faster |
| 2D vector squared distance | pre-existing rows | 637.3 | 76.4 | 8.34× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,380.0 | 165.0 | 8.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| amax | 3 elements | 921.6 | 108.4 | 8.50× faster |
| cumprod | 3 elements | 1,001.9 | 116.5 | 8.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,820.0 | 210.0 | 8.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 800.0 | 8.69× faster |
| mean | 1,024 elements | 1,909.5 | 219.0 | 8.72× faster |
| amin | 3 elements | 913.6 | 104.5 | 8.74× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,173.0 | 133.5 | 8.79× faster |
| 3D vector squared distance | pre-existing rows | 644.1 | 73.2 | 8.80× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 454.5 | 51.5 | 8.83× faster |
| var | 1,024 elements | 5,604.7 | 634.5 | 8.83× faster |
| Arguments: interp period | 8 elements | 6,310.0 | 710.0 | 8.89× faster |
| interp.unordered | 1,024 elements | 42,516.2 | 4,761.2 | 8.93× faster |
| isposinf | 3 elements | 1,009.5 | 113.0 | 8.93× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,325.0 | 260.0 | 8.94× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,970.0 | 220.0 | 8.95× faster |
| sum | 3 elements | 1,000.8 | 111.5 | 8.98× faster |
| std | 1,024 elements | 5,995.7 | 667.0 | 8.99× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 700.0 | 9.00× faster |
| 3D vector length (norm) | pre-existing rows | 747.6 | 82.8 | 9.03× faster |
| linalg.norm | 3 elements | 744.4 | 82.4 | 9.03× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,550.5 | 171.0 | 9.07× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 468.0 | 51.5 | 9.09× faster |
| cross | 1,024 × 3 | 16,328.0 | 1,794.2 | 9.10× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,227.6 | 133.5 | 9.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 650.0 | 9.23× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,310.0 | 250.0 | 9.24× faster |
| roll | 1,024 elements | 4,555.5 | 493.0 | 9.24× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,040.0 | 220.0 | 9.27× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,494.0 | 161.0 | 9.28× faster |
| 2D vector length (norm) | pre-existing rows | 745.9 | 79.8 | 9.35× faster |
| clip | 3 elements | 1,321.6 | 140.8 | 9.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| 3D vector distance | pre-existing rows | 1,028.1 | 107.3 | 9.58× faster |
| sin | 1,024 elements | 3,953.8 | 407.8 | 9.70× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 170.0 | 9.76× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,690.0 | 1,500.0 | 9.79× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,910.0 | 195.0 | 9.79× faster |
| any | 1,024 elements | 1,611.0 | 164.0 | 9.82× faster |
| 2D vector distance | pre-existing rows | 1,027.6 | 103.9 | 9.89× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,867.0 | 592.0 | 9.91× faster |
| fabs | 1,024 elements | 2,231.0 | 224.0 | 9.96× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,353.6 | 135.0 | 10.03× faster |
| distance | 3 elements | 1,097.1 | 108.7 | 10.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| Output reuse: mean | 8 × 3, float64 | 2,445.0 | 240.0 | 10.19× faster |
| Output reuse: any | 512 × 3, float64 | 5,165.0 | 505.0 | 10.23× faster |
| all | 3 elements | 1,205.5 | 117.7 | 10.24× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 599.9 | 10.34× faster |
| tan | 1,024 elements | 4,367.3 | 418.1 | 10.45× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 600.0 | 10.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,148.8 | 1,885.6 | 10.69× faster |
| cos | 1,024 elements | 4,219.9 | 393.3 | 10.73× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,505.5 | 232.5 | 10.78× faster |
| mean | 3 elements | 1,678.5 | 153.5 | 10.93× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,824.2 | 1,673.1 | 11.25× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,560.0 | 760.0 | 11.26× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,798.5 | 159.0 | 11.31× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,980.0 | 175.0 | 11.31× faster |
| 3D vector normalization | pre-existing rows | 1,231.0 | 107.8 | 11.42× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,664.0 | 145.0 | 11.48× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 600.0 | 11.50× faster |
| normalize | 3 elements | 1,196.1 | 102.4 | 11.68× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 260.0 | 11.81× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,921.6 | 160.0 | 12.01× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,900.0 | 240.0 | 12.08× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 108,640.8 | 8,900.9 | 12.21× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 94,024.5 | 7,703.0 | 12.21× faster |
| 2D vector normalization | pre-existing rows | 1,232.1 | 100.6 | 12.25× faster |
| determinant | 3 × 3 | 1,468.3 | 119.8 | 12.26× faster |
| Output reuse: var | 8 × 3, float64 | 5,530.0 | 450.0 | 12.29× faster |
| random.randint | 3 elements | 2,797.1 | 225.0 | 12.43× faster |
| Output reuse: std | 8 × 3, float64 | 5,820.0 | 460.0 | 12.65× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,810.0 | 2,230.0 | 12.92× faster |
| linalg.det | 3 × 3 | 1,616.3 | 124.7 | 12.96× faster |
| nansum | 1,024 elements, finite/NaN | 4,732.5 | 361.5 | 13.09× faster |
| Output reuse: all | 512 × 3, float64 | 6,180.0 | 470.0 | 13.15× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,300.0 | 920.0 | 13.37× faster |
| roll | 3 elements | 4,291.0 | 319.5 | 13.43× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,165.0 | 2,090.0 | 13.95× faster |
| linspace | 3 elements | 2,541.7 | 182.1 | 13.96× faster |
| argwhere | 3 elements | 1,540.0 | 109.2 | 14.10× faster |
| sum | 128 values, packed bool | 1,371.6 | 96.0 | 14.29× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,530.0 | 2,120.0 | 14.40× faster |
| tile | 3 elements | 1,998.5 | 135.5 | 14.75× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,100.0 | 2,085.0 | 14.92× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,405.0 | 360.0 | 15.01× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,865.0 | 520.0 | 15.12× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 57,776.5 | 3,818.0 | 15.13× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,720.0 | 510.0 | 15.14× faster |
| unique: return counts | 8 elements | 5,070.0 | 330.0 | 15.36× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,290.0 | 1,775.0 | 15.37× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,461.0 | 809.0 | 15.40× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,700.0 | 370.0 | 15.41× faster |
| nanmax | 3 elements, finite/NaN | 1,670.1 | 107.5 | 15.54× faster |
| Array protocol: contains | 3 int64 elements | 1,060.2 | 67.7 | 15.66× faster |
| nanmin | 3 elements, finite/NaN | 1,701.6 | 108.5 | 15.68× faster |
| Arguments: var correction | 8 × 3, float64 | 5,350.0 | 340.0 | 15.74× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,780.0 | 540.0 | 16.26× faster |
| Arguments: unique equal nan | 8 elements | 5,270.0 | 320.0 | 16.47× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,790.0 | 1,650.0 | 16.84× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,235.0 | 1,670.0 | 16.91× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,835.0 | 1,640.0 | 16.97× faster |
| Arguments: std correction | 8 × 3, float64 | 5,620.0 | 330.0 | 17.03× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,876.6 | 164.0 | 17.54× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,645.0 | 320.0 | 17.64× faster |
| isclose | 16 × 16, strided float64, broadcast column | 12,032.0 | 679.0 | 17.72× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,690.0 | 1,435.0 | 17.90× faster |
| Arguments: unique options | 8 elements | 8,815.0 | 490.0 | 17.99× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,950.0 | 330.0 | 18.03× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,645.0 | 1,420.0 | 18.06× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,834.1 | 208.5 | 18.39× faster |
| sum | 16,384 values, packed bool | 7,953.3 | 422.5 | 18.82× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,475.0 | 1,380.0 | 19.18× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,515.0 | 1,380.0 | 19.21× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,020.0 | 870.0 | 19.56× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,798.1 | 189.0 | 20.10× faster |
| unique | 1,024 elements | 8,254.9 | 396.8 | 20.80× faster |
| isclose | 16 × 16, strided int64, broadcast column | 12,023.0 | 573.5 | 20.96× faster |
| nansum | 3 elements, finite/NaN | 2,349.0 | 110.0 | 21.35× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,539.9 | 899.5 | 25.06× faster |
| unique | 3 elements | 4,800.0 | 169.3 | 28.35× faster |
| unique: axis=0, return counts | 512 × 2 | 133,380.0 | 4,245.0 | 31.42× faster |
| isclose | 3 elements | 8,347.5 | 264.5 | 31.56× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,585.0 | 4,420.0 | 33.39× faster |
| std | 3 elements | 5,141.2 | 152.0 | 33.82× faster |
| unique: axis=0, return index | 512 × 2 | 138,865.0 | 4,030.0 | 34.46× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,450.0 | 550.0 | 35.36× faster |
| unique: axis=0, return index | 8 × 2 | 16,030.0 | 450.0 | 35.62× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 197,500.0 | 5,500.0 | 35.91× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,755.0 | 600.0 | 36.26× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 73,364.4 | 2,008.1 | 36.53× faster |
| unique: axis=0, return counts | 8 × 2 | 18,235.0 | 455.0 | 40.08× faster |
| var | 3 elements | 4,763.2 | 115.5 | 41.24× faster |
| allclose | 3 elements | 10,241.5 | 152.5 | 67.16× faster |
| 3D vector cross product | pre-existing rows | 11,010.0 | 91.2 | 120.72× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,481.8 | 169.0 | 127.11× faster |
| cross | 3 elements | 11,658.0 | 91.0 | 128.11× faster |
| Array protocol: repr | 3 int64 elements | 13,686.0 | 104.7 | 130.72× faster |
| coplanar | 4 points | 13,693.5 | 51.0 | 268.50× faster |
| coplanar | 1,024 points | 732,383.7 | 1,034.0 | 708.30× faster |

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
