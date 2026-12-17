# nvarray full benchmark (aarch64, linux)

**2026-12-16 17:26 MST** · **4250 benchmark measurements** · **2125 NumPy comparisons**

nvarray faster than NumPy: **2103/2125**
Median nvarray vs NumPy: **2.78× faster** · Average nvarray vs NumPy: **4.39× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 347.0 | 571.0 | 1.65× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 391.0 | 553.0 | 1.41× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 429.5 | 599.5 | 1.40× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 392.0 | 542.5 | 1.38× slower |
| Strided predicates: isinf **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,083.0 | 6,536.0 | 1.29× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 345.0 | 442.5 | 1.28× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 5,075.0 | 6,485.5 | 1.28× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 346.0 | 419.0 | 1.21× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 359.0 | 421.5 | 1.17× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 337.0 | 395.0 | 1.17× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 356.0 | 410.0 | 1.15× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 6,123.5 | 6,902.5 | 1.13× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 355.5 | 393.0 | 1.11× slower |
| Column-major output: divide **NumPy wins** | 128 × 256, float64, transposed | 8,632.5 | 9,150.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 69.5 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 69.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 69.0 | 1.03× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,973.5 | 5,087.5 | 1.02× slower |
| Array method: tolist **NumPy wins** | 3 elements | 133.1 | 134.8 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 68.0 | 68.5 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.4 | 53.4 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 54.0 | 53.5 | 1.01× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,075.0 | 6,013.5 | 1.01× faster |
| Column-major output: add | 128 × 256, float64, transposed | 9,197.5 | 9,076.0 | 1.01× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,694.5 | 8,563.0 | 1.02× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 9,231.5 | 9,071.0 | 1.02× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,772.0 | 5,652.5 | 1.02× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,340.5 | 6,167.5 | 1.03× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 11,613.0 | 11,284.5 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 71,189.9 | 69,030.4 | 1.03× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,687.0 | 8,410.0 | 1.03× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,313.0 | 6,097.0 | 1.04× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,372.5 | 6,150.5 | 1.04× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,401.0 | 6,176.0 | 1.04× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,665.0 | 8,359.5 | 1.04× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,367.5 | 6,140.5 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,218.4 | 82,083.4 | 1.04× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,703.0 | 8,371.5 | 1.04× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,695.0 | 8,359.5 | 1.04× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,276.0 | 6,029.5 | 1.04× faster |
| Array method: tolist | 1,024 elements | 16,047.0 | 15,135.5 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 213.2 | 200.6 | 1.06× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,552.5 | 6,122.0 | 1.07× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 7,106.0 | 6,466.0 | 1.10× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,703.0 | 3,318.5 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,425.5 | 51,452.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,362.4 | 63,771.4 | 1.12× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 11,933.0 | 10,473.5 | 1.14× faster |
| Array method: tobytes | 3 elements | 99.5 | 87.2 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 234.5 | 204.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: reshape | 1,024 elements | 177.5 | 152.7 | 1.16× faster |
| Array method: transpose | 1,024 elements | 185.0 | 158.5 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,293.4 | 1,096.0 | 1.18× faster |
| Array method: transpose | 3 elements | 187.5 | 158.5 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.5 | 120.0 | 1.20× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,968.5 | 4,111.5 | 1.21× faster |
| Array method: ravel | 1,024 elements | 112.4 | 92.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,038.0 | 4,089.0 | 1.23× faster |
| Array method: ravel | 3 elements | 113.6 | 91.9 | 1.24× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| Array protocol: reversed | 3 int64 elements | 302.3 | 240.7 | 1.26× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 13,639.5 | 10,696.0 | 1.28× faster |
| zeros | 1,024 elements | 214.8 | 165.3 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,395.0 | 1,069.1 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 810.0 | 620.0 | 1.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Column-major output: add | 16 × 8, float64, transposed | 373.0 | 276.5 | 1.35× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 374.5 | 275.0 | 1.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,139.9 | 9,610.0 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| empty | 1,024 elements | 156.7 | 113.9 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,345.0 | 9,625.0 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,250.0 | 900.0 | 1.39× faster |
| Array method: reshape | 3 elements | 179.1 | 128.9 | 1.39× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 367.0 | 264.0 | 1.39× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,222.0 | 1,589.5 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| nvarray | 3 elements | 142.8 | 101.0 | 1.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,235.0 | 9,330.0 | 1.42× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 310.0 | 1.42× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 341.5 | 240.0 | 1.42× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,848.3 | 1,994.6 | 1.43× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 344.0 | 239.5 | 1.44× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 345.0 | 240.0 | 1.44× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 363.0 | 252.0 | 1.44× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 353.5 | 245.0 | 1.44× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,979.0 | 7,600.0 | 1.44× faster |
| random.seed | seed value | 1,380.0 | 951.5 | 1.45× faster |
| Column-major output: less | 16 × 8, float64, transposed | 344.5 | 237.5 | 1.45× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 351.5 | 242.0 | 1.45× faster |
| nvarray | 1,024 elements | 214.3 | 147.4 | 1.45× faster |
| Column-major output: add | 16 × 8, int64, transposed | 356.5 | 243.5 | 1.46× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 355.5 | 241.0 | 1.48× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,834.5 | 7,938.5 | 1.49× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 381.5 | 254.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 475.0 | 316.5 | 1.50× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,001.0 | 3,324.0 | 1.50× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,590.0 | 1,054.5 | 1.51× faster |
| empty | 3 elements | 136.4 | 90.3 | 1.51× faster |
| float64 | scalar 3 | 124.0 | 82.0 | 1.51× faster |
| multiply | 1,024 elements | 452.1 | 298.7 | 1.51× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,273.5 | 10,002.5 | 1.53× faster |
| float64 | scalar 1,024 | 124.5 | 81.5 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 423.7 | 277.0 | 1.53× faster |
| integer less equal | 1,024 elements, int64 | 419.8 | 273.8 | 1.53× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 373.5 | 243.5 | 1.53× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| zeros | 3 elements | 142.1 | 92.1 | 1.54× faster |
| integer greater equal | 1,024 elements, int64 | 420.6 | 272.6 | 1.54× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 10,100.0 | 1.54× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| iterable | 3 elements | 110.5 | 70.5 | 1.57× faster |
| sqrt | 1,024 elements | 627.1 | 399.5 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,980.0 | 3,160.0 | 1.58× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| arctan | 1,024 elements | 3,437.5 | 2,167.0 | 1.59× faster |
| iterable | 1,024 elements | 112.0 | 70.5 | 1.59× faster |
| integer subtract | 1,024 elements, int64 | 478.4 | 300.4 | 1.59× faster |
| random.rand | 1,024 elements | 3,932.5 | 2,460.5 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| greater | 1,024 elements | 428.3 | 266.4 | 1.61× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,935.0 | 3,690.0 | 1.61× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,940.0 | 3,689.9 | 1.61× faster |
| integer greater | 1,024 elements, int64 | 421.2 | 260.3 | 1.62× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,103.0 | 3,761.5 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| integer operator.greater equal | 1,024 elements, int64 | 443.5 | 271.6 | 1.63× faster |
| array | 3 elements | 234.4 | 143.5 | 1.63× faster |
| Arguments: empty like shape | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| floor divide | 1,024 elements | 4,867.7 | 2,973.1 | 1.64× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 580.0 | 1.64× faster |
| equal | 1,024 elements | 426.4 | 260.3 | 1.64× faster |
| less equal | 1,024 elements | 449.4 | 274.3 | 1.64× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 415.0 | 1.64× faster |
| less | 1,024 elements | 427.2 | 259.4 | 1.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 850.0 | 1.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 850.0 | 1.65× faster |
| logical and | 1,024 elements | 775.3 | 470.5 | 1.65× faster |
| greater equal | 1,024 elements | 429.0 | 260.3 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,750.0 | 5,900.0 | 1.65× faster |
| deg2rad | 3 elements | 231.8 | 140.1 | 1.65× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 19,180.0 | 11,590.0 | 1.65× faster |
| fabs | 3 elements | 235.5 | 142.0 | 1.66× faster |
| Output reuse: subtract | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| integer operator.equal | 1,024 elements, int64 | 451.2 | 271.6 | 1.66× faster |
| mod | 3 elements | 277.3 | 166.7 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| radians | 3 elements | 244.7 | 146.2 | 1.67× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,792.0 | 7,039.0 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 2,547.9 | 1,519.5 | 1.68× faster |
| Array method: copy | 3 elements | 178.5 | 106.4 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,899.5 | 5,900.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,807.0 | 7,018.0 | 1.68× faster |
| Output reuse: multiply | 512 × 3, float64 | 690.0 | 410.0 | 1.68× faster |
| remainder | 3 elements | 289.6 | 171.8 | 1.69× faster |
| Array method: all | 1,024 elements | 813.6 | 481.9 | 1.69× faster |
| trunc | 3 elements | 244.0 | 144.5 | 1.69× faster |
| integer multiply | 1,024 elements, int64 | 628.2 | 372.0 | 1.69× faster |
| Output reuse: square | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| integer less | 1,024 elements, int64 | 439.1 | 259.5 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,000.0 | 1.70× faster |
| bitwise or | 1,024 elements | 513.8 | 301.8 | 1.70× faster |
| arcsinh | 1,024 elements | 6,920.1 | 4,064.0 | 1.70× faster |
| Array method: copy | 1,024 elements | 331.9 | 194.8 | 1.70× faster |
| isnan | 1,024 elements | 393.5 | 230.0 | 1.71× faster |
| bitwise and | 1,024 elements | 521.7 | 304.7 | 1.71× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 728.5 | 425.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Array method: flatten | 1,024 elements | 334.1 | 194.6 | 1.72× faster |
| integer operator.greater | 1,024 elements, int64 | 442.0 | 257.4 | 1.72× faster |
| integer operator.less equal | 1,024 elements, int64 | 471.4 | 273.0 | 1.73× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,350.0 | 780.0 | 1.73× faster |
| Output reuse: trunc | 512 × 3, float64 | 485.0 | 280.0 | 1.73× faster |
| integer operator.subtract | 1,024 elements, int64 | 515.3 | 296.7 | 1.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 870.0 | 500.0 | 1.74× faster |
| isinf | 1,024 elements | 394.5 | 226.5 | 1.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,450.0 | 5,400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: abs | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| fromiter | 3 elements | 433.5 | 247.5 | 1.75× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,603.0 | 14,025.0 | 1.75× faster |
| Output reuse: maximum | 512 × 3, float64 | 880.0 | 500.0 | 1.76× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.1 | 710.0 | 1.76× faster |
| minimum | 1,024 elements | 451.3 | 256.3 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,328.8 | 2,454.2 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.1 | 5,970.0 | 1.76× faster |
| Output reuse: concatenate | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| Array method: flatten | 3 elements | 185.9 | 105.3 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,200.0 | 1.77× faster |
| Output reuse: divmod | 8 × 3, float64 | 850.0 | 480.0 | 1.77× faster |
| expm1 | 1,024 elements | 3,891.0 | 2,195.0 | 1.77× faster |
| Arguments: empty like shape | 512 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,518.0 | 1,979.5 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 275.0 | 1.78× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 539.1 | 302.0 | 1.79× faster |
| arcsinh | 3 elements | 254.5 | 142.5 | 1.79× faster |
| sinh | 3 elements | 248.5 | 139.0 | 1.79× faster |
| integer add | 3 elements, int64 | 262.4 | 146.7 | 1.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| Output reuse: rint | 512 × 3, float64 | 475.0 | 265.0 | 1.79× faster |
| not equal | 1,024 elements | 465.7 | 259.6 | 1.79× faster |
| integer operator.multiply | 1,024 elements, int64 | 660.4 | 367.9 | 1.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,030.0 | 1,130.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 720.0 | 400.0 | 1.80× faster |
| frombuffer.writable | 1,024 elements | 184.0 | 102.0 | 1.80× faster |
| concatenate | 3 elements | 391.0 | 216.5 | 1.81× faster |
| integer operator.less | 1,024 elements, int64 | 463.1 | 256.4 | 1.81× faster |
| integer not equal | 1,024 elements, int64 | 476.7 | 263.8 | 1.81× faster |
| Output reuse: divide | 512 × 3, float64 | 750.0 | 415.0 | 1.81× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| floor divide | 3 elements | 271.3 | 150.0 | 1.81× faster |
| Output reuse: tan | 512 × 3, float64 | 5,830.1 | 3,220.1 | 1.81× faster |
| log10 | 3 elements | 242.5 | 133.5 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 400.0 | 220.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 220.0 | 1.82× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| frombuffer.writable | 3 elements | 185.5 | 102.0 | 1.82× faster |
| Output reuse: negative | 512 × 3, float64 | 510.0 | 280.0 | 1.82× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 620.0 | 340.0 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 14,571.5 | 7,967.0 | 1.83× faster |
| logical or | 1,024 elements | 770.6 | 421.1 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| sin out | 8 elements | 330.0 | 180.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| operator.xor | 1,024 elements | 526.6 | 286.9 | 1.84× faster |
| concatenate | 1,024 elements | 733.5 | 398.5 | 1.84× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 528.7 | 287.0 | 1.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| empty like | 3 elements | 210.5 | 114.0 | 1.85× faster |
| Output reuse: exp | 512 × 3, float64 | 4,620.0 | 2,500.1 | 1.85× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 5,400.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| ndim | 1,024 elements | 159.5 | 86.0 | 1.85× faster |
| ndim | 3 elements | 160.5 | 86.5 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| integer operator.not equal | 1,024 elements, int64 | 483.3 | 258.9 | 1.87× faster |
| log1p | 3 elements | 246.5 | 132.0 | 1.87× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,200.0 | 1.88× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| subtract | 1,024 elements | 449.9 | 239.5 | 1.88× faster |
| Arguments: take clip | 512 × 3, float64 | 1,880.0 | 1,000.0 | 1.88× faster |
| bitwise xor | 1,024 elements | 543.7 | 289.1 | 1.88× faster |
| divide | 1,024 elements | 479.5 | 254.5 | 1.88× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 650.1 | 345.0 | 1.88× faster |
| true divide | 3 elements | 255.1 | 135.3 | 1.89× faster |
| expm1 | 3 elements | 242.0 | 128.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 5,100.0 | 1.89× faster |
| true divide | 1,024 elements | 482.5 | 254.4 | 1.90× faster |
| add | 1,024 elements | 455.8 | 240.1 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 950.0 | 500.0 | 1.90× faster |
| integer minimum | 1,024 elements, int64 | 444.3 | 233.7 | 1.90× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 510.0 | 1.90× faster |
| divide | 3 elements | 255.3 | 134.2 | 1.90× faster |
| Output reuse: vecdot | 8 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 215.0 | 1.91× faster |
| exp | 1,024 elements | 3,209.0 | 1,681.5 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| log2 | 3 elements | 238.0 | 124.5 | 1.91× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 365.5 | 190.5 | 1.92× faster |
| exp | 3 elements | 237.0 | 123.5 | 1.92× faster |
| integer multiply | 3 elements, int64 | 259.6 | 135.1 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: tan | 8 × 3, float64 | 385.0 | 200.0 | 1.93× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,330.0 | 1,210.0 | 1.93× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,624.0 | 4,477.0 | 1.93× faster |
| arcsin | 3 elements | 249.5 | 129.5 | 1.93× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| arctan | 3 elements | 244.0 | 126.5 | 1.93× faster |
| unique: return counts | 512 elements | 7,450.0 | 3,854.9 | 1.93× faster |
| integer subtract | 3 elements, int64 | 273.6 | 141.4 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.1 | 460.0 | 1.94× faster |
| Arguments: fromiter count | 8 Python integers | 620.0 | 320.0 | 1.94× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,900.0 | 8,200.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| where(condition): 1d | 8 elements | 330.0 | 170.0 | 1.94× faster |
| Output reuse: clip | 512 × 3, float64 | 1,980.0 | 1,020.0 | 1.94× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 370.0 | 1.95× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| Array protocol: pickle | 3 int64 elements | 3,922.3 | 2,011.9 | 1.95× faster |
| logical xor | 3 elements | 264.0 | 135.4 | 1.95× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| integer power | 3 elements, int64 | 261.1 | 133.7 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,149.5 | 1,100.0 | 1.95× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,585.0 | 810.0 | 1.96× faster |
| integer floor divide | 3 elements, int64 | 255.6 | 130.4 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| integer maximum | 1,024 elements, int64 | 459.2 | 234.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 233.0 | 118.5 | 1.97× faster |
| random.uniform | 1,024 elements | 4,978.5 | 2,530.0 | 1.97× faster |
| Output reuse: less | 512 × 3, float64 | 620.0 | 315.0 | 1.97× faster |
| degrees | 3 elements | 245.1 | 124.5 | 1.97× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,260.0 | 640.0 | 1.97× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| Output reuse: greater | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 335.1 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 6,600.0 | 1.97× faster |
| Array method: max | 1,024 elements | 503.5 | 255.6 | 1.97× faster |
| log | 3 elements | 243.5 | 123.5 | 1.97× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,089.0 | 2,580.5 | 1.97× faster |
| logical not | 1,024 elements | 693.2 | 350.5 | 1.98× faster |
| Array method: astype | 3 elements | 232.4 | 117.5 | 1.98× faster |
| signbit | 3 elements | 232.0 | 117.0 | 1.98× faster |
| isnan | 3 elements | 239.5 | 120.5 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,350.0 | 3,690.0 | 1.99× faster |
| log1p | 1,024 elements | 4,981.5 | 2,498.0 | 1.99× faster |
| integer operator.negative | 1,024 elements, int64 | 407.2 | 203.9 | 2.00× faster |
| rad2deg | 3 elements | 247.0 | 123.6 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 195.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: fmin | 512 × 3, float64 | 870.0 | 435.0 | 2.00× faster |
| Output reuse: less equal | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 315.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 320.1 | 160.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.5 | 500.0 | 2.00× faster |
| column stack | 1,024 elements | 1,686.0 | 841.5 | 2.00× faster |
| fmin | 1,024 elements | 485.0 | 242.0 | 2.00× faster |
| isinf | 3 elements | 241.5 | 120.5 | 2.00× faster |
| arctan2 | 3 elements | 293.2 | 145.9 | 2.01× faster |
| integer pow | 3 elements, int64 | 256.0 | 127.2 | 2.01× faster |
| operator.divmod | 3 elements | 617.2 | 306.5 | 2.01× faster |
| Output reuse: fmax | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| Output reuse: cos | 8 × 3, float64 | 405.0 | 200.0 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| integer divmod | 3 elements, int64 | 589.1 | 290.2 | 2.03× faster |
| Output reuse: not equal | 512 × 3, float64 | 670.0 | 330.0 | 2.03× faster |
| abs | 1,024 elements | 397.2 | 195.1 | 2.04× faster |
| maximum | 1,024 elements | 450.7 | 221.0 | 2.04× faster |
| trunc | 1,024 elements | 433.5 | 212.5 | 2.04× faster |
| copy | 3 elements | 299.5 | 146.5 | 2.04× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 880.0 | 430.0 | 2.05× faster |
| right shift | 3 elements | 259.5 | 126.8 | 2.05× faster |
| copy | 1,024 elements | 475.0 | 232.0 | 2.05× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,343.0 | 1,631.0 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 400.0 | 195.0 | 2.05× faster |
| square | 3 elements | 240.0 | 117.0 | 2.05× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.0 | 290.0 | 2.05× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,327.0 | 1,127.5 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| integer remainder | 3 elements, int64 | 258.9 | 125.1 | 2.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 890.0 | 430.0 | 2.07× faster |
| empty like | 1,024 elements | 234.0 | 113.0 | 2.07× faster |
| integer not equal | 3 elements, int64 | 266.5 | 128.4 | 2.08× faster |
| Output reuse: floor divide | 8 × 3, float64 | 540.0 | 260.0 | 2.08× faster |
| fmax | 1,024 elements | 495.5 | 238.0 | 2.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: power | 512 × 3, float64 | 10,150.1 | 4,870.0 | 2.08× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 379.5 | 182.0 | 2.09× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 940.0 | 450.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| isfinite | 3 elements | 251.0 | 120.0 | 2.09× faster |
| logical or | 3 elements | 281.8 | 134.7 | 2.09× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 476.0 | 227.5 | 2.09× faster |
| rint | 3 elements | 232.5 | 111.0 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,845.1 | 2,790.0 | 2.10× faster |
| Arguments: transpose axes | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Array method: min | 1,024 elements | 491.3 | 233.9 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,800.0 | 2.10× faster |
| left shift | 3 elements | 275.2 | 130.7 | 2.11× faster |
| less equal | 3 elements | 269.0 | 127.5 | 2.11× faster |
| square | 1,024 elements | 429.5 | 203.5 | 2.11× faster |
| bitwise and | 3 elements | 262.0 | 123.7 | 2.12× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 410.0 | 193.5 | 2.12× faster |
| Arguments: transpose axes | 512 × 3, float64 | 445.0 | 210.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,162.5 | 9,477.0 | 2.13× faster |
| integer less | 3 elements, int64 | 259.7 | 122.0 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| integer negative | 1,024 elements, int64 | 432.6 | 202.8 | 2.13× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 690.5 | 323.5 | 2.13× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 411.0 | 192.5 | 2.14× faster |
| 2D vector component-wise division | pre-existing rows | 285.3 | 133.6 | 2.14× faster |
| negative | 1,024 elements | 384.8 | 179.9 | 2.14× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 140.1 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 275.0 | 2.15× faster |
| integer less equal | 3 elements, int64 | 262.0 | 122.1 | 2.15× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,590.0 | 740.0 | 2.15× faster |
| isfinite | 1,024 elements | 388.0 | 180.5 | 2.15× faster |
| hypot | 3 elements | 268.3 | 124.7 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| integer mod | 3 elements, int64 | 257.1 | 119.3 | 2.16× faster |
| integer add | 1,024 elements, int64 | 481.3 | 223.3 | 2.16× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 649.5 | 2.16× faster |
| integer operator.multiply | 3 elements, int64 | 307.2 | 142.5 | 2.16× faster |
| not equal | 3 elements | 268.1 | 124.3 | 2.16× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,145.0 | 530.0 | 2.16× faster |
| integer greater equal | 3 elements, int64 | 261.4 | 120.9 | 2.16× faster |
| integer operator.add | 3 elements, int64 | 308.5 | 142.5 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| where(condition): 2d | 8 × 2 | 520.0 | 240.0 | 2.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| logical and | 3 elements | 266.8 | 123.0 | 2.17× faster |
| bitwise xor | 3 elements | 277.0 | 127.7 | 2.17× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,500.0 | 690.0 | 2.17× faster |
| Output reuse: trunc | 8 × 3, float64 | 305.0 | 140.0 | 2.18× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 419.5 | 192.5 | 2.18× faster |
| isscalar | 3 elements | 534.0 | 245.0 | 2.18× faster |
| equal | 3 elements | 278.2 | 127.5 | 2.18× faster |
| isscalar | 1,024 elements | 531.5 | 243.0 | 2.19× faster |
| vstack | 3 elements | 1,264.5 | 578.0 | 2.19× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| cos | 3 elements | 237.5 | 108.4 | 2.19× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 395.5 | 180.5 | 2.19× faster |
| sin | 3 elements | 241.4 | 109.9 | 2.20× faster |
| floor | 1,024 elements | 390.9 | 177.7 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 880.0 | 400.0 | 2.20× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 870.1 | 395.0 | 2.20× faster |
| integer minimum | 3 elements, int64 | 258.7 | 117.2 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| 3D vector component-wise division | pre-existing rows | 282.4 | 127.8 | 2.21× faster |
| integer equal | 3 elements, int64 | 270.3 | 122.3 | 2.21× faster |
| Output reuse: cos | 512 × 3, float64 | 5,530.0 | 2,500.0 | 2.21× faster |
| sign | 1,024 elements | 756.7 | 342.0 | 2.21× faster |
| absolute | 1,024 elements | 411.8 | 185.8 | 2.22× faster |
| integer maximum | 3 elements, int64 | 259.6 | 117.1 | 2.22× faster |
| right shift | 1,024 elements | 563.8 | 254.2 | 2.22× faster |
| bitwise or | 3 elements | 271.3 | 122.2 | 2.22× faster |
| size | 3 elements | 201.0 | 90.5 | 2.22× faster |
| rint | 1,024 elements | 425.5 | 191.0 | 2.23× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,112.5 | 948.0 | 2.23× faster |
| greater | 3 elements | 269.2 | 120.8 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 4,800.0 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 870.0 | 390.0 | 2.23× faster |
| tan | 3 elements | 237.5 | 106.4 | 2.23× faster |
| less | 3 elements | 273.4 | 122.4 | 2.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 6,300.0 | 2.24× faster |
| minimum | 3 elements | 264.4 | 118.1 | 2.24× faster |
| fmin.different | 1,024 elements | 468.0 | 209.0 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| Array method: astype | 1,024 elements | 482.6 | 214.7 | 2.25× faster |
| left shift | 1,024 elements | 530.0 | 235.6 | 2.25× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 734.5 | 326.5 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 800.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: invert | 512 × 3, int64 | 630.0 | 280.0 | 2.25× faster |
| size | 1,024 elements | 202.5 | 90.0 | 2.25× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 531.0 | 236.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 4,750.0 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,850.0 | 2.25× faster |
| integer greater | 3 elements, int64 | 275.2 | 122.1 | 2.25× faster |
| sign | 3 elements | 240.9 | 106.6 | 2.26× faster |
| ceil | 1,024 elements | 397.0 | 175.4 | 2.26× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,110.0 | 490.0 | 2.27× faster |
| arcsin | 1,024 elements | 4,118.5 | 1,815.0 | 2.27× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,500.0 | 2.27× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,100.0 | 2.27× faster |
| integer operator.subtract | 3 elements, int64 | 292.2 | 127.9 | 2.28× faster |
| bitwise not | 3 elements | 238.1 | 104.2 | 2.29× faster |
| atleast 1d | 3 elements | 206.0 | 90.0 | 2.29× faster |
| maximum | 3 elements | 266.5 | 116.4 | 2.29× faster |
| integer operator.less | 3 elements, int64 | 286.6 | 124.7 | 2.30× faster |
| copysign | 3 elements | 257.5 | 112.0 | 2.30× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| atleast 1d | 1,024 elements | 207.0 | 90.0 | 2.30× faster |
| signbit | 1,024 elements | 371.0 | 161.0 | 2.30× faster |
| invert | 3 elements | 233.5 | 101.3 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| integer negative | 3 elements, int64 | 245.8 | 106.5 | 2.31× faster |
| arccos | 3 elements | 250.2 | 108.3 | 2.31× faster |
| arccos | 1,024 elements | 4,442.1 | 1,922.7 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,500.0 | 2.31× faster |
| reshape | 1,024 elements | 509.5 | 220.0 | 2.32× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,340.0 | 1,010.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,900.0 | 4,700.0 | 2.32× faster |
| integer operator.greater equal | 3 elements, int64 | 289.8 | 124.9 | 2.32× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 245.8 | 105.5 | 2.33× faster |
| fmax | 3 elements | 268.0 | 115.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| operator.right shift | 1,024 elements | 587.6 | 251.3 | 2.34× faster |
| atleast 2d | 3 elements | 383.5 | 164.0 | 2.34× faster |
| greater equal | 3 elements | 284.6 | 121.6 | 2.34× faster |
| column stack | 3 elements | 1,150.5 | 491.5 | 2.34× faster |
| integer operator.less equal | 3 elements, int64 | 288.3 | 123.1 | 2.34× faster |
| operator.right shift | 3 elements | 288.6 | 123.2 | 2.34× faster |
| fmin | 3 elements | 269.5 | 115.0 | 2.34× faster |
| integer absolute | 3 elements, int64 | 231.9 | 98.8 | 2.35× faster |
| integer absolute | 1,024 elements, int64 | 462.0 | 196.7 | 2.35× faster |
| operator.xor | 3 elements | 291.6 | 124.1 | 2.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,049.5 | 3,000.0 | 2.35× faster |
| atleast 2d | 1,024 elements | 385.5 | 164.0 | 2.35× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,080.1 | 4,710.0 | 2.35× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,060.0 | 450.0 | 2.36× faster |
| vstack | 1,024 elements | 1,634.5 | 693.5 | 2.36× faster |
| logical not | 3 elements | 238.3 | 101.1 | 2.36× faster |
| sqrt | 3 elements | 239.9 | 101.7 | 2.36× faster |
| bincount | 3 elements | 251.5 | 106.5 | 2.36× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 550.0 | 2.36× faster |
| frombuffer | 3 elements | 220.0 | 93.0 | 2.37× faster |
| operator.floordiv | 3 elements | 286.1 | 120.8 | 2.37× faster |
| nanmax | 1,024 elements, finite/NaN | 1,804.5 | 761.0 | 2.37× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,220.1 | 2,620.1 | 2.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| power | 1,024 elements | 7,206.9 | 3,027.4 | 2.38× faster |
| operator.left shift | 1,024 elements | 554.3 | 232.7 | 2.38× faster |
| operator.left shift | 3 elements | 291.8 | 122.4 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,450.1 | 2,700.0 | 2.39× faster |
| frombuffer | 1,024 elements | 221.0 | 92.5 | 2.39× faster |
| integer operator.bitwise and | 3 elements, int64 | 291.8 | 121.9 | 2.39× faster |
| Output reuse: remainder | 8 × 3, float64 | 575.0 | 240.0 | 2.40× faster |
| bitwise invert | 3 elements | 242.9 | 101.3 | 2.40× faster |
| integer operator.remainder | 3 elements, int64 | 278.4 | 116.1 | 2.40× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,320.0 | 550.0 | 2.40× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| copysign | 1,024 elements | 759.0 | 316.0 | 2.40× faster |
| integer divmod | 1,024 elements, int64 | 1,931.9 | 803.2 | 2.41× faster |
| integer operator.power | 3 elements, int64 | 294.7 | 122.5 | 2.41× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 8,350.0 | 2.41× faster |
| integer operator.not equal | 3 elements, int64 | 286.1 | 118.8 | 2.41× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,650.0 | 1,100.0 | 2.41× faster |
| pow | 1,024 elements | 6,812.4 | 2,827.6 | 2.41× faster |
| integer abs | 3 elements, int64 | 238.2 | 98.8 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| positive | 3 elements | 237.1 | 98.1 | 2.42× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,620.0 | 670.0 | 2.42× faster |
| operator.floordiv | 1,024 elements | 1,229.2 | 507.0 | 2.42× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,950.0 | 1,215.0 | 2.43× faster |
| power | 3 elements | 277.5 | 113.9 | 2.44× faster |
| integer operator.greater | 3 elements, int64 | 290.0 | 119.0 | 2.44× faster |
| integer operator.add | 1,024 elements, int64 | 518.9 | 212.7 | 2.44× faster |
| integer positive | 3 elements, int64 | 252.9 | 103.6 | 2.44× faster |
| integer operator.equal | 3 elements, int64 | 304.7 | 124.8 | 2.44× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,019.5 | 417.5 | 2.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,206.0 | 493.8 | 2.44× faster |
| 2D vector absolute value | pre-existing rows | 235.4 | 96.2 | 2.45× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,570.0 | 640.0 | 2.45× faster |
| abs | 3 elements | 238.2 | 97.1 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 330.0 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| integer abs | 1,024 elements, int64 | 462.9 | 188.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,100.0 | 2.46× faster |
| absolute | 3 elements | 251.3 | 101.9 | 2.47× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,500.0 | 2.47× faster |
| 3D vector absolute value | pre-existing rows | 237.3 | 96.1 | 2.47× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,295.1 | 2,140.0 | 2.47× faster |
| searchsorted | 1,024 elements | 9,213.0 | 3,722.0 | 2.48× faster |
| Output reuse: log | 512 × 3, float64 | 5,300.0 | 2,140.0 | 2.48× faster |
| integer positive | 1,024 elements, int64 | 488.4 | 197.2 | 2.48× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,250.0 | 2.48× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,250.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,050.0 | 4,050.0 | 2.48× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,023.0 | 4,442.0 | 2.48× faster |
| integer operator.bitwise or | 3 elements, int64 | 304.4 | 122.5 | 2.48× faster |
| operator.divmod | 1,024 elements | 1,952.5 | 785.5 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 3,900.0 | 2.49× faster |
| where(condition): 1d | 512 elements | 1,170.0 | 470.0 | 2.49× faster |
| integer operator.positive | 1,024 elements, int64 | 483.1 | 193.6 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,250.0 | 2,900.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,250.0 | 4,500.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,155.1 | 2,860.0 | 2.50× faster |
| diag | 32 elements | 971.0 | 388.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,800.0 | 4,700.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,300.0 | 4,100.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,100.0 | 2.51× faster |
| result type | 1,024 elements | 172.1 | 68.5 | 2.51× faster |
| integer operator.absolute | 3 elements, int64 | 253.0 | 100.6 | 2.51× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| result type | 3 elements | 172.9 | 68.5 | 2.52× faster |
| Output reuse: fmax | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 3,950.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 4,500.0 | 2.53× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,140.0 | 450.0 | 2.53× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,215.5 | 4,423.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,300.0 | 2.54× faster |
| pow | 3 elements | 277.4 | 109.2 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,200.0 | 4,000.0 | 2.55× faster |
| unravel index | 3 elements | 544.5 | 213.5 | 2.55× faster |
| Output reuse: fmin | 8 × 3, float64 | 485.0 | 190.0 | 2.55× faster |
| around.decimals | 3 elements | 1,622.5 | 635.5 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,500.0 | 2.56× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| round.decimals | 1,024 elements | 2,223.0 | 869.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,750.0 | 4,200.0 | 2.56× faster |
| Output reuse: power | 8 × 3, float64 | 640.0 | 250.0 | 2.56× faster |
| diag | 3 elements | 746.5 | 291.5 | 2.56× faster |
| ceil | 3 elements | 239.0 | 93.3 | 2.56× faster |
| divmod | 1,024 elements | 5,495.6 | 2,144.8 | 2.56× faster |
| negative | 3 elements | 248.3 | 96.9 | 2.56× faster |
| integer operator.absolute | 1,024 elements, int64 | 515.2 | 200.8 | 2.57× faster |
| bitwise invert | 1,024 elements | 482.6 | 188.0 | 2.57× faster |
| full | 1,024 elements | 720.5 | 280.5 | 2.57× faster |
| Output reuse: add | 8 × 3, float64 | 450.0 | 175.0 | 2.57× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 175.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,349.5 | 1,300.0 | 2.58× faster |
| around.decimals | 1,024 elements | 2,213.5 | 858.5 | 2.58× faster |
| integer operator.invert | 1,024 elements, int64 | 478.8 | 185.7 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| integer operator.invert | 3 elements, int64 | 254.5 | 98.4 | 2.59× faster |
| bool | scalar 1,024 | 185.0 | 71.5 | 2.59× faster |
| 3D vector unary plus | pre-existing rows | 252.3 | 97.5 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,100.0 | 2.59× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,850.1 | 1,100.0 | 2.59× faster |
| integer operator.negative | 3 elements, int64 | 256.2 | 98.7 | 2.60× faster |
| arange | 3 elements | 313.4 | 120.6 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| shape | 3 elements | 183.5 | 70.5 | 2.60× faster |
| 2D vector unary plus | pre-existing rows | 254.1 | 97.6 | 2.60× faster |
| bool | scalar 3 | 189.0 | 72.5 | 2.61× faster |
| invert | 1,024 elements | 468.1 | 179.4 | 2.61× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,070.0 | 410.0 | 2.61× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Arguments: reshape copy | 8 × 3, float64 | 810.0 | 310.0 | 2.61× faster |
| shape | 1,024 elements | 183.0 | 70.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| Array method: prod | 3 elements | 443.5 | 169.5 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 5,870.1 | 2,240.0 | 2.62× faster |
| floor | 3 elements | 247.2 | 94.3 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| where(condition): 2d | 512 × 2 | 4,150.0 | 1,580.0 | 2.63× faster |
| round.decimals | 3 elements | 1,653.5 | 628.5 | 2.63× faster |
| log | 1,024 elements | 3,644.5 | 1,385.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| bitwise not | 1,024 elements | 496.7 | 188.4 | 2.64× faster |
| nanmin | 1,024 elements, finite/NaN | 1,884.5 | 714.5 | 2.64× faster |
| array equiv | 1,024 elements | 1,345.5 | 509.0 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 4,300.0 | 2.65× faster |
| Array method: max | 3 elements | 399.1 | 150.5 | 2.65× faster |
| add | 3 elements | 263.2 | 99.2 | 2.65× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,770.1 | 1,420.0 | 2.66× faster |
| unravel index | 1,024 elements | 1,870.0 | 704.0 | 2.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,700.0 | 4,400.0 | 2.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,700.0 | 4,400.0 | 2.66× faster |
| array equal | 1,024 elements | 1,121.0 | 420.5 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,050.0 | 2.67× faster |
| Output reuse: hypot | 8 × 3, float64 | 560.0 | 210.0 | 2.67× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 103,516.4 | 38,807.0 | 2.67× faster |
| log2 | 1,024 elements | 3,692.0 | 1,382.0 | 2.67× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,910.1 | 2,960.0 | 2.67× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 775.0 | 290.0 | 2.67× faster |
| sinh | 1,024 elements | 6,480.6 | 2,423.0 | 2.67× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,856.0 | 1,815.5 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,110.1 | 6,390.0 | 2.68× faster |
| diagonal | 1 × 3 | 501.5 | 187.0 | 2.68× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,290.0 | 480.0 | 2.69× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 285.0 | 106.0 | 2.69× faster |
| Array method: min | 3 elements | 424.8 | 157.9 | 2.69× faster |
| Arguments: unique equal nan | 512 elements | 7,105.0 | 2,640.0 | 2.69× faster |
| reshape | 3 elements | 533.0 | 198.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,300.0 | 2.69× faster |
| eye | 2 × 2 | 749.5 | 278.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| nonzero | 3 elements | 418.5 | 155.0 | 2.70× faster |
| transpose | 16 × 64 | 309.5 | 114.5 | 2.70× faster |
| Output reuse: subtract | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| multiply | 3 elements | 259.3 | 95.7 | 2.71× faster |
| Array method: any | 3 elements | 733.0 | 270.5 | 2.71× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 843.0 | 311.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,600.0 | 2.72× faster |
| diagonal | 32 × 32 | 512.5 | 188.5 | 2.72× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,650.0 | 4,650.0 | 2.72× faster |
| transpose | 1 × 3 | 311.5 | 114.5 | 2.72× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,280.0 | 470.0 | 2.72× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,885.0 | 690.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 950.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 950.0 | 2.74× faster |
| subtract | 3 elements | 260.1 | 95.0 | 2.74× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,150.0 | 420.0 | 2.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,770.1 | 3,560.1 | 2.74× faster |
| array equiv | 3 elements | 1,032.0 | 375.5 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,100.0 | 4,400.0 | 2.75× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: sum | 512 × 3, float64 | 4,730.0 | 1,720.0 | 2.75× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 50,287.5 | 18,268.0 | 2.75× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,170.0 | 425.0 | 2.75× faster |
| sin out | 512 elements | 2,260.0 | 820.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 4,200.0 | 2.76× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| integer operator.positive | 3 elements, int64 | 269.0 | 97.1 | 2.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,800.0 | 4,250.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 4,500.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| arctan2 | 1,024 elements | 8,410.4 | 3,016.4 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,400.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 750.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 4,500.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 500.0 | 2.80× faster |
| count nonzero | 3 elements | 221.5 | 79.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 4,100.0 | 2.80× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,050.0 | 730.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,200.0 | 4,700.0 | 2.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 1,050.0 | 2.81× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 840.0 | 2.81× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,810.0 | 1,000.0 | 2.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,100.0 | 4,300.0 | 2.81× faster |
| eye | 32 × 32 | 1,020.0 | 362.0 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,100.0 | 2.82× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,255.0 | 800.0 | 2.82× faster |
| Output reuse: minimum | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| outer | 1,024 elements | 6,439.6 | 2,280.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,000.0 | 4,600.0 | 2.83× faster |
| fmin.different | 3 elements | 240.5 | 85.0 | 2.83× faster |
| 3D vector addition | pre-existing rows | 290.8 | 102.7 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,550.0 | 900.0 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,550.0 | 900.0 | 2.83× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,190.0 | 420.0 | 2.83× faster |
| flip | 1,024 elements | 346.0 | 122.0 | 2.84× faster |
| flip | 3 elements | 347.5 | 122.5 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,500.0 | 4,400.0 | 2.84× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,550.0 | 1,600.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,800.0 | 4,500.0 | 2.84× faster |
| 3D vector negation | pre-existing rows | 268.8 | 94.3 | 2.85× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 680.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D vector addition | pre-existing rows | 288.2 | 100.7 | 2.86× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,490.0 | 870.0 | 2.86× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,519.9 | 880.0 | 2.86× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 150.0 | 2.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,200.0 | 2.88× faster |
| Output reuse: greater | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,800.0 | 4,450.0 | 2.88× faster |
| interp.periodic | 1,024 elements | 24,758.5 | 8,604.0 | 2.88× faster |
| Output reuse: logical not | 512 × 3, float64 | 950.0 | 330.0 | 2.88× faster |
| Output reuse: maximum | 8 × 3, float64 | 490.0 | 170.0 | 2.88× faster |
| 2D vector negation | pre-existing rows | 269.4 | 93.4 | 2.88× faster |
| divmod | 3 elements | 579.1 | 200.7 | 2.89× faster |
| Arguments: interp period | 512 elements | 9,885.1 | 3,425.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| full like | 1,024 elements | 872.5 | 302.0 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,650.0 | 2,300.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,400.0 | 6,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,900.0 | 4,100.0 | 2.90× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,180.0 | 1,440.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 4,200.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 4,400.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| logical xor | 1,024 elements | 878.0 | 300.2 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,652.0 | 563.5 | 2.93× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 404.3 | 137.9 | 2.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 750.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,700.0 | 1,600.0 | 2.94× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| integer pow | 1,024 elements, int64 | 1,517.4 | 514.6 | 2.95× faster |
| Output reuse: not equal | 8 × 3, float64 | 475.1 | 160.0 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 4,100.0 | 2.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,200.0 | 4,100.0 | 2.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.0 | 4,200.0 | 2.98× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,150.0 | 2,400.0 | 2.98× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 22,223.5 | 7,442.5 | 2.99× faster |
| sort | 3 elements, non-monotonic | 589.5 | 197.0 | 2.99× faster |
| ones | 1,024 elements | 895.9 | 299.1 | 3.00× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,400.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 950.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 1,800.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: positive | 512 × 3, float64 | 840.0 | 280.0 | 3.00× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,250.0 | 750.0 | 3.00× faster |
| trace | 32 × 32 | 766.5 | 255.0 | 3.01× faster |
| Output reuse: stack | 8 × 3, float64 | 1,720.0 | 570.0 | 3.02× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 2,350.0 | 3.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,049.5 | 2,000.0 | 3.02× faster |
| intp | scalar 1,024 | 216.5 | 71.5 | 3.03× faster |
| squeeze | 1 × 3 | 236.5 | 78.0 | 3.03× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 155.0 | 3.03× faster |
| int64 | scalar 3 | 215.5 | 71.0 | 3.04× faster |
| int64 | scalar 1,024 | 215.5 | 71.0 | 3.04× faster |
| intp | scalar 3 | 214.0 | 70.5 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,250.0 | 1,400.0 | 3.04× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,650.0 | 3,500.0 | 3.04× faster |
| trace | 1 × 3 | 744.5 | 244.5 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| array equal | 3 elements | 847.5 | 278.0 | 3.05× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,500.0 | 2,450.0 | 3.06× faster |
| Output reuse: equal | 8 × 3, float64 | 490.0 | 160.0 | 3.06× faster |
| Output reuse: less | 8 × 3, float64 | 490.0 | 160.0 | 3.06× faster |
| frombuffer.offset | 3 elements | 411.0 | 134.0 | 3.07× faster |
| all | 1,024 elements | 1,361.9 | 443.7 | 3.07× faster |
| Array protocol: iter | 3 int64 elements | 464.0 | 151.1 | 3.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,450.0 | 2,100.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| fliplr | 3 elements | 278.0 | 90.5 | 3.07× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 5,000.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,400.0 | 2,400.0 | 3.08× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| normalize | 1,024 elements | 1,998.2 | 646.3 | 3.09× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,320.0 | 750.0 | 3.09× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,110.0 | 680.0 | 3.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,449.5 | 2,400.0 | 3.10× faster |
| Output reuse: right shift | 512 × 3, int64 | 870.0 | 280.0 | 3.11× faster |
| stack | 1,024 elements | 1,951.0 | 627.2 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 900.0 | 3.11× faster |
| Output reuse: std | 512 × 3, float64 | 16,095.2 | 5,170.0 | 3.11× faster |
| Arguments: take clip | 8 × 3, float64 | 810.0 | 260.0 | 3.12× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,300.0 | 3,300.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,450.0 | 4,950.0 | 3.12× faster |
| fliplr | 1,024 elements | 282.5 | 90.5 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 800.0 | 3.12× faster |
| 3D vector subtraction | pre-existing rows | 291.4 | 93.1 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,850.0 | 2,500.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| Output reuse: left shift | 512 × 3, int64 | 880.1 | 280.0 | 3.14× faster |
| integer power | 1,024 elements, int64 | 1,518.7 | 482.8 | 3.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,550.0 | 2,400.0 | 3.15× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 2,250.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 950.0 | 3.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 4,900.0 | 3.16× faster |
| arange | 1,024 elements | 656.0 | 207.3 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,650.0 | 2,100.0 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 900.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| integer operator.power | 1,024 elements, int64 | 1,524.8 | 480.9 | 3.17× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,500.0 | 3.17× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.1 | 2,390.0 | 3.17× faster |
| 3D vector component-wise multiplication | pre-existing rows | 291.5 | 91.9 | 3.17× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,381.9 | 435.6 | 3.17× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| Arguments: index range | 8 × 3, float64 | 1,500.0 | 470.0 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,650.0 | 4,900.0 | 3.19× faster |
| random.randint | 1,024 elements | 8,811.5 | 2,756.0 | 3.20× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,250.0 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 8,000.0 | 2,500.0 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D vector component-wise multiplication | pre-existing rows | 292.0 | 91.2 | 3.20× faster |
| 2D vector subtraction | pre-existing rows | 292.5 | 91.2 | 3.21× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,850.0 | 1,200.0 | 3.21× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,150.0 | 670.1 | 3.21× faster |
| count nonzero | 1,024 elements | 509.5 | 158.5 | 3.21× faster |
| Arguments: take wrap | 8 × 3, float64 | 820.0 | 255.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,100.0 | 5,000.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,150.0 | 4,700.0 | 3.22× faster |
| Arguments: std correction | 512 × 3, float64 | 15,325.2 | 4,750.1 | 3.23× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,335.2 | 4,750.1 | 3.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,300.0 | 3.23× faster |
| frombuffer.offset | 1,024 elements | 433.5 | 134.0 | 3.24× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.0 | 580.0 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 4,900.0 | 3.24× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,950.0 | 600.0 | 3.25× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,475.1 | 4,760.0 | 3.25× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,920.0 | 590.0 | 3.25× faster |
| stack | 3 elements | 1,325.8 | 406.6 | 3.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,300.0 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 18,730.5 | 5,726.3 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| Array method: sum | 1,024 elements | 550.8 | 168.3 | 3.27× faster |
| Output reuse: clip | 8 × 3, float64 | 1,540.0 | 470.0 | 3.28× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 900.0 | 3.28× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 900.0 | 3.28× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,660.6 | 506.6 | 3.28× faster |
| positive | 1,024 elements | 644.1 | 196.2 | 3.28× faster |
| take | 1,024 elements | 1,320.5 | 402.0 | 3.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,750.0 | 2,050.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,090.1 | 330.0 | 3.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,600.0 | 2,300.0 | 3.30× faster |
| broadcast arrays | 1,024 elements | 913.5 | 276.0 | 3.31× faster |
| fromiter | 1,024 elements | 13,454.0 | 4,063.5 | 3.31× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,960.0 | 590.0 | 3.32× faster |
| ix  | 3 elements | 1,699.3 | 511.4 | 3.32× faster |
| ix  | 1,024 elements | 1,711.5 | 515.0 | 3.32× faster |
| flatnonzero | 3 elements | 750.5 | 225.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,255.0 | 675.0 | 3.34× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,350.0 | 2,200.0 | 3.34× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,350.0 | 1,900.0 | 3.34× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,270.0 | 380.0 | 3.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,050.0 | 4,800.0 | 3.34× faster |
| integer mod | 1,024 elements, int64 | 1,722.7 | 514.3 | 3.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| Array method: any | 1,024 elements | 902.0 | 268.5 | 3.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| linspace: dtype=float64 | 512 samples | 3,440.0 | 1,020.0 | 3.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,100.1 | 2,105.0 | 3.37× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 650.0 | 3.38× faster |
| integer remainder | 1,024 elements, int64 | 1,640.3 | 482.6 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| Output reuse: left shift | 8 × 3, int64 | 545.0 | 160.0 | 3.41× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,750.0 | 1,100.0 | 3.41× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,200.0 | 3.41× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,125.0 | 330.0 | 3.41× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,570.0 | 750.0 | 3.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,050.0 | 3.43× faster |
| moveaxis | 16 × 64 | 2,020.5 | 588.0 | 3.44× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 550.0 | 160.0 | 3.44× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 550.0 | 160.0 | 3.44× faster |
| Output reuse: right shift | 8 × 3, int64 | 550.0 | 160.0 | 3.44× faster |
| cumprod | 1,024 elements | 4,493.4 | 1,306.5 | 3.44× faster |
| isneginf | 1,024 elements | 1,215.5 | 353.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.0 | 540.0 | 3.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,200.0 | 3.45× faster |
| diff | 1,024 elements | 1,638.0 | 474.0 | 3.46× faster |
| 2D vector addition | indexed row, tuple as right operand | 555.3 | 160.3 | 3.46× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,430.0 | 700.0 | 3.47× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,250.0 | 360.0 | 3.47× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,010.0 | 290.0 | 3.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| argmax | 1,024 elements | 1,083.5 | 309.5 | 3.50× faster |
| matmul | 3 elements | 528.7 | 150.9 | 3.50× faster |
| diff | 3 elements | 1,379.5 | 393.5 | 3.51× faster |
| log10 | 1,024 elements | 5,253.0 | 1,497.5 | 3.51× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,020.0 | 290.0 | 3.52× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 551.9 | 156.8 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 533.9 | 151.4 | 3.53× faster |
| moveaxis | 1 × 3 | 2,059.5 | 582.5 | 3.54× faster |
| meshgrid | two 32-element vectors | 7,906.0 | 2,233.5 | 3.54× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 4,800.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| remainder | 1,024 elements | 4,926.0 | 1,384.3 | 3.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 800.0 | 3.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 800.0 | 3.56× faster |
| 3D vector addition | indexed row, tuple as right operand | 572.0 | 160.4 | 3.57× faster |
| Output reuse: mean | 512 × 3, float64 | 6,100.1 | 1,710.1 | 3.57× faster |
| Array method: prod | 1,024 elements | 1,770.0 | 495.5 | 3.57× faster |
| Arguments: ones like shape | 8 × 3, float64 | 930.0 | 260.0 | 3.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 950.0 | 3.58× faster |
| mod | 1,024 elements | 4,946.7 | 1,381.4 | 3.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.0 | 590.0 | 3.62× faster |
| Arguments: full like shape | 8 × 3, float64 | 905.0 | 250.0 | 3.62× faster |
| random.rand | 3 elements | 460.0 | 127.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,050.0 | 1,390.0 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Arguments: searchsorted right | 512 elements | 800.0 | 220.0 | 3.64× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 546.9 | 150.2 | 3.64× faster |
| Output reuse: argmax | 8 × 3, float64 | 840.0 | 230.0 | 3.65× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,720.0 | 1,290.0 | 3.66× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,710.0 | 1,560.0 | 3.66× faster |
| identity | 32 × 32 | 1,412.5 | 385.5 | 3.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| in-place mod | 1,024 elements | 2,200.0 | 600.0 | 3.67× faster |
| ones like | 1,024 elements | 1,049.0 | 285.0 | 3.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,730.0 | 470.0 | 3.68× faster |
| 2D vector addition | indexed row, tuple as left operand | 560.8 | 152.3 | 3.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 949.5 | 3.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,300.0 | 3.69× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,850.0 | 500.0 | 3.70× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 932.0 | 251.0 | 3.71× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 559.6 | 150.6 | 3.72× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 801.0 | 215.5 | 3.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 555.8 | 149.5 | 3.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,350.0 | 900.0 | 3.72× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,825.1 | 490.0 | 3.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,628.5 | 1,241.5 | 3.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 572.0 | 153.3 | 3.73× faster |
| 3D vector addition | indexed row, tuple as left operand | 571.3 | 152.5 | 3.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| integer divide | 3 elements, int64 | 547.8 | 145.7 | 3.76× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 570.7 | 151.7 | 3.76× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,220.0 | 590.0 | 3.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 574.3 | 152.5 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 583.8 | 154.4 | 3.78× faster |
| identity | 2 × 2 | 1,114.5 | 294.5 | 3.78× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,780.0 | 470.0 | 3.79× faster |
| linspace: dtype=bool | 512 samples | 3,750.0 | 990.0 | 3.79× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 950.0 | 3.79× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 950.0 | 3.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: searchsorted right | 8 elements | 760.0 | 200.0 | 3.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 571.2 | 150.2 | 3.80× faster |
| Output reuse: round | 512 × 3, float64 | 1,065.1 | 280.0 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 602.3 | 158.2 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,050.0 | 3.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 800.0 | 3.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| Output reuse: argmin | 8 × 3, float64 | 840.0 | 220.0 | 3.82× faster |
| Arguments: fromiter count | 512 Python integers | 7,500.0 | 1,960.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| ravel multi index | 3 elements | 655.5 | 171.0 | 3.83× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 570.0 | 3.84× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,727.5 | 449.0 | 3.85× faster |
| broadcast shapes | 1,024 elements | 896.5 | 233.0 | 3.85× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,510.1 | 2,470.0 | 3.85× faster |
| linspace: dtype=int64 | 512 samples | 4,200.0 | 1,090.0 | 3.85× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,050.1 | 1,825.1 | 3.86× faster |
| deg2rad | 1,024 elements | 1,251.1 | 323.8 | 3.86× faster |
| linspace: retstep=True | 512 samples | 3,210.0 | 830.0 | 3.87× faster |
| linalg.norm | 1,024 elements | 1,207.1 | 312.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| broadcast shapes | 3 elements | 904.5 | 233.0 | 3.88× faster |
| Array method: sum | 3 elements | 405.9 | 104.5 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 950.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 950.0 | 3.89× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 574.8 | 147.4 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| vecdot | 3 elements | 431.0 | 110.5 | 3.90× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 820.0 | 210.0 | 3.90× faster |
| Output reuse: radians | 512 × 3, float64 | 1,700.0 | 435.0 | 3.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,299.5 | 1,100.0 | 3.91× faster |
| rollaxis | 1 × 3 | 504.5 | 129.0 | 3.91× faster |
| rollaxis | 16 × 64 | 505.5 | 129.0 | 3.92× faster |
| radians | 1,024 elements | 1,199.3 | 305.7 | 3.92× faster |
| integer divide | 1,024 elements, int64 | 1,235.3 | 314.8 | 3.92× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 1,400.0 | 3.93× faster |
| where | 1,024 elements | 1,101.7 | 280.4 | 3.93× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,700.0 | 430.0 | 3.95× faster |
| where | 3 elements | 522.2 | 132.0 | 3.96× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 469.5 | 118.5 | 3.96× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 3,000.0 | 3.97× faster |
| degrees | 1,024 elements | 1,226.2 | 307.6 | 3.99× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,002.0 | 4,238.5 | 4.01× faster |
| integer true divide | 3 elements, int64 | 583.3 | 145.4 | 4.01× faster |
| hstack | 1,024 elements | 1,403.7 | 349.6 | 4.02× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,181.1 | 3,020.0 | 4.03× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,085.0 | 1,260.0 | 4.04× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,535.0 | 380.0 | 4.04× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,115.1 | 1,260.0 | 4.06× faster |
| 2D vector subtraction | existing row, tuple as left operand | 489.9 | 120.6 | 4.06× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 650.0 | 160.0 | 4.06× faster |
| 2D vector subtraction | existing row, tuple as right operand | 490.0 | 120.5 | 4.07× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,450.0 | 600.0 | 4.08× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 60,210.5 | 14,733.6 | 4.09× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 468.5 | 114.3 | 4.10× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 500.0 | 4.10× faster |
| rad2deg | 1,024 elements | 1,200.9 | 292.7 | 4.10× faster |
| repeat | 1,024 elements | 1,881.5 | 457.5 | 4.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| integer operator.matmul | 3 elements, int64 | 520.1 | 125.9 | 4.13× faster |
| 2D vector addition | existing row, tuple as left operand | 496.6 | 120.2 | 4.13× faster |
| integer operator.true divide | 3 elements, int64 | 571.1 | 137.9 | 4.14× faster |
| 3D vector addition | existing row, tuple as left operand | 500.4 | 120.8 | 4.14× faster |
| integer true divide | 1,024 elements, int64 | 1,244.6 | 299.3 | 4.16× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,599.9 | 7,345.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 2,950.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| full | 3 elements | 483.5 | 115.0 | 4.20× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,700.0 | 880.0 | 4.20× faster |
| broadcast to | 1,024 elements | 1,600.0 | 380.5 | 4.20× faster |
| 2D vector addition | existing row, tuple as right operand | 514.6 | 122.2 | 4.21× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.0 | 2,010.0 | 4.23× faster |
| squared distance | 1,024 elements | 1,372.0 | 324.3 | 4.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,925.0 | 7,300.0 | 4.24× faster |
| expand dims | 3 elements | 1,206.0 | 284.5 | 4.24× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 472.5 | 111.4 | 4.24× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,740.0 | 410.0 | 4.24× faster |
| 3D vector addition | existing row, tuple as right operand | 517.6 | 121.9 | 4.25× faster |
| array split | 1,024 elements | 4,371.5 | 1,026.0 | 4.26× faster |
| broadcast arrays | 3 elements | 1,276.5 | 299.5 | 4.26× faster |
| unique: return index | 512 elements | 8,704.9 | 2,040.0 | 4.27× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 496.5 | 115.8 | 4.29× faster |
| full like | 3 elements | 609.0 | 142.0 | 4.29× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,300.0 | 2,400.0 | 4.29× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,650.0 | 850.0 | 4.29× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 492.1 | 114.5 | 4.30× faster |
| Array method: all | 3 elements | 655.1 | 152.4 | 4.30× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,410.0 | 560.0 | 4.30× faster |
| matmul | 1,024 elements | 968.7 | 225.0 | 4.31× faster |
| broadcast to | 3 elements | 1,651.5 | 383.5 | 4.31× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,300.0 | 4.31× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,110.1 | 950.0 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 3D vector subtraction | existing row, tuple as right operand | 497.2 | 114.4 | 4.35× faster |
| ptp | 1,024 elements | 1,619.5 | 372.5 | 4.35× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,300.0 | 4.35× faster |
| isposinf | 1,024 elements | 1,527.0 | 350.0 | 4.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| zeros like: dtype=bool | 8 elements | 830.0 | 190.0 | 4.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,347.8 | 308.5 | 4.37× faster |
| cumsum | 1,024 elements | 4,456.0 | 1,019.5 | 4.37× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,110.0 | 940.0 | 4.37× faster |
| linspace: endpoint=False | 512 samples | 2,980.0 | 680.0 | 4.38× faster |
| Output reuse: var | 512 × 3, float64 | 15,570.1 | 3,550.0 | 4.39× faster |
| Arguments: var correction | 512 × 3, float64 | 14,875.1 | 3,390.0 | 4.39× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,920.1 | 3,400.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| around | 1,024 elements | 916.5 | 208.0 | 4.41× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 508.4 | 115.2 | 4.41× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,505.0 | 340.0 | 4.43× faster |
| indices | 32 × 32 | 2,398.0 | 541.5 | 4.43× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,810.1 | 3,340.1 | 4.43× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 509.1 | 114.7 | 4.44× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,820.0 | 410.0 | 4.44× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,110.0 | 700.0 | 4.44× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,400.0 | 990.0 | 4.44× faster |
| split | 1,024 elements | 4,903.0 | 1,099.0 | 4.46× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 850.0 | 4.47× faster |
| Output reuse: prod | 512 × 3, float64 | 4,300.0 | 960.0 | 4.48× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,975.0 | 440.0 | 4.49× faster |
| meshgrid | two 3-element vectors | 7,191.0 | 1,600.0 | 4.49× faster |
| 3D vector subtraction | existing row, tuple as left operand | 513.9 | 113.9 | 4.51× faster |
| array split | 3 elements | 3,828.5 | 848.0 | 4.51× faster |
| repeat | 3 elements | 646.5 | 143.0 | 4.52× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,150.0 | 4.52× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 550.0 | 4.55× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 519.1 | 114.0 | 4.55× faster |
| operator.matmul | 3 elements | 435.0 | 95.5 | 4.55× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 502.3 | 110.1 | 4.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,144.9 | 5,915.0 | 4.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| zeros like: dtype=int | 8 elements | 830.0 | 180.0 | 4.61× faster |
| Output reuse: stack | 512 × 3, float64 | 5,005.1 | 1,085.0 | 4.61× faster |
| zeros like: dtype=bool | 512 elements | 880.0 | 190.0 | 4.63× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,650.0 | 1,000.0 | 4.65× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,554.9 | 5,660.0 | 4.69× faster |
| interp.unordered | 3 elements | 561.5 | 119.5 | 4.70× faster |
| hypot | 1,024 elements | 4,376.5 | 925.8 | 4.73× faster |
| clip | 1,024 elements | 1,683.3 | 355.8 | 4.73× faster |
| split | 3 elements | 4,372.5 | 924.0 | 4.73× faster |
| vecdot | 1,024 elements | 876.0 | 185.0 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 800.0 | 4.75× faster |
| interp | 1,024 elements | 3,370.0 | 709.0 | 4.75× faster |
| interp | 3 elements | 556.5 | 117.0 | 4.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,300.0 | 4.77× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,740.1 | 990.1 | 4.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| zeros like: dtype=float | 8 elements | 840.0 | 175.0 | 4.80× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,175.1 | 1,490.0 | 4.82× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,591.5 | 329.5 | 4.83× faster |
| distance | 1,024 elements | 1,735.4 | 358.6 | 4.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,850.1 | 380.0 | 4.87× faster |
| array | 1,024 elements | 18,421.0 | 3,781.9 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,300.0 | 2,300.0 | 4.91× faster |
| prod | 1,024 elements | 2,214.0 | 450.0 | 4.92× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,350.0 | 1,900.0 | 4.92× faster |
| round | 1,024 elements | 868.8 | 175.1 | 4.96× faster |
| operator.matmul | 1,024 elements | 878.5 | 176.5 | 4.98× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,540.0 | 510.0 | 4.98× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,395.0 | 280.0 | 4.98× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,754.0 | 5,369.3 | 4.98× faster |
| expand dims | 1,024 elements | 1,715.5 | 343.5 | 4.99× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,000.0 | 5.00× faster |
| zeros like: dtype=int | 512 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 2,450.0 | 5.02× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 32,992.0 | 6,559.0 | 5.03× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,520.0 | 500.0 | 5.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 750.0 | 5.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| take | 3 elements | 692.0 | 136.0 | 5.09× faster |
| amax | 1,024 elements | 1,048.0 | 205.5 | 5.10× faster |
| Output reuse: take | 512 × 3, float64 | 2,195.0 | 430.0 | 5.10× faster |
| Array method: mean | 1,024 elements | 1,748.0 | 342.0 | 5.11× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,790.0 | 350.0 | 5.11× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,060.1 | 985.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,800.0 | 350.0 | 5.14× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,040.0 | 590.0 | 5.15× faster |
| bincount | 1,024 elements | 1,255.5 | 243.5 | 5.16× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 1,900.0 | 5.16× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,020.0 | 970.0 | 5.18× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,650.0 | 2,250.0 | 5.18× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,030.1 | 970.0 | 5.19× faster |
| 2D vector cross product | pre-existing rows | 394.4 | 76.0 | 5.19× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,439.9 | 470.0 | 5.19× faster |
| dot | 1,024 elements | 811.5 | 156.1 | 5.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 750.0 | 5.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 750.0 | 5.20× faster |
| dot | 3 elements | 380.3 | 72.9 | 5.22× faster |
| 2D vector dot product | pre-existing rows | 378.9 | 72.6 | 5.22× faster |
| inner | 1,024 elements | 918.0 | 175.0 | 5.25× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,080.0 | 205.0 | 5.27× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,530.0 | 670.0 | 5.27× faster |
| argwhere | 1,024 elements | 3,883.7 | 735.6 | 5.28× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,650.0 | 500.0 | 5.30× faster |
| nonzero | 1,024 elements | 2,315.0 | 435.0 | 5.32× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 2,400.0 | 5.33× faster |
| zeros like: dtype=float | 512 elements | 1,015.0 | 190.0 | 5.34× faster |
| inner | 3 elements | 485.0 | 90.5 | 5.36× faster |
| Array protocol: iter | 1,024 int64 elements | 26,878.0 | 4,985.3 | 5.39× faster |
| linalg.det | 32 × 32 | 6,694.0 | 1,241.1 | 5.39× faster |
| diagflat | 32 elements | 2,583.5 | 478.5 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,700.0 | 500.0 | 5.40× faster |
| squared length | 1,024 elements | 836.4 | 154.1 | 5.43× faster |
| amin | 1,024 elements | 1,055.7 | 194.5 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| determinant | 32 × 32 | 6,401.3 | 1,175.8 | 5.44× faster |
| flatnonzero | 1,024 elements | 2,711.5 | 495.0 | 5.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 700.0 | 5.50× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,265.5 | 6,394.5 | 5.51× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,325.0 | 240.0 | 5.52× faster |
| Output reuse: sum | 8 × 3, float64 | 1,330.0 | 240.0 | 5.54× faster |
| Array method: mean | 3 elements | 1,408.5 | 254.0 | 5.55× faster |
| 3D vector dot product | pre-existing rows | 406.4 | 73.2 | 5.55× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,790.0 | 320.0 | 5.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: round | 8 × 3, float64 | 840.0 | 150.0 | 5.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,920.0 | 520.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,737.5 | 1,196.5 | 5.63× faster |
| hstack | 3 elements | 931.1 | 165.1 | 5.64× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,020.0 | 180.0 | 5.67× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,765.1 | 1,720.0 | 5.68× faster |
| argmin | 1,024 elements | 1,074.0 | 188.0 | 5.71× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,129.9 | 2,980.0 | 5.75× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,040.0 | 180.0 | 5.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 700.0 | 5.79× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,280.0 | 220.0 | 5.82× faster |
| Output reuse: prod | 8 × 3, float64 | 1,285.0 | 220.0 | 5.84× faster |
| Output reuse: take | 8 × 3, float64 | 1,110.0 | 190.0 | 5.84× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,569.5 | 268.0 | 5.86× faster |
| ravel multi index | 1,024 elements | 3,773.0 | 643.0 | 5.87× faster |
| isclose | 1,024 elements | 10,452.0 | 1,780.0 | 5.87× faster |
| 3D vector squared length | pre-existing rows | 412.7 | 70.1 | 5.89× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,035.0 | 175.0 | 5.91× faster |
| squared length | 3 elements | 411.3 | 69.5 | 5.92× faster |
| Arguments: unique options | 512 elements | 16,945.1 | 2,860.0 | 5.92× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.1 | 150.0 | 5.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 1,700.0 | 5.94× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,409.9 | 1,750.0 | 5.95× faster |
| 2D vector squared length | pre-existing rows | 412.2 | 69.0 | 5.97× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,584.5 | 4,784.5 | 5.97× faster |
| Output reuse: amin | 512 × 3, float64 | 8,505.1 | 1,420.0 | 5.99× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,190.0 | 1,690.0 | 6.03× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,145.0 | 1,680.0 | 6.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,000.0 | 6.05× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,090.0 | 510.0 | 6.06× faster |
| Output reuse: amin | 8 × 3, float64 | 1,410.0 | 230.0 | 6.13× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 1,950.0 | 6.15× faster |
| around | 3 elements | 735.5 | 119.5 | 6.15× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,190.0 | 193.0 | 6.17× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,480.0 | 240.0 | 6.17× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,730.0 | 280.1 | 6.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,000.0 | 6.20× faster |
| Output reuse: amax | 8 × 3, float64 | 1,490.0 | 240.0 | 6.21× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,900.0 | 1,270.0 | 6.22× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,120.0 | 180.0 | 6.22× faster |
| Array protocol: contains | 1,024 int64 elements | 1,271.4 | 203.9 | 6.24× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,990.0 | 1,120.0 | 6.24× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,255.0 | 840.0 | 6.26× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,040.0 | 325.0 | 6.28× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,925.0 | 465.0 | 6.29× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,810.0 | 445.0 | 6.31× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,239.0 | 196.0 | 6.32× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,075.0 | 170.0 | 6.32× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,850.0 | 6.32× faster |
| random.uniform | 3 elements | 1,135.5 | 179.5 | 6.33× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,165.0 | 500.0 | 6.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| Output reuse: all | 8 × 3, float64 | 1,400.0 | 220.0 | 6.36× faster |
| Output reuse: any | 8 × 3, float64 | 1,400.0 | 220.0 | 6.36× faster |
| argmin | 3 elements | 801.0 | 124.0 | 6.46× faster |
| argmax | 3 elements | 804.0 | 124.0 | 6.48× faster |
| diagflat | 3 elements | 2,288.0 | 352.5 | 6.49× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| outer | 3 elements | 1,098.5 | 168.5 | 6.52× faster |
| linspace: dtype=int64 | 8 samples | 3,465.0 | 530.0 | 6.54× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,320.0 | 1,115.0 | 6.57× faster |
| ones | 3 elements | 633.1 | 96.2 | 6.58× faster |
| linspace | 1,024 elements | 3,369.0 | 510.8 | 6.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,650.1 | 2,370.1 | 6.60× faster |
| linspace: dtype=float64 | 8 samples | 3,040.0 | 460.0 | 6.61× faster |
| sum | 1,024 elements | 1,145.0 | 173.1 | 6.61× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 1,900.0 | 6.63× faster |
| searchsorted | 3 elements | 650.5 | 98.0 | 6.64× faster |
| unique: return index | 8 elements | 2,930.0 | 440.0 | 6.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,470.0 | 220.0 | 6.68× faster |
| zeros like | 1,024 elements | 981.7 | 146.9 | 6.68× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 8,076.1 | 1,195.5 | 6.76× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,355.0 | 200.0 | 6.78× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,765.0 | 260.0 | 6.79× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,949.5 | 1,900.0 | 6.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 600.0 | 6.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 1,800.0 | 6.89× faster |
| linspace: dtype=bool | 8 samples | 3,264.9 | 470.0 | 6.95× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,660.5 | 237.5 | 6.99× faster |
| tile | 1,024 elements | 2,257.0 | 322.0 | 7.01× faster |
| ptp | 3 elements | 1,392.0 | 197.5 | 7.05× faster |
| argsort | 3 elements, non-monotonic | 937.0 | 132.5 | 7.07× faster |
| isneginf | 3 elements | 829.0 | 117.0 | 7.09× faster |
| cumsum | 3 elements | 1,021.0 | 144.0 | 7.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| allclose | 1,024 elements | 11,854.5 | 1,668.5 | 7.10× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,285.0 | 180.1 | 7.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 1,050.0 | 7.14× faster |
| any | 3 elements | 1,187.0 | 165.5 | 7.17× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,200.0 | 1,700.0 | 7.18× faster |
| round | 3 elements | 698.1 | 97.1 | 7.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,719.9 | 3,970.0 | 7.23× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,708.0 | 235.0 | 7.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 550.0 | 7.27× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,400.0 | 1,700.0 | 7.29× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,320.0 | 180.0 | 7.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,400.0 | 1,000.0 | 7.40× faster |
| ones like | 3 elements | 896.0 | 120.5 | 7.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,210.0 | 3,650.0 | 7.45× faster |
| linspace: retstep=True | 8 samples | 2,835.0 | 380.0 | 7.46× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,120.1 | 150.0 | 7.47× faster |
| linspace: endpoint=False | 8 samples | 2,620.0 | 350.0 | 7.49× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,850.0 | 3,450.0 | 7.49× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| prod | 3 elements | 946.0 | 124.5 | 7.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,000.0 | 7.60× faster |
| zeros like | 3 elements | 725.6 | 95.3 | 7.61× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,905.0 | 250.0 | 7.62× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,444.9 | 3,435.0 | 7.70× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,485.0 | 3,419.9 | 7.74× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,460.5 | 188.0 | 7.77× faster |
| Arguments: interp period | 8 elements | 6,095.0 | 780.0 | 7.81× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,369.9 | 3,480.0 | 7.86× faster |
| cumprod | 3 elements | 981.9 | 124.5 | 7.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 900.0 | 7.89× faster |
| indices | 2 × 2 | 1,688.0 | 213.0 | 7.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,400.0 | 800.0 | 8.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,060.0 | 3,630.0 | 8.01× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,787.5 | 222.0 | 8.05× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,940.0 | 240.0 | 8.08× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,244.9 | 3,610.0 | 8.10× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,870.0 | 230.0 | 8.13× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,600.0 | 440.0 | 8.18× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,471.0 | 179.0 | 8.22× faster |
| any | 1,024 elements | 1,384.5 | 165.0 | 8.39× faster |
| interp.unordered | 1,024 elements | 45,456.0 | 5,410.0 | 8.40× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,430.0 | 170.1 | 8.41× faster |
| interp.periodic | 3 elements | 5,619.0 | 665.5 | 8.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| 3D vector squared distance | pre-existing rows | 655.1 | 76.6 | 8.55× faster |
| amax | 3 elements | 933.5 | 108.4 | 8.61× faster |
| mean | 1,024 elements | 1,865.5 | 216.5 | 8.62× faster |
| amin | 3 elements | 942.7 | 108.1 | 8.72× faster |
| isposinf | 3 elements | 1,024.5 | 117.0 | 8.76× faster |
| sum | 3 elements | 970.5 | 110.1 | 8.81× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,670.0 | 1,550.0 | 8.82× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,945.0 | 220.0 | 8.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 800.0 | 8.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,150.0 | 800.0 | 8.94× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,501.5 | 168.0 | 8.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| 2D vector squared distance | pre-existing rows | 657.4 | 72.7 | 9.04× faster |
| cross | 1,024 × 3 | 16,330.9 | 1,796.1 | 9.09× faster |
| std | 1,024 elements | 6,106.0 | 671.0 | 9.10× faster |
| var | 1,024 elements | 5,708.0 | 626.5 | 9.11× faster |
| roll | 1,024 elements | 4,551.0 | 496.0 | 9.18× faster |
| squared distance | 3 elements | 705.7 | 76.5 | 9.22× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,855.0 | 200.0 | 9.28× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,489.5 | 160.5 | 9.28× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,189.5 | 127.5 | 9.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 800.0 | 9.38× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,070.0 | 220.0 | 9.41× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 800.0 | 9.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,650.0 | 700.0 | 9.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,650.0 | 700.0 | 9.50× faster |
| Output reuse: any | 512 × 3, float64 | 4,940.0 | 520.0 | 9.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| random.randint | 3 elements | 2,677.0 | 278.5 | 9.61× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,913.0 | 613.5 | 9.64× faster |
| clip | 3 elements | 1,364.4 | 140.9 | 9.68× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,440.0 | 250.0 | 9.76× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,460.0 | 250.0 | 9.84× faster |
| linalg.norm | 3 elements | 775.5 | 78.3 | 9.90× faster |
| fabs | 1,024 elements | 2,179.0 | 220.0 | 9.90× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,413.0 | 243.5 | 9.91× faster |
| 2D vector distance | pre-existing rows | 1,077.9 | 108.3 | 9.95× faster |
| 3D vector length (norm) | pre-existing rows | 806.9 | 79.9 | 10.10× faster |
| sin | 1,024 elements | 4,265.5 | 421.6 | 10.12× faster |
| Output reuse: mean | 8 × 3, float64 | 2,430.0 | 240.0 | 10.12× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,675.0 | 855.0 | 10.15× faster |
| 2D vector length (norm) | pre-existing rows | 809.0 | 79.3 | 10.20× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,740.0 | 170.0 | 10.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 650.0 | 10.31× faster |
| tan | 1,024 elements | 4,375.9 | 423.0 | 10.34× faster |
| distance | 3 elements | 1,067.7 | 103.1 | 10.36× faster |
| all | 3 elements | 1,177.9 | 113.6 | 10.37× faster |
| cos | 1,024 elements | 4,225.8 | 404.1 | 10.46× faster |
| Output reuse: all | 512 × 3, float64 | 5,030.1 | 480.0 | 10.48× faster |
| 3D vector distance | pre-existing rows | 1,085.3 | 103.1 | 10.53× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,400.0 | 600.0 | 10.67× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,450.0 | 600.0 | 10.75× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,762.0 | 162.0 | 10.88× faster |
| mean | 3 elements | 1,675.0 | 152.0 | 11.02× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,804.0 | 1,841.5 | 11.30× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,698.5 | 1,645.0 | 11.37× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 270.0 | 11.41× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,677.0 | 147.0 | 11.41× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,100.0 | 180.0 | 11.67× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,100.0 | 600.0 | 11.83× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,150.0 | 600.0 | 11.92× faster |
| linalg.det | 3 × 3 | 1,560.2 | 130.3 | 11.97× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 92,412.3 | 7,650.1 | 12.08× faster |
| determinant | 3 × 3 | 1,619.1 | 132.8 | 12.19× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,830.0 | 230.0 | 12.30× faster |
| Output reuse: var | 8 × 3, float64 | 5,795.0 | 470.0 | 12.33× faster |
| nansum | 1,024 elements, finite/NaN | 4,439.0 | 354.0 | 12.54× faster |
| linspace | 3 elements | 2,595.1 | 203.7 | 12.74× faster |
| unique: return counts | 8 elements | 5,240.0 | 410.0 | 12.78× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,454.9 | 970.0 | 12.84× faster |
| Output reuse: std | 8 × 3, float64 | 6,110.0 | 470.0 | 13.00× faster |
| Arguments: unique equal nan | 8 elements | 5,110.0 | 390.0 | 13.10× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,960.5 | 149.0 | 13.16× faster |
| normalize | 3 elements | 1,216.7 | 92.3 | 13.18× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,620.0 | 2,155.0 | 13.28× faster |
| 3D vector normalization | pre-existing rows | 1,234.3 | 92.6 | 13.33× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,775.0 | 2,050.0 | 13.55× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,130.0 | 2,120.0 | 13.74× faster |
| argwhere | 3 elements | 1,670.2 | 121.0 | 13.80× faster |
| roll | 3 elements | 4,367.5 | 316.0 | 13.82× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,030.0 | 580.0 | 13.84× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,125.0 | 2,020.0 | 13.92× faster |
| 2D vector normalization | pre-existing rows | 1,305.2 | 92.8 | 14.06× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,890.1 | 560.0 | 14.09× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,959.9 | 2,050.0 | 14.13× faster |
| tile | 3 elements | 2,010.5 | 142.0 | 14.16× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,080.0 | 620.0 | 14.65× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,540.0 | 2,010.0 | 14.70× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,210.0 | 2,110.0 | 14.79× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,040.0 | 2,150.0 | 14.90× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,670.1 | 380.0 | 14.92× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 56,910.5 | 3,806.0 | 14.95× faster |
| nanmin | 3 elements, finite/NaN | 1,725.0 | 114.0 | 15.13× faster |
| nanmax | 3 elements, finite/NaN | 1,658.0 | 109.5 | 15.14× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,945.0 | 380.0 | 15.64× faster |
| Arguments: var correction | 8 × 3, float64 | 5,645.1 | 360.0 | 15.68× faster |
| Arguments: unique options | 8 elements | 9,140.1 | 580.0 | 15.76× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,865.1 | 355.0 | 16.52× faster |
| Array protocol: contains | 3 int64 elements | 1,094.4 | 64.8 | 16.89× faster |
| Arguments: std correction | 8 × 3, float64 | 5,920.1 | 350.0 | 16.91× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,832.0 | 162.5 | 17.43× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,697.5 | 211.0 | 17.52× faster |
| unique | 1,024 elements | 8,301.7 | 472.4 | 17.57× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,050.0 | 1,450.0 | 17.97× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,600.1 | 310.0 | 18.06× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,019.9 | 1,430.0 | 18.20× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 23,989.0 | 1,284.0 | 18.68× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,740.0 | 1,410.0 | 18.96× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,804.9 | 1,410.0 | 19.01× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,934.0 | 197.0 | 19.97× faster |
| Output reuse: ptp | 512 × 3, float64 | 18,395.2 | 880.0 | 20.90× faster |
| nansum | 3 elements, finite/NaN | 2,315.0 | 109.0 | 21.24× faster |
| unique | 3 elements | 4,900.0 | 223.5 | 21.92× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,720.2 | 675.0 | 29.22× faster |
| isclose | 3 elements | 8,403.0 | 266.5 | 31.53× faster |
| unique: axis=0, return index | 8 × 2 | 16,475.0 | 520.0 | 31.68× faster |
| unique: axis=0, return counts | 512 × 2 | 137,679.8 | 4,330.0 | 31.80× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,480.0 | 700.0 | 32.11× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,014.8 | 4,630.0 | 32.18× faster |
| std | 3 elements | 5,168.0 | 153.5 | 33.67× faster |
| unique: axis=0, return index | 512 × 2 | 140,274.8 | 3,870.0 | 36.25× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,551.6 | 5,110.1 | 36.70× faster |
| unique: axis=0, return counts | 8 × 2 | 19,520.0 | 530.0 | 36.83× faster |
| var | 3 elements | 4,819.0 | 113.5 | 42.46× faster |
| allclose | 3 elements | 9,448.0 | 145.5 | 64.93× faster |
| 3D vector cross product | pre-existing rows | 11,123.5 | 101.4 | 109.70× faster |
| cross | 3 elements | 11,204.6 | 96.8 | 115.75× faster |
| Array protocol: repr | 3 int64 elements | 13,656.0 | 108.4 | 125.98× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 22,745.5 | 175.5 | 129.60× faster |
| coplanar | 4 points | 13,514.5 | 49.5 | 273.02× faster |
| coplanar | 1,024 points | 721,327.9 | 974.0 | 740.58× faster |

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
