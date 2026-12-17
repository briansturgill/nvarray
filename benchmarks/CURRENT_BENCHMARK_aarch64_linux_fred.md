# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-16 17:36 MST on **fred**

**4250 benchmark measurements** · **2125 NumPy comparisons**

nvarray faster than NumPy: **2104/2125**
Median nvarray vs NumPy: **2.45× faster** · Average nvarray vs NumPy: **4.17× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Column-major output: divide **NumPy wins** | 16 × 8, float64, transposed | 342.8 | 555.1 | 1.62× slower |
| Column-major output: logical or **NumPy wins** | 16 × 8, float64, transposed | 396.2 | 563.1 | 1.42× slower |
| Column-major output: logical xor **NumPy wins** | 16 × 8, float64, transposed | 351.3 | 461.2 | 1.31× slower |
| Column-major output: logical and **NumPy wins** | 16 × 8, float64, transposed | 411.7 | 539.6 | 1.31× slower |
| Column-major output: negative **NumPy wins** | 16 × 8, float64, transposed | 316.3 | 402.7 | 1.27× slower |
| Strided predicates: isnan **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,792.3 | 5,957.0 | 1.24× slower |
| Column-major output: invert **NumPy wins** | 16 × 8, int64, transposed | 338.8 | 406.2 | 1.20× slower |
| Column-major output: absolute **NumPy wins** | 16 × 8, float64, transposed | 316.8 | 373.7 | 1.18× slower |
| Column-major output: floor **NumPy wins** | 16 × 8, float64, transposed | 287.3 | 337.8 | 1.18× slower |
| Column-major output: square **NumPy wins** | 16 × 8, float64, transposed | 284.8 | 334.3 | 1.17× slower |
| Column-major output: sqrt **NumPy wins** | 16 × 8, float64, transposed | 338.3 | 376.2 | 1.11× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.0 | 60.9 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 61.0 | 1.04× slower |
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed, column-major output | 4,276.8 | 4,428.6 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 57.5 | 59.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 58.0 | 60.0 | 1.03× slower |
| Column-major output: subtract **NumPy wins** | 128 × 256, float64, transposed | 7,371.0 | 7,561.9 | 1.03× slower |
| Column-major output: square **NumPy wins** | 128 × 256, float64, transposed | 5,180.5 | 5,305.4 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 50.3 | 51.3 | 1.02× slower |
| Column-major output: multiply **NumPy wins** | 128 × 256, float64, transposed | 7,776.7 | 7,908.1 | 1.02× slower |
| Column-major output: floor **NumPy wins** | 128 × 256, float64, transposed | 5,113.0 | 5,143.5 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 50.4 | 50.3 | 1.00× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 9,117.3 | 9,079.8 | 1.00× faster |
| Column-major output: less | 128 × 256, float64, transposed | 5,636.2 | 5,587.7 | 1.01× faster |
| Column-major output: add | 128 × 256, float64, transposed | 7,612.8 | 7,538.4 | 1.01× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 7,845.2 | 7,767.7 | 1.01× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 5,692.1 | 5,620.7 | 1.01× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 5,705.6 | 5,597.2 | 1.02× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 5,678.6 | 5,554.2 | 1.02× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 129.0 | 125.5 | 1.03× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,068.0 | 4,907.2 | 1.03× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 5,823.0 | 5,638.2 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 197.4 | 190.7 | 1.04× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,359.2 | 6,130.3 | 1.04× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,010.0 | 7,707.3 | 1.04× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,251.9 | 5,024.6 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 81,698.6 | 78,146.9 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 68,779.9 | 65,737.6 | 1.05× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,115.0 | 7,744.7 | 1.05× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,200.9 | 7,802.2 | 1.05× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,235.9 | 7,768.2 | 1.06× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,688.8 | 51,437.7 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,394.4 | 14,447.9 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 152.0 | 141.8 | 1.07× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,032.6 | 948.2 | 1.09× faster |
| Array method: tobytes | 3 elements | 90.7 | 82.6 | 1.10× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,581.2 | 5,070.0 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 66,589.5 | 60,006.7 | 1.11× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 893.5 | 793.5 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 208.8 | 184.9 | 1.13× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 10,121.8 | 8,880.4 | 1.14× faster |
| Array method: transpose | 1,024 elements | 189.0 | 165.1 | 1.14× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,515.9 | 3,058.7 | 1.15× faster |
| in-place power | 3 elements | 709.0 | 608.0 | 1.17× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 4,293.0 | 3,536.2 | 1.21× faster |
| Array method: tolist | 3 elements | 132.1 | 108.7 | 1.22× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,294.9 | 3,522.3 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,091.0 | 893.0 | 1.22× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 10,886.9 | 8,787.9 | 1.24× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 992.0 | 794.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 745.0 | 596.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 992.0 | 793.0 | 1.25× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 310.8 | 248.3 | 1.25× faster |
| Array protocol: reversed | 3 int64 elements | 264.1 | 208.9 | 1.26× faster |
| Array method: ravel | 1,024 elements | 105.7 | 83.3 | 1.27× faster |
| Array method: ravel | 3 elements | 105.5 | 83.0 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,170.0 | 916.6 | 1.28× faster |
| Array method: reshape | 1,024 elements | 155.5 | 121.8 | 1.28× faster |
| Arguments: asarray copy | 8 × 3, float64 | 182.4 | 141.9 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 893.5 | 695.0 | 1.29× faster |
| Arguments: array copy | 8 × 3, float64 | 182.3 | 141.8 | 1.29× faster |
| Arguments: array copy | 512 × 3, float64 | 182.3 | 141.8 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 894.0 | 695.0 | 1.29× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 894.5 | 695.0 | 1.29× faster |
| zeros | 1,024 elements | 172.4 | 133.9 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 894.0 | 694.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 719.3 | 557.2 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,290.0 | 993.0 | 1.30× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,440.5 | 1,092.5 | 1.32× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 794.0 | 596.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 794.0 | 596.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 794.0 | 596.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 991.0 | 743.5 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,191.0 | 893.5 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 794.5 | 596.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,192.0 | 894.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,192.0 | 894.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,191.0 | 893.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,191.0 | 893.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 795.0 | 596.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 795.0 | 596.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 795.0 | 596.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,190.0 | 892.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,193.0 | 894.0 | 1.33× faster |
| iterable | 1,024 elements | 96.9 | 72.4 | 1.34× faster |
| Array method: reshape | 3 elements | 155.1 | 115.8 | 1.34× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,470.6 | 1,831.4 | 1.35× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 305.8 | 224.8 | 1.36× faster |
| iterable | 3 elements | 97.9 | 71.9 | 1.36× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 338.3 | 247.8 | 1.37× faster |
| Column-major output: add | 16 × 8, float64, transposed | 304.8 | 222.9 | 1.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,225.2 | 8,195.3 | 1.37× faster |
| Array method: transpose | 3 elements | 191.5 | 139.7 | 1.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,091.0 | 794.0 | 1.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,636.0 | 1,190.0 | 1.37× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,093.0 | 795.0 | 1.37× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,093.0 | 795.0 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.0 | 794.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,092.0 | 794.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.0 | 794.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.0 | 794.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.0 | 794.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,092.0 | 794.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,092.0 | 794.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,092.0 | 794.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,092.0 | 793.5 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,092.0 | 793.5 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,092.0 | 793.5 | 1.38× faster |
| nvarray | 1,024 elements | 188.2 | 135.9 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,241.5 | 894.0 | 1.39× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,241.5 | 894.0 | 1.39× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,138.0 | 5,856.0 | 1.39× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,138.0 | 5,856.0 | 1.39× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 326.8 | 234.8 | 1.39× faster |
| Arguments: astype copy | 8 × 3, float64 | 197.6 | 141.8 | 1.39× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 423.6 | 302.7 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,391.0 | 993.5 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,391.0 | 993.5 | 1.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,041.0 | 743.5 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,391.0 | 993.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,391.0 | 993.0 | 1.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,102.7 | 9,322.9 | 1.41× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,132.5 | 9,322.8 | 1.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,189.0 | 842.5 | 1.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,190.0 | 843.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,685.0 | 1,189.0 | 1.42× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 345.8 | 243.3 | 1.42× faster |
| Column-major output: less | 16 × 8, float64, transposed | 347.3 | 244.3 | 1.42× faster |
| nvarray | 3 elements | 119.6 | 84.1 | 1.42× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 345.3 | 242.8 | 1.42× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 350.3 | 245.8 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 992.0 | 695.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 992.0 | 695.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 991.0 | 694.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 991.0 | 694.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 991.0 | 694.0 | 1.43× faster |
| Output reuse: isfinite | 512 × 3, float64 | 405.3 | 283.7 | 1.43× faster |
| Arguments: astype copy | 512 × 3, float64 | 202.6 | 141.8 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 993.0 | 695.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 993.0 | 695.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 992.0 | 694.0 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 993.0 | 694.5 | 1.43× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 345.3 | 240.3 | 1.44× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,141.0 | 794.0 | 1.44× faster |
| fabs | 3 elements | 202.8 | 140.4 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,290.0 | 893.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,290.0 | 893.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,290.0 | 893.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,289.0 | 892.0 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,291.0 | 893.0 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,291.0 | 893.0 | 1.45× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,470.4 | 7,215.1 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,589.0 | 1,093.0 | 1.45× faster |
| random.seed | seed value | 1,199.9 | 825.0 | 1.45× faster |
| sqrt | 1,024 elements | 490.4 | 337.0 | 1.46× faster |
| empty | 3 elements | 117.1 | 80.4 | 1.46× faster |
| Column-major output: add | 16 × 8, int64, transposed | 360.8 | 247.3 | 1.46× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 369.7 | 253.3 | 1.46× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,430.9 | 980.2 | 1.46× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.0 | 744.5 | 1.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.0 | 744.5 | 1.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.0 | 744.5 | 1.47× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,092.0 | 744.5 | 1.47× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.0 | 744.5 | 1.47× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.0 | 744.5 | 1.47× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,091.5 | 744.0 | 1.47× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.0 | 744.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,391.0 | 944.0 | 1.47× faster |
| Output reuse: signbit | 512 × 3, float64 | 374.9 | 253.2 | 1.48× faster |
| sqrt out | 512 elements | 426.8 | 287.8 | 1.48× faster |
| empty | 1,024 elements | 142.1 | 95.5 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,189.0 | 793.5 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,190.0 | 794.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,190.5 | 794.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,190.5 | 794.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,192.0 | 795.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,192.0 | 795.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,192.0 | 795.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,192.0 | 795.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,192.0 | 795.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,192.0 | 795.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,192.0 | 795.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,192.0 | 795.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,192.0 | 795.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,192.0 | 795.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,192.0 | 795.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,192.0 | 795.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,191.0 | 794.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,191.0 | 794.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,191.0 | 794.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,191.0 | 794.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,191.0 | 794.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,191.0 | 794.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,191.0 | 794.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,191.0 | 794.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,191.0 | 794.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,191.0 | 794.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,191.0 | 794.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 894.0 | 596.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 894.0 | 596.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 894.0 | 596.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 894.0 | 596.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 894.0 | 596.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 894.0 | 596.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 894.0 | 596.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,192.5 | 795.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 894.0 | 596.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 894.0 | 596.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 894.0 | 596.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 894.0 | 596.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 894.0 | 596.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 894.0 | 596.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 894.0 | 596.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 894.0 | 596.0 | 1.50× faster |
| Output reuse: greater equal | 512 × 3, float64 | 531.8 | 354.5 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,192.0 | 794.5 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,192.0 | 794.5 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,191.0 | 793.5 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,191.0 | 793.5 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,191.0 | 793.5 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,191.0 | 793.5 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,191.0 | 793.5 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,191.0 | 793.5 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,216.0 | 810.0 | 1.50× faster |
| in-place bitwise xor | 1,024 elements | 1,216.0 | 810.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,192.0 | 794.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,192.0 | 794.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,192.0 | 794.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,192.0 | 794.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,192.0 | 794.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,192.0 | 794.0 | 1.50× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,086.1 | 1,385.6 | 1.51× faster |
| float64 | scalar 1,024 | 108.7 | 72.1 | 1.51× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,211.1 | 9,988.7 | 1.52× faster |
| Output reuse: radians | 8 × 3, float64 | 293.8 | 192.5 | 1.53× faster |
| Output reuse: add | 512 × 3, float64 | 587.6 | 384.9 | 1.53× faster |
| multiply | 1,024 elements | 400.4 | 262.2 | 1.53× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 378.7 | 246.8 | 1.53× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 334.3 | 217.8 | 1.53× faster |
| Output reuse: square | 512 × 3, float64 | 435.6 | 283.6 | 1.54× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,753.0 | 8,286.5 | 1.54× faster |
| frombuffer.writable | 3 elements | 161.0 | 104.6 | 1.54× faster |
| float64 | scalar 3 | 108.7 | 70.6 | 1.54× faster |
| Output reuse: subtract | 512 × 3, float64 | 577.5 | 374.9 | 1.54× faster |
| trunc | 3 elements | 216.3 | 140.4 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,389.0 | 894.0 | 1.55× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,280.4 | 3,394.9 | 1.56× faster |
| Output reuse: isnan | 512 × 3, float64 | 425.5 | 273.5 | 1.56× faster |
| Output reuse: isinf | 512 × 3, float64 | 425.5 | 273.5 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,391.0 | 894.0 | 1.56× faster |
| ndim | 1,024 elements | 138.4 | 88.9 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,241.5 | 795.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,241.5 | 795.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,242.0 | 795.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,240.5 | 794.0 | 1.56× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,240.5 | 794.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,241.5 | 794.5 | 1.56× faster |
| floor divide | 1,024 elements | 4,174.6 | 2,665.5 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,091.5 | 695.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,091.5 | 695.0 | 1.57× faster |
| vector norm: ord=3, axis=0 | 512 elements | 4,947.0 | 3,149.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.0 | 695.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.0 | 695.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,092.0 | 695.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,092.0 | 695.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.0 | 695.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.0 | 695.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.0 | 695.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.0 | 695.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.0 | 695.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.0 | 695.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.0 | 695.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.0 | 695.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.0 | 695.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,092.0 | 695.0 | 1.57× faster |
| in-place power | 1,024 elements | 1,114.0 | 709.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,315.6 | 2,745.5 | 1.57× faster |
| Output reuse: negative | 512 × 3, float64 | 445.8 | 283.6 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.0 | 694.5 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,093.0 | 695.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,093.0 | 695.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.0 | 694.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.0 | 694.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.0 | 694.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.0 | 694.0 | 1.57× faster |
| integer not equal | 1,024 elements, int64 | 397.3 | 251.9 | 1.58× faster |
| Output reuse: degrees | 8 × 3, float64 | 303.9 | 192.5 | 1.58× faster |
| sin out | 8 elements | 297.7 | 188.5 | 1.58× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 4,962.0 | 3,139.1 | 1.58× faster |
| random.rand | 1,024 elements | 3,632.0 | 2,291.5 | 1.58× faster |
| integer operator.less | 1,024 elements, int64 | 401.3 | 252.0 | 1.59× faster |
| Output reuse: trunc | 512 × 3, float64 | 435.7 | 273.5 | 1.59× faster |
| bitwise and | 1,024 elements | 447.6 | 280.4 | 1.60× faster |
| integer subtract | 1,024 elements, int64 | 433.5 | 271.5 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,190.5 | 744.5 | 1.60× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,191.0 | 744.5 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,192.0 | 745.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,589.0 | 993.0 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,191.0 | 744.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,191.0 | 744.0 | 1.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,191.0 | 744.0 | 1.60× faster |
| Output reuse: divide | 512 × 3, float64 | 618.0 | 385.0 | 1.61× faster |
| integer multiply | 1,024 elements, int64 | 563.5 | 350.8 | 1.61× faster |
| Arguments: take clip | 512 × 3, float64 | 1,661.5 | 1,033.3 | 1.61× faster |
| Output reuse: abs | 512 × 3, float64 | 440.7 | 273.5 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,086.0 | 1,291.0 | 1.62× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 769.9 | 476.1 | 1.62× faster |
| bitwise xor | 1,024 elements | 451.3 | 278.7 | 1.62× faster |
| arctan | 1,024 elements | 3,208.0 | 1,978.5 | 1.62× faster |
| Output reuse: maximum | 512 × 3, float64 | 739.6 | 455.9 | 1.62× faster |
| less equal | 1,024 elements | 375.6 | 231.5 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,291.0 | 795.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,291.0 | 795.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,291.0 | 795.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,290.0 | 794.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,290.0 | 794.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,290.0 | 794.0 | 1.62× faster |
| squeeze | 1 × 16 × 64 | 201.3 | 123.9 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,292.0 | 795.0 | 1.63× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,289.0 | 793.0 | 1.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,289.0 | 793.0 | 1.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,291.0 | 794.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,291.0 | 794.0 | 1.63× faster |
| Arguments: empty like shape | 512 × 3, float64 | 354.6 | 217.9 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 2,305.5 | 1,415.9 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,362.0 | 2,677.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,362.0 | 2,677.0 | 1.63× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 759.8 | 466.1 | 1.63× faster |
| equal | 1,024 elements | 369.1 | 226.1 | 1.63× faster |
| Output reuse: floor | 512 × 3, float64 | 430.6 | 263.4 | 1.63× faster |
| integer greater | 1,024 elements, int64 | 373.4 | 228.4 | 1.63× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 13,854.6 | 8,467.2 | 1.64× faster |
| deg2rad | 3 elements | 198.4 | 121.2 | 1.64× faster |
| integer equal | 1,024 elements, int64 | 371.3 | 226.3 | 1.64× faster |
| integer greater equal | 1,024 elements, int64 | 375.6 | 228.9 | 1.64× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,141.0 | 695.0 | 1.64× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 21,600.2 | 13,153.8 | 1.64× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,141.5 | 695.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,140.0 | 694.0 | 1.64× faster |
| ndim | 3 elements | 146.9 | 89.4 | 1.64× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,142.5 | 695.0 | 1.64× faster |
| Output reuse: minimum | 512 × 3, float64 | 749.7 | 455.9 | 1.64× faster |
| sqrt out | 8 elements | 277.9 | 168.7 | 1.65× faster |
| greater | 1,024 elements | 372.5 | 226.1 | 1.65× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 368.8 | 223.8 | 1.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,639.0 | 994.0 | 1.65× faster |
| Output reuse: ceil | 512 × 3, float64 | 435.6 | 263.4 | 1.65× faster |
| Output reuse: rint | 512 × 3, float64 | 435.6 | 263.4 | 1.65× faster |
| integer operator.greater | 1,024 elements, int64 | 357.3 | 215.6 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,237.5 | 4,962.5 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,237.5 | 4,962.0 | 1.66× faster |
| less | 1,024 elements | 382.1 | 230.0 | 1.66× faster |
| Output reuse: exp | 512 × 3, float64 | 4,011.7 | 2,411.1 | 1.66× faster |
| greater equal | 1,024 elements | 374.9 | 225.3 | 1.66× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 993.0 | 596.0 | 1.67× faster |
| in-place floor divide | 3 elements | 1,013.0 | 608.0 | 1.67× faster |
| in-place mod | 3 elements | 1,013.0 | 608.0 | 1.67× faster |
| in-place bitwise and | 3 elements | 1,013.0 | 608.0 | 1.67× faster |
| in-place bitwise or | 3 elements | 1,013.0 | 608.0 | 1.67× faster |
| in-place bitwise xor | 3 elements | 1,013.0 | 608.0 | 1.67× faster |
| in-place left shift | 3 elements | 1,013.0 | 608.0 | 1.67× faster |
| in-place right shift | 3 elements | 1,013.0 | 608.0 | 1.67× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.6 | 212.8 | 1.67× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,241.5 | 745.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,490.0 | 894.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 993.5 | 596.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 993.5 | 596.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 994.0 | 596.0 | 1.67× faster |
| integer less | 1,024 elements, int64 | 382.7 | 228.5 | 1.67× faster |
| subtract | 1,024 elements | 422.2 | 251.8 | 1.68× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 425.5 | 253.3 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,682.0 | 1,590.0 | 1.69× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,340.0 | 793.5 | 1.69× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,785.2 | 2,239.9 | 1.69× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,093.0 | 645.5 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,186.0 | 1,291.0 | 1.69× faster |
| Output reuse: square | 8 × 3, float64 | 283.7 | 167.1 | 1.70× faster |
| Output reuse: arctan | 8 × 3, float64 | 344.4 | 202.6 | 1.70× faster |
| Output reuse: concatenate | 8 × 3, float64 | 516.7 | 303.9 | 1.70× faster |
| bitwise not | 3 elements | 198.0 | 116.4 | 1.70× faster |
| Arguments: bincount weights | 512 elements | 982.7 | 577.5 | 1.70× faster |
| integer operator.less equal | 1,024 elements, int64 | 384.6 | 225.9 | 1.70× faster |
| bitwise or | 1,024 elements | 438.3 | 257.3 | 1.70× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,799.7 | 2,817.1 | 1.70× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,947.8 | 6,420.3 | 1.71× faster |
| where(condition): 1d | 8 elements | 288.1 | 168.9 | 1.71× faster |
| integer operator.equal | 1,024 elements, int64 | 373.3 | 218.8 | 1.71× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,089.1 | 638.2 | 1.71× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 355.3 | 207.9 | 1.71× faster |
| integer operator.subtract | 1,024 elements, int64 | 459.4 | 268.4 | 1.71× faster |
| in-place bitwise or | 1,024 elements | 1,216.0 | 710.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,191.0 | 695.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,191.0 | 695.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,191.0 | 695.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,191.0 | 695.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,191.0 | 695.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,191.0 | 695.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,191.0 | 695.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,191.0 | 695.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,191.0 | 695.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,191.0 | 695.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,191.0 | 695.0 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,191.0 | 695.0 | 1.71× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,191.0 | 695.0 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 364.7 | 212.8 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,192.0 | 695.5 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,381.0 | 1,389.0 | 1.71× faster |
| Output reuse: divmod | 8 × 3, float64 | 729.4 | 425.5 | 1.71× faster |
| Arguments: empty like shape | 8 × 3, float64 | 364.7 | 212.7 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,191.0 | 694.5 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,382.0 | 1,389.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,382.0 | 1,389.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,191.0 | 694.5 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,216.0 | 709.0 | 1.72× faster |
| in-place right shift | 1,024 elements | 1,216.0 | 709.0 | 1.72× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,192.0 | 695.0 | 1.72× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,192.0 | 695.0 | 1.72× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,192.0 | 695.0 | 1.72× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,191.0 | 694.0 | 1.72× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,191.0 | 694.0 | 1.72× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,191.0 | 694.0 | 1.72× faster |
| mod | 3 elements | 233.6 | 135.6 | 1.72× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,112.6 | 645.7 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,038.5 | 4,665.0 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,039.0 | 4,665.0 | 1.72× faster |
| integer operator.multiply | 1,024 elements, int64 | 594.4 | 344.8 | 1.72× faster |
| Array method: copy | 3 elements | 160.9 | 93.3 | 1.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,235.0 | 1,291.0 | 1.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,291.0 | 745.0 | 1.73× faster |
| integer operator.greater equal | 1,024 elements, int64 | 395.4 | 228.1 | 1.73× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,113.4 | 6,398.9 | 1.74× faster |
| Array method: flatten | 3 elements | 161.2 | 92.8 | 1.74× faster |
| Array method: flatten | 1,024 elements | 308.2 | 177.1 | 1.74× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 547.0 | 314.0 | 1.74× faster |
| zeros | 3 elements | 129.1 | 74.1 | 1.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,735.0 | 992.0 | 1.75× faster |
| Arguments: astype dtype | 8 × 3, float64 | 248.2 | 141.9 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,389.0 | 794.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,391.0 | 795.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,391.0 | 795.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,391.0 | 795.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,086.0 | 1,192.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,086.0 | 1,192.0 | 1.75× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,043.0 | 596.0 | 1.75× faster |
| Output reuse: abs | 8 × 3, float64 | 283.7 | 162.1 | 1.75× faster |
| Output reuse: sqrt | 8 × 3, float64 | 283.7 | 162.1 | 1.75× faster |
| Output reuse: isnan | 8 × 3, float64 | 283.7 | 162.1 | 1.75× faster |
| Output reuse: signbit | 8 × 3, float64 | 283.7 | 162.1 | 1.75× faster |
| square | 1,024 elements | 369.2 | 210.8 | 1.75× faster |
| Array method: all | 1,024 elements | 711.7 | 406.0 | 1.75× faster |
| isinf | 1,024 elements | 339.2 | 193.3 | 1.75× faster |
| integer power | 3 elements, int64 | 209.7 | 119.3 | 1.76× faster |
| isnan | 1,024 elements | 338.2 | 192.4 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 293.8 | 167.1 | 1.76× faster |
| true divide | 1,024 elements | 433.7 | 246.5 | 1.76× faster |
| operator.xor | 1,024 elements | 444.6 | 252.4 | 1.76× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,490.0 | 844.5 | 1.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,977.0 | 1,687.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,117.7 | 5,166.7 | 1.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,974.0 | 1,685.0 | 1.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,974.0 | 1,685.0 | 1.76× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,033.9 | 1,717.8 | 1.77× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,966.9 | 1,112.6 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,285.0 | 1,292.0 | 1.77× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,285.0 | 1,291.0 | 1.77× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 557.2 | 314.1 | 1.77× faster |
| log10 | 3 elements | 235.8 | 132.9 | 1.77× faster |
| integer operator.power | 1,024 elements, int64 | 1,295.8 | 730.3 | 1.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,382.0 | 1,340.0 | 1.78× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,586.0 | 892.0 | 1.78× faster |
| not equal | 1,024 elements | 402.7 | 226.2 | 1.78× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 7,610.8 | 4,274.6 | 1.78× faster |
| Array method: max | 1,024 elements | 382.9 | 214.8 | 1.78× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,240.5 | 695.0 | 1.78× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,240.5 | 695.0 | 1.78× faster |
| arcsinh | 1,024 elements | 6,113.2 | 3,417.3 | 1.79× faster |
| array | 3 elements | 221.0 | 123.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,682.0 | 1,490.5 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,679.5 | 1,489.0 | 1.80× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 689.8 | 382.5 | 1.80× faster |
| frombuffer.writable | 1,024 elements | 160.5 | 88.9 | 1.81× faster |
| integer add | 3 elements, int64 | 224.8 | 124.5 | 1.81× faster |
| Output reuse: floor | 8 × 3, float64 | 283.7 | 157.1 | 1.81× faster |
| arcsinh | 3 elements | 256.3 | 141.9 | 1.81× faster |
| Output reuse: isinf | 8 × 3, float64 | 283.6 | 157.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,337.0 | 4,615.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,659.0 | 2,577.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,659.0 | 2,577.0 | 1.81× faster |
| integer less equal | 1,024 elements, int64 | 404.4 | 223.6 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,436.0 | 4,664.0 | 1.81× faster |
| empty like | 3 elements | 178.9 | 98.9 | 1.81× faster |
| Output reuse: multiply | 512 × 3, float64 | 678.7 | 374.8 | 1.81× faster |
| Output reuse: logical not | 8 × 3, float64 | 293.7 | 162.1 | 1.81× faster |
| divide | 3 elements | 217.9 | 120.0 | 1.82× faster |
| Output reuse: vecdot | 8 × 3, float64 | 516.6 | 283.7 | 1.82× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 464.5 | 254.9 | 1.82× faster |
| copy | 1,024 elements | 430.2 | 235.8 | 1.82× faster |
| radians | 3 elements | 214.7 | 117.5 | 1.83× faster |
| divide | 1,024 elements | 430.3 | 235.4 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,535.0 | 4,664.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,092.0 | 596.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,092.0 | 596.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,726.0 | 1,487.0 | 1.83× faster |
| Output reuse: exp | 8 × 3, float64 | 334.4 | 182.4 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,093.0 | 596.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,093.0 | 596.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,093.0 | 596.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,093.0 | 596.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,093.0 | 596.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,093.0 | 596.0 | 1.83× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,321.2 | 720.2 | 1.83× faster |
| Array method: copy | 1,024 elements | 317.6 | 172.7 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 354.5 | 192.5 | 1.84× faster |
| Output reuse: cos | 8 × 3, float64 | 354.6 | 192.5 | 1.84× faster |
| Output reuse: tan | 8 × 3, float64 | 354.6 | 192.5 | 1.84× faster |
| Output reuse: expm1 | 8 × 3, float64 | 354.6 | 192.5 | 1.84× faster |
| integer maximum | 1,024 elements, int64 | 413.9 | 224.6 | 1.84× faster |
| Output reuse: sin | 8 × 3, float64 | 354.6 | 192.4 | 1.84× faster |
| integer operator.not equal | 1,024 elements, int64 | 420.8 | 228.2 | 1.84× faster |
| integer minimum | 1,024 elements, int64 | 414.1 | 224.4 | 1.85× faster |
| Output reuse: sign | 512 × 3, float64 | 851.0 | 461.0 | 1.85× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,191.0 | 645.0 | 1.85× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,192.0 | 645.5 | 1.85× faster |
| degrees | 3 elements | 205.6 | 111.3 | 1.85× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,837.4 | 6,391.7 | 1.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,291.0 | 696.0 | 1.85× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,290.0 | 695.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,290.0 | 695.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,290.0 | 695.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,580.0 | 1,389.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,290.0 | 694.5 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,291.0 | 695.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,292.0 | 695.5 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,290.0 | 694.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,292.0 | 695.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 471.1 | 253.2 | 1.86× faster |
| unique: return counts | 512 elements | 34,417.5 | 18,479.0 | 1.86× faster |
| Output reuse: rint | 8 × 3, float64 | 283.6 | 152.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,779.0 | 1,489.0 | 1.87× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,779.0 | 1,489.0 | 1.87× faster |
| Output reuse: negative | 8 × 3, float64 | 283.7 | 152.0 | 1.87× faster |
| Output reuse: positive | 8 × 3, float64 | 283.7 | 152.0 | 1.87× faster |
| Output reuse: isfinite | 8 × 3, float64 | 283.7 | 152.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,776.0 | 1,487.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,534.5 | 4,565.5 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,977.0 | 1,588.0 | 1.87× faster |
| size | 3 elements | 172.9 | 91.9 | 1.88× faster |
| integer multiply | 3 elements, int64 | 226.1 | 120.0 | 1.88× faster |
| concatenate | 1,024 elements | 644.5 | 341.7 | 1.89× faster |
| Output reuse: log2 | 8 × 3, float64 | 344.4 | 182.4 | 1.89× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,685.0 | 892.0 | 1.89× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,685.0 | 892.0 | 1.89× faster |
| remainder | 3 elements | 259.4 | 137.3 | 1.89× faster |
| Output reuse: clip | 512 × 3, float64 | 1,590.5 | 840.9 | 1.89× faster |
| integer divmod | 3 elements, int64 | 513.7 | 271.5 | 1.89× faster |
| arcsin | 3 elements | 246.8 | 130.4 | 1.89× faster |
| concatenate | 3 elements | 348.2 | 183.9 | 1.89× faster |
| rad2deg | 3 elements | 193.8 | 102.3 | 1.89× faster |
| fmin.different | 1,024 elements | 407.4 | 214.4 | 1.90× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 800.4 | 420.4 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,983.0 | 1,041.0 | 1.90× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 699.0 | 364.7 | 1.92× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 699.1 | 364.7 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,285.0 | 1,192.0 | 1.92× faster |
| maximum | 1,024 elements | 405.4 | 210.9 | 1.92× faster |
| arctan | 3 elements | 210.3 | 109.4 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,481.0 | 1,290.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,481.0 | 1,290.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,481.0 | 1,290.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,481.0 | 1,290.0 | 1.92× faster |
| Array method: astype | 3 elements | 206.6 | 107.4 | 1.92× faster |
| integer subtract | 3 elements, int64 | 229.6 | 119.3 | 1.92× faster |
| random.uniform | 1,024 elements | 4,620.5 | 2,397.3 | 1.93× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,199.0 | 6,848.0 | 1.93× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,029.1 | 6,754.9 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,680.0 | 1,389.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,680.0 | 1,389.0 | 1.93× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,975.5 | 1,023.2 | 1.93× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,134.7 | 587.6 | 1.93× faster |
| Output reuse: trunc | 8 × 3, float64 | 293.7 | 152.0 | 1.93× faster |
| logical or | 3 elements | 228.6 | 118.3 | 1.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 293.8 | 152.0 | 1.93× faster |
| Output reuse: fabs | 8 × 3, float64 | 293.8 | 152.0 | 1.93× faster |
| Output reuse: invert | 8 × 3, int64 | 293.8 | 152.0 | 1.93× faster |
| add | 1,024 elements | 410.5 | 212.2 | 1.93× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 607.9 | 314.0 | 1.94× faster |
| expm1 | 1,024 elements | 3,423.8 | 1,767.6 | 1.94× faster |
| minimum | 1,024 elements | 415.7 | 214.4 | 1.94× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,574.0 | 8,535.0 | 1.94× faster |
| Output reuse: log | 8 × 3, float64 | 354.5 | 182.4 | 1.94× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 719.2 | 369.7 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 374.8 | 192.5 | 1.95× faster |
| exp | 3 elements | 246.3 | 126.4 | 1.95× faster |
| bitwise invert | 3 elements | 206.9 | 106.1 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 395.1 | 202.6 | 1.95× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,814.0 | 9,131.0 | 1.95× faster |
| atleast 1d | 1,024 elements | 180.4 | 92.4 | 1.95× faster |
| bitwise or | 3 elements | 207.8 | 106.2 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,334.5 | 1,192.0 | 1.96× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,531.0 | 1,290.0 | 1.96× faster |
| Array method: min | 1,024 elements | 420.8 | 214.4 | 1.96× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,916.5 | 5,558.0 | 1.96× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,729.0 | 1,389.0 | 1.96× faster |
| floor divide | 3 elements | 234.5 | 119.2 | 1.97× faster |
| exp | 1,024 elements | 3,148.1 | 1,599.8 | 1.97× faster |
| logical xor | 3 elements | 226.9 | 115.3 | 1.97× faster |
| operator.divmod | 3 elements | 519.3 | 263.3 | 1.97× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 328.7 | 166.6 | 1.97× faster |
| arctan2 | 3 elements | 239.2 | 121.2 | 1.97× faster |
| where(condition): 2d | 8 × 2 | 432.1 | 218.5 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,341.9 | 3,206.4 | 1.98× faster |
| expm1 | 3 elements | 233.3 | 117.9 | 1.98× faster |
| signbit | 3 elements | 202.8 | 102.4 | 1.98× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 724.4 | 364.7 | 1.99× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 506.2 | 254.7 | 1.99× faster |
| integer negative | 1,024 elements, int64 | 360.0 | 180.2 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,192.0 | 596.5 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,580.0 | 1,291.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,781.0 | 1,391.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,580.0 | 1,290.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,580.0 | 1,290.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,481.0 | 1,240.5 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,580.0 | 1,290.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,980.0 | 1,490.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,782.0 | 1,391.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,192.0 | 596.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,192.0 | 596.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,192.0 | 596.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,192.0 | 596.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,192.0 | 596.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,192.0 | 596.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,192.0 | 596.0 | 2.00× faster |
| Arguments: transpose axes | 8 × 3, float64 | 405.2 | 202.6 | 2.00× faster |
| Arguments: tobytes order | 8 × 3, float64 | 324.2 | 162.1 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 466.0 | 233.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,390.5 | 695.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,581.0 | 1,290.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,581.0 | 1,290.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,391.0 | 695.0 | 2.00× faster |
| logical or | 1,024 elements | 695.5 | 347.0 | 2.00× faster |
| logical and | 1,024 elements | 713.0 | 355.7 | 2.00× faster |
| integer pow | 3 elements, int64 | 221.2 | 110.3 | 2.01× faster |
| log | 3 elements | 214.8 | 106.9 | 2.01× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 4,694.3 | 2,334.9 | 2.01× faster |
| Array protocol: pickle | 3 int64 elements | 3,533.2 | 1,756.9 | 2.01× faster |
| cos | 3 elements | 189.2 | 94.0 | 2.01× faster |
| fmax | 3 elements | 233.2 | 115.8 | 2.01× faster |
| left shift | 3 elements | 223.1 | 110.7 | 2.02× faster |
| integer floor divide | 3 elements, int64 | 225.0 | 111.6 | 2.02× faster |
| true divide | 3 elements | 231.1 | 114.6 | 2.02× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,061.9 | 526.0 | 2.02× faster |
| isfinite | 3 elements | 212.3 | 104.9 | 2.02× faster |
| isinf | 3 elements | 210.8 | 103.9 | 2.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,324.5 | 1,637.5 | 2.03× faster |
| integer operator.negative | 1,024 elements, int64 | 360.7 | 177.5 | 2.03× faster |
| Arguments: fromiter count | 8 Python integers | 618.0 | 304.0 | 2.03× faster |
| atleast 1d | 3 elements | 185.9 | 91.4 | 2.03× faster |
| integer add | 1,024 elements, int64 | 414.0 | 203.5 | 2.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,711.0 | 5,756.0 | 2.03× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,828.5 | 1,389.0 | 2.04× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,630.0 | 1,290.0 | 2.04× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,630.0 | 1,290.0 | 2.04× faster |
| Output reuse: invert | 512 × 3, int64 | 516.7 | 253.3 | 2.04× faster |
| minimum | 3 elements | 209.6 | 102.6 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,329.0 | 4,566.0 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,329.0 | 4,565.0 | 2.04× faster |
| column stack | 1,024 elements | 1,584.8 | 774.9 | 2.05× faster |
| greater equal | 3 elements | 230.4 | 112.5 | 2.05× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 435.7 | 212.7 | 2.05× faster |
| Output reuse: sinh | 8 × 3, float64 | 415.3 | 202.6 | 2.05× faster |
| integer equal | 3 elements, int64 | 215.5 | 105.1 | 2.05× faster |
| square | 3 elements | 209.3 | 101.9 | 2.05× faster |
| copy | 3 elements | 271.3 | 131.9 | 2.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,473.0 | 1,687.0 | 2.06× faster |
| isnan | 3 elements | 213.3 | 103.4 | 2.06× faster |
| integer operator.add | 3 elements, int64 | 251.6 | 121.5 | 2.07× faster |
| atleast 2d | 1,024 elements | 336.7 | 162.4 | 2.07× faster |
| fromiter | 3 elements | 453.1 | 218.4 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,779.0 | 1,339.5 | 2.07× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 404.8 | 195.0 | 2.08× faster |
| bitwise xor | 3 elements | 223.6 | 107.7 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,679.0 | 1,290.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,679.0 | 1,290.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,679.0 | 1,290.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,677.0 | 1,289.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,679.5 | 1,290.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,679.5 | 1,290.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,680.0 | 1,290.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,680.0 | 1,290.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,680.0 | 1,290.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,680.0 | 1,290.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,680.0 | 1,290.0 | 2.08× faster |
| negative | 1,024 elements | 348.9 | 167.8 | 2.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,060.3 | 2,431.4 | 2.08× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,153.1 | 1,033.6 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,481.0 | 1,191.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,242.0 | 596.0 | 2.08× faster |
| empty like | 1,024 elements | 206.3 | 98.9 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,528.0 | 4,565.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,280.0 | 1,091.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,285.0 | 1,093.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,283.0 | 1,092.0 | 2.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 913.0 | 436.7 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,280.5 | 1,090.0 | 2.09× faster |
| right shift | 3 elements | 249.7 | 119.1 | 2.10× faster |
| Arguments: bincount weights | 8 elements | 425.5 | 202.7 | 2.10× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,086.0 | 993.0 | 2.10× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,086.0 | 993.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,086.0 | 993.0 | 2.10× faster |
| Array method: astype | 1,024 elements | 425.7 | 202.2 | 2.11× faster |
| fmin | 1,024 elements | 436.9 | 207.3 | 2.11× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,885.0 | 894.0 | 2.11× faster |
| Output reuse: log10 | 8 × 3, float64 | 384.9 | 182.4 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,885.0 | 893.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,885.0 | 893.0 | 2.11× faster |
| sin | 3 elements | 209.4 | 99.2 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,885.5 | 893.0 | 2.11× faster |
| integer operator.subtract | 3 elements, int64 | 240.3 | 113.8 | 2.11× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,886.0 | 893.0 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,886.0 | 893.0 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,886.0 | 893.0 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,886.0 | 893.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,886.0 | 893.0 | 2.11× faster |
| 3D vector component-wise division | pre-existing rows | 233.7 | 110.5 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,726.5 | 1,289.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,729.0 | 1,290.0 | 2.12× faster |
| integer greater | 3 elements, int64 | 228.7 | 107.9 | 2.12× faster |
| fmax | 1,024 elements | 441.9 | 208.3 | 2.12× faster |
| integer minimum | 3 elements, int64 | 228.7 | 107.7 | 2.12× faster |
| tan | 3 elements | 206.7 | 97.3 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,374.0 | 1,588.0 | 2.12× faster |
| floor | 1,024 elements | 355.5 | 167.1 | 2.13× faster |
| sign | 1,024 elements | 650.9 | 305.9 | 2.13× faster |
| logical and | 3 elements | 229.4 | 107.8 | 2.13× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 420.6 | 197.6 | 2.13× faster |
| rint | 3 elements | 206.7 | 97.0 | 2.13× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 2,991.2 | 1,403.4 | 2.13× faster |
| Output reuse: log | 512 × 3, float64 | 4,584.2 | 2,147.7 | 2.13× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 361.1 | 169.1 | 2.14× faster |
| integer not equal | 3 elements, int64 | 229.8 | 107.6 | 2.14× faster |
| integer maximum | 3 elements, int64 | 227.9 | 106.7 | 2.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,330.0 | 1,090.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,130.0 | 4,268.0 | 2.14× faster |
| not equal | 3 elements | 228.6 | 106.7 | 2.14× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 18,167.1 | 8,477.2 | 2.14× faster |
| rint | 1,024 elements | 371.3 | 173.2 | 2.14× faster |
| integer operator.multiply | 3 elements, int64 | 249.3 | 116.2 | 2.15× faster |
| absolute | 1,024 elements | 361.2 | 168.3 | 2.15× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,589.3 | 2,137.6 | 2.15× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,089.9 | 1,438.6 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,779.0 | 1,291.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,779.0 | 1,290.5 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,778.0 | 1,290.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,778.0 | 1,290.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,778.5 | 1,290.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,779.0 | 1,290.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,779.0 | 1,290.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,779.0 | 1,290.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,779.0 | 1,290.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,779.0 | 1,290.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,779.0 | 1,290.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,779.0 | 1,290.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,779.0 | 1,290.0 | 2.15× faster |
| arccos | 3 elements | 207.3 | 96.2 | 2.15× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,391.0 | 645.5 | 2.15× faster |
| sinh | 3 elements | 262.8 | 121.9 | 2.16× faster |
| log1p | 1,024 elements | 4,576.9 | 2,119.8 | 2.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,677.0 | 1,239.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,230.0 | 4,267.0 | 2.16× faster |
| Output reuse: fmin | 8 × 3, float64 | 395.1 | 182.4 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,580.0 | 1,191.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,580.0 | 1,191.0 | 2.17× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,317.0 | 607.9 | 2.17× faster |
| 2D vector component-wise division | pre-existing rows | 236.6 | 109.2 | 2.17× faster |
| integer greater equal | 3 elements, int64 | 231.4 | 106.8 | 2.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,583.0 | 1,192.0 | 2.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,933.0 | 892.0 | 2.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,935.5 | 893.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,577.5 | 1,189.0 | 2.17× faster |
| integer less | 3 elements, int64 | 231.0 | 106.5 | 2.17× faster |
| equal | 3 elements | 229.1 | 105.6 | 2.17× faster |
| operator.left shift | 3 elements | 250.0 | 115.1 | 2.17× faster |
| integer less equal | 3 elements, int64 | 233.6 | 107.2 | 2.18× faster |
| integer negative | 3 elements, int64 | 206.6 | 94.8 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,384.0 | 1,093.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,384.0 | 1,093.0 | 2.18× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,945.1 | 891.5 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,382.0 | 1,091.5 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,379.0 | 1,090.0 | 2.18× faster |
| left shift | 1,024 elements | 478.0 | 219.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,882.5 | 4,069.0 | 2.18× faster |
| 3D vector absolute value | pre-existing rows | 186.7 | 85.5 | 2.18× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 331.7 | 151.9 | 2.18× faster |
| logical not | 1,024 elements | 634.4 | 290.4 | 2.18× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 597.8 | 273.5 | 2.19× faster |
| signbit | 1,024 elements | 316.8 | 144.9 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,280.5 | 1,041.0 | 2.19× faster |
| greater | 3 elements | 229.6 | 104.8 | 2.19× faster |
| Output reuse: hypot | 8 × 3, float64 | 466.0 | 212.7 | 2.19× faster |
| less | 3 elements | 232.6 | 106.1 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,932.0 | 4,069.0 | 2.20× faster |
| less equal | 3 elements | 232.7 | 106.0 | 2.20× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 734.4 | 334.3 | 2.20× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,562.0 | 5,260.0 | 2.20× faster |
| log1p | 3 elements | 249.3 | 113.4 | 2.20× faster |
| abs | 1,024 elements | 366.6 | 166.7 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,271.5 | 1,487.0 | 2.20× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,161.0 | 8,237.5 | 2.20× faster |
| Output reuse: power | 512 × 3, float64 | 9,315.2 | 4,224.5 | 2.21× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,915.0 | 867.8 | 2.21× faster |
| copysign | 1,024 elements | 708.1 | 320.5 | 2.21× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,086.5 | 943.5 | 2.21× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 932.9 | 421.8 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,079.5 | 1,391.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,073.0 | 1,388.0 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,079.0 | 1,390.0 | 2.22× faster |
| integer mod | 3 elements, int64 | 232.5 | 104.8 | 2.22× faster |
| operator.right shift | 3 elements | 238.8 | 107.6 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,987.0 | 894.5 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,984.0 | 893.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,982.0 | 892.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,982.0 | 892.0 | 2.22× faster |
| Output reuse: copysign | 8 × 3, float64 | 405.2 | 182.3 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,985.0 | 893.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,985.0 | 893.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,985.0 | 893.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,985.0 | 893.0 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,985.0 | 893.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,983.0 | 892.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,983.0 | 892.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,983.0 | 892.0 | 2.22× faster |
| operator.left shift | 1,024 elements | 471.9 | 212.1 | 2.22× faster |
| sign | 3 elements | 207.8 | 93.3 | 2.23× faster |
| isscalar | 3 elements | 480.5 | 215.4 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,878.0 | 1,290.0 | 2.23× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,881.0 | 1,291.0 | 2.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,196.0 | 2,776.0 | 2.23× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 355.0 | 159.0 | 2.23× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,018.2 | 455.9 | 2.23× faster |
| isfinite | 1,024 elements | 337.2 | 150.9 | 2.23× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,886.0 | 843.5 | 2.24× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,886.0 | 843.5 | 2.24× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 201.0 | 89.8 | 2.24× faster |
| integer operator.power | 3 elements, int64 | 245.3 | 109.5 | 2.24× faster |
| right shift | 1,024 elements | 580.4 | 259.0 | 2.24× faster |
| operator.floordiv | 3 elements | 239.1 | 106.6 | 2.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,677.0 | 1,190.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,123.0 | 1,388.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,786.5 | 793.5 | 2.25× faster |
| reshape | 1,024 elements | 501.1 | 222.3 | 2.25× faster |
| Output reuse: left shift | 512 × 3, int64 | 709.1 | 314.1 | 2.26× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.2 | 177.2 | 2.26× faster |
| Output reuse: power | 8 × 3, float64 | 526.8 | 233.1 | 2.26× faster |
| isscalar | 1,024 elements | 521.2 | 230.6 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,768.0 | 4,764.0 | 2.26× faster |
| sqrt | 3 elements | 198.9 | 87.9 | 2.26× faster |
| integer abs | 3 elements, int64 | 212.1 | 93.7 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,374.0 | 1,489.0 | 2.27× faster |
| ceil | 1,024 elements | 327.2 | 144.2 | 2.27× faster |
| integer positive | 3 elements, int64 | 204.0 | 89.9 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,481.0 | 1,092.0 | 2.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,481.0 | 1,092.0 | 2.27× faster |
| Arguments: reshape copy | 512 × 3, float64 | 921.8 | 405.3 | 2.27× faster |
| amax | 3 elements | 787.5 | 346.0 | 2.28× faster |
| invert | 3 elements | 207.4 | 91.1 | 2.28× faster |
| Output reuse: add | 8 × 3, float64 | 415.3 | 182.4 | 2.28× faster |
| Output reuse: fmax | 8 × 3, float64 | 415.4 | 182.4 | 2.28× faster |
| integer absolute | 3 elements, int64 | 211.2 | 92.5 | 2.28× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,179.0 | 1,391.0 | 2.29× faster |
| Output reuse: multiply | 8 × 3, float64 | 405.2 | 177.2 | 2.29× faster |
| log2 | 3 elements | 244.8 | 106.9 | 2.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,933.0 | 843.0 | 2.29× faster |
| Output reuse: divide | 8 × 3, float64 | 395.1 | 172.3 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 395.1 | 172.2 | 2.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,935.5 | 843.5 | 2.29× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,471.2 | 1,076.8 | 2.29× faster |
| hypot | 3 elements | 238.4 | 103.8 | 2.30× faster |
| operator.right shift | 1,024 elements | 526.8 | 229.3 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,283.0 | 993.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,283.0 | 993.0 | 2.30× faster |
| negative | 3 elements | 204.9 | 89.1 | 2.30× faster |
| logical not | 3 elements | 207.3 | 90.1 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,683.5 | 3,771.0 | 2.30× faster |
| Arguments: tobytes order | 512 × 3, float64 | 840.9 | 364.7 | 2.31× faster |
| result type | 1,024 elements | 146.2 | 63.4 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,974.0 | 1,289.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,977.0 | 1,290.0 | 2.31× faster |
| operator.xor | 3 elements | 242.1 | 104.9 | 2.31× faster |
| in-place floor divide | 1,024 elements | 1,874.0 | 811.0 | 2.31× faster |
| frombuffer | 3 elements | 192.5 | 83.3 | 2.31× faster |
| integer operator.bitwise or | 3 elements, int64 | 248.5 | 107.5 | 2.31× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 374.8 | 162.1 | 2.31× faster |
| maximum | 3 elements | 230.9 | 99.8 | 2.31× faster |
| 2D vector absolute value | pre-existing rows | 196.7 | 85.0 | 2.31× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,186.0 | 943.5 | 2.32× faster |
| abs | 3 elements | 204.2 | 88.1 | 2.32× faster |
| pow | 1,024 elements | 6,417.0 | 2,764.2 | 2.32× faster |
| bitwise and | 3 elements | 242.4 | 104.4 | 2.32× faster |
| bincount | 3 elements | 226.4 | 97.4 | 2.32× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,390.0 | 596.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,081.0 | 892.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,081.0 | 892.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,779.0 | 1,191.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,086.0 | 894.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,336.0 | 3,572.5 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,781.5 | 1,192.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,391.0 | 596.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,391.0 | 596.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,782.0 | 1,192.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,082.0 | 892.0 | 2.33× faster |
| Array method: prod | 3 elements | 418.6 | 178.8 | 2.34× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 450.9 | 192.5 | 2.34× faster |
| absolute | 3 elements | 207.2 | 88.2 | 2.35× faster |
| integer operator.greater equal | 3 elements, int64 | 244.8 | 104.2 | 2.35× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,379.5 | 2,289.5 | 2.35× faster |
| diag | 3 elements | 689.5 | 293.3 | 2.35× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,982.0 | 843.0 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,635.0 | 3,672.0 | 2.35× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 86,481.6 | 36,756.3 | 2.35× faster |
| Output reuse: minimum | 8 × 3, float64 | 405.2 | 172.2 | 2.35× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,985.0 | 843.5 | 2.35× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,985.0 | 843.5 | 2.35× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,985.0 | 843.5 | 2.35× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,985.0 | 843.5 | 2.35× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,983.0 | 842.5 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,272.0 | 1,388.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,272.0 | 1,388.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,272.0 | 1,388.0 | 2.36× faster |
| integer operator.less | 3 elements, int64 | 248.0 | 105.2 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,435.0 | 3,573.0 | 2.36× faster |
| integer operator.not equal | 3 elements, int64 | 247.0 | 104.6 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,580.0 | 1,092.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,580.0 | 1,092.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,580.0 | 1,092.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,580.5 | 1,092.0 | 2.36× faster |
| integer positive | 1,024 elements, int64 | 415.2 | 175.7 | 2.36× faster |
| arccos | 1,024 elements | 3,985.7 | 1,686.3 | 2.36× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,582.0 | 2,360.5 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,580.0 | 1,091.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,578.0 | 1,090.0 | 2.37× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,578.0 | 1,090.0 | 2.37× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,578.0 | 1,090.0 | 2.37× faster |
| positive | 3 elements | 208.1 | 87.9 | 2.37× faster |
| integer divmod | 1,024 elements, int64 | 1,826.1 | 771.2 | 2.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,345.0 | 2,677.0 | 2.37× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,172.0 | 1,338.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,884.0 | 794.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,885.0 | 794.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,884.0 | 793.5 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,883.0 | 793.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,883.0 | 793.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,883.0 | 793.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,883.0 | 793.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,883.0 | 793.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,885.5 | 794.0 | 2.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,831.0 | 1,192.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,883.5 | 793.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,886.0 | 794.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,886.0 | 794.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,886.0 | 794.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,886.0 | 794.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,886.0 | 794.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,886.0 | 794.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,886.0 | 794.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,886.0 | 794.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,886.0 | 794.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,886.0 | 794.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,886.0 | 794.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,886.0 | 794.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,886.0 | 794.0 | 2.38× faster |
| integer absolute | 1,024 elements, int64 | 421.7 | 177.5 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,884.0 | 793.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,884.0 | 793.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,884.0 | 793.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,884.0 | 793.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,884.0 | 793.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,884.0 | 793.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,884.0 | 793.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,884.0 | 793.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,884.0 | 793.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,884.0 | 793.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,884.0 | 793.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,884.0 | 793.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,884.0 | 793.0 | 2.38× faster |
| integer abs | 1,024 elements, int64 | 420.0 | 176.7 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,734.0 | 3,672.0 | 2.38× faster |
| fmin.different | 3 elements | 210.3 | 88.4 | 2.38× faster |
| power | 3 elements | 250.6 | 105.3 | 2.38× faster |
| where(condition): 1d | 512 elements | 993.4 | 417.3 | 2.38× faster |
| integer operator.remainder | 3 elements, int64 | 249.5 | 104.8 | 2.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,481.0 | 1,042.0 | 2.38× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 648.6 | 272.3 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,076.0 | 1,291.0 | 2.38× faster |
| bitwise not | 1,024 elements | 381.4 | 160.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,073.0 | 1,289.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,076.0 | 1,290.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,076.0 | 1,290.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,076.0 | 1,290.0 | 2.38× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,229.0 | 3,870.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,076.5 | 1,290.0 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,079.0 | 1,291.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,077.0 | 1,290.0 | 2.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,375.0 | 6,848.0 | 2.39× faster |
| trunc | 1,024 elements | 437.7 | 182.9 | 2.39× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 947.2 | 395.1 | 2.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,384.0 | 994.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,384.0 | 994.0 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,384.0 | 994.0 | 2.40× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 651.0 | 271.3 | 2.40× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,384.0 | 993.0 | 2.40× faster |
| invert | 1,024 elements | 397.6 | 165.6 | 2.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,787.0 | 744.0 | 2.40× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,340.2 | 972.6 | 2.41× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 481.5 | 200.1 | 2.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,451.0 | 2,679.5 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,329.0 | 3,871.0 | 2.41× faster |
| fmin | 3 elements | 241.3 | 100.1 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,329.0 | 3,870.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,733.5 | 3,622.0 | 2.41× faster |
| bitwise invert | 1,024 elements | 384.5 | 159.2 | 2.42× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,131.0 | 3,771.0 | 2.42× faster |
| floor | 3 elements | 204.7 | 84.5 | 2.42× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,553.0 | 1,053.6 | 2.42× faster |
| result type | 3 elements | 165.2 | 68.1 | 2.43× faster |
| arcsin | 1,024 elements | 3,834.5 | 1,580.3 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,874.5 | 4,069.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,378.0 | 1,390.5 | 2.43× faster |
| integer operator.bitwise and | 3 elements, int64 | 252.7 | 103.9 | 2.43× faster |
| unravel index | 3 elements | 465.8 | 191.5 | 2.43× faster |
| variable-count repeat | 512 elements, float64, contiguous | 8,922.0 | 3,668.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,933.0 | 793.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,933.0 | 793.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,935.5 | 794.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,933.5 | 793.0 | 2.44× faster |
| divmod | 1,024 elements | 4,542.7 | 1,862.2 | 2.44× faster |
| flip | 3 elements | 303.8 | 124.4 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,185.0 | 894.5 | 2.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,272.0 | 1,338.5 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,183.0 | 893.0 | 2.44× faster |
| integer remainder | 3 elements, int64 | 237.9 | 97.3 | 2.45× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,186.0 | 894.0 | 2.45× faster |
| Array method: min | 3 elements | 333.3 | 136.1 | 2.45× faster |
| copysign | 3 elements | 241.3 | 98.5 | 2.45× faster |
| atleast 2d | 3 elements | 361.2 | 147.4 | 2.45× faster |
| integer operator.absolute | 1,024 elements, int64 | 422.2 | 172.2 | 2.45× faster |
| pow | 3 elements | 242.1 | 98.7 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,677.0 | 1,091.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,677.0 | 1,091.0 | 2.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,087.0 | 442.7 | 2.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,676.5 | 1,090.0 | 2.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,677.0 | 1,090.0 | 2.46× faster |
| nanmax | 1,024 elements, finite/NaN | 1,643.8 | 669.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,176.0 | 1,291.0 | 2.46× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,527.0 | 3,871.0 | 2.46× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,527.0 | 3,870.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,176.0 | 1,290.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,176.0 | 1,290.0 | 2.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,176.0 | 1,290.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,176.0 | 1,290.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,176.0 | 1,290.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,176.0 | 1,290.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,176.0 | 1,290.0 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,435.0 | 3,424.0 | 2.46× faster |
| integer operator.equal | 3 elements, int64 | 254.1 | 103.1 | 2.46× faster |
| integer operator.negative | 3 elements, int64 | 220.9 | 89.6 | 2.47× faster |
| transpose | 1 × 3 | 286.3 | 115.9 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,164.0 | 1,685.0 | 2.47× faster |
| size | 1,024 elements | 196.3 | 79.4 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 476.2 | 192.5 | 2.47× faster |
| column stack | 3 elements | 1,063.2 | 428.7 | 2.48× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,560.1 | 628.1 | 2.48× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,272.9 | 4,537.2 | 2.48× faster |
| vstack | 1,024 elements | 1,527.3 | 613.0 | 2.49× faster |
| add | 3 elements | 226.3 | 90.8 | 2.49× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 506.9 | 203.2 | 2.49× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,982.5 | 794.0 | 2.50× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,232.8 | 4,497.1 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,982.0 | 793.5 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,986.0 | 795.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,984.0 | 794.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,484.0 | 994.0 | 2.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,737.0 | 695.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,982.0 | 793.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,982.0 | 793.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,982.0 | 793.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,982.0 | 793.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,984.5 | 794.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,984.5 | 794.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,435.5 | 3,375.0 | 2.50× faster |
| Output reuse: less | 8 × 3, float64 | 405.2 | 162.1 | 2.50× faster |
| Output reuse: greater | 8 × 3, float64 | 405.2 | 162.1 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,982.5 | 793.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,982.5 | 793.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,982.5 | 793.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,985.0 | 794.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,985.0 | 794.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,985.0 | 794.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,980.0 | 1,192.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,980.0 | 1,192.0 | 2.50× faster |
| Output reuse: equal | 8 × 3, float64 | 405.3 | 162.1 | 2.50× faster |
| Output reuse: not equal | 8 × 3, float64 | 405.3 | 162.1 | 2.50× faster |
| Output reuse: less equal | 8 × 3, float64 | 405.3 | 162.1 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,983.0 | 793.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,983.0 | 793.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,983.0 | 793.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,983.0 | 793.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,983.0 | 793.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,983.0 | 793.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,983.0 | 793.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,983.0 | 793.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,983.0 | 793.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,983.0 | 793.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,983.0 | 793.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,726.0 | 1,090.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,985.0 | 793.5 | 2.50× faster |
| Array method: max | 3 elements | 339.7 | 135.3 | 2.51× faster |
| diag | 32 elements | 944.3 | 375.7 | 2.51× faster |
| around.decimals | 3 elements | 1,490.9 | 592.8 | 2.52× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,371.0 | 1,338.0 | 2.52× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 962.7 | 382.1 | 2.52× faster |
| unravel index | 1,024 elements | 1,735.7 | 688.3 | 2.52× faster |
| power | 1,024 elements | 6,579.0 | 2,607.3 | 2.52× faster |
| operator.divmod | 1,024 elements | 1,731.1 | 685.6 | 2.52× faster |
| Output reuse: divmod | 512 × 3, float64 | 6,493.7 | 2,563.1 | 2.53× faster |
| 3D vector unary plus | pre-existing rows | 209.3 | 82.6 | 2.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,278.0 | 1,292.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,271.0 | 1,289.0 | 2.54× faster |
| Arguments: astype dtype | 512 × 3, float64 | 668.6 | 263.4 | 2.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,825.0 | 3,870.0 | 2.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,278.0 | 1,291.0 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,779.0 | 1,092.0 | 2.54× faster |
| 2D vector unary plus | pre-existing rows | 211.9 | 83.1 | 2.55× faster |
| round.decimals | 3 elements | 1,493.4 | 585.2 | 2.55× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,569.0 | 1,788.0 | 2.56× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,569.5 | 1,788.0 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,285.0 | 894.0 | 2.56× faster |
| transpose | 16 × 64 | 295.3 | 115.4 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,032.5 | 793.5 | 2.56× faster |
| Output reuse: greater equal | 8 × 3, float64 | 415.3 | 162.1 | 2.56× faster |
| Output reuse: cos | 512 × 3, float64 | 5,617.5 | 2,188.2 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,786.0 | 695.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,786.0 | 695.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,786.5 | 695.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,787.0 | 695.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,787.0 | 695.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,786.5 | 694.5 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,788.0 | 695.0 | 2.57× faster |
| where(condition): 2d | 512 × 2 | 3,476.9 | 1,350.9 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,787.0 | 694.0 | 2.57× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,073.0 | 1,190.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,073.0 | 1,189.5 | 2.58× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,165.1 | 450.8 | 2.58× faster |
| log | 1,024 elements | 3,385.9 | 1,310.0 | 2.58× faster |
| 2D vector negation | pre-existing rows | 211.5 | 81.8 | 2.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,477.0 | 1,341.5 | 2.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 709.1 | 273.5 | 2.59× faster |
| shape | 1,024 elements | 183.9 | 70.9 | 2.59× faster |
| integer operator.positive | 3 elements, int64 | 223.4 | 86.1 | 2.59× faster |
| fliplr | 1,024 elements | 237.3 | 91.4 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,580.0 | 993.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,581.0 | 993.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,580.0 | 992.0 | 2.60× faster |
| integer operator.positive | 1,024 elements, int64 | 422.6 | 162.4 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,825.0 | 3,771.5 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,867.5 | 4,168.0 | 2.61× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 945.8 | 362.7 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,577.0 | 3,672.0 | 2.61× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 476.1 | 182.4 | 2.61× faster |
| nanmin | 1,024 elements, finite/NaN | 1,615.9 | 618.7 | 2.61× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,674.5 | 1,023.2 | 2.61× faster |
| shape | 3 elements | 157.9 | 60.4 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,370.0 | 1,289.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,370.0 | 1,289.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,370.5 | 1,289.0 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,123.0 | 3,870.0 | 2.62× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,377.0 | 1,291.0 | 2.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,374.5 | 1,290.0 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,378.0 | 1,291.0 | 2.62× faster |
| int64 | scalar 1,024 | 190.0 | 72.6 | 2.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,729.0 | 1,042.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,916.5 | 4,168.0 | 2.62× faster |
| sin out | 512 elements | 1,925.3 | 734.4 | 2.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,081.5 | 793.5 | 2.62× faster |
| 3D vector addition | pre-existing rows | 223.8 | 85.3 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,164.0 | 1,587.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,084.0 | 794.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,084.0 | 794.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,084.0 | 794.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,084.0 | 794.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,082.0 | 793.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,082.0 | 793.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,082.0 | 793.0 | 2.63× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,084.0 | 793.5 | 2.63× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,036.4 | 774.8 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,924.0 | 3,771.0 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,924.0 | 3,771.0 | 2.63× faster |
| int64 | scalar 3 | 194.0 | 73.7 | 2.63× faster |
| subtract | 3 elements | 247.7 | 94.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,878.0 | 1,092.0 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,878.0 | 1,092.0 | 2.64× faster |
| Arguments: unique equal nan | 512 elements | 6,037.9 | 2,289.5 | 2.64× faster |
| integer operator.invert | 1,024 elements, int64 | 429.2 | 162.7 | 2.64× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,331.5 | 10,356.0 | 2.64× faster |
| log2 | 1,024 elements | 3,471.3 | 1,314.5 | 2.64× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,836.0 | 695.0 | 2.64× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,834.0 | 694.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,668.0 | 1,387.5 | 2.64× faster |
| searchsorted | 1,024 elements | 8,475.7 | 3,204.8 | 2.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,076.8 | 406.9 | 2.65× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 455.9 | 172.2 | 2.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,519.0 | 3,970.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,519.5 | 3,969.5 | 2.65× faster |
| frombuffer | 1,024 elements | 216.9 | 81.8 | 2.65× faster |
| arctan2 | 1,024 elements | 7,917.8 | 2,985.7 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,272.0 | 3,871.0 | 2.65× faster |
| 3D vector negation | pre-existing rows | 216.9 | 81.5 | 2.66× faster |
| integer operator.less equal | 3 elements, int64 | 270.2 | 101.5 | 2.66× faster |
| 2D vector addition | pre-existing rows | 225.5 | 84.7 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,569.5 | 3,970.0 | 2.66× faster |
| array equiv | 1,024 elements | 1,164.6 | 437.2 | 2.66× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,179.0 | 1,192.0 | 2.67× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,466.0 | 1,674.4 | 2.67× faster |
| squeeze | 1 × 3 | 211.8 | 79.4 | 2.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,172.0 | 1,189.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,172.0 | 1,189.0 | 2.67× faster |
| flip | 1,024 elements | 326.7 | 122.4 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 16,781.6 | 6,286.1 | 2.67× faster |
| diagonal | 1 × 3 | 484.6 | 181.4 | 2.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,569.6 | 586.1 | 2.68× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,733.5 | 645.7 | 2.68× faster |
| full | 1,024 elements | 645.5 | 240.3 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,477.0 | 1,292.0 | 2.69× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 722.4 | 268.3 | 2.69× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,579.5 | 586.1 | 2.69× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,073.0 | 1,140.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,153.0 | 2,282.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,677.0 | 992.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,677.0 | 992.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,679.0 | 992.5 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,719.0 | 3,970.0 | 2.70× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,682.0 | 993.0 | 2.70× faster |
| array equal | 1,024 elements | 966.2 | 357.7 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,677.0 | 991.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,677.0 | 991.0 | 2.70× faster |
| Output reuse: positive | 512 × 3, float64 | 739.5 | 273.5 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,470.0 | 3,870.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,619.0 | 3,920.0 | 2.71× faster |
| vstack | 3 elements | 1,157.6 | 427.2 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,885.0 | 695.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,885.0 | 695.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,885.0 | 695.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,885.5 | 695.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,883.0 | 694.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,886.0 | 695.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,886.0 | 695.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,886.0 | 695.0 | 2.71× faster |
| eye | 32 × 32 | 863.8 | 318.3 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,883.5 | 694.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,767.0 | 1,388.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,883.5 | 694.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,885.0 | 694.5 | 2.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,657.0 | 2,084.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,884.0 | 694.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,884.0 | 694.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,884.0 | 694.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,884.0 | 694.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,886.0 | 694.0 | 2.72× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,438.9 | 3,105.0 | 2.72× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,073.9 | 395.1 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,519.5 | 3,870.0 | 2.72× faster |
| multiply | 3 elements | 230.1 | 84.6 | 2.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,123.0 | 3,721.5 | 2.72× faster |
| Output reuse: logical not | 512 × 3, float64 | 840.8 | 309.0 | 2.72× faster |
| integer operator.absolute | 3 elements, int64 | 228.6 | 83.9 | 2.72× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,974.0 | 1,091.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,421.0 | 3,821.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,980.0 | 1,092.5 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,974.0 | 1,090.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,974.0 | 1,090.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,974.0 | 1,090.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,980.0 | 1,092.0 | 2.73× faster |
| arange | 3 elements | 279.3 | 102.3 | 2.73× faster |
| nonzero | 3 elements | 367.2 | 134.4 | 2.73× faster |
| Output reuse: sum | 512 × 3, float64 | 4,103.0 | 1,499.4 | 2.74× faster |
| integer operator.greater | 3 elements, int64 | 252.5 | 92.2 | 2.74× faster |
| frombuffer.offset | 1,024 elements | 375.9 | 137.2 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,619.0 | 3,870.0 | 2.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,222.0 | 3,721.5 | 2.75× faster |
| array equiv | 3 elements | 907.8 | 330.2 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,452.0 | 1,983.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,183.0 | 794.0 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,275.0 | 1,191.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,278.0 | 1,192.0 | 2.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,192.0 | 5,160.0 | 2.75× faster |
| in-place mod | 1,024 elements | 2,228.9 | 810.0 | 2.75× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,444.4 | 1,251.2 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,153.0 | 2,233.0 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,756.0 | 2,084.0 | 2.76× faster |
| integer operator.add | 1,024 elements, int64 | 573.6 | 207.5 | 2.76× faster |
| around.decimals | 1,024 elements | 2,057.3 | 744.2 | 2.76× faster |
| arange | 1,024 elements | 544.3 | 196.8 | 2.77× faster |
| interp.periodic | 1,024 elements | 21,676.2 | 7,833.9 | 2.77× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,255.0 | 814.6 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,054.0 | 2,184.0 | 2.77× faster |
| round.decimals | 1,024 elements | 2,067.4 | 744.2 | 2.78× faster |
| fliplr | 3 elements | 252.8 | 90.9 | 2.78× faster |
| Array method: any | 3 elements | 677.6 | 243.3 | 2.79× faster |
| eye | 2 × 2 | 657.5 | 235.8 | 2.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,781.0 | 994.0 | 2.80× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,874.2 | 668.6 | 2.80× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,626.0 | 1,292.0 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,855.0 | 2,084.0 | 2.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,856.0 | 2,084.0 | 2.81× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 455.9 | 162.1 | 2.81× faster |
| Output reuse: left shift | 8 × 3, int64 | 455.9 | 162.1 | 2.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,314.0 | 4,019.5 | 2.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,073.0 | 1,091.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,073.0 | 1,091.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,073.0 | 1,091.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,073.0 | 1,091.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,073.0 | 1,091.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,076.0 | 1,092.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,153.0 | 2,184.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,074.0 | 1,091.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,074.0 | 1,091.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,077.0 | 1,092.0 | 2.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,073.0 | 1,090.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,073.0 | 1,090.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,073.0 | 1,090.0 | 2.82× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,882.5 | 665.6 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,689.0 | 596.5 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,905.0 | 2,084.0 | 2.83× faster |
| sinh | 1,024 elements | 5,948.9 | 2,099.4 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,378.0 | 1,192.0 | 2.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,531.0 | 893.0 | 2.83× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,409.5 | 3,668.0 | 2.84× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 460.9 | 162.1 | 2.84× faster |
| 2D vector component-wise multiplication | pre-existing rows | 230.2 | 80.9 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,668.0 | 1,289.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,668.0 | 1,289.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,668.0 | 1,288.5 | 2.85× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,559.7 | 2,299.7 | 2.85× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,985.0 | 695.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,982.5 | 694.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,974.0 | 1,041.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,974.0 | 1,041.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,977.0 | 1,042.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,983.0 | 694.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,983.0 | 694.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,985.0 | 694.5 | 2.86× faster |
| operator.floordiv | 1,024 elements | 1,195.3 | 417.7 | 2.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,123.0 | 1,090.0 | 2.87× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,123.0 | 1,090.0 | 2.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,272.0 | 1,490.5 | 2.87× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,806.0 | 3,767.0 | 2.87× faster |
| intp | scalar 3 | 187.9 | 65.5 | 2.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,558.0 | 1,935.0 | 2.87× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.0 | 162.1 | 2.87× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,280.0 | 793.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,283.0 | 794.0 | 2.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,856.0 | 2,034.5 | 2.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,856.0 | 2,034.5 | 2.88× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,855.0 | 3,767.0 | 2.88× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,349.3 | 814.6 | 2.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,580.0 | 893.0 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,580.5 | 893.0 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,581.0 | 893.0 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,581.0 | 893.0 | 2.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,452.5 | 1,884.0 | 2.89× faster |
| random.randint | 1,024 elements | 7,970.2 | 2,753.9 | 2.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,875.1 | 992.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,757.0 | 1,985.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,875.0 | 991.0 | 2.90× faster |
| reshape | 3 elements | 499.6 | 171.9 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,172.0 | 1,091.0 | 2.91× faster |
| bool | scalar 3 | 192.0 | 66.0 | 2.91× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,651.3 | 567.3 | 2.91× faster |
| normalize | 1,024 elements | 1,590.0 | 546.2 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,474.0 | 1,191.0 | 2.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,508.0 | 1,886.0 | 2.92× faster |
| integer pow | 1,024 elements, int64 | 1,279.2 | 437.7 | 2.92× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,806.0 | 1,985.0 | 2.92× faster |
| 3D vector subtraction | pre-existing rows | 236.0 | 80.6 | 2.93× faster |
| Arguments: reshape copy | 8 × 3, float64 | 845.9 | 288.7 | 2.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,370.0 | 1,490.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,181.0 | 743.5 | 2.93× faster |
| 3D vector component-wise multiplication | pre-existing rows | 235.0 | 80.1 | 2.93× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,183.0 | 744.0 | 2.93× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,630.0 | 893.0 | 2.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,781.0 | 944.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,558.0 | 1,886.0 | 2.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,924.5 | 992.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,855.5 | 1,985.0 | 2.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,924.5 | 991.0 | 2.95× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,073.5 | 1,041.0 | 2.95× faster |
| Arguments: interp period | 512 elements | 8,256.6 | 2,785.9 | 2.96× faster |
| sort | 3 elements, non-monotonic | 503.4 | 169.7 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,299.0 | 4,466.0 | 2.98× faster |
| Output reuse: sin | 512 × 3, float64 | 5,946.8 | 1,995.7 | 2.98× faster |
| 2D vector subtraction | pre-existing rows | 236.7 | 79.4 | 2.98× faster |
| full like | 1,024 elements | 777.4 | 260.3 | 2.99× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,091.5 | 2,370.6 | 2.99× faster |
| diagonal | 32 × 32 | 484.6 | 161.9 | 2.99× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 286.0 | 95.5 | 2.99× faster |
| Output reuse: std | 512 × 3, float64 | 12,744.4 | 4,254.9 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,977.0 | 993.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,084.0 | 695.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,084.0 | 695.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,084.0 | 695.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,271.5 | 1,091.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,550.0 | 2,184.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,278.0 | 1,093.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,081.5 | 694.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,275.5 | 1,092.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,550.0 | 2,183.5 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,679.0 | 893.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,252.0 | 2,084.0 | 3.00× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.2 | 263.4 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,275.0 | 1,091.5 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,253.0 | 2,084.0 | 3.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,871.0 | 1,290.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,271.0 | 1,090.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,680.0 | 893.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,380.0 | 793.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,086.0 | 695.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,086.0 | 695.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,275.0 | 1,091.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,272.0 | 1,090.0 | 3.00× faster |
| ones | 1,024 elements | 699.8 | 232.9 | 3.00× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 17,977.3 | 5,976.9 | 3.01× faster |
| Array method: sum | 1,024 elements | 481.6 | 160.0 | 3.01× faster |
| Arguments: fromiter count | 512 Python integers | 6,037.9 | 2,005.8 | 3.01× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,733.2 | 574.0 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,199.5 | 4,367.0 | 3.02× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,302.0 | 2,084.0 | 3.02× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,956.9 | 645.7 | 3.03× faster |
| intp | scalar 1,024 | 186.9 | 61.5 | 3.04× faster |
| Output reuse: stack | 8 × 3, float64 | 1,479.1 | 486.3 | 3.04× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,321.0 | 1,091.0 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,596.0 | 4,466.0 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,001.0 | 4,268.0 | 3.05× faster |
| bool | scalar 1,024 | 192.0 | 63.0 | 3.05× faster |
| Array protocol: iter | 3 int64 elements | 377.0 | 123.7 | 3.05× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,884.4 | 618.0 | 3.05× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,175.2 | 384.9 | 3.05× faster |
| array equal | 3 elements | 728.4 | 238.3 | 3.06× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,610.8 | 526.8 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,050.5 | 4,267.0 | 3.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,580.0 | 843.5 | 3.06× faster |
| Output reuse: clip | 8 × 3, float64 | 1,271.4 | 415.3 | 3.06× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,857.6 | 605.9 | 3.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,401.5 | 2,084.0 | 3.07× faster |
| Output reuse: round | 512 × 3, float64 | 840.9 | 273.5 | 3.07× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,590.6 | 516.7 | 3.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 335.7 | 109.0 | 3.08× faster |
| outer | 1,024 elements | 6,090.3 | 1,976.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,668.0 | 1,190.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,668.0 | 1,189.5 | 3.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,377.0 | 1,093.0 | 3.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,377.0 | 1,093.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,374.0 | 1,092.0 | 3.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,374.0 | 1,092.0 | 3.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,374.0 | 1,092.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,374.5 | 1,092.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,375.0 | 1,091.5 | 3.09× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,370.5 | 1,090.0 | 3.09× faster |
| logical xor | 1,024 elements | 815.5 | 263.6 | 3.09× faster |
| stack | 1,024 elements | 1,644.5 | 530.9 | 3.10× faster |
| Array protocol: repr | 1,024 int64 elements | 16,127.5 | 5,203.9 | 3.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,778.0 | 893.5 | 3.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,781.0 | 894.0 | 3.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,781.5 | 894.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,557.5 | 1,786.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,557.5 | 1,786.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,299.0 | 4,268.0 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,001.0 | 4,168.0 | 3.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,481.0 | 794.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,478.0 | 793.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,478.5 | 793.0 | 3.13× faster |
| Arguments: take wrap | 8 × 3, float64 | 729.4 | 233.0 | 3.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,181.0 | 695.0 | 3.14× faster |
| vecdot | 3 elements | 353.0 | 112.3 | 3.14× faster |
| positive | 1,024 elements | 542.9 | 172.7 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,149.5 | 4,168.0 | 3.15× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,155.1 | 364.9 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,771.0 | 1,191.0 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,771.0 | 1,191.0 | 3.17× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,117.3 | 668.7 | 3.17× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,102.6 | 347.7 | 3.17× faster |
| frombuffer.offset | 3 elements | 372.9 | 117.3 | 3.18× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,284.4 | 4,487.9 | 3.18× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,172.0 | 992.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,176.0 | 992.5 | 3.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,384.0 | 745.0 | 3.20× faster |
| flatnonzero | 3 elements | 703.5 | 219.8 | 3.20× faster |
| take | 1,024 elements | 1,182.1 | 369.3 | 3.20× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,179.0 | 993.0 | 3.20× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,884.3 | 587.6 | 3.21× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,668.0 | 1,140.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,875.0 | 893.0 | 3.22× faster |
| diff | 1,024 elements | 1,522.3 | 472.6 | 3.22× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,347.2 | 4,143.5 | 3.22× faster |
| integer mod | 1,024 elements, int64 | 1,544.9 | 479.4 | 3.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,164.0 | 1,289.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,164.0 | 1,289.0 | 3.23× faster |
| ravel multi index | 3 elements | 567.4 | 175.3 | 3.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,866.0 | 1,190.0 | 3.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,871.0 | 1,191.0 | 3.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,871.0 | 1,191.0 | 3.25× faster |
| trace | 32 × 32 | 737.4 | 225.8 | 3.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,569.0 | 1,091.0 | 3.27× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,094.1 | 334.3 | 3.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,569.0 | 1,090.5 | 3.27× faster |
| trace | 1 × 3 | 695.0 | 212.3 | 3.27× faster |
| matmul | 3 elements | 416.3 | 127.1 | 3.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,283.0 | 695.0 | 3.28× faster |
| diff | 3 elements | 1,280.0 | 387.2 | 3.31× faster |
| linspace: dtype=float64 | 512 samples | 3,317.9 | 1,003.3 | 3.31× faster |
| count nonzero | 3 elements | 228.3 | 68.9 | 3.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,592.0 | 2,283.0 | 3.33× faster |
| Output reuse: argmin | 8 × 3, float64 | 709.2 | 212.8 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,970.0 | 1,191.0 | 3.33× faster |
| Output reuse: argmax | 8 × 3, float64 | 709.1 | 212.7 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,974.0 | 892.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,974.0 | 892.0 | 3.33× faster |
| integer remainder | 1,024 elements, int64 | 1,398.0 | 419.3 | 3.33× faster |
| broadcast arrays | 1,024 elements | 835.9 | 250.3 | 3.34× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,657.4 | 496.2 | 3.34× faster |
| isneginf | 1,024 elements | 1,001.7 | 299.8 | 3.34× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,084.0 | 324.2 | 3.34× faster |
| Array method: sum | 3 elements | 322.7 | 96.5 | 3.34× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,669.0 | 1,390.5 | 3.36× faster |
| divmod | 3 elements | 545.1 | 162.3 | 3.36× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,669.0 | 1,390.0 | 3.36× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 547.0 | 162.1 | 3.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,362.0 | 1,289.0 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,362.0 | 1,289.0 | 3.38× faster |
| Array method: any | 1,024 elements | 805.6 | 237.7 | 3.39× faster |
| Output reuse: mean | 512 × 3, float64 | 5,116.0 | 1,509.5 | 3.39× faster |
| cumprod | 1,024 elements | 3,764.3 | 1,108.2 | 3.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,375.0 | 992.0 | 3.40× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 13,894.0 | 4,069.0 | 3.41× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,768.0 | 1,391.0 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,768.0 | 1,391.0 | 3.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,378.9 | 694.0 | 3.43× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,043.5 | 303.9 | 3.43× faster |
| Array method: prod | 1,024 elements | 1,492.9 | 434.3 | 3.44× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,263.0 | 1,239.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,073.0 | 892.0 | 3.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,073.0 | 892.0 | 3.45× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,559.6 | 452.0 | 3.45× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.8 | 615.9 | 3.46× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,818.0 | 1,391.0 | 3.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,549.7 | 447.1 | 3.47× faster |
| moveaxis | 16 × 64 | 1,869.0 | 536.6 | 3.48× faster |
| Arguments: std correction | 512 × 3, float64 | 14,471.8 | 4,153.6 | 3.48× faster |
| random.rand | 3 elements | 386.6 | 110.7 | 3.49× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 45,221.2 | 12,928.2 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,164.0 | 1,190.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,599.5 | 1,886.0 | 3.50× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,453.3 | 1,843.8 | 3.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,225.1 | 635.7 | 3.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,469.0 | 991.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,433.5 | 695.0 | 3.50× faster |
| integer power | 1,024 elements, int64 | 1,451.4 | 414.0 | 3.51× faster |
| Arguments: take clip | 8 × 3, float64 | 856.0 | 243.1 | 3.52× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,530.4 | 434.2 | 3.52× faster |
| 2D vector addition | indexed row, tuple as left operand | 471.1 | 133.1 | 3.54× faster |
| squared distance | 1,024 elements | 1,076.9 | 303.7 | 3.55× faster |
| log10 | 1,024 elements | 4,956.1 | 1,397.4 | 3.55× faster |
| broadcast arrays | 3 elements | 836.4 | 235.8 | 3.55× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,478.8 | 416.8 | 3.55× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,768.3 | 496.7 | 3.56× faster |
| 2D vector addition | existing row, tuple as right operand | 359.0 | 100.8 | 3.56× faster |
| fromiter | 1,024 elements | 12,353.9 | 3,462.3 | 3.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,479.0 | 694.0 | 3.57× faster |
| 3D vector addition | indexed row, tuple as left operand | 480.8 | 134.6 | 3.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,481.0 | 694.0 | 3.57× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 450.3 | 125.9 | 3.58× faster |
| linalg.norm | 1,024 elements | 1,027.1 | 287.1 | 3.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,610.0 | 1,288.0 | 3.58× faster |
| count nonzero | 1,024 elements | 494.1 | 137.9 | 3.58× faster |
| ix  | 1,024 elements | 1,562.6 | 436.1 | 3.58× faster |
| mod | 1,024 elements | 4,127.9 | 1,151.1 | 3.59× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,812.1 | 1,337.3 | 3.60× faster |
| broadcast shapes | 3 elements | 780.9 | 216.8 | 3.60× faster |
| 2D vector addition | indexed row, tuple as right operand | 474.6 | 131.7 | 3.60× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 471.3 | 130.7 | 3.61× faster |
| Arguments: index range | 8 × 3, float64 | 1,499.3 | 415.4 | 3.61× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,780.4 | 2,152.8 | 3.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,659.5 | 1,289.0 | 3.61× faster |
| matmul | 1,024 elements | 753.4 | 208.1 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 469.3 | 129.6 | 3.62× faster |
| 3D vector addition | indexed row, tuple as right operand | 483.0 | 133.0 | 3.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,973.5 | 1,092.5 | 3.64× faster |
| identity | 32 × 32 | 1,232.0 | 338.2 | 3.64× faster |
| all | 1,024 elements | 1,578.2 | 432.6 | 3.65× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,479.1 | 405.2 | 3.65× faster |
| stack | 3 elements | 1,217.7 | 333.5 | 3.65× faster |
| meshgrid | two 32-element vectors | 6,993.8 | 1,914.5 | 3.65× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 366.7 | 100.3 | 3.66× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 800.5 | 218.9 | 3.66× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 471.2 | 128.8 | 3.66× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 484.1 | 132.3 | 3.66× faster |
| argmax | 1,024 elements | 990.3 | 270.3 | 3.66× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,275.0 | 893.0 | 3.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,275.0 | 893.0 | 3.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,275.5 | 893.0 | 3.67× faster |
| 2D vector subtraction | existing row, tuple as left operand | 367.8 | 100.2 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,222.0 | 2,779.0 | 3.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,222.0 | 2,779.0 | 3.68× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 369.6 | 100.4 | 3.68× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,213.6 | 597.7 | 3.70× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 476.3 | 128.6 | 3.70× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 370.8 | 99.9 | 3.71× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,580.0 | 695.0 | 3.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,580.0 | 694.0 | 3.72× faster |
| integer operator.matmul | 3 elements, int64 | 429.3 | 115.4 | 3.72× faster |
| moveaxis | 1 × 3 | 1,857.1 | 499.1 | 3.72× faster |
| ix  | 3 elements | 1,565.5 | 420.2 | 3.73× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 480.8 | 129.0 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 489.0 | 130.9 | 3.74× faster |
| linspace: dtype=int64 | 512 samples | 3,377.5 | 904.0 | 3.74× faster |
| Output reuse: radians | 512 × 3, float64 | 1,479.1 | 395.1 | 3.74× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,636.2 | 436.4 | 3.75× faster |
| zeros like: dtype=bool | 8 elements | 710.2 | 188.7 | 3.76× faster |
| identity | 2 × 2 | 971.2 | 257.8 | 3.77× faster |
| linspace: retstep=True | 512 samples | 2,657.2 | 705.3 | 3.77× faster |
| linspace: dtype=bool | 512 samples | 3,109.3 | 824.5 | 3.77× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 500.7 | 132.7 | 3.77× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,374.5 | 894.0 | 3.77× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 375.4 | 99.4 | 3.78× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 901.9 | 238.8 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,374.0 | 893.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,374.0 | 893.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,371.0 | 892.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,375.0 | 893.0 | 3.78× faster |
| deg2rad | 1,024 elements | 1,004.0 | 264.6 | 3.79× faster |
| 2D vector subtraction | existing row, tuple as right operand | 380.5 | 100.0 | 3.80× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 470.3 | 123.6 | 3.81× faster |
| radians | 1,024 elements | 1,002.3 | 263.4 | 3.81× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,067.3 | 1,068.2 | 3.81× faster |
| Arguments: searchsorted right | 512 elements | 810.5 | 212.7 | 3.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 383.4 | 100.4 | 3.82× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,084.0 | 283.7 | 3.82× faster |
| where | 1,024 elements | 993.4 | 257.8 | 3.85× faster |
| 3D vector subtraction | existing row, tuple as left operand | 386.7 | 100.2 | 3.86× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 484.3 | 125.4 | 3.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,213.5 | 1,091.0 | 3.86× faster |
| Arguments: full like shape | 8 × 3, float64 | 901.6 | 233.1 | 3.87× faster |
| Arguments: ones like shape | 8 × 3, float64 | 901.6 | 233.0 | 3.87× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,420.0 | 2,680.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,473.5 | 893.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,470.0 | 892.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,470.0 | 892.0 | 3.89× faster |
| 3D vector subtraction | existing row, tuple as right operand | 391.4 | 100.5 | 3.89× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,508.5 | 387.1 | 3.90× faster |
| expand dims | 1,024 elements | 1,141.1 | 292.8 | 3.90× faster |
| ones like | 1,024 elements | 957.8 | 245.3 | 3.90× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,336.5 | 2,134.0 | 3.91× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,534.5 | 2,183.5 | 3.91× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,321.1 | 337.8 | 3.91× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 911.8 | 233.0 | 3.91× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 464.8 | 118.7 | 3.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,847.7 | 471.8 | 3.92× faster |
| degrees | 1,024 elements | 1,005.0 | 256.5 | 3.92× faster |
| where | 3 elements | 492.6 | 125.7 | 3.92× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 404.1 | 103.1 | 3.92× faster |
| 2D vector addition | existing row, tuple as left operand | 393.6 | 100.4 | 3.92× faster |
| rollaxis | 1 × 3 | 444.7 | 113.4 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,520.0 | 2,679.0 | 3.93× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 15,650.3 | 3,962.8 | 3.95× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,043.5 | 263.4 | 3.96× faster |
| ptp | 1,024 elements | 1,408.9 | 353.7 | 3.98× faster |
| rad2deg | 1,024 elements | 1,003.3 | 251.5 | 3.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,569.0 | 893.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,569.0 | 893.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,776.0 | 694.0 | 4.00× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,094.1 | 273.5 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,569.0 | 892.0 | 4.00× faster |
| Array method: all | 3 elements | 562.0 | 139.8 | 4.02× faster |
| integer divide | 3 elements, int64 | 499.9 | 124.2 | 4.02× faster |
| Output reuse: var | 512 × 3, float64 | 12,324.0 | 3,059.5 | 4.03× faster |
| integer true divide | 3 elements, int64 | 500.4 | 123.9 | 4.04× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 443.9 | 109.7 | 4.05× faster |
| Arguments: searchsorted right | 8 elements | 780.1 | 192.5 | 4.05× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,697.7 | 911.7 | 4.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,048.0 | 1,487.0 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,265.0 | 1,291.0 | 4.08× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,463.8 | 357.3 | 4.10× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 917.4 | 223.9 | 4.10× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,194.2 | 1,023.2 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,064.0 | 991.0 | 4.10× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,411.9 | 1,073.9 | 4.11× faster |
| hstack | 1,024 elements | 1,307.4 | 316.7 | 4.13× faster |
| repeat | 1,024 elements | 1,611.2 | 390.2 | 4.13× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,647.0 | 881.4 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,875.0 | 694.0 | 4.14× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,380.2 | 4,918.1 | 4.14× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,572.2 | 3,024.0 | 4.16× faster |
| zeros like: dtype=bool | 512 elements | 745.0 | 178.8 | 4.17× faster |
| Output reuse: amax | 512 × 3, float64 | 7,349.8 | 1,762.7 | 4.17× faster |
| integer true divide | 1,024 elements, int64 | 1,135.2 | 271.6 | 4.18× faster |
| integer divide | 1,024 elements, int64 | 1,138.1 | 272.2 | 4.18× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 10,946.0 | 2,616.0 | 4.18× faster |
| full | 3 elements | 409.7 | 97.9 | 4.18× faster |
| Output reuse: round | 8 × 3, float64 | 678.8 | 162.0 | 4.19× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 52,304.8 | 12,481.8 | 4.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,163.0 | 991.5 | 4.20× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,559.7 | 1,560.2 | 4.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,452.0 | 1,289.0 | 4.23× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,453.0 | 1,289.0 | 4.23× faster |
| full like | 3 elements | 520.1 | 122.9 | 4.23× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,974.9 | 466.4 | 4.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,569.0 | 842.5 | 4.24× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 861.1 | 202.6 | 4.25× faster |
| unique: return index | 512 elements | 7,264.6 | 1,707.0 | 4.26× faster |
| broadcast shapes | 1,024 elements | 851.3 | 199.8 | 4.26× faster |
| isposinf | 1,024 elements | 1,282.0 | 300.8 | 4.26× faster |
| zeros like: dtype=int | 8 elements | 720.2 | 168.9 | 4.26× faster |
| Output reuse: greater | 512 × 3, float64 | 1,296.8 | 303.9 | 4.27× faster |
| split | 1,024 elements | 4,487.0 | 1,050.2 | 4.27× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,287.0 | 1,935.0 | 4.28× faster |
| Output reuse: less | 512 × 3, float64 | 1,301.8 | 303.9 | 4.28× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,467.6 | 1,033.3 | 4.32× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,548.2 | 357.3 | 4.33× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,317.0 | 303.9 | 4.33× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,451.3 | 565.6 | 4.33× faster |
| interp | 1,024 elements | 3,050.9 | 703.0 | 4.34× faster |
| Arguments: var correction | 512 × 3, float64 | 13,919.6 | 3,206.4 | 4.34× faster |
| expand dims | 3 elements | 1,091.2 | 251.3 | 4.34× faster |
| repeat | 3 elements | 538.1 | 123.9 | 4.34× faster |
| zeros like: dtype=int | 512 elements | 864.2 | 198.7 | 4.35× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 388.0 | 89.1 | 4.35× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,832.3 | 1,109.3 | 4.36× faster |
| 3D vector addition | existing row, tuple as left operand | 443.2 | 101.7 | 4.36× faster |
| cumsum | 1,024 elements | 3,826.0 | 873.3 | 4.38× faster |
| remainder | 1,024 elements | 5,222.0 | 1,191.8 | 4.38× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,301.0 | 2,577.5 | 4.38× faster |
| integer operator.true divide | 3 elements, int64 | 517.4 | 118.0 | 4.38× faster |
| linspace: endpoint=False | 512 samples | 2,483.5 | 566.2 | 4.39× faster |
| Output reuse: prod | 512 × 3, float64 | 3,743.3 | 851.0 | 4.40× faster |
| Output reuse: equal | 512 × 3, float64 | 1,337.3 | 303.9 | 4.40× faster |
| 3D vector addition | existing row, tuple as right operand | 443.4 | 100.7 | 4.40× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,166.2 | 264.4 | 4.41× faster |
| array split | 3 elements | 3,489.8 | 789.9 | 4.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,336.0 | 1,886.0 | 4.42× faster |
| meshgrid | two 3-element vectors | 6,266.9 | 1,417.8 | 4.42× faster |
| rollaxis | 16 × 64 | 499.6 | 112.9 | 4.43× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,123.0 | 2,283.0 | 4.43× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,450.0 | 2,577.0 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,965.0 | 892.0 | 4.45× faster |
| Array protocol: iter | 1,024 int64 elements | 21,829.8 | 4,892.6 | 4.46× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 25,465.5 | 5,697.9 | 4.47× faster |
| broadcast to | 3 elements | 1,516.8 | 339.2 | 4.47× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,672.3 | 372.2 | 4.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,573.0 | 794.0 | 4.50× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,823.5 | 405.2 | 4.50× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,823.6 | 405.2 | 4.50× faster |
| vecdot | 1,024 elements | 736.6 | 163.1 | 4.52× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 400.1 | 88.5 | 4.52× faster |
| dot | 1,024 elements | 666.2 | 147.3 | 4.52× faster |
| Output reuse: take | 512 × 3, float64 | 1,793.1 | 395.1 | 4.54× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,014.7 | 1,104.2 | 4.54× faster |
| broadcast to | 1,024 elements | 1,504.3 | 330.7 | 4.55× faster |
| zeros like: dtype=float | 512 elements | 859.2 | 188.8 | 4.55× faster |
| Output reuse: nansum | 512 × 3, float64 | 5,997.3 | 1,317.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,065.0 | 892.5 | 4.55× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,661.4 | 364.7 | 4.56× faster |
| array split | 1,024 elements | 4,070.3 | 892.3 | 4.56× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,620.9 | 354.6 | 4.57× faster |
| distance | 1,024 elements | 1,553.2 | 337.7 | 4.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,520.0 | 2,282.0 | 4.61× faster |
| around | 1,024 elements | 836.1 | 180.8 | 4.62× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,408.2 | 303.9 | 4.63× faster |
| indices | 32 × 32 | 2,179.7 | 469.4 | 4.64× faster |
| Output reuse: stack | 512 × 3, float64 | 4,199.2 | 901.7 | 4.66× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,168.5 | 893.0 | 4.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,473.0 | 744.0 | 4.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,473.9 | 744.0 | 4.67× faster |
| operator.matmul | 3 elements | 383.2 | 81.9 | 4.68× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,742.3 | 2,927.8 | 4.69× faster |
| clip | 1,024 elements | 1,524.5 | 324.4 | 4.70× faster |
| array | 1,024 elements | 18,589.8 | 3,955.2 | 4.70× faster |
| dot | 3 elements | 321.7 | 68.3 | 4.71× faster |
| Output reuse: isneginf | 8 × 3, float64 | 764.9 | 162.1 | 4.72× faster |
| amin | 1,024 elements | 913.0 | 192.4 | 4.75× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 27,837.7 | 5,865.3 | 4.75× faster |
| round | 1,024 elements | 779.3 | 164.1 | 4.75× faster |
| 2D vector cross product | pre-existing rows | 312.7 | 65.3 | 4.79× faster |
| squared length | 1,024 elements | 697.6 | 145.5 | 4.79× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 953.6 | 198.7 | 4.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,569.0 | 743.5 | 4.80× faster |
| amax | 1,024 elements | 919.3 | 191.2 | 4.81× faster |
| 3D vector dot product | pre-existing rows | 316.5 | 65.8 | 4.81× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 27,926.1 | 5,805.6 | 4.81× faster |
| hypot | 1,024 elements | 3,717.1 | 770.4 | 4.82× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,133.4 | 856.1 | 4.83× faster |
| Output reuse: logical xor | 8 × 3, float64 | 881.3 | 182.4 | 4.83× faster |
| take | 3 elements | 568.9 | 117.3 | 4.85× faster |
| split | 3 elements | 4,014.9 | 825.9 | 4.86× faster |
| 2D vector dot product | pre-existing rows | 316.4 | 65.0 | 4.87× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,173.8 | 856.0 | 4.88× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,984.9 | 406.9 | 4.88× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,489.2 | 303.9 | 4.90× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,142.7 | 5,944.6 | 4.90× faster |
| zeros like: dtype=float | 8 elements | 829.4 | 168.9 | 4.91× faster |
| interp.unordered | 3 elements | 514.1 | 104.6 | 4.91× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,104.0 | 426.8 | 4.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,337.0 | 1,687.0 | 4.94× faster |
| Output reuse: logical and | 8 × 3, float64 | 901.6 | 182.4 | 4.94× faster |
| prod | 1,024 elements | 1,885.0 | 379.7 | 4.96× faster |
| interp | 3 elements | 512.5 | 103.1 | 4.97× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,473.0 | 695.0 | 5.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,034.4 | 406.9 | 5.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,165.0 | 233.0 | 5.00× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,519.6 | 303.9 | 5.00× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,367.7 | 273.5 | 5.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 2,233.8 | 445.8 | 5.01× faster |
| operator.matmul | 1,024 elements | 746.5 | 148.9 | 5.01× faster |
| Output reuse: prod | 8 × 3, float64 | 1,124.5 | 222.9 | 5.04× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,527.0 | 1,885.0 | 5.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,054.0 | 1,191.0 | 5.08× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,513.3 | 1,668.9 | 5.10× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,092.8 | 800.4 | 5.11× faster |
| Output reuse: logical or | 8 × 3, float64 | 881.4 | 172.3 | 5.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,103.5 | 1,190.5 | 5.13× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,569.0 | 694.0 | 5.14× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,183.0 | 4,882.8 | 5.16× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,790.5 | 1,509.5 | 5.16× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,097.9 | 790.2 | 5.19× faster |
| inner | 3 elements | 427.2 | 82.3 | 5.19× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,100.2 | 1,175.1 | 5.19× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,788.8 | 535.9 | 5.20× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,489.3 | 285.8 | 5.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,622.0 | 695.0 | 5.21× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 5,776.6 | 1,105.7 | 5.22× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,287.5 | 436.6 | 5.24× faster |
| inner | 1,024 elements | 812.3 | 154.4 | 5.26× faster |
| nonzero | 1,024 elements | 2,016.4 | 382.7 | 5.27× faster |
| Output reuse: take | 8 × 3, float64 | 962.4 | 182.4 | 5.28× faster |
| vector norm: ord=1, axis=0 | 8 elements | 943.7 | 178.8 | 5.28× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,023.5 | 1,885.5 | 5.32× faster |
| bincount | 1,024 elements | 1,107.2 | 207.9 | 5.33× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,437.2 | 830.8 | 5.34× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,110.9 | 4,857.9 | 5.37× faster |
| Array method: mean | 3 elements | 1,292.8 | 240.3 | 5.38× faster |
| Output reuse: all | 8 × 3, float64 | 1,144.8 | 212.7 | 5.38× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 30,416.8 | 5,650.6 | 5.38× faster |
| determinant | 32 × 32 | 5,488.2 | 1,017.8 | 5.39× faster |
| linalg.det | 32 × 32 | 5,454.8 | 1,008.8 | 5.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,451.0 | 1,191.0 | 5.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,771.0 | 695.0 | 5.43× faster |
| 3D vector squared length | pre-existing rows | 340.8 | 62.6 | 5.44× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,909.0 | 2,184.0 | 5.45× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,215.7 | 222.9 | 5.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.5 | 1,191.0 | 5.46× faster |
| squared length | 3 elements | 353.7 | 64.6 | 5.48× faster |
| Array method: mean | 1,024 elements | 1,532.0 | 279.4 | 5.48× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,550.0 | 1,191.0 | 5.50× faster |
| 2D vector squared length | pre-existing rows | 341.5 | 62.0 | 5.51× faster |
| Output reuse: amin | 8 × 3, float64 | 1,230.9 | 222.9 | 5.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,054.0 | 1,092.0 | 5.54× faster |
| around | 3 elements | 659.9 | 118.4 | 5.57× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,520.0 | 1,885.0 | 5.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,649.0 | 1,191.0 | 5.58× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,915.7 | 4,097.9 | 5.59× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,251.2 | 222.9 | 5.61× faster |
| Output reuse: amax | 8 × 3, float64 | 1,261.3 | 222.9 | 5.66× faster |
| flatnonzero | 1,024 elements | 2,396.6 | 418.7 | 5.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,252.5 | 1,092.0 | 5.73× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,817.5 | 1,885.0 | 5.74× faster |
| Output reuse: any | 8 × 3, float64 | 1,165.0 | 202.7 | 5.75× faster |
| linspace: dtype=float64 | 8 samples | 2,513.3 | 437.1 | 5.75× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,342.3 | 233.0 | 5.76× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,813.4 | 314.1 | 5.77× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,147.3 | 198.6 | 5.78× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,488.4 | 2,503.3 | 5.79× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,823.5 | 314.1 | 5.81× faster |
| Output reuse: amin | 512 × 3, float64 | 7,339.7 | 1,256.2 | 5.84× faster |
| Arguments: unique options | 512 elements | 14,411.0 | 2,451.7 | 5.88× faster |
| argmin | 1,024 elements | 996.3 | 168.9 | 5.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,855.0 | 992.5 | 5.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,855.0 | 992.0 | 5.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,855.0 | 992.0 | 5.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,855.5 | 992.0 | 5.90× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 24,469.0 | 4,142.0 | 5.91× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,711.9 | 1,470.2 | 5.93× faster |
| diagflat | 32 elements | 2,361.2 | 395.2 | 5.97× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,431.5 | 406.9 | 5.98× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,123.0 | 1,687.0 | 6.00× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,049.4 | 506.5 | 6.02× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,533.6 | 749.7 | 6.05× faster |
| ceil | 3 elements | 522.5 | 86.2 | 6.06× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,828.1 | 1,124.6 | 6.07× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,172.2 | 1,673.8 | 6.08× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,292.5 | 377.1 | 6.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 10,917.0 | 1,786.5 | 6.11× faster |
| ones | 3 elements | 504.6 | 82.4 | 6.12× faster |
| Array protocol: contains | 1,024 int64 elements | 1,058.2 | 171.6 | 6.17× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,515.8 | 406.9 | 6.18× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,317.0 | 212.8 | 6.19× faster |
| random.uniform | 3 elements | 968.7 | 156.5 | 6.19× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,337.2 | 377.1 | 6.20× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,392.0 | 1,983.0 | 6.25× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,122.6 | 178.8 | 6.28× faster |
| ones like | 3 elements | 659.0 | 104.9 | 6.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,252.0 | 993.0 | 6.30× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,252.5 | 992.0 | 6.30× faster |
| hstack | 3 elements | 870.0 | 138.0 | 6.30× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,215.7 | 192.5 | 6.32× faster |
| unique: return index | 8 elements | 2,381.8 | 377.1 | 6.32× faster |
| isclose | 1,024 elements | 9,550.5 | 1,509.5 | 6.33× faster |
| Output reuse: isposinf | 8 × 3, float64 | 962.5 | 152.0 | 6.33× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,654.2 | 415.4 | 6.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,700.0 | 892.0 | 6.39× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,352.0 | 992.8 | 6.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,352.0 | 992.0 | 6.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,352.0 | 992.0 | 6.40× faster |
| sum | 1,024 elements | 1,041.6 | 162.5 | 6.41× faster |
| ravel multi index | 1,024 elements | 3,611.7 | 558.8 | 6.46× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 992.0 | 153.4 | 6.47× faster |
| argmin | 3 elements | 706.0 | 108.4 | 6.51× faster |
| tile | 1,024 elements | 2,076.4 | 317.8 | 6.53× faster |
| cumsum | 3 elements | 954.3 | 145.9 | 6.54× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,094.1 | 167.2 | 6.54× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,342.0 | 1,883.9 | 6.55× faster |
| diagflat | 3 elements | 2,161.3 | 328.7 | 6.58× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,539.4 | 992.8 | 6.59× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,557.0 | 843.5 | 6.59× faster |
| outer | 3 elements | 974.7 | 146.9 | 6.64× faster |
| linspace: dtype=int64 | 8 samples | 2,860.9 | 427.2 | 6.70× faster |
| argsort | 3 elements, non-monotonic | 798.0 | 118.9 | 6.71× faster |
| zeros like | 1,024 elements | 838.4 | 124.5 | 6.73× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,570.3 | 233.0 | 6.74× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,057.5 | 1,787.0 | 6.75× faster |
| linspace: dtype=bool | 8 samples | 3,158.9 | 466.9 | 6.77× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,585.5 | 233.0 | 6.80× faster |
| ptp | 3 elements | 1,182.1 | 173.4 | 6.82× faster |
| argmax | 3 elements | 745.0 | 108.4 | 6.87× faster |
| prod | 3 elements | 859.3 | 124.9 | 6.88× faster |
| argwhere | 1,024 elements | 5,633.2 | 813.3 | 6.93× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,762.7 | 253.3 | 6.96× faster |
| isneginf | 3 elements | 700.5 | 100.4 | 6.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,557.5 | 794.0 | 7.00× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,210.7 | 172.9 | 7.00× faster |
| linspace: retstep=True | 8 samples | 2,304.7 | 327.8 | 7.03× faster |
| round | 3 elements | 622.9 | 86.3 | 7.22× faster |
| linspace: endpoint=False | 8 samples | 2,155.6 | 298.1 | 7.23× faster |
| linspace | 1,024 elements | 2,864.6 | 396.1 | 7.23× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,756.0 | 794.0 | 7.25× faster |
| searchsorted | 3 elements | 612.1 | 84.4 | 7.25× faster |
| zeros like | 3 elements | 613.8 | 84.3 | 7.28× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,818.5 | 387.0 | 7.28× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,503.1 | 206.2 | 7.29× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,155.6 | 158.0 | 7.31× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,953.0 | 2,041.3 | 7.33× faster |
| any | 3 elements | 1,066.2 | 144.4 | 7.38× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,642.0 | 893.0 | 7.44× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,385.5 | 991.0 | 7.45× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,691.5 | 893.0 | 7.49× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,582.8 | 209.3 | 7.56× faster |
| allclose | 1,024 elements | 10,665.7 | 1,398.5 | 7.63× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,244.4 | 155.9 | 7.98× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,391.6 | 2,927.7 | 7.99× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,137.5 | 892.5 | 8.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,625.9 | 202.6 | 8.03× faster |
| 2D vector squared distance | pre-existing rows | 528.6 | 65.5 | 8.07× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,717.2 | 212.7 | 8.07× faster |
| indices | 2 × 2 | 1,508.7 | 185.9 | 8.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,977.2 | 2,947.5 | 8.13× faster |
| 3D vector squared distance | pre-existing rows | 547.0 | 66.6 | 8.21× faster |
| cumprod | 3 elements | 882.8 | 106.5 | 8.29× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 1,996.7 | 238.4 | 8.38× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,460.3 | 173.8 | 8.40× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,011.6 | 238.5 | 8.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,699.0 | 794.0 | 8.44× faster |
| clip | 3 elements | 1,202.9 | 141.4 | 8.51× faster |
| Output reuse: hypot | 512 × 3, float64 | 10,434.7 | 1,225.8 | 8.51× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,128.3 | 2,942.5 | 8.54× faster |
| interp.unordered | 1,024 elements | 41,384.0 | 4,819.1 | 8.59× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,479.0 | 172.2 | 8.59× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,182.9 | 2,917.7 | 8.63× faster |
| isposinf | 3 elements | 875.3 | 100.4 | 8.72× faster |
| sum | 3 elements | 878.0 | 100.7 | 8.72× faster |
| any | 1,024 elements | 1,268.0 | 143.4 | 8.84× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,287.5 | 145.4 | 8.85× faster |
| interp.periodic | 3 elements | 4,906.0 | 551.7 | 8.89× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,227.3 | 250.3 | 8.90× faster |
| Output reuse: mean | 8 × 3, float64 | 2,076.8 | 233.0 | 8.91× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,697.3 | 190.4 | 8.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,309.3 | 2,937.6 | 8.96× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,368.9 | 2,917.7 | 9.04× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 990.3 | 109.4 | 9.05× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,914.8 | 2,962.4 | 9.09× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,274.0 | 139.9 | 9.11× faster |
| Output reuse: any | 512 × 3, float64 | 4,254.9 | 466.1 | 9.13× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,945.1 | 212.8 | 9.14× faster |
| all | 3 elements | 1,217.4 | 133.0 | 9.15× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,118.2 | 2,937.6 | 9.23× faster |
| Arguments: interp period | 8 elements | 5,896.0 | 638.3 | 9.24× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,965.3 | 212.7 | 9.24× faster |
| var | 1,024 elements | 5,107.7 | 551.1 | 9.27× faster |
| std | 1,024 elements | 5,565.9 | 594.3 | 9.37× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,390.8 | 575.1 | 9.37× faster |
| 3D vector length (norm) | pre-existing rows | 678.7 | 72.0 | 9.43× faster |
| integer operator.invert | 3 elements, int64 | 827.6 | 87.6 | 9.45× faster |
| linalg.norm | 3 elements | 699.2 | 73.9 | 9.46× faster |
| fabs | 1,024 elements | 1,858.0 | 195.9 | 9.48× faster |
| roll | 1,024 elements | 4,094.8 | 429.7 | 9.53× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,708.6 | 178.8 | 9.56× faster |
| 2D vector length (norm) | pre-existing rows | 680.0 | 71.0 | 9.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,387.4 | 1,281.5 | 9.67× faster |
| 2D vector distance | pre-existing rows | 911.8 | 94.3 | 9.67× faster |
| 3D vector distance | pre-existing rows | 930.7 | 95.9 | 9.70× faster |
| cross | 1,024 × 3 | 15,135.0 | 1,547.8 | 9.78× faster |
| mean | 1,024 elements | 1,830.6 | 185.9 | 9.85× faster |
| distance | 3 elements | 970.4 | 98.2 | 9.88× faster |
| Output reuse: all | 512 × 3, float64 | 4,366.3 | 435.6 | 10.02× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 17,045.5 | 1,684.4 | 10.12× faster |
| Output reuse: tan | 512 × 3, float64 | 28,487.6 | 2,806.2 | 10.15× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,674.5 | 263.4 | 10.15× faster |
| sin | 1,024 elements | 3,834.2 | 372.0 | 10.31× faster |
| tan | 1,024 elements | 4,176.0 | 389.5 | 10.72× faster |
| cos | 1,024 elements | 4,006.5 | 373.4 | 10.73× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,426.3 | 222.9 | 10.89× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,808.1 | 163.9 | 11.03× faster |
| amin | 3 elements | 1,021.4 | 91.6 | 11.15× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,793.1 | 695.4 | 11.21× faster |
| mean | 3 elements | 1,559.3 | 138.9 | 11.23× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,229.7 | 1,432.5 | 11.33× faster |
| random.randint | 3 elements | 2,361.7 | 207.3 | 11.39× faster |
| Output reuse: std | 8 × 3, float64 | 4,791.8 | 415.4 | 11.54× faster |
| 2D vector normalization | pre-existing rows | 1,064.8 | 88.5 | 12.03× faster |
| normalize | 3 elements | 1,081.4 | 89.8 | 12.04× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 79,076.4 | 6,561.4 | 12.05× faster |
| Output reuse: var | 8 × 3, float64 | 4,786.7 | 395.1 | 12.12× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,569.4 | 125.4 | 12.52× faster |
| unique: return counts | 8 elements | 24,260.0 | 1,925.3 | 12.60× faster |
| linspace | 3 elements | 2,259.7 | 176.5 | 12.80× faster |
| nansum | 1,024 elements, finite/NaN | 3,937.9 | 301.8 | 13.05× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,855.5 | 141.2 | 13.14× faster |
| tile | 3 elements | 1,853.1 | 140.9 | 13.15× faster |
| linalg.det | 3 × 3 | 1,395.8 | 105.5 | 13.23× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,036.4 | 814.6 | 13.55× faster |
| nanmax | 3 elements, finite/NaN | 1,518.8 | 111.8 | 13.58× faster |
| roll | 3 elements | 3,839.0 | 280.8 | 13.67× faster |
| squared distance | 3 elements | 899.9 | 65.3 | 13.78× faster |
| nanmin | 3 elements, finite/NaN | 1,498.5 | 108.2 | 13.85× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,779.8 | 486.7 | 13.93× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 29,673.7 | 2,113.9 | 14.04× faster |
| unique | 3 elements | 4,598.0 | 320.7 | 14.34× faster |
| determinant | 3 × 3 | 1,505.3 | 104.9 | 14.35× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,939.0 | 2,143.6 | 14.43× faster |
| 3D vector normalization | pre-existing rows | 1,189.5 | 81.7 | 14.56× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,417.0 | 506.6 | 14.64× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 47,733.3 | 3,200.0 | 14.92× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 27,743.3 | 1,836.0 | 15.11× faster |
| Arguments: unique equal nan | 8 elements | 5,095.7 | 334.3 | 15.24× faster |
| argwhere | 3 elements | 1,689.4 | 107.3 | 15.74× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,716.2 | 1,667.3 | 16.02× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,478.0 | 1,647.4 | 16.07× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,277.0 | 1,677.2 | 16.26× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,745.0 | 476.2 | 16.26× faster |
| Array protocol: contains | 3 int64 elements | 987.8 | 60.3 | 16.38× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,894.9 | 1,637.5 | 16.42× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,516.2 | 334.4 | 16.50× faster |
| Arguments: var correction | 8 × 3, float64 | 5,430.1 | 324.2 | 16.75× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,774.5 | 339.4 | 17.01× faster |
| sum method: out | 512 × 4 × 3, float64 | 21,560.5 | 1,240.5 | 17.38× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,923.4 | 167.6 | 17.44× faster |
| Output reuse: ptp | 512 × 3, float64 | 14,000.6 | 780.0 | 17.95× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,698.6 | 314.1 | 18.14× faster |
| Arguments: std correction | 8 × 3, float64 | 5,744.1 | 314.1 | 18.29× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,523.6 | 191.9 | 18.36× faster |
| Arguments: unique options | 8 elements | 8,945.4 | 486.3 | 18.39× faster |
| unique | 1,024 elements | 6,988.2 | 378.9 | 18.44× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,440.2 | 293.8 | 18.52× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 20,637.0 | 1,103.2 | 18.71× faster |
| nansum | 3 elements, finite/NaN | 2,109.4 | 110.4 | 19.11× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,493.2 | 1,240.5 | 19.74× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,359.7 | 169.9 | 19.77× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,440.9 | 1,215.7 | 20.93× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,530.3 | 1,210.7 | 21.09× faster |
| unique: axis=0, return index | 8 × 2 | 13,524.9 | 427.2 | 31.66× faster |
| isclose | 3 elements | 7,573.3 | 230.3 | 32.88× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,745.0 | 556.3 | 33.70× faster |
| unique: axis=0, return counts | 512 × 2 | 124,087.8 | 3,625.9 | 34.22× faster |
| std | 3 elements | 4,679.4 | 136.6 | 34.26× faster |
| unique: axis=0, return counts | 8 × 2 | 15,248.3 | 437.1 | 34.89× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 174,927.0 | 4,913.4 | 35.60× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,871.4 | 557.2 | 35.66× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 140,577.9 | 3,874.2 | 36.29× faster |
| unique: axis=0, return index | 512 × 2 | 124,723.6 | 3,273.2 | 38.10× faster |
| var | 3 elements | 4,347.2 | 101.1 | 43.00× faster |
| allclose | 3 elements | 8,714.6 | 126.9 | 68.67× faster |
| cross | 3 elements | 10,089.3 | 89.3 | 112.98× faster |
| 3D vector cross product | pre-existing rows | 9,707.9 | 85.8 | 113.15× faster |
| Array protocol: repr | 3 int64 elements | 11,754.6 | 96.4 | 121.94× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 19,444.8 | 143.9 | 135.13× faster |
| coplanar | 4 points | 12,032.7 | 52.3 | 230.07× faster |
| coplanar | 1,024 points | 730,752.6 | 845.8 | 863.98× faster |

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
