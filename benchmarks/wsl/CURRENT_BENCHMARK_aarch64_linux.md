# nvarray full benchmark (aarch64, linux)

**2026-12-16 07:36 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1985/1997**
Median nvarray vs NumPy: **2.40× faster** · Average nvarray vs NumPy: **4.06× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 424.2 | 1,484.6 | 3.50× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 858.4 | 2,585.3 | 3.01× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,632.0 | 6,105.0 | 1.68× slower |
| Output reuse: degrees **NumPy wins** | 512 × 3, float64 | 1,474.5 | 2,363.1 | 1.60× slower |
| Output reuse: radians **NumPy wins** | 512 × 3, float64 | 1,484.5 | 2,252.0 | 1.52× slower |
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 151.5 | 161.6 | 1.07× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 50.0 | 53.3 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.1 | 61.1 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.1 | 62.1 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 58.6 | 60.6 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 49.2 | 50.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 59.1 | 59.6 | 1.01× slower |
| not equal | 3 elements | 222.8 | 218.9 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 191.2 | 187.7 | 1.02× faster |
| Arguments: asarray copy | 512 × 3, float64 | 146.5 | 141.4 | 1.04× faster |
| Array method: tolist | 3 elements | 117.7 | 112.9 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 79,329.8 | 75,599.2 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 68,366.9 | 64,023.5 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 151.4 | 141.4 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 151.4 | 141.4 | 1.07× faster |
| Array method: transpose | 3 elements | 172.8 | 161.2 | 1.07× faster |
| Array method: tolist | 1,024 elements | 14,901.5 | 13,811.6 | 1.08× faster |
| Array method: tobytes | 3 elements | 87.4 | 80.4 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 66,380.1 | 58,918.9 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,183.4 | 1,046.6 | 1.13× faster |
| Array method: reshape | 1,024 elements | 140.5 | 124.2 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,043.1 | 916.8 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 193.5 | 169.8 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 53,442.2 | 46,892.2 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 161.6 | 141.4 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 161.5 | 141.3 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 706.0 | 606.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 707.0 | 605.5 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 707.0 | 605.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 707.0 | 605.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 241.4 | 206.3 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 127.3 | 108.1 | 1.18× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 958.5 | 807.0 | 1.19× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 958.5 | 807.0 | 1.19× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,272.4 | 9,370.2 | 1.20× faster |
| Array method: transpose | 1,024 elements | 166.2 | 137.9 | 1.21× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,110.0 | 908.0 | 1.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,009.0 | 807.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 757.0 | 605.0 | 1.25× faster |
| Array method: ravel | 3 elements | 101.0 | 79.5 | 1.27× faster |
| Output reuse: sqrt | 512 × 3, float64 | 706.9 | 555.4 | 1.27× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,413.0 | 1,110.0 | 1.27× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,312.0 | 1,009.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,312.0 | 1,009.0 | 1.30× faster |
| zeros | 1,024 elements | 175.5 | 134.6 | 1.30× faster |
| Array method: ravel | 1,024 elements | 95.6 | 73.3 | 1.30× faster |
| nvarray | 3 elements | 115.6 | 86.8 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 807.0 | 605.5 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,211.0 | 908.0 | 1.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,321.0 | 1,715.0 | 1.35× faster |
| Array method: reshape | 3 elements | 140.2 | 103.4 | 1.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 959.0 | 707.0 | 1.36× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 959.0 | 707.0 | 1.36× faster |
| iterable | 3 elements | 98.0 | 72.2 | 1.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 958.5 | 706.0 | 1.36× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 959.0 | 706.0 | 1.36× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,110.0 | 808.0 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,110.0 | 807.5 | 1.37× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,110.0 | 807.5 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,110.0 | 807.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,110.0 | 807.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,110.0 | 807.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,110.0 | 807.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,110.0 | 807.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,110.0 | 807.0 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,438.9 | 8,315.5 | 1.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,111.0 | 807.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 908.0 | 656.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,171.5 | 8,012.8 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,413.0 | 1,009.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,413.0 | 1,009.0 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,375.5 | 5,953.5 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,211.0 | 858.0 | 1.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,009.0 | 707.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,009.0 | 707.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,009.0 | 707.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,009.0 | 707.0 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,009.0 | 706.5 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,009.0 | 706.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,009.0 | 706.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,009.0 | 706.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,009.0 | 706.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,009.0 | 706.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,009.0 | 706.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,009.0 | 706.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,009.0 | 706.0 | 1.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,527.0 | 5,953.5 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,161.0 | 807.5 | 1.44× faster |
| Output reuse: isfinite | 512 × 3, float64 | 393.9 | 272.7 | 1.44× faster |
| random.seed | seed value | 1,174.7 | 810.1 | 1.45× faster |
| in-place power | 3 elements | 807.0 | 555.0 | 1.45× faster |
| sqrt | 1,024 elements | 495.6 | 338.6 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,448.0 | 1,671.9 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,069.0 | 1,413.0 | 1.46× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 757.0 | 1.47× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,110.0 | 757.0 | 1.47× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,110.0 | 757.0 | 1.47× faster |
| zeros | 3 elements | 117.0 | 79.0 | 1.48× faster |
| trunc | 3 elements | 206.1 | 138.9 | 1.48× faster |
| empty | 3 elements | 113.4 | 75.9 | 1.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 908.0 | 606.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 908.0 | 606.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 908.0 | 606.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 908.0 | 606.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 908.0 | 606.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 908.0 | 606.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 908.0 | 606.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 908.0 | 606.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 908.0 | 606.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 908.0 | 606.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 908.0 | 606.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 908.0 | 606.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.0 | 808.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,211.0 | 808.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,211.0 | 808.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,211.0 | 808.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,211.0 | 808.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,211.0 | 808.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,211.0 | 808.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,211.0 | 808.0 | 1.50× faster |
| Arguments: bincount weights | 8 elements | 363.3 | 242.4 | 1.50× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 635.8 | 424.2 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 908.5 | 606.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,513.0 | 1,009.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,059.5 | 706.5 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,119.0 | 1,413.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 807.5 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 807.5 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,211.0 | 807.5 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,211.0 | 807.5 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,210.5 | 807.0 | 1.50× faster |
| in-place bitwise and | 3 elements | 909.0 | 606.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 909.0 | 606.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,514.0 | 1,009.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,514.0 | 1,009.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 807.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,211.0 | 807.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.0 | 807.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.0 | 807.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 807.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.0 | 807.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,211.0 | 807.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,211.0 | 807.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,211.0 | 807.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,211.0 | 807.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,211.0 | 807.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,211.0 | 807.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,211.0 | 807.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,211.0 | 807.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,211.0 | 807.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,211.0 | 807.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,211.0 | 807.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,211.0 | 807.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,211.0 | 807.0 | 1.50× faster |
| in-place bitwise or | 1,024 elements | 1,211.0 | 807.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 908.0 | 605.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 908.0 | 605.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,327.4 | 2,883.2 | 1.50× faster |
| fmax | 1,024 elements | 410.2 | 273.3 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,060.0 | 706.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 909.0 | 605.0 | 1.50× faster |
| in-place floor divide | 3 elements | 909.0 | 605.0 | 1.50× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,327.0 | 4,181.0 | 1.51× faster |
| empty | 1,024 elements | 137.9 | 90.7 | 1.52× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,170.2 | 4,711.1 | 1.52× faster |
| float64 | scalar 1,024 | 108.6 | 71.2 | 1.53× faster |
| Output reuse: radians | 8 × 3, float64 | 292.9 | 191.9 | 1.53× faster |
| sin out | 8 elements | 292.7 | 191.7 | 1.53× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,312.0 | 858.0 | 1.53× faster |
| float64 | scalar 3 | 108.6 | 70.7 | 1.54× faster |
| Output reuse: add | 512 × 3, float64 | 590.8 | 383.7 | 1.54× faster |
| Array method: copy | 1,024 elements | 272.9 | 177.0 | 1.54× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,020.6 | 3,249.5 | 1.55× faster |
| multiply | 1,024 elements | 402.4 | 260.3 | 1.55× faster |
| isfinite | 1,024 elements | 306.7 | 198.0 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 312.9 | 202.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,127.5 | 2,018.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,127.5 | 2,018.0 | 1.55× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 438.2 | 282.6 | 1.55× faster |
| sqrt out | 512 elements | 439.0 | 282.6 | 1.55× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,372.6 | 3,453.8 | 1.56× faster |
| Output reuse: isnan | 512 × 3, float64 | 424.1 | 272.6 | 1.56× faster |
| Output reuse: square | 512 × 3, float64 | 424.2 | 272.6 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,413.0 | 908.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,413.0 | 908.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,413.0 | 908.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,413.0 | 908.0 | 1.56× faster |
| fmax | 3 elements | 232.4 | 149.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,261.0 | 808.0 | 1.56× faster |
| isnan | 1,024 elements | 313.2 | 200.6 | 1.56× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,291.7 | 4,029.5 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,261.0 | 807.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,261.0 | 807.0 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 585.8 | 373.7 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,110.0 | 707.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 707.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 707.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,110.0 | 707.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,110.0 | 707.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,110.0 | 707.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 707.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,110.0 | 707.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| in-place power | 1,024 elements | 1,110.0 | 707.0 | 1.57× faster |
| isinf | 1,024 elements | 315.8 | 201.1 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.1 | 212.1 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,110.0 | 706.5 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,110.0 | 706.5 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,110.0 | 706.5 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 706.5 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 706.5 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,439.0 | 2,825.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,110.0 | 706.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 706.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,110.0 | 706.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 706.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 706.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,110.0 | 706.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 706.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,110.0 | 706.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 706.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 706.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 706.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 706.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 706.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 706.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,110.0 | 706.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,110.0 | 706.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,110.0 | 706.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 706.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,110.0 | 706.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 706.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 706.0 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,110.0 | 706.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,111.0 | 706.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,302.2 | 2,731.7 | 1.57× faster |
| floor divide | 1,024 elements | 4,035.0 | 2,561.6 | 1.58× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 6,358.0 | 4,036.0 | 1.58× faster |
| Output reuse: isinf | 512 × 3, float64 | 414.0 | 262.6 | 1.58× faster |
| iterable | 1,024 elements | 98.0 | 62.1 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,917.0 | 8,174.0 | 1.58× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 343.1 | 217.1 | 1.58× faster |
| Output reuse: signbit | 512 × 3, float64 | 383.7 | 242.4 | 1.58× faster |
| take | 1,024 elements | 1,247.9 | 788.1 | 1.58× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 6,559.0 | 4,138.0 | 1.59× faster |
| in-place right shift | 3 elements | 959.0 | 605.0 | 1.59× faster |
| Output reuse: abs | 512 × 3, float64 | 434.3 | 272.6 | 1.59× faster |
| integer multiply | 1,024 elements, int64 | 536.7 | 336.7 | 1.59× faster |
| Output reuse: multiply | 512 × 3, float64 | 595.8 | 373.6 | 1.59× faster |
| ndim | 1,024 elements | 139.4 | 87.4 | 1.59× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,614.5 | 1,010.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 757.0 | 1.60× faster |
| in-place bitwise and | 1,024 elements | 1,211.0 | 757.0 | 1.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,615.0 | 1,009.0 | 1.60× faster |
| arcsin | 1,024 elements | 3,753.3 | 2,344.7 | 1.60× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,030.7 | 3,138.5 | 1.60× faster |
| random.rand | 1,024 elements | 3,629.3 | 2,263.9 | 1.60× faster |
| ndim | 3 elements | 140.5 | 87.4 | 1.61× faster |
| fmin | 3 elements | 240.0 | 149.0 | 1.61× faster |
| arctan | 1,024 elements | 3,068.2 | 1,901.2 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,119.0 | 1,312.0 | 1.62× faster |
| array | 3 elements | 192.1 | 118.9 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 2,244.4 | 1,384.3 | 1.62× faster |
| nvarray | 1,024 elements | 188.3 | 116.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.0 | 808.0 | 1.62× faster |
| deg2rad | 3 elements | 194.4 | 119.7 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,311.0 | 807.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,311.0 | 807.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,311.0 | 807.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,311.5 | 807.0 | 1.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,312.0 | 807.0 | 1.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,312.0 | 807.0 | 1.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,312.0 | 807.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,439.5 | 2,724.5 | 1.63× faster |
| radians | 3 elements | 195.3 | 119.3 | 1.64× faster |
| integer subtract | 1,024 elements, int64 | 426.9 | 260.6 | 1.64× faster |
| Output reuse: degrees | 8 × 3, float64 | 297.9 | 181.8 | 1.64× faster |
| rint | 3 elements | 204.6 | 124.8 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,274.5 | 5,046.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,275.0 | 5,046.0 | 1.64× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,160.0 | 707.0 | 1.64× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,160.0 | 707.0 | 1.64× faster |
| less | 1,024 elements | 355.7 | 216.7 | 1.64× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,013.6 | 4,271.9 | 1.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,160.0 | 706.5 | 1.64× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,161.0 | 706.0 | 1.64× faster |
| Output reuse: trunc | 512 × 3, float64 | 434.3 | 262.6 | 1.65× faster |
| Output reuse: ceil | 512 × 3, float64 | 434.2 | 262.5 | 1.65× faster |
| bincount | 3 elements | 221.3 | 133.4 | 1.66× faster |
| integer less equal | 1,024 elements, int64 | 352.7 | 212.5 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,375.0 | 5,045.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,375.0 | 5,045.0 | 1.66× faster |
| integer less | 1,024 elements, int64 | 360.2 | 216.8 | 1.66× faster |
| integer greater | 1,024 elements, int64 | 359.4 | 216.0 | 1.66× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,009.0 | 606.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,009.0 | 606.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,009.0 | 606.0 | 1.67× faster |
| in-place bitwise or | 3 elements | 1,009.0 | 606.0 | 1.67× faster |
| Array method: flatten | 3 elements | 155.6 | 93.4 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 757.4 | 454.5 | 1.67× faster |
| Array method: flatten | 1,024 elements | 295.8 | 177.5 | 1.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,073.0 | 4,844.0 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 757.4 | 454.4 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,009.5 | 605.5 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,009.0 | 605.0 | 1.67× faster |
| in-place mod | 3 elements | 1,009.0 | 605.0 | 1.67× faster |
| in-place left shift | 3 elements | 1,009.0 | 605.0 | 1.67× faster |
| equal | 1,024 elements | 357.9 | 213.2 | 1.68× faster |
| less equal | 1,024 elements | 360.1 | 214.4 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,119.0 | 1,261.5 | 1.68× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 424.2 | 252.5 | 1.68× faster |
| integer equal | 1,024 elements, int64 | 358.9 | 213.6 | 1.68× faster |
| greater equal | 1,024 elements | 362.0 | 215.0 | 1.68× faster |
| Arguments: bincount weights | 512 elements | 868.5 | 515.1 | 1.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 272.5 | 161.6 | 1.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,174.0 | 4,844.0 | 1.69× faster |
| greater | 1,024 elements | 361.9 | 214.4 | 1.69× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,110.0 | 656.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,220.0 | 1,312.0 | 1.69× faster |
| integer operator.multiply | 1,024 elements, int64 | 574.7 | 339.6 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 444.4 | 262.6 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,221.0 | 1,312.0 | 1.69× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,130.3 | 666.0 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 514.8 | 303.0 | 1.70× faster |
| Output reuse: arctan | 8 × 3, float64 | 343.3 | 202.0 | 1.70× faster |
| Output reuse: concatenate | 8 × 3, float64 | 515.1 | 302.9 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,716.0 | 1,009.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,321.0 | 1,362.0 | 1.70× faster |
| bitwise or | 1,024 elements | 412.4 | 242.0 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 646.3 | 378.7 | 1.71× faster |
| integer operator.less | 1,024 elements, int64 | 376.5 | 220.6 | 1.71× faster |
| remainder | 3 elements | 217.4 | 127.1 | 1.71× faster |
| arcsinh | 1,024 elements | 5,906.6 | 3,450.7 | 1.71× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,210.5 | 707.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 707.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 707.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,211.0 | 707.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 707.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 707.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 707.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,211.0 | 707.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,211.0 | 707.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,211.0 | 707.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,211.0 | 707.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,211.0 | 707.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,211.0 | 707.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,211.0 | 707.0 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,211.0 | 707.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,210.5 | 706.5 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,210.0 | 706.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,211.0 | 706.5 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 706.5 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 706.5 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 706.5 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 706.5 | 1.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,211.0 | 706.5 | 1.71× faster |
| Output reuse: divmod | 8 × 3, float64 | 727.1 | 424.1 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,210.5 | 706.0 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 363.6 | 212.0 | 1.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,211.0 | 706.0 | 1.72× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 706.0 | 1.72× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 706.0 | 1.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 706.0 | 1.72× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.0 | 706.0 | 1.72× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 706.0 | 1.72× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,211.0 | 706.0 | 1.72× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,211.0 | 706.0 | 1.72× faster |
| in-place left shift | 1,024 elements | 1,211.0 | 706.0 | 1.72× faster |
| in-place right shift | 1,024 elements | 1,211.0 | 706.0 | 1.72× faster |
| Array method: all | 1,024 elements | 697.0 | 406.0 | 1.72× faster |
| Output reuse: floor | 512 × 3, float64 | 434.2 | 252.5 | 1.72× faster |
| indices | 32 × 32 | 2,148.2 | 1,248.9 | 1.72× faster |
| fmin | 1,024 elements | 401.1 | 232.4 | 1.73× faster |
| bitwise and | 1,024 elements | 424.8 | 246.0 | 1.73× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,100.8 | 636.2 | 1.73× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,312.0 | 757.0 | 1.73× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,312.0 | 757.0 | 1.73× faster |
| integer operator.greater equal | 1,024 elements, int64 | 385.7 | 221.7 | 1.74× faster |
| operator.xor | 1,024 elements | 436.6 | 250.7 | 1.74× faster |
| exp | 3 elements | 207.7 | 119.2 | 1.74× faster |
| integer operator.less equal | 1,024 elements, int64 | 382.5 | 219.3 | 1.74× faster |
| integer operator.equal | 1,024 elements, int64 | 382.0 | 219.0 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,775.4 | 2,160.8 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 440.7 | 252.2 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,413.0 | 808.0 | 1.75× faster |
| sqrt out | 8 elements | 282.5 | 161.5 | 1.75× faster |
| not equal | 1,024 elements | 378.2 | 216.2 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,412.0 | 807.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,413.0 | 807.5 | 1.75× faster |
| where(condition): 1d | 8 elements | 282.6 | 161.5 | 1.75× faster |
| Output reuse: sign | 8 × 3, float64 | 282.8 | 161.6 | 1.75× faster |
| Output reuse: square | 8 × 3, float64 | 282.8 | 161.6 | 1.75× faster |
| Output reuse: logical not | 8 × 3, float64 | 282.8 | 161.6 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,119.5 | 1,211.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,766.0 | 1,009.0 | 1.75× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,060.0 | 605.5 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,413.0 | 807.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,413.0 | 807.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,413.0 | 807.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,413.0 | 807.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,413.0 | 807.0 | 1.75× faster |
| integer operator.greater | 1,024 elements, int64 | 384.0 | 219.2 | 1.75× faster |
| integer operator.subtract | 1,024 elements, int64 | 457.1 | 260.9 | 1.75× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,089.0 | 5,160.5 | 1.76× faster |
| concatenate | 1,024 elements | 586.6 | 331.9 | 1.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,321.0 | 1,312.0 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,321.0 | 1,312.0 | 1.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,321.0 | 1,312.0 | 1.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,321.0 | 1,312.0 | 1.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,321.0 | 1,312.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,321.0 | 1,312.0 | 1.77× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 555.5 | 313.0 | 1.77× faster |
| divide | 3 elements | 211.7 | 119.2 | 1.78× faster |
| rad2deg | 3 elements | 195.5 | 110.0 | 1.78× faster |
| bitwise xor | 1,024 elements | 434.2 | 244.2 | 1.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,615.0 | 908.0 | 1.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,261.0 | 707.0 | 1.78× faster |
| Output reuse: greater | 512 × 3, float64 | 540.3 | 302.9 | 1.78× faster |
| Arguments: astype dtype | 8 × 3, float64 | 252.3 | 141.4 | 1.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,261.0 | 706.5 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,523.0 | 1,413.0 | 1.79× faster |
| trunc | 1,024 elements | 346.6 | 194.0 | 1.79× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,261.5 | 706.0 | 1.79× faster |
| copy | 3 elements | 258.2 | 144.5 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,476.5 | 4,742.0 | 1.79× faster |
| integer not equal | 1,024 elements, int64 | 387.2 | 216.6 | 1.79× faster |
| Output reuse: vecdot | 8 × 3, float64 | 515.1 | 287.8 | 1.79× faster |
| Arguments: fromiter count | 8 Python integers | 524.8 | 292.9 | 1.79× faster |
| degrees | 3 elements | 196.6 | 109.5 | 1.80× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 363.3 | 202.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,632.0 | 2,018.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,632.0 | 2,018.0 | 1.80× faster |
| Output reuse: rint | 8 × 3, float64 | 272.7 | 151.5 | 1.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 545.4 | 303.0 | 1.80× faster |
| Output reuse: equal | 512 × 3, float64 | 545.4 | 303.0 | 1.80× faster |
| Output reuse: greater equal | 512 × 3, float64 | 545.3 | 302.9 | 1.80× faster |
| fmin.different | 1,024 elements | 372.9 | 207.1 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 5,039.3 | 2,797.4 | 1.80× faster |
| integer add | 3 elements, int64 | 213.3 | 118.2 | 1.80× faster |
| subtract | 1,024 elements | 401.4 | 221.7 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,926.0 | 1,614.5 | 1.81× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,926.0 | 1,614.0 | 1.81× faster |
| log2 | 3 elements | 211.7 | 116.7 | 1.81× faster |
| integer maximum | 1,024 elements, int64 | 389.4 | 214.5 | 1.82× faster |
| Output reuse: less | 512 × 3, float64 | 550.4 | 303.0 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,027.0 | 1,665.0 | 1.82× faster |
| fabs | 3 elements | 244.0 | 133.9 | 1.82× faster |
| signbit | 1,024 elements | 337.0 | 184.9 | 1.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,476.5 | 4,642.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,577.0 | 4,692.0 | 1.83× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 192.9 | 105.5 | 1.83× faster |
| sinh | 3 elements | 222.8 | 121.8 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 606.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 606.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 606.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,110.0 | 606.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,110.0 | 606.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,110.0 | 606.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,110.0 | 606.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,110.0 | 606.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,110.0 | 606.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,110.0 | 606.0 | 1.83× faster |
| true divide | 3 elements | 215.3 | 117.5 | 1.83× faster |
| Output reuse: sqrt | 8 × 3, float64 | 277.7 | 151.5 | 1.83× faster |
| Output reuse: exp | 8 × 3, float64 | 333.3 | 181.8 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,111.0 | 605.0 | 1.84× faster |
| Output reuse: log | 8 × 3, float64 | 343.4 | 186.8 | 1.84× faster |
| Arguments: take clip | 512 × 3, float64 | 1,636.0 | 888.7 | 1.84× faster |
| Output reuse: tan | 8 × 3, float64 | 353.4 | 191.9 | 1.84× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,977.0 | 1,615.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,977.0 | 1,614.5 | 1.84× faster |
| arcsinh | 3 elements | 220.8 | 119.7 | 1.84× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,421.0 | 1,312.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,421.5 | 1,312.0 | 1.85× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 656.0 | 1.85× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 656.0 | 1.85× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,211.0 | 656.0 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,422.0 | 1,312.0 | 1.85× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 615.6 | 333.3 | 1.85× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,342.2 | 726.6 | 1.85× faster |
| integer minimum | 1,024 elements, int64 | 427.7 | 230.9 | 1.85× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,311.0 | 707.0 | 1.85× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,312.0 | 707.0 | 1.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,312.0 | 707.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,623.0 | 1,413.0 | 1.86× faster |
| Output reuse: clip | 512 × 3, float64 | 1,575.5 | 848.3 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,311.5 | 706.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,312.0 | 706.0 | 1.86× faster |
| true divide | 1,024 elements | 423.0 | 227.6 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,725.0 | 1,463.0 | 1.86× faster |
| Output reuse: fmax | 512 × 3, float64 | 752.4 | 403.9 | 1.86× faster |
| divide | 1,024 elements | 417.7 | 224.2 | 1.86× faster |
| rint | 1,024 elements | 345.6 | 185.4 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 555.4 | 297.9 | 1.86× faster |
| Output reuse: ceil | 8 × 3, float64 | 282.7 | 151.5 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 282.7 | 151.5 | 1.87× faster |
| Output reuse: abs | 8 × 3, float64 | 282.8 | 151.5 | 1.87× faster |
| Output reuse: positive | 8 × 3, float64 | 282.8 | 151.5 | 1.87× faster |
| Output reuse: trunc | 8 × 3, float64 | 282.8 | 151.5 | 1.87× faster |
| Output reuse: floor | 8 × 3, float64 | 282.8 | 151.5 | 1.87× faster |
| Output reuse: isnan | 8 × 3, float64 | 282.8 | 151.5 | 1.87× faster |
| Output reuse: isfinite | 8 × 3, float64 | 282.8 | 151.5 | 1.87× faster |
| Output reuse: invert | 8 × 3, int64 | 282.8 | 151.5 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,678.0 | 4,642.0 | 1.87× faster |
| integer multiply | 3 elements, int64 | 216.7 | 115.6 | 1.87× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,513.0 | 807.0 | 1.87× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,514.0 | 807.5 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 757.4 | 403.9 | 1.88× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,513.5 | 807.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,027.5 | 1,614.0 | 1.88× faster |
| integer true divide | 1,024 elements, int64 | 1,006.9 | 536.3 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,742.0 | 2,523.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,743.0 | 2,523.0 | 1.88× faster |
| integer operator.not equal | 1,024 elements, int64 | 411.4 | 218.0 | 1.89× faster |
| Output reuse: log2 | 8 × 3, float64 | 343.4 | 181.8 | 1.89× faster |
| empty like | 3 elements | 181.4 | 96.0 | 1.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,716.0 | 908.0 | 1.89× faster |
| empty like | 1,024 elements | 211.2 | 111.7 | 1.89× faster |
| unique: return counts | 512 elements | 6,221.1 | 3,289.6 | 1.89× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 706.9 | 373.6 | 1.89× faster |
| Output reuse: expm1 | 8 × 3, float64 | 363.5 | 191.9 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 363.6 | 191.9 | 1.89× faster |
| Output reuse: arcsin | 8 × 3, float64 | 363.6 | 191.9 | 1.89× faster |
| Output reuse: negative | 8 × 3, float64 | 287.8 | 151.5 | 1.90× faster |
| Output reuse: isinf | 8 × 3, float64 | 287.8 | 151.5 | 1.90× faster |
| Arguments: empty like shape | 512 × 3, float64 | 383.8 | 202.0 | 1.90× faster |
| integer subtract | 3 elements, int64 | 217.8 | 114.5 | 1.90× faster |
| minimum | 1,024 elements | 404.9 | 212.7 | 1.90× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,826.6 | 958.7 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,119.0 | 1,110.0 | 1.91× faster |
| integer absolute | 3 elements, int64 | 200.3 | 104.8 | 1.91× faster |
| 2D vector component-wise division | pre-existing rows | 233.8 | 122.1 | 1.91× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 696.8 | 363.6 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,321.0 | 1,211.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,321.0 | 1,211.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,321.0 | 1,211.0 | 1.92× faster |
| fromiter | 3 elements | 375.1 | 195.3 | 1.92× faster |
| random.uniform | 1,024 elements | 4,479.4 | 2,330.3 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,523.0 | 1,312.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,523.0 | 1,312.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,523.0 | 1,312.0 | 1.92× faster |
| Arguments: transpose axes | 8 × 3, float64 | 388.6 | 202.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,523.0 | 1,311.0 | 1.92× faster |
| Array method: astype | 3 elements | 199.8 | 103.7 | 1.93× faster |
| log10 | 3 elements | 211.2 | 109.6 | 1.93× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,320.0 | 6,912.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,724.5 | 1,413.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,724.0 | 1,412.0 | 1.93× faster |
| operator.divmod | 3 elements | 509.9 | 264.1 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,825.0 | 1,463.0 | 1.93× faster |
| Array method: copy | 3 elements | 166.4 | 86.1 | 1.93× faster |
| Output reuse: not equal | 512 × 3, float64 | 585.7 | 303.0 | 1.93× faster |
| logical xor | 3 elements | 216.8 | 112.1 | 1.93× faster |
| add | 1,024 elements | 395.8 | 203.6 | 1.94× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 706.9 | 363.6 | 1.94× faster |
| Output reuse: cos | 8 × 3, float64 | 353.5 | 181.8 | 1.94× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,999.0 | 5,651.0 | 1.95× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,812.3 | 10,151.2 | 1.95× faster |
| floor divide | 3 elements | 223.1 | 114.2 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 898.8 | 459.5 | 1.96× faster |
| logical or | 1,024 elements | 667.7 | 341.0 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 474.7 | 242.4 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,009.2 | 514.7 | 1.96× faster |
| concatenate | 3 elements | 323.3 | 164.7 | 1.96× faster |
| log | 3 elements | 205.6 | 104.6 | 1.97× faster |
| square | 1,024 elements | 395.6 | 201.1 | 1.97× faster |
| Array method: astype | 1,024 elements | 416.4 | 211.4 | 1.97× faster |
| integer divide | 1,024 elements, int64 | 1,057.6 | 536.7 | 1.97× faster |
| integer divmod | 3 elements, int64 | 492.3 | 249.6 | 1.97× faster |
| exp | 1,024 elements | 3,013.2 | 1,527.3 | 1.97× faster |
| Arguments: transpose axes | 512 × 3, float64 | 398.6 | 202.0 | 1.97× faster |
| log1p | 1,024 elements | 4,297.9 | 2,176.5 | 1.97× faster |
| log1p | 3 elements | 220.3 | 111.2 | 1.98× faster |
| abs | 1,024 elements | 326.9 | 164.5 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,342.1 | 3,191.3 | 1.99× faster |
| logical and | 1,024 elements | 685.5 | 344.6 | 1.99× faster |
| arctan | 3 elements | 207.1 | 104.1 | 1.99× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,113.0 | 9,082.0 | 1.99× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 606.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,211.0 | 606.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,211.0 | 606.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,211.0 | 606.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,211.0 | 606.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,211.0 | 606.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,211.0 | 606.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 373.4 | 186.8 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,623.0 | 1,312.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,623.0 | 1,312.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 525.1 | 262.6 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 6,660.0 | 3,330.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,413.0 | 706.5 | 2.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,413.0 | 706.5 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,220.0 | 1,110.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,220.0 | 1,110.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,018.0 | 1,009.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,624.0 | 1,312.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,422.0 | 1,211.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,422.0 | 1,211.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 363.6 | 181.8 | 2.00× faster |
| Output reuse: log10 | 8 × 3, float64 | 383.8 | 191.9 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 404.0 | 202.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 303.0 | 151.5 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,623.5 | 1,311.5 | 2.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 373.7 | 186.8 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,816.5 | 908.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,615.0 | 807.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,624.0 | 1,311.0 | 2.00× faster |
| copy | 1,024 elements | 412.8 | 205.6 | 2.01× faster |
| Array method: max | 1,024 elements | 413.5 | 205.8 | 2.01× faster |
| logical or | 3 elements | 219.5 | 109.2 | 2.01× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 852.8 | 424.2 | 2.01× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 318.9 | 158.2 | 2.02× faster |
| integer power | 3 elements, int64 | 215.9 | 107.1 | 2.02× faster |
| expm1 | 1,024 elements | 3,416.3 | 1,693.5 | 2.02× faster |
| Array method: min | 1,024 elements | 415.0 | 205.6 | 2.02× faster |
| Output reuse: exp | 512 × 3, float64 | 4,423.4 | 2,186.4 | 2.02× faster |
| negative | 1,024 elements | 340.5 | 167.9 | 2.03× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 6,559.0 | 3,230.0 | 2.03× faster |
| integer pow | 3 elements, int64 | 217.9 | 107.3 | 2.03× faster |
| integer negative | 1,024 elements, int64 | 375.0 | 184.6 | 2.03× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,674.0 | 1,312.0 | 2.04× faster |
| integer minimum | 3 elements, int64 | 207.1 | 101.6 | 2.04× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 514.7 | 252.5 | 2.04× faster |
| Arguments: astype dtype | 512 × 3, float64 | 514.7 | 252.5 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,435.4 | 1,685.3 | 2.04× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,439.0 | 7,568.0 | 2.04× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,999.5 | 979.6 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,486.0 | 4,642.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,270.0 | 1,110.0 | 2.05× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 434.3 | 212.1 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,007.9 | 5,853.0 | 2.05× faster |
| absolute | 1,024 elements | 341.2 | 166.2 | 2.05× faster |
| size | 3 elements | 170.3 | 82.9 | 2.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,797.0 | 5,247.0 | 2.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,431.0 | 1,665.0 | 2.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,330.0 | 1,615.0 | 2.06× faster |
| left shift | 3 elements | 239.8 | 116.2 | 2.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,586.0 | 4,642.0 | 2.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,256.0 | 3,027.0 | 2.07× faster |
| maximum | 3 elements | 209.4 | 101.1 | 2.07× faster |
| bitwise xor | 3 elements | 212.2 | 102.3 | 2.07× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 817.5 | 393.8 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,724.0 | 1,312.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,724.0 | 1,312.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,724.0 | 1,312.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,724.0 | 1,312.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,724.0 | 1,312.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,724.0 | 1,312.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,724.0 | 1,312.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,724.0 | 1,312.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,724.5 | 1,312.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,725.0 | 1,312.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,725.0 | 1,312.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,725.0 | 1,312.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,725.0 | 1,312.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,725.0 | 1,312.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,725.0 | 1,312.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,725.0 | 1,312.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,725.0 | 1,311.5 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,725.0 | 1,311.0 | 2.08× faster |
| Output reuse: power | 512 × 3, float64 | 8,740.6 | 4,201.1 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,624.0 | 1,261.0 | 2.08× faster |
| mod | 3 elements | 250.6 | 120.4 | 2.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,049.5 | 2,423.8 | 2.08× faster |
| hypot | 3 elements | 221.0 | 106.0 | 2.08× faster |
| bitwise and | 3 elements | 214.8 | 103.0 | 2.09× faster |
| Output reuse: remainder | 8 × 3, float64 | 484.7 | 232.3 | 2.09× faster |
| integer floor divide | 3 elements, int64 | 204.1 | 97.6 | 2.09× faster |
| bitwise or | 3 elements | 235.8 | 112.7 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,321.0 | 1,109.0 | 2.09× faster |
| sign | 1,024 elements | 684.7 | 327.0 | 2.09× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,135.3 | 540.9 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,119.0 | 1,009.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,119.0 | 1,009.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,119.0 | 1,009.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,119.0 | 1,009.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,119.0 | 1,009.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,119.0 | 1,009.0 | 2.10× faster |
| integer operator.add | 3 elements, int64 | 241.6 | 115.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,120.0 | 1,009.0 | 2.10× faster |
| floor | 1,024 elements | 338.6 | 160.9 | 2.10× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.0 | 191.9 | 2.11× faster |
| integer maximum | 3 elements, int64 | 205.9 | 97.8 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,036.0 | 1,917.0 | 2.11× faster |
| ceil | 1,024 elements | 337.9 | 160.2 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,917.0 | 908.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,917.0 | 908.0 | 2.11× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,775.0 | 1,312.0 | 2.12× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,816.0 | 858.0 | 2.12× faster |
| column stack | 1,024 elements | 1,448.5 | 683.1 | 2.12× faster |
| logical and | 3 elements | 220.2 | 103.8 | 2.12× faster |
| right shift | 1,024 elements | 489.9 | 230.8 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,715.0 | 807.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,715.5 | 807.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,716.0 | 807.0 | 2.13× faster |
| arctan2 | 3 elements | 251.4 | 118.0 | 2.13× faster |
| Arguments: full like shape | 512 × 3, float64 | 969.5 | 454.4 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,371.5 | 1,110.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,284.0 | 4,339.0 | 2.14× faster |
| integer operator.multiply | 3 elements, int64 | 242.2 | 113.1 | 2.14× faster |
| logical not | 1,024 elements | 607.1 | 283.3 | 2.14× faster |
| where(condition): 2d | 8 × 2 | 454.2 | 211.9 | 2.14× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,342.3 | 626.1 | 2.14× faster |
| tan | 3 elements | 198.1 | 92.3 | 2.15× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,574.8 | 2,130.8 | 2.15× faster |
| integer operator.negative | 1,024 elements, int64 | 362.0 | 168.6 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,170.0 | 1,010.0 | 2.15× faster |
| invert | 3 elements | 182.9 | 85.1 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 8,679.0 | 4,036.5 | 2.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,170.0 | 1,009.0 | 2.15× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,170.0 | 1,009.0 | 2.15× faster |
| maximum | 1,024 elements | 433.6 | 201.5 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,826.0 | 1,312.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,826.0 | 1,312.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,826.0 | 1,312.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,826.0 | 1,312.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,826.0 | 1,312.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,825.0 | 1,311.0 | 2.15× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 413.8 | 191.8 | 2.16× faster |
| Output reuse: fmax | 8 × 3, float64 | 414.0 | 191.8 | 2.16× faster |
| 3D vector component-wise division | pre-existing rows | 235.8 | 109.2 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,724.0 | 1,261.0 | 2.16× faster |
| cos | 3 elements | 202.3 | 93.6 | 2.16× faster |
| Output reuse: log | 512 × 3, float64 | 4,574.8 | 2,115.7 | 2.16× faster |
| minimum | 3 elements | 219.4 | 101.4 | 2.16× faster |
| isinf | 3 elements | 205.6 | 95.0 | 2.16× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,624.0 | 1,211.0 | 2.17× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,312.0 | 605.5 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,623.0 | 1,210.5 | 2.17× faster |
| frombuffer.writable | 1,024 elements | 161.2 | 74.3 | 2.17× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,160.4 | 534.8 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,981.0 | 4,137.5 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,981.0 | 4,137.0 | 2.17× faster |
| integer positive | 3 elements, int64 | 191.1 | 88.0 | 2.17× faster |
| signbit | 3 elements | 240.5 | 110.6 | 2.17× faster |
| frombuffer.writable | 3 elements | 160.7 | 73.8 | 2.18× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,077.5 | 1,413.0 | 2.18× faster |
| copysign | 1,024 elements | 662.4 | 304.1 | 2.18× faster |
| integer greater | 3 elements, int64 | 219.6 | 100.8 | 2.18× faster |
| arccos | 3 elements | 200.5 | 91.9 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,422.0 | 1,110.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,422.0 | 1,110.0 | 2.18× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,323.0 | 605.9 | 2.18× faster |
| less | 3 elements | 214.6 | 98.2 | 2.19× faster |
| integer operator.subtract | 3 elements, int64 | 245.6 | 112.3 | 2.19× faster |
| isscalar | 3 elements | 482.0 | 220.3 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,385.0 | 4,289.0 | 2.19× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,766.0 | 807.0 | 2.19× faster |
| integer add | 1,024 elements, int64 | 428.8 | 195.8 | 2.19× faster |
| size | 1,024 elements | 173.8 | 79.3 | 2.19× faster |
| nonzero | 3 elements | 356.7 | 162.7 | 2.19× faster |
| integer remainder | 3 elements, int64 | 211.3 | 96.2 | 2.20× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,756.0 | 5,348.0 | 2.20× faster |
| integer less | 3 elements, int64 | 222.4 | 101.1 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,220.0 | 1,009.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,220.0 | 1,009.0 | 2.20× faster |
| bool | scalar 1,024 | 163.7 | 74.3 | 2.20× faster |
| expm1 | 3 elements | 233.9 | 106.1 | 2.20× faster |
| square | 3 elements | 245.0 | 111.1 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,366.0 | 8,325.0 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 7,014.0 | 3,179.0 | 2.21× faster |
| Output reuse: cos | 512 × 3, float64 | 4,791.9 | 2,171.3 | 2.21× faster |
| operator.floordiv | 3 elements | 229.2 | 103.7 | 2.21× faster |
| sign | 3 elements | 198.7 | 89.9 | 2.21× faster |
| operator.right shift | 1,024 elements | 508.7 | 229.9 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,128.0 | 1,413.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,129.0 | 1,413.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,129.0 | 1,413.0 | 2.21× faster |
| integer equal | 3 elements, int64 | 220.4 | 99.5 | 2.22× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 413.8 | 186.8 | 2.22× faster |
| interp.periodic | 1,024 elements | 21,286.6 | 9,604.3 | 2.22× faster |
| integer greater equal | 3 elements, int64 | 222.8 | 100.4 | 2.22× faster |
| Output reuse: add | 8 × 3, float64 | 403.9 | 181.8 | 2.22× faster |
| Output reuse: copysign | 8 × 3, float64 | 404.0 | 181.8 | 2.22× faster |
| isnan | 3 elements | 211.2 | 95.0 | 2.22× faster |
| integer absolute | 1,024 elements, int64 | 376.9 | 169.5 | 2.22× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 898.8 | 403.9 | 2.23× faster |
| integer not equal | 3 elements, int64 | 222.1 | 99.7 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,926.0 | 1,312.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,926.0 | 1,312.0 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,926.0 | 1,312.0 | 2.23× faster |
| integer positive | 1,024 elements, int64 | 377.8 | 169.1 | 2.23× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,917.0 | 858.0 | 2.23× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 858.0 | 2.23× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,917.0 | 858.0 | 2.23× faster |
| integer operator.power | 3 elements, int64 | 236.2 | 105.7 | 2.23× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 857.5 | 2.24× faster |
| isfinite | 3 elements | 212.7 | 95.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,825.0 | 1,261.5 | 2.24× faster |
| bitwise not | 3 elements | 195.0 | 87.0 | 2.24× faster |
| operator.right shift | 3 elements | 228.6 | 101.9 | 2.24× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,816.5 | 808.0 | 2.25× faster |
| positive | 3 elements | 196.6 | 87.4 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,632.0 | 1,614.5 | 2.25× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,544.9 | 1,131.1 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,725.0 | 1,211.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,725.0 | 1,211.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,725.0 | 1,211.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,633.0 | 1,614.5 | 2.25× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,357.0 | 2,825.0 | 2.25× faster |
| bitwise invert | 3 elements | 196.0 | 87.1 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,816.0 | 807.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,816.0 | 807.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,816.0 | 807.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,816.0 | 807.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,816.0 | 807.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,817.0 | 807.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,817.0 | 807.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,817.0 | 807.0 | 2.25× faster |
| sqrt | 3 elements | 184.9 | 82.1 | 2.25× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,141.2 | 504.9 | 2.26× faster |
| fmin.different | 3 elements | 227.3 | 100.5 | 2.26× faster |
| atleast 1d | 3 elements | 177.3 | 78.3 | 2.26× faster |
| atleast 1d | 1,024 elements | 177.3 | 78.3 | 2.26× faster |
| arcsin | 3 elements | 246.6 | 108.6 | 2.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,523.0 | 1,110.0 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,523.0 | 1,110.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,523.0 | 1,110.0 | 2.27× faster |
| equal | 3 elements | 217.4 | 95.5 | 2.28× faster |
| Output reuse: divide | 8 × 3, float64 | 414.0 | 181.8 | 2.28× faster |
| integer operator.less | 3 elements, int64 | 226.1 | 99.2 | 2.28× faster |
| Arguments: reshape copy | 512 × 3, float64 | 898.8 | 393.9 | 2.28× faster |
| greater | 3 elements | 218.4 | 95.7 | 2.28× faster |
| result type | 3 elements | 143.6 | 62.9 | 2.28× faster |
| less equal | 3 elements | 221.3 | 96.9 | 2.28× faster |
| isscalar | 1,024 elements | 488.0 | 213.2 | 2.29× faster |
| Arguments: tobytes order | 512 × 3, float64 | 717.0 | 313.1 | 2.29× faster |
| Output reuse: power | 8 × 3, float64 | 555.4 | 242.4 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,775.0 | 1,211.0 | 2.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,968.0 | 858.0 | 2.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,968.0 | 858.0 | 2.29× faster |
| right shift | 3 elements | 240.5 | 104.7 | 2.30× faster |
| integer abs | 1,024 elements, int64 | 389.6 | 169.6 | 2.30× faster |
| integer negative | 3 elements, int64 | 216.2 | 94.1 | 2.30× faster |
| Output reuse: hypot | 8 × 3, float64 | 464.6 | 202.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,321.0 | 1,009.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,321.0 | 1,009.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,321.0 | 1,009.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,321.0 | 1,009.0 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,321.0 | 1,009.0 | 2.30× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,953.0 | 7,366.5 | 2.30× faster |
| greater equal | 3 elements | 223.0 | 96.8 | 2.30× faster |
| integer abs | 3 elements, int64 | 197.3 | 85.6 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,027.0 | 1,312.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,027.5 | 1,312.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,027.5 | 1,311.5 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,027.0 | 1,311.0 | 2.31× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,867.0 | 807.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,867.0 | 807.0 | 2.31× faster |
| integer operator.bitwise and | 3 elements, int64 | 242.6 | 104.7 | 2.32× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,573.0 | 1,110.0 | 2.32× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,573.0 | 1,110.0 | 2.32× faster |
| integer operator.bitwise or | 3 elements, int64 | 242.7 | 104.6 | 2.32× faster |
| integer operator.add | 1,024 elements, int64 | 452.6 | 195.0 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,839.0 | 4,238.0 | 2.32× faster |
| operator.xor | 3 elements | 238.7 | 102.8 | 2.32× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,284.0 | 3,986.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,413.0 | 606.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,651.0 | 2,422.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,238.0 | 1,816.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,119.0 | 908.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,119.0 | 908.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,533.4 | 4,080.0 | 2.34× faster |
| integer floor divide | 1,024 elements, int64 | 1,115.0 | 475.3 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,078.0 | 1,312.0 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,527.0 | 3,632.0 | 2.35× faster |
| result type | 1,024 elements | 148.5 | 63.2 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,371.0 | 1,009.0 | 2.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 4,743.0 | 2,018.0 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,779.0 | 3,734.0 | 2.35× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,018.0 | 858.0 | 2.35× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.0 | 171.7 | 2.35× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,019.0 | 858.0 | 2.35× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,018.0 | 857.5 | 2.35× faster |
| Output reuse: subtract | 8 × 3, float64 | 403.9 | 171.6 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,329.5 | 1,413.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,330.0 | 1,413.0 | 2.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,284.0 | 3,936.0 | 2.36× faster |
| arccos | 1,024 elements | 3,841.3 | 1,628.2 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,623.0 | 1,110.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,623.0 | 1,110.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,623.0 | 1,110.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,623.0 | 1,110.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,623.5 | 1,110.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,624.0 | 1,110.0 | 2.36× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,564.5 | 2,353.0 | 2.36× faster |
| vstack | 1,024 elements | 1,632.9 | 690.1 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 4,541.0 | 1,918.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,917.0 | 808.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 808.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,917.0 | 808.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,917.0 | 808.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,917.0 | 808.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,917.0 | 808.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,917.5 | 808.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,917.5 | 808.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,917.5 | 808.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,917.5 | 808.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,918.0 | 808.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,917.0 | 807.5 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,917.0 | 807.5 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,917.0 | 807.5 | 2.37× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,917.5 | 807.5 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,918.0 | 807.5 | 2.38× faster |
| copysign | 3 elements | 230.4 | 97.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,917.0 | 807.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 807.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,917.0 | 807.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 807.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,917.0 | 807.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,917.0 | 807.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,917.0 | 807.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,917.0 | 807.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,917.0 | 807.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,917.0 | 807.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 807.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,917.0 | 807.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,917.0 | 807.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 807.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,917.0 | 807.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,917.0 | 807.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,917.0 | 807.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 807.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,917.0 | 807.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,917.0 | 807.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 807.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,917.0 | 807.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 807.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 807.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,917.0 | 807.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 807.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,917.5 | 807.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,917.5 | 807.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,917.5 | 807.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,917.5 | 807.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,917.5 | 807.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,917.5 | 807.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,917.5 | 807.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,917.5 | 807.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,917.5 | 807.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,918.0 | 807.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,918.0 | 807.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,918.0 | 807.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,918.0 | 807.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,918.0 | 807.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,918.0 | 807.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,918.0 | 807.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,918.0 | 807.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,918.0 | 807.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,918.0 | 807.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,880.0 | 3,734.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,880.0 | 3,734.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,839.0 | 4,137.0 | 2.38× faster |
| logical not | 3 elements | 197.4 | 83.0 | 2.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,105.0 | 464.2 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,128.0 | 1,312.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,128.0 | 1,311.5 | 2.39× faster |
| integer operator.less equal | 3 elements, int64 | 241.4 | 101.2 | 2.39× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,128.0 | 1,311.0 | 2.39× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 10,597.0 | 4,440.0 | 2.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,651.0 | 6,963.0 | 2.39× faster |
| negative | 3 elements | 197.5 | 82.4 | 2.40× faster |
| integer operator.equal | 3 elements, int64 | 244.0 | 101.8 | 2.40× faster |
| integer operator.not equal | 3 elements, int64 | 243.3 | 101.5 | 2.40× faster |
| 2D vector absolute value | pre-existing rows | 199.6 | 83.2 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,422.0 | 1,009.5 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,422.0 | 1,009.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,422.0 | 1,009.0 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,422.0 | 1,009.0 | 2.40× faster |
| pow | 3 elements | 233.2 | 97.1 | 2.40× faster |
| absolute | 3 elements | 196.7 | 81.7 | 2.41× faster |
| integer operator.greater equal | 3 elements, int64 | 244.0 | 101.3 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,486.0 | 3,935.5 | 2.41× faster |
| Output reuse: maximum | 8 × 3, float64 | 414.0 | 171.7 | 2.41× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,337.9 | 969.5 | 2.41× faster |
| integer operator.greater | 3 elements, int64 | 243.1 | 100.8 | 2.41× faster |
| Output reuse: minimum | 8 × 3, float64 | 414.1 | 171.7 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,527.0 | 3,532.0 | 2.41× faster |
| power | 3 elements | 233.0 | 96.5 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 6,357.0 | 2,624.0 | 2.42× faster |
| sin | 3 elements | 218.5 | 90.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,431.0 | 1,413.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,431.1 | 1,413.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,431.0 | 1,412.5 | 2.43× faster |
| atleast 2d | 3 elements | 329.4 | 135.4 | 2.43× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,968.0 | 808.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,968.0 | 808.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,968.0 | 807.5 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,968.0 | 807.5 | 2.44× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,967.5 | 807.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,968.0 | 807.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,968.0 | 807.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,880.0 | 3,633.0 | 2.44× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,331.0 | 1,362.0 | 2.45× faster |
| Output reuse: copysign | 512 × 3, float64 | 939.2 | 383.8 | 2.45× faster |
| count nonzero | 3 elements | 202.1 | 82.4 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,724.0 | 1,110.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,724.0 | 1,110.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,724.0 | 1,110.0 | 2.45× faster |
| pow | 1,024 elements | 6,162.6 | 2,510.2 | 2.46× faster |
| atleast 2d | 1,024 elements | 334.0 | 135.9 | 2.46× faster |
| hypot | 1,024 elements | 4,184.4 | 1,701.7 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,229.0 | 1,312.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,229.0 | 1,312.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,229.0 | 1,312.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,229.0 | 1,312.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,229.0 | 1,312.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,229.0 | 1,312.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,229.0 | 1,312.0 | 2.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,229.0 | 1,312.0 | 2.46× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,688.0 | 3,936.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,229.0 | 1,311.5 | 2.46× faster |
| 3D vector absolute value | pre-existing rows | 206.2 | 83.7 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,586.0 | 3,885.0 | 2.47× faster |
| invert | 1,024 elements | 389.8 | 157.8 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,477.0 | 3,431.0 | 2.47× faster |
| ceil | 3 elements | 198.9 | 80.5 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,238.0 | 1,715.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,238.0 | 1,715.0 | 2.47× faster |
| bitwise not | 1,024 elements | 394.6 | 159.6 | 2.47× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,980.5 | 3,632.0 | 2.47× faster |
| integer operator.positive | 3 elements, int64 | 218.1 | 88.2 | 2.47× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,742.5 | 1,917.5 | 2.47× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 4,742.0 | 1,917.0 | 2.47× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,743.0 | 1,917.0 | 2.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,738.0 | 3,935.0 | 2.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,623.5 | 1,060.0 | 2.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,623.0 | 1,059.5 | 2.48× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,128.0 | 1,261.0 | 2.48× faster |
| arange | 3 elements | 239.6 | 96.5 | 2.48× faster |
| floor | 3 elements | 198.0 | 79.7 | 2.48× faster |
| bitwise invert | 1,024 elements | 395.1 | 159.0 | 2.48× faster |
| left shift | 1,024 elements | 488.9 | 196.2 | 2.49× faster |
| integer operator.positive | 1,024 elements, int64 | 416.3 | 167.0 | 2.49× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,018.0 | 808.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,018.0 | 808.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,018.0 | 808.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,018.0 | 808.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,018.0 | 808.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,018.0 | 807.5 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,523.0 | 1,009.5 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 4,541.5 | 1,817.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,027.0 | 1,211.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,027.0 | 1,211.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,081.0 | 3,632.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,523.0 | 1,009.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,018.0 | 807.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,018.0 | 807.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,018.0 | 807.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,018.0 | 807.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,018.0 | 807.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,018.0 | 807.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,018.0 | 807.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,018.0 | 807.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,018.0 | 807.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,018.0 | 807.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,018.0 | 807.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,018.0 | 807.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,018.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,018.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,018.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,018.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,018.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,018.0 | 807.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,018.0 | 807.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,018.0 | 807.0 | 2.50× faster |
| integer operator.invert | 3 elements, int64 | 221.1 | 88.2 | 2.51× faster |
| around.decimals | 3 elements | 1,419.7 | 565.3 | 2.51× faster |
| add | 3 elements | 215.6 | 85.8 | 2.51× faster |
| integer operator.negative | 3 elements, int64 | 217.9 | 86.7 | 2.51× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,384.0 | 3,733.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,627.5 | 3,431.0 | 2.51× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 6,358.0 | 2,523.0 | 2.52× faster |
| integer operator.absolute | 1,024 elements, int64 | 417.1 | 165.5 | 2.52× faster |
| Array method: max | 3 elements | 327.2 | 129.7 | 2.52× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,402.9 | 555.4 | 2.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,688.0 | 3,835.0 | 2.53× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 969.5 | 383.7 | 2.53× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 4,844.0 | 1,917.0 | 2.53× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,434.0 | 3,733.0 | 2.53× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,917.0 | 757.0 | 2.53× faster |
| squeeze | 1 × 16 × 64 | 238.5 | 94.0 | 2.54× faster |
| transpose | 1 × 3 | 274.3 | 108.1 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,330.0 | 1,312.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,330.0 | 1,312.0 | 2.54× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 266.7 | 104.9 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,825.0 | 1,110.0 | 2.55× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,825.0 | 1,110.0 | 2.55× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.2 | 444.0 | 2.55× faster |
| operator.divmod | 1,024 elements | 1,646.1 | 645.3 | 2.55× faster |
| Arguments: ones like shape | 512 × 3, float64 | 979.6 | 383.7 | 2.55× faster |
| 2D vector unary plus | pre-existing rows | 220.3 | 86.1 | 2.56× faster |
| log2 | 1,024 elements | 3,246.1 | 1,267.6 | 2.56× faster |
| Output reuse: not equal | 8 × 3, float64 | 414.0 | 161.6 | 2.56× faster |
| Output reuse: less | 8 × 3, float64 | 414.0 | 161.6 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,068.0 | 807.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,068.0 | 807.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,068.5 | 807.0 | 2.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,091.0 | 3,936.0 | 2.56× faster |
| integer operator.invert | 1,024 elements, int64 | 416.7 | 162.4 | 2.57× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,282.3 | 888.7 | 2.57× faster |
| integer operator.absolute | 3 elements, int64 | 218.9 | 85.2 | 2.57× faster |
| operator.floordiv | 1,024 elements | 1,078.5 | 419.7 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,449.0 | 2,119.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,817.0 | 706.0 | 2.57× faster |
| shape | 3 elements | 158.6 | 61.6 | 2.57× faster |
| round.decimals | 3 elements | 1,417.7 | 549.7 | 2.58× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 4,945.0 | 1,917.0 | 2.58× faster |
| intp | scalar 1,024 | 187.9 | 72.8 | 2.58× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,692.5 | 1,817.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,128.0 | 1,211.0 | 2.58× faster |
| 3D vector unary plus | pre-existing rows | 223.0 | 86.2 | 2.59× faster |
| array equiv | 1,024 elements | 1,290.3 | 498.7 | 2.59× faster |
| where(condition): 2d | 512 × 2 | 3,577.5 | 1,382.6 | 2.59× faster |
| arctan2 | 1,024 elements | 6,993.3 | 2,701.7 | 2.59× faster |
| multiply | 3 elements | 214.6 | 82.9 | 2.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,192.0 | 3,936.0 | 2.59× faster |
| integer divmod | 1,024 elements, int64 | 1,716.7 | 662.9 | 2.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,192.0 | 3,935.0 | 2.59× faster |
| Arguments: reshape copy | 8 × 3, float64 | 706.5 | 272.7 | 2.59× faster |
| Output reuse: left shift | 512 × 3, int64 | 706.9 | 272.6 | 2.59× faster |
| column stack | 3 elements | 979.1 | 377.4 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,688.0 | 3,733.5 | 2.59× faster |
| Array method: prod | 3 elements | 407.7 | 157.1 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,624.0 | 1,010.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,623.0 | 1,009.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,623.0 | 1,009.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,624.0 | 1,009.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,624.0 | 1,009.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,624.0 | 1,009.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,624.0 | 1,009.0 | 2.60× faster |
| diag | 32 elements | 833.1 | 320.3 | 2.60× faster |
| searchsorted | 1,024 elements | 8,349.8 | 3,206.7 | 2.60× faster |
| Arguments: unique equal nan | 512 elements | 6,049.3 | 2,322.7 | 2.60× faster |
| 2D vector addition | pre-existing rows | 229.8 | 88.0 | 2.61× faster |
| bool | scalar 3 | 165.2 | 63.2 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,430.0 | 1,312.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,430.0 | 1,312.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,431.0 | 1,312.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,431.0 | 1,312.0 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,431.0 | 1,312.0 | 2.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,431.1 | 1,312.0 | 2.62× faster |
| log | 1,024 elements | 3,107.6 | 1,187.8 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 5,074.7 | 1,939.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,549.5 | 2,119.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,100.0 | 4,238.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,100.5 | 4,238.0 | 2.62× faster |
| integer mod | 3 elements, int64 | 239.7 | 91.5 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,119.0 | 808.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,119.0 | 808.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,238.0 | 1,615.0 | 2.62× faster |
| Output reuse: equal | 8 × 3, float64 | 424.2 | 161.6 | 2.62× faster |
| unravel index | 3 elements | 449.7 | 171.3 | 2.63× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,352.4 | 515.1 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,119.0 | 807.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,119.0 | 807.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,119.0 | 807.0 | 2.63× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,068.8 | 787.2 | 2.63× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 666.1 | 252.5 | 2.64× faster |
| integer less equal | 3 elements, int64 | 243.6 | 92.3 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,990.0 | 3,784.0 | 2.64× faster |
| reshape | 1,024 elements | 466.8 | 176.8 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,393.0 | 3,935.0 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,393.0 | 3,935.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,734.0 | 1,412.5 | 2.64× faster |
| intp | scalar 3 | 192.5 | 72.7 | 2.65× faster |
| operator.left shift | 1,024 elements | 525.7 | 198.4 | 2.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,604.6 | 605.5 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,696.0 | 4,036.0 | 2.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,696.0 | 4,036.0 | 2.65× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,070.5 | 403.9 | 2.65× faster |
| around.decimals | 1,024 elements | 1,927.4 | 727.0 | 2.65× faster |
| Array method: min | 3 elements | 337.8 | 127.3 | 2.65× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,740.8 | 655.9 | 2.65× faster |
| round.decimals | 1,024 elements | 1,898.6 | 713.4 | 2.66× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,229.0 | 1,211.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,229.0 | 1,211.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,229.5 | 1,211.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,230.0 | 1,211.0 | 2.67× faster |
| array equal | 1,024 elements | 1,089.3 | 407.7 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,394.0 | 3,885.0 | 2.68× faster |
| 3D vector addition | pre-existing rows | 237.9 | 88.9 | 2.68× faster |
| Output reuse: logical not | 512 × 3, float64 | 838.2 | 313.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,784.0 | 1,412.0 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,100.0 | 4,137.0 | 2.68× faster |
| subtract | 3 elements | 221.4 | 82.3 | 2.69× faster |
| sort | 3 elements, non-monotonic | 488.0 | 181.4 | 2.69× faster |
| Output reuse: right shift | 512 × 3, int64 | 706.9 | 262.6 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,596.0 | 3,936.0 | 2.69× faster |
| sin out | 512 elements | 1,957.7 | 726.6 | 2.69× faster |
| frombuffer | 1,024 elements | 189.5 | 70.2 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,724.0 | 1,009.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,724.0 | 1,009.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,724.0 | 1,009.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,724.0 | 1,009.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,724.0 | 1,009.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,724.0 | 1,009.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,449.0 | 2,018.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,725.0 | 1,009.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,725.0 | 1,009.0 | 2.70× faster |
| 3D vector negation | pre-existing rows | 222.1 | 82.2 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,646.0 | 3,935.0 | 2.71× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 464.6 | 171.6 | 2.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,559.0 | 2,422.0 | 2.71× faster |
| full | 1,024 elements | 622.9 | 229.9 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,917.5 | 707.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 706.5 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,917.0 | 706.5 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,917.0 | 706.5 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,917.0 | 706.5 | 2.71× faster |
| frombuffer | 3 elements | 190.5 | 70.2 | 2.71× faster |
| sinh | 1,024 elements | 5,722.2 | 2,108.3 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,917.0 | 706.0 | 2.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 706.0 | 2.72× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,917.0 | 706.0 | 2.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,917.0 | 706.0 | 2.72× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,917.5 | 706.0 | 2.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,644.9 | 605.5 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,697.0 | 3,936.0 | 2.72× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,069.6 | 393.5 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,696.0 | 3,935.0 | 2.72× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,403.5 | 883.7 | 2.72× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,412.4 | 3,090.2 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,999.0 | 4,037.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,499.0 | 2,018.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,027.0 | 1,110.0 | 2.73× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,027.0 | 1,110.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,027.0 | 1,110.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,028.0 | 1,110.0 | 2.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,623.0 | 959.0 | 2.74× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,624.0 | 958.5 | 2.74× faster |
| Output reuse: positive | 512 × 3, float64 | 747.3 | 272.6 | 2.74× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,330.0 | 1,211.0 | 2.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,430.0 | 5,247.0 | 2.75× faster |
| diagonal | 32 × 32 | 477.4 | 173.3 | 2.75× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,853.0 | 2,119.0 | 2.76× faster |
| 2D vector negation | pre-existing rows | 223.2 | 80.7 | 2.77× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,633.0 | 1,312.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,077.5 | 1,110.0 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,646.0 | 3,834.0 | 2.78× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,479.1 | 1,252.3 | 2.78× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,503.0 | 4,137.0 | 2.78× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,967.5 | 707.0 | 2.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,393.5 | 3,733.5 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,696.0 | 3,835.0 | 2.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,206.0 | 2,220.0 | 2.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,206.0 | 2,220.0 | 2.80× faster |
| Arguments: take clip | 8 × 3, float64 | 706.5 | 252.5 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,825.0 | 1,009.0 | 2.80× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,128.0 | 1,110.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,128.0 | 1,110.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,128.0 | 1,110.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,128.0 | 1,110.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,128.0 | 1,110.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,128.0 | 1,110.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,128.0 | 1,110.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,128.0 | 1,110.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,128.0 | 1,110.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,128.0 | 1,110.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,128.0 | 1,110.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,128.0 | 1,110.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,256.5 | 2,220.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,257.0 | 2,220.0 | 2.82× faster |
| fliplr | 3 elements | 238.5 | 84.4 | 2.83× faster |
| integer operator.remainder | 3 elements, int64 | 263.4 | 93.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,431.0 | 1,211.0 | 2.83× faster |
| 2D vector component-wise multiplication | pre-existing rows | 239.1 | 84.3 | 2.84× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 545.4 | 191.9 | 2.84× faster |
| power | 1,024 elements | 6,759.9 | 2,377.7 | 2.84× faster |
| outer | 1,024 elements | 5,552.4 | 1,951.7 | 2.84× faster |
| eye | 32 × 32 | 851.3 | 299.1 | 2.85× faster |
| Arguments: interp period | 512 elements | 8,266.0 | 2,903.5 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,733.0 | 1,311.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,733.5 | 1,311.0 | 2.85× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,514.4 | 1,232.1 | 2.85× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,957.8 | 686.2 | 2.85× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,180.7 | 413.7 | 2.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,018.5 | 707.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,018.0 | 706.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,018.0 | 706.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,027.0 | 1,059.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,018.0 | 706.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,178.0 | 1,110.0 | 2.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,339.0 | 1,514.0 | 2.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,339.5 | 1,514.0 | 2.87× faster |
| abs | 3 elements | 217.9 | 75.9 | 2.87× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 464.5 | 161.6 | 2.87× faster |
| Output reuse: right shift | 8 × 3, int64 | 464.5 | 161.6 | 2.87× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 464.6 | 161.6 | 2.88× faster |
| Output reuse: left shift | 8 × 3, int64 | 464.6 | 161.6 | 2.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,954.0 | 2,069.0 | 2.88× faster |
| Arguments: take wrap | 8 × 3, float64 | 726.6 | 252.4 | 2.88× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,038.5 | 706.4 | 2.89× faster |
| integer mod | 1,024 elements, int64 | 1,372.0 | 475.2 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,624.0 | 908.5 | 2.89× faster |
| ones | 1,024 elements | 667.5 | 231.0 | 2.89× faster |
| fliplr | 1,024 elements | 243.0 | 83.9 | 2.90× faster |
| divmod | 3 elements | 480.5 | 165.9 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,926.0 | 1,009.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,926.0 | 1,009.0 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,926.0 | 1,009.0 | 2.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,853.0 | 2,018.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,853.0 | 2,018.0 | 2.90× faster |
| unravel index | 1,024 elements | 1,709.7 | 589.1 | 2.90× faster |
| 3D vector subtraction | pre-existing rows | 234.4 | 80.7 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,228.0 | 1,110.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,228.5 | 1,110.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,229.0 | 1,110.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,229.0 | 1,110.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,229.0 | 1,110.0 | 2.91× faster |
| random.randint | 1,024 elements | 7,827.5 | 2,685.4 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,532.0 | 1,211.0 | 2.92× faster |
| full like | 1,024 elements | 751.8 | 257.7 | 2.92× faster |
| divmod | 1,024 elements | 5,095.1 | 1,746.3 | 2.92× faster |
| flip | 1,024 elements | 340.5 | 116.2 | 2.93× faster |
| shape | 1,024 elements | 180.9 | 61.6 | 2.94× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,109.2 | 716.5 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,651.0 | 1,917.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,954.0 | 2,018.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,954.0 | 2,018.0 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,559.5 | 2,220.0 | 2.95× faster |
| reshape | 3 elements | 476.9 | 161.2 | 2.96× faster |
| Output reuse: less equal | 8 × 3, float64 | 479.7 | 161.6 | 2.97× faster |
| Arguments: index range | 512 × 3, float64 | 16,314.7 | 5,483.7 | 2.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,004.0 | 2,018.0 | 2.98× faster |
| normalize | 1,024 elements | 1,547.7 | 519.7 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,572.0 | 4,541.0 | 2.99× faster |
| Array method: sum | 1,024 elements | 463.4 | 155.0 | 2.99× faster |
| diag | 3 elements | 701.8 | 234.4 | 2.99× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,724.0 | 909.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,119.0 | 707.0 | 3.00× faster |
| integer pow | 1,024 elements, int64 | 1,254.8 | 418.3 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,027.0 | 1,009.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,027.0 | 1,009.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,027.0 | 1,009.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,027.0 | 1,009.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,027.0 | 1,009.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,027.0 | 1,009.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,330.0 | 1,110.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,330.0 | 1,110.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,660.0 | 2,220.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,660.0 | 2,220.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 7,266.0 | 2,422.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,054.5 | 2,018.0 | 3.00× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,180.7 | 393.5 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,331.0 | 1,110.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,725.0 | 908.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,422.0 | 807.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,330.0 | 1,109.5 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,330.0 | 1,109.0 | 3.00× faster |
| stack | 1,024 elements | 1,587.6 | 528.7 | 3.00× faster |
| vstack | 3 elements | 1,144.8 | 380.9 | 3.01× faster |
| nanmin | 1,024 elements, finite/NaN | 1,590.4 | 527.5 | 3.01× faster |
| Output reuse: round | 512 × 3, float64 | 838.2 | 277.7 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,724.0 | 4,541.0 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,421.0 | 4,440.0 | 3.02× faster |
| Output reuse: clip | 8 × 3, float64 | 1,252.3 | 414.0 | 3.02× faster |
| eye | 2 × 2 | 649.7 | 214.7 | 3.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,651.0 | 1,867.0 | 3.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,651.0 | 1,867.0 | 3.03× faster |
| integer power | 1,024 elements, int64 | 1,258.6 | 415.6 | 3.03× faster |
| int64 | scalar 3 | 188.5 | 62.1 | 3.04× faster |
| Output reuse: stack | 8 × 3, float64 | 1,474.4 | 484.7 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,761.0 | 2,220.0 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,219.0 | 4,339.0 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,220.0 | 4,339.0 | 3.05× faster |
| 2D vector subtraction | pre-existing rows | 243.0 | 79.7 | 3.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,775.0 | 909.0 | 3.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,775.0 | 908.5 | 3.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,775.0 | 908.0 | 3.06× faster |
| array equiv | 3 elements | 1,060.5 | 345.1 | 3.07× faster |
| integer operator.power | 1,024 elements, int64 | 1,288.0 | 418.8 | 3.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,037.0 | 1,312.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,521.5 | 4,390.0 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,601.0 | 1,817.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,733.0 | 1,211.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,733.5 | 1,211.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,733.0 | 1,210.5 | 3.08× faster |
| logical xor | 1,024 elements | 792.2 | 256.7 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,431.0 | 1,110.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,431.0 | 1,110.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,128.0 | 1,009.5 | 3.10× faster |
| Array method: any | 3 elements | 671.9 | 216.7 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,953.5 | 1,918.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,953.9 | 1,918.0 | 3.10× faster |
| arange | 1,024 elements | 534.9 | 172.3 | 3.10× faster |
| count nonzero | 1,024 elements | 439.5 | 141.5 | 3.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 335.0 | 107.8 | 3.11× faster |
| nanmax | 1,024 elements, finite/NaN | 1,641.0 | 527.5 | 3.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,826.0 | 908.0 | 3.11× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,100.0 | 353.2 | 3.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,219.0 | 4,238.0 | 3.12× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,048.6 | 656.0 | 3.12× faster |
| diagonal | 1 × 3 | 460.8 | 147.5 | 3.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,784.0 | 1,211.0 | 3.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,784.0 | 1,211.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,522.0 | 807.0 | 3.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,522.0 | 807.0 | 3.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,522.0 | 807.0 | 3.13× faster |
| all | 1,024 elements | 1,175.8 | 375.4 | 3.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,119.0 | 4,188.0 | 3.13× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,867.1 | 595.8 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,481.0 | 1,110.0 | 3.14× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,614.7 | 514.7 | 3.14× faster |
| in-place mod | 1,024 elements | 2,220.0 | 706.5 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,220.0 | 706.0 | 3.14× faster |
| 3D vector component-wise multiplication | pre-existing rows | 240.9 | 76.6 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,358.0 | 2,019.0 | 3.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,178.5 | 1,009.0 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,358.0 | 2,018.0 | 3.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,179.0 | 1,009.0 | 3.15× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,155.8 | 365.2 | 3.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,834.0 | 1,211.0 | 3.17× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,834.0 | 1,210.0 | 3.17× faster |
| Output reuse: sum | 512 × 3, float64 | 4,751.5 | 1,494.7 | 3.18× faster |
| positive | 1,024 elements | 529.9 | 166.6 | 3.18× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,060.4 | 333.3 | 3.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,532.0 | 1,110.0 | 3.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,532.0 | 1,110.0 | 3.18× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,229.0 | 1,009.0 | 3.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,458.5 | 2,018.0 | 3.20× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,230.0 | 1,009.0 | 3.20× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,877.2 | 585.7 | 3.21× faster |
| isneginf | 1,024 elements | 1,123.1 | 349.6 | 3.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,935.0 | 1,211.0 | 3.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,935.5 | 1,211.0 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,936.0 | 1,211.0 | 3.25× faster |
| transpose | 16 × 64 | 306.2 | 94.0 | 3.26× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 756.9 | 232.3 | 3.26× faster |
| Array protocol: iter | 3 int64 elements | 399.0 | 122.3 | 3.26× faster |
| Arguments: index range | 8 × 3, float64 | 1,286.8 | 393.9 | 3.27× faster |
| matmul | 3 elements | 409.3 | 125.1 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,632.0 | 1,110.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,633.0 | 1,110.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,977.0 | 908.0 | 3.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,977.0 | 908.0 | 3.28× faster |
| Arguments: index tuple | 8 × 3, float64 | 928.5 | 282.7 | 3.28× faster |
| array equal | 3 elements | 863.9 | 262.7 | 3.29× faster |
| squeeze | 1 × 3 | 201.1 | 61.1 | 3.29× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,832.0 | 2,075.4 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,651.0 | 1,716.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,651.0 | 1,716.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,329.0 | 1,009.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,330.0 | 1,009.0 | 3.30× faster |
| Arguments: full like shape | 8 × 3, float64 | 767.0 | 232.3 | 3.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,678.0 | 2,624.0 | 3.31× faster |
| Output reuse: std | 512 × 3, float64 | 13,936.5 | 4,206.2 | 3.31× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 385.6 | 116.0 | 3.32× faster |
| Array protocol: repr | 1,024 int64 elements | 15,919.6 | 4,787.9 | 3.32× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,532.0 | 1,060.0 | 3.33× faster |
| Output reuse: argmax | 8 × 3, float64 | 707.0 | 212.1 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,037.0 | 1,211.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,027.0 | 908.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,027.0 | 908.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,027.0 | 908.0 | 3.33× faster |
| linspace: dtype=float64 | 512 samples | 3,365.5 | 1,009.2 | 3.33× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,140.1 | 1,838.0 | 3.34× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,381.0 | 1,009.5 | 3.35× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,743.0 | 1,413.0 | 3.36× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,743.5 | 1,413.0 | 3.36× faster |
| integer remainder | 1,024 elements, int64 | 1,401.2 | 416.2 | 3.37× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 438.3 | 129.7 | 3.38× faster |
| cumprod | 1,024 elements | 3,747.0 | 1,106.9 | 3.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,439.0 | 1,311.0 | 3.39× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,848.1 | 545.3 | 3.39× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,794.0 | 1,413.0 | 3.39× faster |
| frombuffer.offset | 3 elements | 356.7 | 105.1 | 3.39× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,030.1 | 303.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,431.0 | 1,009.0 | 3.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,431.0 | 1,009.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,431.0 | 1,009.0 | 3.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,431.0 | 1,009.0 | 3.40× faster |
| Array method: prod | 1,024 elements | 1,450.5 | 426.4 | 3.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,579.4 | 464.2 | 3.40× faster |
| trace | 1 × 3 | 665.4 | 195.5 | 3.40× faster |
| Arguments: std correction | 512 × 3, float64 | 13,875.9 | 4,069.9 | 3.41× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,926.0 | 858.0 | 3.41× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,584.4 | 464.3 | 3.41× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,826.6 | 534.9 | 3.41× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,941.5 | 4,080.0 | 3.42× faster |
| trace | 32 × 32 | 714.9 | 209.2 | 3.42× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 898.2 | 262.6 | 3.42× faster |
| Array method: sum | 3 elements | 324.1 | 94.7 | 3.42× faster |
| frombuffer.offset | 1,024 elements | 358.2 | 104.6 | 3.42× faster |
| Arguments: searchsorted right | 512 elements | 691.8 | 202.0 | 3.42× faster |
| Arguments: index tuple | 512 × 3, float64 | 934.2 | 272.7 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,844.0 | 1,413.0 | 3.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,422.0 | 706.0 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,844.0 | 1,412.0 | 3.43× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,907.3 | 555.0 | 3.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,229.0 | 4,138.0 | 3.44× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 16,500.0 | 4,793.5 | 3.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,481.0 | 1,009.0 | 3.45× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,404.4 | 406.4 | 3.46× faster |
| flip | 3 elements | 345.1 | 99.5 | 3.47× faster |
| moveaxis | 16 × 64 | 1,783.9 | 514.3 | 3.47× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,786.3 | 514.7 | 3.47× faster |
| Arguments: searchsorted right | 8 elements | 666.1 | 191.8 | 3.47× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 452.7 | 130.1 | 3.48× faster |
| Output reuse: mean | 512 × 3, float64 | 5,206.0 | 1,494.7 | 3.48× faster |
| Arguments: fromiter count | 512 Python integers | 6,932.9 | 1,989.5 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,394.0 | 2,976.5 | 3.49× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,531.5 | 1,010.0 | 3.50× faster |
| Arguments: ones like shape | 8 × 3, float64 | 777.1 | 222.2 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,238.0 | 1,211.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,532.0 | 1,009.0 | 3.50× faster |
| random.rand | 3 elements | 386.6 | 110.4 | 3.50× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,786.1 | 509.6 | 3.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,439.0 | 1,261.0 | 3.52× faster |
| fromiter | 1,024 elements | 12,752.4 | 3,618.4 | 3.52× faster |
| broadcast arrays | 3 elements | 818.0 | 231.4 | 3.54× faster |
| squared distance | 1,024 elements | 1,061.4 | 300.2 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,288.0 | 1,210.5 | 3.54× faster |
| stack | 3 elements | 1,169.6 | 329.8 | 3.55× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,436.5 | 4,069.8 | 3.55× faster |
| argmax | 1,024 elements | 999.8 | 281.4 | 3.55× faster |
| broadcast shapes | 3 elements | 821.5 | 230.9 | 3.56× faster |
| remainder | 1,024 elements | 4,102.5 | 1,148.8 | 3.57× faster |
| Arguments: index memoryview | 512 × 3, float64 | 3,787.1 | 1,060.4 | 3.57× faster |
| int64 | scalar 1,024 | 223.8 | 62.6 | 3.58× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,843.0 | 515.1 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,339.0 | 1,211.0 | 3.58× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 726.6 | 202.0 | 3.60× faster |
| Output reuse: argmin | 8 × 3, float64 | 727.1 | 202.0 | 3.60× faster |
| linalg.norm | 1,024 elements | 998.9 | 276.9 | 3.61× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 473.8 | 131.3 | 3.61× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 472.7 | 130.7 | 3.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,743.0 | 1,311.0 | 3.62× faster |
| mod | 1,024 elements | 4,136.7 | 1,142.8 | 3.62× faster |
| integer operator.matmul | 3 elements, int64 | 413.2 | 114.1 | 3.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,927.0 | 808.0 | 3.62× faster |
| 2D vector addition | indexed row, tuple as right operand | 473.7 | 130.6 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,481.0 | 958.5 | 3.63× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 478.3 | 131.7 | 3.63× faster |
| ix  | 1,024 elements | 1,533.6 | 422.2 | 3.63× faster |
| 2D vector addition | indexed row, tuple as left operand | 474.4 | 130.6 | 3.63× faster |
| vecdot | 3 elements | 352.6 | 97.0 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 476.3 | 131.0 | 3.64× faster |
| diff | 1,024 elements | 1,438.9 | 394.6 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,367.0 | 2,018.0 | 3.65× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,330.0 | 908.5 | 3.67× faster |
| meshgrid | two 32-element vectors | 7,052.9 | 1,922.4 | 3.67× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 467.6 | 127.4 | 3.67× faster |
| 3D vector addition | indexed row, tuple as right operand | 485.6 | 131.1 | 3.70× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 489.5 | 132.1 | 3.71× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 393.3 | 106.1 | 3.71× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 490.9 | 132.1 | 3.72× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,624.0 | 706.0 | 3.72× faster |
| linspace: dtype=bool | 512 samples | 3,653.2 | 978.9 | 3.73× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,110.3 | 1,100.8 | 3.73× faster |
| flatnonzero | 3 elements | 724.0 | 193.5 | 3.74× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,784.0 | 1,009.5 | 3.75× faster |
| identity | 32 × 32 | 1,191.3 | 317.8 | 3.75× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,291.7 | 343.1 | 3.76× faster |
| linspace: retstep=True | 512 samples | 3,153.7 | 837.6 | 3.77× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,431.0 | 909.0 | 3.77× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,293.0 | 2,724.0 | 3.78× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,431.0 | 908.0 | 3.78× faster |
| ix  | 3 elements | 1,521.2 | 402.4 | 3.78× faster |
| Array method: any | 1,024 elements | 813.4 | 214.7 | 3.79× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,685.2 | 444.0 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,545.0 | 2,775.5 | 3.80× faster |
| ones like | 1,024 elements | 1,089.3 | 286.0 | 3.81× faster |
| operator.left shift | 3 elements | 441.7 | 115.5 | 3.82× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.3 | 292.9 | 3.82× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 493.7 | 128.9 | 3.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,642.0 | 1,211.0 | 3.83× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,856.9 | 484.4 | 3.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,481.0 | 908.0 | 3.83× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,201.8 | 313.1 | 3.84× faster |
| radians | 1,024 elements | 986.8 | 256.5 | 3.85× faster |
| linspace: dtype=int64 | 512 samples | 4,097.3 | 1,064.7 | 3.85× faster |
| broadcast arrays | 1,024 elements | 851.8 | 221.3 | 3.85× faster |
| deg2rad | 1,024 elements | 982.5 | 255.2 | 3.85× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,206.8 | 313.0 | 3.86× faster |
| where | 3 elements | 454.1 | 117.7 | 3.86× faster |
| moveaxis | 1 × 3 | 1,874.9 | 485.5 | 3.86× faster |
| broadcast shapes | 1,024 elements | 784.6 | 203.1 | 3.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,766.0 | 2,009.7 | 3.86× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,588.3 | 666.0 | 3.89× faster |
| where | 1,024 elements | 983.6 | 252.9 | 3.89× faster |
| zeros like: dtype=bool | 8 elements | 706.4 | 181.6 | 3.89× faster |
| ravel multi index | 3 elements | 537.1 | 137.9 | 3.89× faster |
| integer greater equal | 1,024 elements, int64 | 953.5 | 244.4 | 3.90× faster |
| log10 | 1,024 elements | 5,077.0 | 1,294.9 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,697.0 | 2,724.0 | 3.93× faster |
| expand dims | 1,024 elements | 1,071.6 | 272.8 | 3.93× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 514.0 | 130.6 | 3.94× faster |
| degrees | 1,024 elements | 986.1 | 249.8 | 3.95× faster |
| rad2deg | 1,024 elements | 985.5 | 248.8 | 3.96× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,428.4 | 1,110.9 | 3.99× faster |
| 2D vector addition | existing row, tuple as left operand | 396.4 | 99.4 | 3.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,036.0 | 1,009.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,036.0 | 1,009.0 | 4.00× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,477.0 | 2,119.0 | 4.00× faster |
| zeros like: dtype=int | 8 elements | 706.5 | 176.6 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,633.0 | 908.0 | 4.00× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,367.6 | 1,333.1 | 4.03× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 528.1 | 131.0 | 4.03× faster |
| take | 3 elements | 614.9 | 152.1 | 4.04× faster |
| inner | 3 elements | 395.1 | 97.5 | 4.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,683.0 | 908.5 | 4.05× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,468.8 | 1,100.8 | 4.06× faster |
| 3D vector addition | existing row, tuple as left operand | 408.0 | 100.4 | 4.06× faster |
| 3D vector addition | indexed row, tuple as left operand | 537.0 | 132.1 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,348.0 | 1,312.0 | 4.08× faster |
| integer divide | 3 elements, int64 | 475.8 | 116.7 | 4.08× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,100.6 | 515.0 | 4.08× faster |
| isposinf | 1,024 elements | 1,416.6 | 347.1 | 4.08× faster |
| Array method: all | 3 elements | 543.3 | 133.1 | 4.08× faster |
| matmul | 1,024 elements | 754.0 | 184.4 | 4.09× faster |
| diff | 3 elements | 1,298.9 | 317.3 | 4.09× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,735.6 | 423.9 | 4.09× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 8,275.0 | 2,019.0 | 4.10× faster |
| 2D vector addition | existing row, tuple as right operand | 393.6 | 96.0 | 4.10× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,531.0 | 858.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,532.0 | 858.0 | 4.12× faster |
| zeros like: dtype=float | 8 elements | 706.4 | 171.6 | 4.12× faster |
| Output reuse: round | 8 × 3, float64 | 666.5 | 161.6 | 4.12× faster |
| integer true divide | 3 elements, int64 | 474.1 | 114.9 | 4.13× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 372.8 | 90.3 | 4.13× faster |
| 3D vector subtraction | existing row, tuple as left operand | 411.8 | 99.4 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,927.0 | 706.5 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,926.0 | 706.0 | 4.14× faster |
| repeat | 1,024 elements | 1,597.0 | 384.5 | 4.15× faster |
| 2D vector subtraction | existing row, tuple as left operand | 392.8 | 94.5 | 4.16× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,848.1 | 444.4 | 4.16× faster |
| identity | 2 × 2 | 968.0 | 232.4 | 4.17× faster |
| zeros like: dtype=bool | 512 elements | 756.9 | 181.7 | 4.17× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,488.5 | 1,555.2 | 4.17× faster |
| Output reuse: amax | 512 × 3, float64 | 7,331.8 | 1,747.1 | 4.20× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,477.0 | 2,018.0 | 4.20× faster |
| rollaxis | 16 × 64 | 448.1 | 106.6 | 4.20× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,788.0 | 2,320.0 | 4.22× faster |
| interp | 1,024 elements | 2,851.5 | 673.5 | 4.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,573.0 | 606.0 | 4.25× faster |
| hstack | 1,024 elements | 1,243.7 | 292.2 | 4.26× faster |
| Array protocol: iter | 1,024 int64 elements | 20,088.9 | 4,683.7 | 4.29× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 393.0 | 91.6 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as right operand | 395.9 | 91.5 | 4.33× faster |
| operator.matmul | 3 elements | 375.4 | 86.4 | 4.34× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 399.9 | 91.7 | 4.36× faster |
| around | 1,024 elements | 780.6 | 178.9 | 4.36× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,443.7 | 787.8 | 4.37× faster |
| unique: return index | 512 elements | 7,376.5 | 1,685.2 | 4.38× faster |
| Output reuse: prod | 512 × 3, float64 | 3,716.4 | 848.3 | 4.38× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,151.2 | 262.6 | 4.38× faster |
| Output reuse: var | 512 × 3, float64 | 13,381.1 | 3,049.9 | 4.39× faster |
| integer operator.true divide | 3 elements, int64 | 504.9 | 115.0 | 4.39× faster |
| cumsum | 1,024 elements | 3,824.5 | 870.5 | 4.39× faster |
| rollaxis | 1 × 3 | 466.3 | 106.1 | 4.39× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,471.8 | 787.7 | 4.41× faster |
| zeros like: dtype=float | 512 elements | 847.7 | 191.7 | 4.42× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,474.4 | 333.3 | 4.42× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,887.9 | 1,100.8 | 4.44× faster |
| interp | 3 elements | 471.4 | 106.1 | 4.44× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,766.1 | 1,747.1 | 4.45× faster |
| linspace: endpoint=False | 512 samples | 2,492.6 | 560.1 | 4.45× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,159.5 | 484.3 | 4.46× faster |
| 3D vector addition | existing row, tuple as right operand | 408.0 | 91.5 | 4.46× faster |
| full like | 3 elements | 530.0 | 118.7 | 4.47× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 412.7 | 92.3 | 4.47× faster |
| 3D vector dot product | pre-existing rows | 298.3 | 66.6 | 4.48× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,312.0 | 292.9 | 4.48× faster |
| distance | 1,024 elements | 1,459.7 | 325.5 | 4.48× faster |
| split | 3 elements | 3,894.8 | 867.0 | 4.49× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,989.5 | 2,220.0 | 4.50× faster |
| ptp | 1,024 elements | 1,370.2 | 304.1 | 4.51× faster |
| zeros like: dtype=int | 512 elements | 867.9 | 191.7 | 4.53× faster |
| Arguments: var correction | 512 × 3, float64 | 13,426.5 | 2,964.0 | 4.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 16,043.0 | 3,532.0 | 4.54× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,605.7 | 353.5 | 4.54× faster |
| meshgrid | two 3-element vectors | 6,462.8 | 1,421.2 | 4.55× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 918.3 | 201.8 | 4.55× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,275.0 | 1,817.0 | 4.55× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,654.9 | 363.3 | 4.56× faster |
| Output reuse: take | 512 × 3, float64 | 1,802.6 | 393.9 | 4.58× faster |
| clip | 1,024 elements | 1,464.1 | 319.6 | 4.58× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,355.8 | 2,908.5 | 4.59× faster |
| 2D vector cross product | pre-existing rows | 304.3 | 66.0 | 4.61× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,697.0 | 2,320.0 | 4.61× faster |
| vecdot | 1,024 elements | 735.1 | 159.1 | 4.62× faster |
| full | 3 elements | 488.0 | 105.6 | 4.62× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,293.0 | 2,220.0 | 4.64× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 433.4 | 93.4 | 4.64× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,704.2 | 2,948.9 | 4.65× faster |
| array | 1,024 elements | 16,621.8 | 3,575.9 | 4.65× faster |
| dot | 1,024 elements | 664.6 | 142.7 | 4.66× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,786.1 | 383.5 | 4.66× faster |
| round | 1,024 elements | 773.0 | 165.9 | 4.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,237.5 | 908.0 | 4.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,238.0 | 908.0 | 4.67× faster |
| argwhere | 1,024 elements | 2,914.9 | 618.7 | 4.71× faster |
| repeat | 3 elements | 581.0 | 123.3 | 4.71× faster |
| bincount | 1,024 elements | 1,117.6 | 236.9 | 4.72× faster |
| broadcast to | 3 elements | 1,498.0 | 316.3 | 4.74× faster |
| interp.unordered | 3 elements | 515.8 | 108.6 | 4.75× faster |
| dot | 3 elements | 312.7 | 65.8 | 4.75× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 449.1 | 94.2 | 4.77× faster |
| operator.matmul | 1,024 elements | 750.3 | 156.1 | 4.81× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,656.3 | 343.3 | 4.82× faster |
| array split | 1,024 elements | 3,969.5 | 816.9 | 4.86× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,765.9 | 363.3 | 4.86× faster |
| expand dims | 3 elements | 1,135.7 | 231.4 | 4.91× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,280.6 | 464.1 | 4.91× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,630.6 | 737.2 | 4.92× faster |
| Arguments: unique options | 512 elements | 14,209.2 | 2,878.2 | 4.94× faster |
| 3D vector subtraction | existing row, tuple as right operand | 457.9 | 92.5 | 4.95× faster |
| prod | 1,024 elements | 1,910.3 | 383.0 | 4.99× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,706.8 | 6,125.2 | 5.01× faster |
| array split | 3 elements | 3,406.2 | 679.0 | 5.02× faster |
| inner | 1,024 elements | 776.5 | 154.6 | 5.02× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,524.0 | 303.0 | 5.03× faster |
| squared length | 3 elements | 346.6 | 68.9 | 5.03× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,120.3 | 222.2 | 5.04× faster |
| Output reuse: stack | 512 × 3, float64 | 4,584.9 | 908.9 | 5.04× faster |
| broadcast to | 1,024 elements | 1,522.2 | 300.6 | 5.06× faster |
| Output reuse: isneginf | 8 × 3, float64 | 767.5 | 151.5 | 5.07× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,145.6 | 818.0 | 5.07× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,413.2 | 868.5 | 5.08× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,065.1 | 6,094.9 | 5.10× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,554.3 | 303.0 | 5.13× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,373.5 | 267.6 | 5.13× faster |
| nonzero | 1,024 elements | 1,958.8 | 380.4 | 5.15× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,209.9 | 423.9 | 5.21× faster |
| vector norm: ord=1, axis=0 | 8 elements | 948.6 | 181.7 | 5.22× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,040.5 | 1,917.0 | 5.24× faster |
| 2D vector dot product | pre-existing rows | 346.9 | 65.9 | 5.26× faster |
| determinant | 32 × 32 | 5,411.2 | 1,025.0 | 5.28× faster |
| flatnonzero | 1,024 elements | 2,259.9 | 426.4 | 5.30× faster |
| linalg.det | 32 × 32 | 5,407.5 | 1,019.5 | 5.30× faster |
| zeros like | 1,024 elements | 807.1 | 151.9 | 5.31× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,192.0 | 1,917.0 | 5.32× faster |
| amin | 1,024 elements | 909.9 | 170.4 | 5.34× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 28,350.6 | 5,272.5 | 5.38× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,931.4 | 544.9 | 5.38× faster |
| 3D vector squared length | pre-existing rows | 347.6 | 64.6 | 5.38× faster |
| Output reuse: take | 8 × 3, float64 | 979.6 | 181.8 | 5.39× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,788.0 | 1,816.0 | 5.39× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,619.0 | 484.7 | 5.40× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,240.6 | 414.0 | 5.41× faster |
| Array method: mean | 1,024 elements | 1,518.2 | 280.4 | 5.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,559.5 | 1,211.0 | 5.42× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,394.0 | 1,917.5 | 5.42× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,189.8 | 403.6 | 5.43× faster |
| amax | 1,024 elements | 929.3 | 171.2 | 5.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,946.6 | 539.9 | 5.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,660.0 | 1,210.0 | 5.50× faster |
| 2D vector squared length | pre-existing rows | 350.4 | 63.3 | 5.54× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,120.2 | 201.8 | 5.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,206.0 | 1,110.0 | 5.59× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 29,450.5 | 5,227.1 | 5.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,256.0 | 1,110.0 | 5.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,256.5 | 1,110.0 | 5.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,256.5 | 1,110.0 | 5.64× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,706.1 | 828.1 | 5.68× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,316.8 | 1,110.9 | 5.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,660.0 | 1,160.0 | 5.74× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,685.5 | 292.8 | 5.76× faster |
| argmin | 1,024 elements | 913.4 | 158.6 | 5.76× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,488.6 | 257.5 | 5.78× faster |
| split | 1,024 elements | 4,954.7 | 854.3 | 5.80× faster |
| Arguments: index memoryview | 8 × 3, float64 | 938.6 | 161.6 | 5.81× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,361.0 | 2,119.0 | 5.83× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,489.1 | 595.9 | 5.86× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,412.0 | 2,119.0 | 5.86× faster |
| Output reuse: amin | 512 × 3, float64 | 7,311.6 | 1,242.1 | 5.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,953.5 | 1,009.0 | 5.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,609.5 | 1,110.0 | 5.95× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,723.8 | 2,472.5 | 5.96× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,910.9 | 1,493.6 | 5.97× faster |
| Array protocol: contains | 1,024 int64 elements | 1,050.2 | 176.0 | 5.97× faster |
| squared length | 1,024 elements | 799.4 | 133.7 | 5.98× faster |
| linspace: retstep=True | 8 samples | 2,295.9 | 383.5 | 5.99× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,734.4 | 1,458.3 | 5.99× faster |
| ones | 3 elements | 464.2 | 77.4 | 6.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,357.3 | 1,059.5 | 6.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,704.1 | 1,443.1 | 6.03× faster |
| Array method: mean | 3 elements | 1,285.8 | 211.2 | 6.09× faster |
| hstack | 3 elements | 826.9 | 135.7 | 6.09× faster |
| diagflat | 32 elements | 2,310.4 | 376.4 | 6.14× faster |
| tile | 1,024 elements | 2,001.7 | 325.4 | 6.15× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,608.5 | 423.8 | 6.16× faster |
| Output reuse: isposinf | 8 × 3, float64 | 939.2 | 151.5 | 6.20× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,130.3 | 181.6 | 6.22× faster |
| around | 3 elements | 629.0 | 101.0 | 6.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,357.0 | 1,009.0 | 6.30× faster |
| isclose | 1,024 elements | 9,439.6 | 1,496.0 | 6.31× faster |
| sum | 1,024 elements | 1,009.5 | 157.7 | 6.40× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,999.0 | 1,716.0 | 6.41× faster |
| unique: return index | 8 elements | 2,431.9 | 378.4 | 6.43× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,853.0 | 909.0 | 6.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,853.0 | 908.5 | 6.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,852.0 | 908.0 | 6.44× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,311.8 | 974.6 | 6.48× faster |
| ravel multi index | 1,024 elements | 3,525.0 | 543.1 | 6.49× faster |
| argmin | 3 elements | 675.5 | 103.6 | 6.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,954.0 | 909.0 | 6.55× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,532.9 | 383.5 | 6.60× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,535.0 | 232.3 | 6.61× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,201.7 | 181.8 | 6.61× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,553.0 | 383.5 | 6.66× faster |
| linspace: dtype=float64 | 8 samples | 2,956.9 | 444.1 | 6.66× faster |
| argmax | 3 elements | 709.3 | 105.6 | 6.72× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,897.0 | 1,614.0 | 6.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,550.0 | 807.5 | 6.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,550.0 | 807.0 | 6.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,256.0 | 908.5 | 6.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,257.0 | 908.0 | 6.89× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,545.2 | 222.2 | 6.95× faster |
| argsort | 3 elements, non-monotonic | 783.6 | 112.2 | 6.98× faster |
| linspace: dtype=bool | 8 samples | 3,173.9 | 454.1 | 6.99× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,651.0 | 807.0 | 7.00× faster |
| ones like | 3 elements | 823.5 | 117.2 | 7.03× faster |
| linspace | 1,024 elements | 2,761.9 | 391.6 | 7.05× faster |
| outer | 3 elements | 1,108.5 | 157.1 | 7.06× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,701.0 | 807.0 | 7.06× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,216.1 | 171.7 | 7.08× faster |
| linspace: dtype=int64 | 8 samples | 3,431.2 | 484.4 | 7.08× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,226.1 | 737.2 | 7.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,458.0 | 909.0 | 7.10× faster |
| searchsorted | 3 elements | 581.5 | 81.8 | 7.11× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,603.0 | 2,050.1 | 7.12× faster |
| random.uniform | 3 elements | 999.4 | 140.3 | 7.12× faster |
| round | 3 elements | 610.2 | 85.5 | 7.14× faster |
| diagflat | 3 elements | 2,028.0 | 279.9 | 7.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,852.5 | 807.5 | 7.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,853.0 | 807.0 | 7.25× faster |
| linspace: endpoint=False | 8 samples | 2,129.3 | 292.6 | 7.28× faster |
| allclose | 1,024 elements | 10,509.2 | 1,410.1 | 7.45× faster |
| isneginf | 3 elements | 837.2 | 111.2 | 7.53× faster |
| zeros like | 3 elements | 611.4 | 81.2 | 7.53× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,976.9 | 393.5 | 7.57× faster |
| ptp | 3 elements | 1,204.0 | 158.1 | 7.62× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,256.0 | 807.0 | 7.75× faster |
| squared distance | 3 elements | 544.9 | 70.1 | 7.77× faster |
| Arguments: interp period | 8 elements | 5,041.2 | 646.3 | 7.80× faster |
| any | 3 elements | 1,052.4 | 133.9 | 7.86× faster |
| prod | 3 elements | 848.8 | 107.6 | 7.89× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 35,903.6 | 4,540.9 | 7.91× faster |
| nansum | 1,024 elements, finite/NaN | 3,759.4 | 474.4 | 7.92× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,443.1 | 181.6 | 7.95× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 35,933.9 | 4,520.7 | 7.95× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,635.0 | 202.0 | 8.09× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 36,600.0 | 4,510.7 | 8.11× faster |
| 2D vector squared distance | pre-existing rows | 550.2 | 67.7 | 8.13× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 36,594.9 | 4,500.6 | 8.13× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 37,149.9 | 4,551.1 | 8.16× faster |
| 3D vector squared distance | pre-existing rows | 549.8 | 67.1 | 8.19× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 37,235.7 | 4,540.9 | 8.20× faster |
| cumsum | 3 elements | 945.8 | 115.2 | 8.21× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,676.4 | 202.0 | 8.30× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,709.5 | 807.0 | 8.31× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,018.3 | 242.2 | 8.33× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 44,203.5 | 5,297.8 | 8.34× faster |
| interp.unordered | 1,024 elements | 36,834.9 | 4,412.6 | 8.35× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,023.4 | 242.2 | 8.35× faster |
| amax | 3 elements | 818.5 | 97.0 | 8.44× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,549.9 | 1,362.4 | 8.48× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,711.8 | 201.9 | 8.48× faster |
| cumprod | 3 elements | 857.0 | 99.8 | 8.59× faster |
| any | 1,024 elements | 1,181.2 | 135.4 | 8.72× faster |
| sum | 3 elements | 859.5 | 97.9 | 8.78× faster |
| indices | 2 × 2 | 1,433.8 | 163.2 | 8.79× faster |
| Output reuse: any | 512 × 3, float64 | 4,231.5 | 474.6 | 8.92× faster |
| clip | 3 elements | 1,166.6 | 130.7 | 8.93× faster |
| var | 1,024 elements | 4,950.7 | 547.7 | 9.04× faster |
| mean | 1,024 elements | 1,695.5 | 186.9 | 9.07× faster |
| 3D vector length (norm) | pre-existing rows | 671.0 | 72.8 | 9.22× faster |
| 2D vector length (norm) | pre-existing rows | 668.9 | 72.3 | 9.25× faster |
| amin | 3 elements | 843.1 | 90.7 | 9.30× faster |
| linalg.norm | 3 elements | 674.2 | 72.5 | 9.30× faster |
| distance | 3 elements | 937.8 | 100.6 | 9.32× faster |
| isposinf | 3 elements | 1,035.7 | 110.6 | 9.36× faster |
| sin | 1,024 elements | 3,640.0 | 387.5 | 9.39× faster |
| std | 1,024 elements | 5,351.8 | 566.9 | 9.44× faster |
| fabs | 1,024 elements | 2,154.8 | 225.8 | 9.54× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,740.8 | 181.7 | 9.58× faster |
| mean | 3 elements | 1,471.7 | 153.1 | 9.61× faster |
| cross | 1,024 × 3 | 14,660.3 | 1,515.9 | 9.67× faster |
| roll | 1,024 elements | 3,977.1 | 410.2 | 9.70× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 44,021.9 | 4,530.9 | 9.72× faster |
| interp.periodic | 3 elements | 4,901.2 | 503.2 | 9.74× faster |
| all | 3 elements | 1,010.3 | 102.3 | 9.88× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,676.2 | 262.6 | 10.19× faster |
| Output reuse: all | 512 × 3, float64 | 4,428.4 | 429.2 | 10.32× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,895.2 | 1,603.6 | 10.54× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,336.7 | 696.3 | 10.54× faster |
| tan | 1,024 elements | 3,980.2 | 374.3 | 10.63× faster |
| 3D vector distance | pre-existing rows | 1,026.0 | 95.5 | 10.74× faster |
| 2D vector distance | pre-existing rows | 1,026.3 | 95.0 | 10.80× faster |
| cos | 1,024 elements | 3,919.8 | 361.0 | 10.86× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 14,531.0 | 1,312.0 | 11.08× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,172.2 | 1,433.3 | 11.28× faster |
| nansum | 3 elements, finite/NaN | 2,070.4 | 180.9 | 11.44× faster |
| Output reuse: var | 8 × 3, float64 | 4,544.5 | 393.9 | 11.54× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,717.4 | 918.4 | 11.67× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,135.9 | 181.8 | 11.75× faster |
| Output reuse: std | 8 × 3, float64 | 4,797.0 | 403.9 | 11.88× faster |
| determinant | 3 × 3 | 1,303.8 | 109.5 | 11.91× faster |
| linalg.det | 3 × 3 | 1,324.5 | 109.5 | 12.10× faster |
| Output reuse: sum | 8 × 3, float64 | 2,797.4 | 222.2 | 12.59× faster |
| Output reuse: prod | 8 × 3, float64 | 2,671.3 | 212.1 | 12.59× faster |
| unique: return counts | 8 elements | 4,414.8 | 343.1 | 12.87× faster |
| 3D vector normalization | pre-existing rows | 1,069.9 | 83.0 | 12.89× faster |
| normalize | 3 elements | 972.8 | 75.4 | 12.90× faster |
| linspace | 3 elements | 2,180.3 | 168.5 | 12.94× faster |
| 2D vector normalization | pre-existing rows | 1,067.5 | 82.4 | 12.96× faster |
| Arguments: unique equal nan | 8 elements | 4,334.7 | 333.3 | 13.01× faster |
| Output reuse: amin | 8 × 3, float64 | 2,948.9 | 222.2 | 13.27× faster |
| Output reuse: amax | 8 × 3, float64 | 2,959.0 | 222.2 | 13.32× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,683.0 | 343.3 | 13.64× faster |
| nanmin | 3 elements, finite/NaN | 1,539.9 | 112.7 | 13.66× faster |
| Output reuse: all | 8 × 3, float64 | 2,767.1 | 202.0 | 13.70× faster |
| random.randint | 3 elements | 2,364.3 | 171.3 | 13.80× faster |
| Output reuse: any | 8 × 3, float64 | 2,827.7 | 202.0 | 14.00× faster |
| Arguments: var correction | 8 × 3, float64 | 4,632.4 | 328.2 | 14.11× faster |
| roll | 3 elements | 3,768.0 | 266.3 | 14.15× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,058.2 | 565.1 | 14.26× faster |
| Output reuse: greater equal | 8 × 3, float64 | 2,332.9 | 161.6 | 14.44× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,711.5 | 464.5 | 14.45× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,985.7 | 343.4 | 14.52× faster |
| Arguments: std correction | 8 × 3, float64 | 4,894.8 | 333.3 | 14.69× faster |
| Array protocol: contains | 3 int64 elements | 890.0 | 60.5 | 14.71× faster |
| Output reuse: greater | 8 × 3, float64 | 2,378.3 | 161.6 | 14.72× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,583.6 | 509.6 | 14.88× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,622.4 | 308.0 | 15.01× faster |
| tile | 3 elements | 1,762.7 | 116.2 | 15.17× faster |
| Arguments: unique options | 8 elements | 7,619.8 | 494.8 | 15.40× faster |
| nanmax | 3 elements, finite/NaN | 1,466.7 | 94.5 | 15.52× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,884.8 | 313.1 | 15.60× faster |
| argwhere | 3 elements | 1,432.6 | 90.6 | 15.81× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,383.9 | 1,866.9 | 16.28× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,675.5 | 1,866.8 | 16.97× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,675.6 | 1,826.5 | 17.34× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,855.2 | 1,866.9 | 18.13× faster |
| unique | 1,024 elements | 7,067.4 | 386.4 | 18.29× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,987.0 | 717.1 | 19.50× faster |
| mean method: out | 512 × 4 × 3, float64 | 37,432.4 | 1,826.5 | 20.49× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 37,482.8 | 1,826.5 | 20.52× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 37,871.4 | 1,786.1 | 21.20× faster |
| Output reuse: mean | 8 × 3, float64 | 4,938.4 | 222.2 | 22.23× faster |
| unique | 3 elements | 4,289.0 | 183.7 | 23.35× faster |
| sum method: out | 512 × 4 × 3, float64 | 35,918.8 | 1,392.5 | 25.79× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 36,060.1 | 1,392.6 | 25.89× faster |
| Output reuse: logical and | 8 × 3, float64 | 4,812.2 | 181.8 | 26.47× faster |
| sum function: out | 512 × 4 × 3, float64 | 36,655.4 | 1,352.2 | 27.11× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 36,721.0 | 1,352.2 | 27.16× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,761.4 | 212.1 | 27.16× faster |
| Output reuse: logical or | 8 × 3, float64 | 5,049.5 | 181.8 | 27.78× faster |
| std | 3 elements | 4,609.7 | 157.1 | 29.34× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,738.5 | 565.5 | 29.60× faster |
| mean function: out | 512 × 4 × 3, float64 | 131,818.3 | 4,329.0 | 30.45× faster |
| unique: axis=0, return index | 8 × 2 | 13,598.5 | 423.9 | 32.08× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,815.9 | 575.2 | 32.71× faster |
| unique: axis=0, return counts | 512 × 2 | 124,753.4 | 3,693.5 | 33.78× faster |
| var | 3 elements | 4,231.3 | 120.8 | 35.03× faster |
| unique: axis=0, return counts | 8 × 2 | 15,606.8 | 444.0 | 35.15× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 138,674.9 | 3,875.2 | 35.79× faster |
| isclose | 3 elements | 7,674.4 | 210.7 | 36.42× faster |
| unique: axis=0, return index | 512 × 2 | 130,031.3 | 3,320.2 | 39.16× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 174,044.4 | 4,362.7 | 39.89× faster |
| allclose | 3 elements | 8,702.5 | 123.3 | 70.58× faster |
| 3D vector cross product | pre-existing rows | 9,829.3 | 87.2 | 112.72× faster |
| cross | 3 elements | 9,828.6 | 85.7 | 114.69× faster |
| Array protocol: repr | 3 int64 elements | 11,566.1 | 94.9 | 121.88× faster |
| coplanar | 4 points | 11,676.6 | 53.9 | 216.63× faster |
| coplanar | 1,024 points | 619,022.3 | 977.4 | 633.34× faster |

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
