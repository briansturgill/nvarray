# nvarray full benchmark (aarch64, linux)

**2026-12-16 06:38 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.38× faster** · Average nvarray vs NumPy: **3.83× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 58.6 | 61.6 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 58.6 | 60.6 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 58.6 | 60.1 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.1 | 60.1 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 50.0 | 50.2 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 50.1 | 50.0 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 190.7 | 183.8 | 1.04× faster |
| Array method: tolist | 3 elements | 117.0 | 111.8 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 67,281.7 | 64,111.5 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 78,898.3 | 74,549.5 | 1.06× faster |
| Array method: tolist | 1,024 elements | 14,674.3 | 13,716.5 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.2 | 140.2 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.2 | 140.2 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.2 | 140.2 | 1.07× faster |
| Array method: tobytes | 3 elements | 87.8 | 80.5 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 62,885.3 | 56,668.3 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,177.5 | 1,045.6 | 1.13× faster |
| Array method: transpose | 1,024 elements | 154.5 | 136.9 | 1.13× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 124.4 | 109.8 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 192.1 | 168.5 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 52,153.0 | 45,557.6 | 1.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,411.0 | 1,209.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 246.6 | 210.5 | 1.17× faster |
| Array method: reshape | 1,024 elements | 149.2 | 127.3 | 1.17× faster |
| Array method: transpose | 3 elements | 159.5 | 135.4 | 1.18× faster |
| Arguments: astype copy | 512 × 3, float64 | 165.2 | 140.2 | 1.18× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,310.0 | 1,108.0 | 1.18× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.2 | 140.2 | 1.21× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,108.5 | 907.0 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,109.0 | 907.0 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,109.0 | 906.0 | 1.22× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 620.9 | 500.8 | 1.24× faster |
| Arguments: array copy | 512 × 3, float64 | 175.3 | 140.2 | 1.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,411.0 | 1,109.0 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,411.0 | 1,109.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,411.0 | 1,109.0 | 1.27× faster |
| Array method: ravel | 3 elements | 102.0 | 79.7 | 1.28× faster |
| Output reuse: divmod | 512 × 3, float64 | 6,520.1 | 5,091.8 | 1.28× faster |
| Array method: ravel | 1,024 elements | 102.0 | 79.5 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 907.0 | 705.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 907.0 | 705.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 711.7 | 551.3 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,562.0 | 1,209.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,108.0 | 856.5 | 1.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,310.0 | 1,008.0 | 1.30× faster |
| zeros | 1,024 elements | 174.9 | 133.3 | 1.31× faster |
| bincount | 3 elements | 216.2 | 164.0 | 1.32× faster |
| iterable | 3 elements | 96.8 | 72.7 | 1.33× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,223.5 | 918.5 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 806.0 | 605.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 806.0 | 605.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 806.0 | 605.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 806.0 | 605.0 | 1.33× faster |
| Array method: reshape | 3 elements | 149.0 | 111.8 | 1.33× faster |
| in-place power | 3 elements | 801.0 | 601.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,209.0 | 907.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 806.5 | 605.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,008.0 | 756.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 806.0 | 604.5 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,209.5 | 907.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,210.0 | 907.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,210.0 | 907.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,210.0 | 907.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,210.0 | 907.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 806.0 | 604.0 | 1.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,317.5 | 1,713.0 | 1.35× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,511.5 | 1,109.0 | 1.36× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,284.6 | 4,595.6 | 1.37× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,108.5 | 807.0 | 1.37× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,109.0 | 806.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,109.0 | 806.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 907.0 | 655.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 907.0 | 655.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,263.0 | 5,945.0 | 1.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,221.3 | 8,057.0 | 1.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,428.0 | 8,172.9 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,116.0 | 1,512.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,116.0 | 1,512.0 | 1.40× faster |
| fabs | 3 elements | 202.1 | 144.4 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,246.6 | 8,031.8 | 1.40× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,411.0 | 1,007.5 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,411.0 | 1,007.0 | 1.40× faster |
| count nonzero | 1,024 elements | 439.3 | 311.4 | 1.41× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,209.0 | 857.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,209.5 | 856.5 | 1.41× faster |
| trunc | 3 elements | 207.6 | 146.9 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,414.0 | 5,945.5 | 1.42× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,007.0 | 705.5 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,008.0 | 706.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,008.0 | 706.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,008.0 | 706.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,007.5 | 705.5 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,007.0 | 705.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,007.5 | 705.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,007.5 | 705.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,008.0 | 705.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,008.0 | 705.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,008.0 | 705.0 | 1.43× faster |
| isnan | 1,024 elements | 313.5 | 218.7 | 1.43× faster |
| empty | 1,024 elements | 130.5 | 90.9 | 1.44× faster |
| in-place bitwise or | 1,024 elements | 1,151.5 | 801.0 | 1.44× faster |
| operator.xor | 1,024 elements | 426.3 | 295.6 | 1.44× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,310.0 | 907.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,310.0 | 907.0 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,310.0 | 907.0 | 1.44× faster |
| isinf | 1,024 elements | 314.5 | 217.7 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.0 | 906.5 | 1.45× faster |
| Arguments: sort descending | 512 × 3, float64 | 5,998.8 | 4,146.1 | 1.45× faster |
| Arguments: bincount weights | 8 elements | 355.5 | 245.4 | 1.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,117.0 | 1,461.0 | 1.45× faster |
| random.seed | seed value | 1,181.4 | 815.0 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,225.0 | 2,217.0 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,613.0 | 1,108.0 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,066.0 | 1,411.0 | 1.46× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,108.0 | 756.0 | 1.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 756.0 | 1.47× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.0 | 756.0 | 1.47× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 436.1 | 297.5 | 1.47× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.5 | 756.0 | 1.47× faster |
| sqrt | 1,024 elements | 483.6 | 329.7 | 1.47× faster |
| var | 1,024 elements | 4,864.9 | 3,316.6 | 1.47× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,109.0 | 756.0 | 1.47× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,109.0 | 756.0 | 1.47× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,109.0 | 756.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,368.0 | 1,613.0 | 1.47× faster |
| maximum | 1,024 elements | 399.5 | 271.8 | 1.47× faster |
| nvarray | 3 elements | 116.1 | 78.7 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.9 | 270.7 | 1.48× faster |
| integer subtract | 1,024 elements, int64 | 435.0 | 293.3 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,524.4 | 1,702.0 | 1.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,225.0 | 2,166.5 | 1.49× faster |
| zeros | 3 elements | 114.2 | 76.7 | 1.49× faster |
| float64 | scalar 3 | 107.3 | 71.7 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,209.0 | 807.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,209.0 | 807.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,209.0 | 807.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,058.0 | 706.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,058.0 | 706.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,511.0 | 1,008.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,511.0 | 1,008.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,511.0 | 1,008.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,209.0 | 806.5 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 907.0 | 605.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 907.0 | 605.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 907.0 | 605.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 907.0 | 605.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 907.0 | 605.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 907.0 | 605.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 907.0 | 605.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 907.0 | 605.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 907.0 | 605.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 907.0 | 605.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 907.0 | 605.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 907.0 | 605.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,210.0 | 807.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,116.0 | 1,411.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,419.0 | 1,613.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,209.0 | 806.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,209.0 | 806.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,209.0 | 806.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,209.0 | 806.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,209.0 | 806.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,209.0 | 806.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.0 | 806.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,209.0 | 806.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,209.0 | 806.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,209.0 | 806.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,209.0 | 806.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,209.0 | 806.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,209.0 | 806.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,209.0 | 806.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,209.0 | 806.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,209.0 | 806.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,116.0 | 1,410.5 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,209.5 | 806.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,209.5 | 806.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,209.5 | 806.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,209.5 | 806.0 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,202.0 | 801.0 | 1.50× faster |
| in-place bitwise xor | 1,024 elements | 1,202.0 | 801.0 | 1.50× faster |
| in-place mod | 3 elements | 902.0 | 601.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 902.0 | 601.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,210.0 | 806.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 806.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,210.0 | 806.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,210.0 | 806.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,210.0 | 806.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,210.0 | 806.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,210.0 | 806.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,210.0 | 806.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,210.0 | 806.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,210.0 | 806.0 | 1.50× faster |
| bitwise and | 1,024 elements | 438.6 | 291.8 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,300.0 | 2,856.6 | 1.51× faster |
| float64 | scalar 1,024 | 107.3 | 71.2 | 1.51× faster |
| fmax | 3 elements | 233.7 | 155.0 | 1.51× faster |
| Array method: flatten | 1,024 elements | 294.6 | 195.0 | 1.51× faster |
| add | 1,024 elements | 400.6 | 264.4 | 1.52× faster |
| var | 3 elements | 4,123.1 | 2,720.8 | 1.52× faster |
| iterable | 1,024 elements | 95.8 | 63.2 | 1.52× faster |
| bitwise xor | 1,024 elements | 443.4 | 292.5 | 1.52× faster |
| Output reuse: isinf | 512 × 3, float64 | 411.0 | 270.6 | 1.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,310.0 | 857.0 | 1.53× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,159.0 | 756.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,318.0 | 1,511.5 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 383.0 | 249.7 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,333.0 | 2,821.0 | 1.54× faster |
| multiply | 1,024 elements | 397.5 | 258.4 | 1.54× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.9 | 240.6 | 1.54× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,713.0 | 1,109.0 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,713.0 | 1,108.5 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,713.1 | 1,108.0 | 1.55× faster |
| arcsinh | 3 elements | 222.7 | 143.9 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,123.0 | 2,015.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,123.5 | 2,015.0 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 310.5 | 200.3 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,048.8 | 3,255.1 | 1.55× faster |
| sqrt out | 512 elements | 438.3 | 282.2 | 1.55× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,410.0 | 907.0 | 1.55× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,410.5 | 907.0 | 1.56× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,332.4 | 3,428.0 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,411.0 | 907.0 | 1.56× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,411.0 | 907.0 | 1.56× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,411.0 | 907.0 | 1.56× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,411.0 | 907.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,411.0 | 907.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,259.5 | 806.0 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,260.0 | 806.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,260.0 | 806.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,260.0 | 806.0 | 1.56× faster |
| Arguments: bincount weights | 512 elements | 831.2 | 530.8 | 1.57× faster |
| Output reuse: add | 512 × 3, float64 | 581.3 | 370.9 | 1.57× faster |
| Output reuse: multiply | 512 × 3, float64 | 581.3 | 370.8 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 706.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 706.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 706.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,108.0 | 706.0 | 1.57× faster |
| take | 1,024 elements | 1,248.8 | 795.4 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.0 | 705.5 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 705.5 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,109.0 | 706.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,109.0 | 706.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,109.0 | 706.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,109.0 | 706.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 706.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 706.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,109.0 | 706.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,109.0 | 706.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,109.0 | 706.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.5 | 705.5 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 330.5 | 210.3 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.0 | 705.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.0 | 705.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 705.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 705.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.0 | 705.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 705.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 705.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.0 | 705.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.0 | 705.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 705.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,434.0 | 2,821.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,109.0 | 705.5 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,109.0 | 705.5 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,109.0 | 705.5 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 705.5 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 705.5 | 1.57× faster |
| in-place power | 1,024 elements | 1,102.0 | 701.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.5 | 705.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,108.5 | 705.0 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,217.0 | 1,410.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 705.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,109.0 | 705.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 705.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,109.0 | 705.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,259.9 | 2,706.3 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 300.4 | 190.5 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,266.0 | 9,674.0 | 1.58× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 957.0 | 605.0 | 1.58× faster |
| empty | 3 elements | 109.2 | 68.9 | 1.58× faster |
| fmin | 3 elements | 243.7 | 153.5 | 1.59× faster |
| floor divide | 1,024 elements | 4,079.5 | 2,564.8 | 1.59× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,021.5 | 640.9 | 1.59× faster |
| Output reuse: subtract | 512 × 3, float64 | 591.4 | 370.9 | 1.59× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,780.0 | 4,246.3 | 1.60× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 575.8 | 360.5 | 1.60× faster |
| arcsin | 1,024 elements | 3,752.5 | 2,345.7 | 1.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,209.0 | 755.5 | 1.60× faster |
| sinh | 3 elements | 224.7 | 140.4 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,210.0 | 756.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,210.0 | 756.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,210.0 | 756.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,612.0 | 1,007.0 | 1.60× faster |
| isfinite | 1,024 elements | 299.9 | 187.1 | 1.60× faster |
| nvarray | 1,024 elements | 189.0 | 117.8 | 1.60× faster |
| log10 | 3 elements | 216.2 | 134.4 | 1.61× faster |
| copy | 1,024 elements | 412.3 | 256.3 | 1.61× faster |
| Output reuse: abs | 512 × 3, float64 | 436.0 | 270.7 | 1.61× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,461.0 | 907.0 | 1.61× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,033.7 | 3,124.0 | 1.61× faster |
| integer multiply | 1,024 elements, int64 | 542.1 | 336.4 | 1.61× faster |
| Output reuse: isnan | 512 × 3, float64 | 420.9 | 260.6 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,116.0 | 1,310.0 | 1.62× faster |
| Output reuse: rint | 512 × 3, float64 | 421.0 | 260.6 | 1.62× faster |
| minimum | 1,024 elements | 424.7 | 262.1 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,310.0 | 806.5 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 2,240.4 | 1,378.9 | 1.62× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,310.0 | 806.0 | 1.63× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.0 | 806.0 | 1.63× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,310.0 | 806.0 | 1.63× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,310.0 | 806.0 | 1.63× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,310.0 | 806.0 | 1.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,310.0 | 806.0 | 1.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,310.0 | 806.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,310.0 | 806.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,310.0 | 806.0 | 1.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,310.0 | 806.0 | 1.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,310.0 | 806.0 | 1.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,310.0 | 806.0 | 1.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,310.0 | 806.0 | 1.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,310.0 | 806.0 | 1.63× faster |
| array | 3 elements | 194.6 | 119.7 | 1.63× faster |
| fmax | 1,024 elements | 402.2 | 247.3 | 1.63× faster |
| Output reuse: square | 512 × 3, float64 | 441.0 | 270.7 | 1.63× faster |
| integer equal | 1,024 elements, int64 | 351.4 | 215.4 | 1.63× faster |
| deg2rad | 3 elements | 200.7 | 123.0 | 1.63× faster |
| random.rand | 1,024 elements | 3,705.7 | 2,266.9 | 1.63× faster |
| signbit | 1,024 elements | 286.9 | 175.5 | 1.63× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 360.5 | 220.3 | 1.64× faster |
| radians | 3 elements | 194.8 | 119.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,263.0 | 5,039.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,263.0 | 5,038.0 | 1.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,159.0 | 706.0 | 1.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,159.0 | 706.0 | 1.64× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,159.0 | 706.0 | 1.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,318.0 | 1,411.0 | 1.64× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,159.0 | 705.5 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,318.0 | 1,411.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,318.0 | 1,411.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,318.0 | 1,411.0 | 1.64× faster |
| integer greater equal | 1,024 elements, int64 | 355.6 | 216.4 | 1.64× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,159.0 | 705.0 | 1.64× faster |
| Output reuse: minimum | 512 × 3, float64 | 741.7 | 451.1 | 1.64× faster |
| arctan | 1,024 elements | 3,055.3 | 1,854.7 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 330.5 | 200.5 | 1.65× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 711.7 | 431.0 | 1.65× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,663.0 | 1,007.0 | 1.65× faster |
| Array method: copy | 3 elements | 153.8 | 93.1 | 1.65× faster |
| log1p | 3 elements | 217.2 | 131.4 | 1.65× faster |
| Output reuse: trunc | 512 × 3, float64 | 431.0 | 260.6 | 1.65× faster |
| Output reuse: floor | 512 × 3, float64 | 431.0 | 260.6 | 1.65× faster |
| Output reuse: ceil | 512 × 3, float64 | 431.0 | 260.6 | 1.65× faster |
| integer less equal | 1,024 elements, int64 | 361.5 | 218.2 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 631.5 | 380.9 | 1.66× faster |
| greater | 1,024 elements | 362.9 | 218.7 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,363.0 | 5,039.0 | 1.66× faster |
| greater equal | 1,024 elements | 364.0 | 219.3 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,364.0 | 5,038.0 | 1.66× faster |
| indices | 32 × 32 | 2,137.0 | 1,284.9 | 1.66× faster |
| Array method: copy | 1,024 elements | 292.9 | 176.1 | 1.66× faster |
| integer less | 1,024 elements, int64 | 357.8 | 215.0 | 1.66× faster |
| Output reuse: degrees | 8 × 3, float64 | 300.4 | 180.4 | 1.67× faster |
| in-place floor divide | 3 elements | 1,001.0 | 601.0 | 1.67× faster |
| in-place bitwise and | 3 elements | 1,001.0 | 601.0 | 1.67× faster |
| in-place bitwise or | 3 elements | 1,001.0 | 601.0 | 1.67× faster |
| in-place left shift | 3 elements | 1,001.0 | 601.0 | 1.67× faster |
| in-place right shift | 3 elements | 1,001.0 | 601.0 | 1.67× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,008.0 | 605.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,008.0 | 605.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,008.0 | 605.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,008.0 | 605.0 | 1.67× faster |
| sin out | 8 elements | 302.3 | 181.4 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,008.0 | 604.5 | 1.67× faster |
| Array method: all | 1,024 elements | 674.8 | 404.3 | 1.67× faster |
| equal | 1,024 elements | 363.0 | 216.9 | 1.67× faster |
| fmin | 1,024 elements | 404.7 | 241.7 | 1.67× faster |
| Array method: flatten | 3 elements | 156.9 | 93.7 | 1.67× faster |
| less equal | 1,024 elements | 363.3 | 216.9 | 1.67× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 420.6 | 250.6 | 1.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 751.8 | 446.0 | 1.69× faster |
| sqrt out | 8 elements | 272.1 | 161.2 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 655.0 | 1.69× faster |
| Arguments: empty like shape | 512 × 3, float64 | 340.5 | 200.3 | 1.70× faster |
| Output reuse: concatenate | 8 × 3, float64 | 511.2 | 300.7 | 1.70× faster |
| integer operator.greater | 1,024 elements, int64 | 378.9 | 222.7 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,061.0 | 4,736.0 | 1.70× faster |
| integer operator.less | 1,024 elements, int64 | 377.8 | 221.7 | 1.70× faster |
| integer operator.multiply | 1,024 elements, int64 | 573.3 | 335.4 | 1.71× faster |
| integer operator.greater equal | 1,024 elements, int64 | 380.7 | 222.5 | 1.71× faster |
| Output reuse: negative | 512 × 3, float64 | 446.1 | 260.6 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.0 | 706.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,209.0 | 706.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.0 | 706.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,209.0 | 706.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,209.0 | 706.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,209.0 | 706.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,209.0 | 706.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.0 | 706.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,209.0 | 706.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,209.0 | 706.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.0 | 706.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.0 | 706.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,209.0 | 706.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.0 | 706.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.0 | 706.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,209.0 | 706.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,209.0 | 706.0 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 360.5 | 210.5 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,209.0 | 705.5 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.0 | 705.5 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,209.0 | 705.5 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,209.0 | 705.5 | 1.71× faster |
| Output reuse: divmod | 8 × 3, float64 | 721.6 | 421.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,202.0 | 701.0 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,202.0 | 701.0 | 1.71× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 360.6 | 210.3 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,417.9 | 1,410.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,209.0 | 705.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,209.0 | 705.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,209.0 | 705.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,209.0 | 705.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,209.0 | 705.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,209.0 | 705.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,209.0 | 705.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,209.0 | 705.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,210.0 | 705.5 | 1.72× faster |
| mod | 3 elements | 221.9 | 129.3 | 1.72× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.0 | 705.0 | 1.72× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,210.0 | 705.0 | 1.72× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,210.0 | 705.0 | 1.72× faster |
| concatenate | 1,024 elements | 599.9 | 349.3 | 1.72× faster |
| Arguments: tobytes order | 8 × 3, float64 | 275.4 | 160.2 | 1.72× faster |
| arcsinh | 1,024 elements | 5,890.0 | 3,421.5 | 1.72× faster |
| integer operator.equal | 1,024 elements, int64 | 377.2 | 219.1 | 1.72× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 536.2 | 310.7 | 1.73× faster |
| remainder | 3 elements | 224.0 | 129.5 | 1.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,620.0 | 1,512.0 | 1.73× faster |
| copy | 3 elements | 267.8 | 154.5 | 1.73× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 520.8 | 300.4 | 1.73× faster |
| integer operator.less equal | 1,024 elements, int64 | 381.6 | 219.5 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,263.0 | 4,736.0 | 1.74× faster |
| Output reuse: sign | 8 × 3, float64 | 280.5 | 160.4 | 1.75× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,058.0 | 605.0 | 1.75× faster |
| exp | 3 elements | 220.2 | 125.9 | 1.75× faster |
| Output reuse: ceil | 8 × 3, float64 | 280.4 | 160.3 | 1.75× faster |
| Output reuse: square | 8 × 3, float64 | 280.6 | 160.4 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,410.0 | 806.0 | 1.75× faster |
| square | 1,024 elements | 360.6 | 206.1 | 1.75× faster |
| Output reuse: logical not | 8 × 3, float64 | 280.7 | 160.4 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,411.0 | 806.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,411.0 | 806.0 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,411.0 | 806.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,411.0 | 806.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,411.0 | 806.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,411.0 | 806.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,411.0 | 806.0 | 1.75× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 436.7 | 249.3 | 1.75× faster |
| rint | 1,024 elements | 337.5 | 192.1 | 1.76× faster |
| where(condition): 1d | 8 elements | 292.3 | 166.3 | 1.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,693.0 | 962.4 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,020.9 | 5,111.8 | 1.76× faster |
| Output reuse: equal | 512 × 3, float64 | 531.2 | 300.7 | 1.77× faster |
| not equal | 1,024 elements | 368.3 | 208.3 | 1.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,158.9 | 655.1 | 1.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,318.0 | 1,310.0 | 1.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,318.0 | 1,310.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,318.0 | 1,310.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,318.0 | 1,310.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,318.0 | 1,310.0 | 1.77× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,318.0 | 1,310.0 | 1.77× faster |
| bitwise or | 1,024 elements | 438.2 | 247.5 | 1.77× faster |
| integer not equal | 1,024 elements, int64 | 439.7 | 247.6 | 1.78× faster |
| Output reuse: isinf | 8 × 3, float64 | 285.6 | 160.4 | 1.78× faster |
| Output reuse: vecdot | 8 × 3, float64 | 501.2 | 280.7 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,520.0 | 1,411.0 | 1.79× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.4 | 140.2 | 1.79× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,260.0 | 705.0 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,465.0 | 4,736.0 | 1.79× faster |
| Output reuse: log | 8 × 3, float64 | 340.5 | 190.5 | 1.79× faster |
| Output reuse: log2 | 8 × 3, float64 | 340.5 | 190.5 | 1.79× faster |
| Arguments: fromiter count | 8 Python integers | 520.8 | 290.4 | 1.79× faster |
| size | 1,024 elements | 171.0 | 95.3 | 1.79× faster |
| divide | 3 elements | 212.9 | 118.4 | 1.80× faster |
| arctan2 | 3 elements | 231.9 | 128.9 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,721.0 | 1,512.0 | 1.80× faster |
| Output reuse: less | 512 × 3, float64 | 541.2 | 300.7 | 1.80× faster |
| Output reuse: greater equal | 512 × 3, float64 | 541.2 | 300.7 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,627.0 | 2,015.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,627.0 | 2,015.0 | 1.80× faster |
| Output reuse: greater | 512 × 3, float64 | 541.3 | 300.7 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,721.0 | 1,511.5 | 1.80× faster |
| trunc | 1,024 elements | 368.6 | 204.6 | 1.80× faster |
| ndim | 3 elements | 141.9 | 78.7 | 1.80× faster |
| Output reuse: abs | 8 × 3, float64 | 280.4 | 155.4 | 1.80× faster |
| Output reuse: sqrt | 8 × 3, float64 | 280.4 | 155.4 | 1.80× faster |
| rad2deg | 3 elements | 196.5 | 108.9 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,465.0 | 4,686.0 | 1.81× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,822.0 | 1,562.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,736.0 | 2,620.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,736.0 | 2,620.0 | 1.81× faster |
| Output reuse: tan | 512 × 3, float64 | 5,026.7 | 2,776.5 | 1.81× faster |
| true divide | 3 elements | 214.9 | 118.7 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,923.0 | 1,613.0 | 1.81× faster |
| fromiter | 3 elements | 378.9 | 208.8 | 1.81× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 221.2 | 121.7 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,023.0 | 1,663.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,023.0 | 1,663.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,023.0 | 1,663.0 | 1.82× faster |
| size | 3 elements | 172.5 | 94.8 | 1.82× faster |
| integer minimum | 1,024 elements, int64 | 399.0 | 219.2 | 1.82× faster |
| integer add | 3 elements, int64 | 215.9 | 118.6 | 1.82× faster |
| degrees | 3 elements | 197.9 | 108.7 | 1.82× faster |
| Output reuse: fmin | 512 × 3, float64 | 731.7 | 400.9 | 1.83× faster |
| integer maximum | 1,024 elements, int64 | 399.6 | 218.8 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,565.5 | 4,686.0 | 1.83× faster |
| Output reuse: less equal | 512 × 3, float64 | 541.3 | 295.7 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 605.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 605.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,108.0 | 605.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,217.0 | 1,210.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 605.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,109.0 | 605.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,109.0 | 605.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,109.0 | 605.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,109.0 | 605.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,109.0 | 605.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,109.0 | 605.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,109.0 | 605.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,109.0 | 605.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,433.0 | 2,418.0 | 1.83× faster |
| true divide | 1,024 elements | 421.4 | 229.8 | 1.83× faster |
| empty like | 3 elements | 178.9 | 97.2 | 1.84× faster |
| Output reuse: tan | 8 × 3, float64 | 350.5 | 190.4 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 350.5 | 190.4 | 1.84× faster |
| Output reuse: expm1 | 8 × 3, float64 | 350.6 | 190.4 | 1.84× faster |
| less | 1,024 elements | 383.2 | 208.1 | 1.84× faster |
| integer operator.not equal | 1,024 elements, int64 | 403.8 | 218.9 | 1.84× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,418.0 | 1,310.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,418.0 | 1,310.0 | 1.85× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,209.0 | 655.0 | 1.85× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,209.0 | 655.0 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,419.0 | 1,310.0 | 1.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,419.0 | 1,310.0 | 1.85× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,310.0 | 706.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,310.0 | 706.0 | 1.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,310.0 | 706.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,310.0 | 706.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,620.0 | 1,411.0 | 1.86× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,620.0 | 1,411.0 | 1.86× faster |
| arcsin | 3 elements | 208.6 | 112.3 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.0 | 705.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,310.0 | 705.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,310.0 | 705.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,310.0 | 705.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.0 | 705.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,310.0 | 705.0 | 1.86× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 791.2 | 425.6 | 1.86× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,350.4 | 725.6 | 1.86× faster |
| exp | 1,024 elements | 3,036.3 | 1,631.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,721.0 | 1,461.0 | 1.86× faster |
| unique: return counts | 512 elements | 6,187.7 | 3,320.6 | 1.86× faster |
| Arguments: take clip | 512 × 3, float64 | 1,642.4 | 881.3 | 1.86× faster |
| Output reuse: negative | 8 × 3, float64 | 280.4 | 150.4 | 1.86× faster |
| Output reuse: positive | 8 × 3, float64 | 280.4 | 150.4 | 1.86× faster |
| Output reuse: trunc | 8 × 3, float64 | 280.4 | 150.4 | 1.86× faster |
| Output reuse: floor | 8 × 3, float64 | 280.4 | 150.4 | 1.86× faster |
| Output reuse: rint | 8 × 3, float64 | 280.4 | 150.4 | 1.86× faster |
| Output reuse: isnan | 8 × 3, float64 | 280.4 | 150.4 | 1.86× faster |
| Output reuse: signbit | 8 × 3, float64 | 280.6 | 150.4 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,821.0 | 1,512.0 | 1.87× faster |
| Output reuse: isfinite | 8 × 3, float64 | 280.7 | 150.4 | 1.87× faster |
| Output reuse: invert | 8 × 3, int64 | 280.7 | 150.4 | 1.87× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,822.0 | 1,511.0 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,666.0 | 4,636.0 | 1.87× faster |
| subtract | 1,024 elements | 407.7 | 217.9 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 751.7 | 401.0 | 1.87× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,511.0 | 806.0 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 751.1 | 400.6 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 751.1 | 400.6 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,023.0 | 1,612.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,023.0 | 1,612.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,023.0 | 1,612.0 | 1.88× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,512.0 | 806.0 | 1.88× faster |
| Output reuse: sign | 512 × 3, float64 | 847.0 | 451.1 | 1.88× faster |
| concatenate | 3 elements | 348.8 | 185.4 | 1.88× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 641.0 | 340.5 | 1.88× faster |
| integer multiply | 3 elements, int64 | 211.5 | 112.2 | 1.89× faster |
| expm1 | 1,024 elements | 3,386.9 | 1,794.5 | 1.89× faster |
| Output reuse: exp | 8 × 3, float64 | 340.5 | 180.4 | 1.89× faster |
| isnan | 3 elements | 206.6 | 109.3 | 1.89× faster |
| square | 3 elements | 207.6 | 109.8 | 1.89× faster |
| ndim | 1,024 elements | 158.5 | 83.8 | 1.89× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 701.7 | 370.8 | 1.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,671.0 | 1,411.0 | 1.89× faster |
| Output reuse: sin | 8 × 3, float64 | 360.5 | 190.4 | 1.89× faster |
| Output reuse: cos | 8 × 3, float64 | 360.5 | 190.4 | 1.89× faster |
| Output reuse: exp | 512 × 3, float64 | 4,099.5 | 2,165.1 | 1.89× faster |
| integer subtract | 3 elements, int64 | 218.1 | 115.0 | 1.90× faster |
| integer operator.subtract | 1,024 elements, int64 | 490.8 | 258.7 | 1.90× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,719.0 | 8,263.0 | 1.90× faster |
| Output reuse: sinh | 8 × 3, float64 | 400.6 | 210.5 | 1.90× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,116.0 | 1,108.0 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,116.0 | 1,108.0 | 1.91× faster |
| integer add | 1,024 elements, int64 | 434.5 | 227.5 | 1.91× faster |
| integer power | 3 elements, int64 | 218.0 | 114.0 | 1.91× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 320.5 | 167.0 | 1.92× faster |
| isinf | 3 elements | 207.1 | 107.8 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,519.0 | 1,310.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,519.0 | 1,310.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,519.5 | 1,310.0 | 1.92× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,898.0 | 6,701.0 | 1.92× faster |
| isfinite | 3 elements | 207.6 | 107.8 | 1.93× faster |
| arctan | 3 elements | 208.6 | 108.3 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,721.0 | 1,411.0 | 1.93× faster |
| Output reuse: clip | 512 × 3, float64 | 1,623.8 | 842.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,721.0 | 1,410.5 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,721.0 | 1,410.0 | 1.93× faster |
| Output reuse: fabs | 8 × 3, float64 | 290.7 | 150.4 | 1.93× faster |
| rint | 3 elements | 213.2 | 110.3 | 1.93× faster |
| logical xor | 3 elements | 218.6 | 113.0 | 1.93× faster |
| empty like | 1,024 elements | 201.0 | 103.7 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,975.5 | 5,139.0 | 1.94× faster |
| log | 3 elements | 211.2 | 108.8 | 1.94× faster |
| where(condition): 1d | 512 elements | 1,007.8 | 519.0 | 1.94× faster |
| expm1 | 3 elements | 215.2 | 110.8 | 1.94× faster |
| Output reuse: arccos | 8 × 3, float64 | 370.5 | 190.4 | 1.95× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,906.4 | 2,007.1 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 201.1 | 103.3 | 1.95× faster |
| Array method: astype | 3 elements | 200.4 | 102.9 | 1.95× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,588.0 | 5,945.5 | 1.95× faster |
| Arguments: transpose axes | 8 × 3, float64 | 390.6 | 200.3 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 400.6 | 205.3 | 1.95× faster |
| frombuffer.writable | 3 elements | 164.5 | 84.3 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,868.0 | 4,534.0 | 1.96× faster |
| signbit | 3 elements | 208.1 | 106.3 | 1.96× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 706.6 | 360.8 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 471.1 | 240.5 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,875.0 | 5,039.0 | 1.96× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,570.0 | 1,310.0 | 1.96× faster |
| floor divide | 3 elements | 226.1 | 115.2 | 1.96× faster |
| logical or | 1,024 elements | 674.5 | 343.5 | 1.96× faster |
| operator.divmod | 3 elements | 502.6 | 255.6 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 591.4 | 300.7 | 1.97× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,376.0 | 1,713.0 | 1.97× faster |
| abs | 1,024 elements | 345.6 | 175.1 | 1.97× faster |
| frombuffer.writable | 1,024 elements | 164.5 | 83.3 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,573.0 | 4,837.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,673.0 | 4,887.0 | 1.98× faster |
| random.uniform | 1,024 elements | 4,608.6 | 2,326.6 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,294.6 | 3,177.4 | 1.98× faster |
| logical or | 3 elements | 220.1 | 110.9 | 1.98× faster |
| logical and | 1,024 elements | 688.9 | 344.9 | 2.00× faster |
| Output reuse: log10 | 8 × 3, float64 | 380.6 | 190.5 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.0 | 605.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,209.0 | 605.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,209.0 | 605.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,209.0 | 605.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,411.0 | 706.0 | 2.00× faster |
| negative | 1,024 elements | 341.5 | 170.8 | 2.00× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,261.0 | 10,631.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,016.0 | 1,008.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,620.0 | 1,310.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,620.0 | 1,310.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,620.0 | 1,310.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,620.0 | 1,310.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,620.0 | 1,310.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,411.0 | 705.5 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,814.0 | 907.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,023.0 | 1,511.5 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,418.0 | 1,209.0 | 2.00× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 500.8 | 250.4 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 420.6 | 210.3 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 521.2 | 260.6 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 461.1 | 230.5 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 380.5 | 190.2 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,721.0 | 1,360.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,217.0 | 1,108.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,217.0 | 1,108.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,217.0 | 1,108.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,411.0 | 705.0 | 2.00× faster |
| integer divide | 1,024 elements, int64 | 1,084.0 | 539.8 | 2.01× faster |
| integer true divide | 1,024 elements, int64 | 1,084.9 | 540.1 | 2.01× faster |
| fmin.different | 1,024 elements | 427.3 | 212.7 | 2.01× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,952.9 | 971.5 | 2.01× faster |
| integer negative | 1,024 elements, int64 | 346.0 | 172.0 | 2.01× faster |
| Array method: max | 1,024 elements | 417.7 | 205.6 | 2.03× faster |
| integer operator.add | 1,024 elements, int64 | 452.3 | 222.5 | 2.03× faster |
| Array method: min | 1,024 elements | 419.6 | 206.4 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,146.0 | 3,023.0 | 2.03× faster |
| log2 | 3 elements | 218.2 | 107.3 | 2.03× faster |
| absolute | 1,024 elements | 356.3 | 175.2 | 2.03× faster |
| integer equal | 3 elements, int64 | 220.1 | 108.2 | 2.03× faster |
| integer pow | 3 elements, int64 | 217.8 | 107.0 | 2.04× faster |
| right shift | 3 elements | 216.2 | 106.1 | 2.04× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,088.3 | 534.0 | 2.04× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,670.0 | 1,310.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,267.0 | 1,109.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,267.0 | 1,108.0 | 2.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,596.0 | 6,147.0 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 3,505.1 | 1,708.1 | 2.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,185.0 | 5,442.0 | 2.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,185.0 | 5,441.0 | 2.06× faster |
| integer operator.negative | 1,024 elements, int64 | 350.0 | 169.9 | 2.06× faster |
| 2D vector component-wise division | pre-existing rows | 239.3 | 115.9 | 2.06× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,923.0 | 1,411.0 | 2.07× faster |
| divide | 1,024 elements | 439.6 | 212.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,720.5 | 1,310.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,721.0 | 1,310.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,721.0 | 1,310.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,721.0 | 1,310.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,721.0 | 1,310.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,721.0 | 1,310.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,721.0 | 1,310.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,721.0 | 1,310.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,721.0 | 1,310.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,721.0 | 1,310.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,721.0 | 1,310.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,721.0 | 1,310.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,721.0 | 1,310.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,721.0 | 1,310.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,721.0 | 1,310.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,721.0 | 1,310.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,721.0 | 1,310.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,721.0 | 1,310.0 | 2.08× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 811.2 | 390.5 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,720.5 | 1,309.5 | 2.08× faster |
| ceil | 1,024 elements | 347.7 | 167.2 | 2.08× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,260.0 | 605.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,519.0 | 1,209.0 | 2.08× faster |
| 3D vector component-wise division | pre-existing rows | 240.2 | 115.2 | 2.09× faster |
| log1p | 1,024 elements | 4,488.2 | 2,151.1 | 2.09× faster |
| minimum | 3 elements | 224.4 | 107.5 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,108.0 | 6,752.0 | 2.09× faster |
| integer operator.add | 3 elements, int64 | 241.6 | 115.6 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,318.0 | 1,109.0 | 2.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 927.1 | 443.3 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,011.6 | 2,395.6 | 2.09× faster |
| logical not | 1,024 elements | 612.6 | 292.6 | 2.09× faster |
| integer floor divide | 3 elements, int64 | 219.4 | 104.6 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,116.0 | 1,008.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,116.0 | 1,008.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,116.0 | 1,008.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,116.0 | 1,008.0 | 2.10× faster |
| Array method: astype | 1,024 elements | 410.7 | 195.6 | 2.10× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,132.8 | 539.4 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,116.0 | 1,007.0 | 2.10× faster |
| hypot | 3 elements | 220.7 | 105.0 | 2.10× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.6 | 190.3 | 2.11× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.6 | 190.3 | 2.11× faster |
| reshape | 1,024 elements | 460.4 | 218.7 | 2.11× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.9 | 190.4 | 2.11× faster |
| left shift | 3 elements | 217.7 | 103.2 | 2.11× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 380.8 | 180.4 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,915.0 | 906.5 | 2.11× faster |
| sign | 1,024 elements | 630.7 | 298.4 | 2.11× faster |
| bitwise or | 3 elements | 215.9 | 102.1 | 2.11× faster |
| bitwise and | 3 elements | 217.4 | 102.8 | 2.11× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,771.0 | 1,310.0 | 2.12× faster |
| column stack | 1,024 elements | 1,523.5 | 718.7 | 2.12× faster |
| right shift | 1,024 elements | 494.1 | 233.0 | 2.12× faster |
| bitwise xor | 3 elements | 215.8 | 101.7 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,426.0 | 1,613.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,570.0 | 1,209.5 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,426.0 | 1,612.0 | 2.13× faster |
| integer mod | 3 elements, int64 | 208.0 | 97.7 | 2.13× faster |
| operator.left shift | 1,024 elements | 485.5 | 228.0 | 2.13× faster |
| floor | 1,024 elements | 344.6 | 161.8 | 2.13× faster |
| left shift | 1,024 elements | 458.4 | 214.7 | 2.14× faster |
| Output reuse: log | 512 × 3, float64 | 4,540.5 | 2,124.9 | 2.14× faster |
| integer operator.multiply | 3 elements, int64 | 239.8 | 112.2 | 2.14× faster |
| where(condition): 2d | 8 × 2 | 463.6 | 216.7 | 2.14× faster |
| tan | 3 elements | 201.4 | 94.1 | 2.14× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,332.0 | 620.9 | 2.15× faster |
| isscalar | 1,024 elements | 472.9 | 220.2 | 2.15× faster |
| logical and | 3 elements | 221.8 | 103.1 | 2.15× faster |
| integer less | 3 elements, int64 | 208.7 | 97.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,821.0 | 1,310.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,822.0 | 1,310.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,822.0 | 1,310.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,822.0 | 1,310.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,822.0 | 1,310.0 | 2.15× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,411.0 | 655.0 | 2.15× faster |
| integer operator.subtract | 3 elements, int64 | 241.5 | 112.1 | 2.15× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,476.0 | 1,613.0 | 2.15× faster |
| cos | 3 elements | 207.6 | 96.2 | 2.16× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,296.9 | 600.9 | 2.16× faster |
| logical not | 3 elements | 198.3 | 91.7 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,371.0 | 4,333.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,371.0 | 4,333.0 | 2.16× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 937.2 | 433.3 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,681.0 | 4,937.0 | 2.16× faster |
| Output reuse: power | 512 × 3, float64 | 9,005.9 | 4,159.6 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,620.0 | 1,210.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,310.0 | 605.0 | 2.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,965.0 | 907.0 | 2.17× faster |
| Output reuse: fmin | 8 × 3, float64 | 390.9 | 180.4 | 2.17× faster |
| Output reuse: copysign | 8 × 3, float64 | 390.9 | 180.4 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,620.0 | 1,209.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,620.0 | 1,209.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,620.0 | 1,209.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,620.0 | 1,209.0 | 2.17× faster |
| sin | 3 elements | 200.9 | 92.7 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,968.5 | 4,132.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,969.0 | 4,132.0 | 2.17× faster |
| integer maximum | 3 elements, int64 | 222.1 | 102.2 | 2.17× faster |
| integer minimum | 3 elements, int64 | 223.3 | 102.7 | 2.17× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,805.0 | 6,348.0 | 2.17× faster |
| arccos | 1,024 elements | 3,979.4 | 1,828.0 | 2.18× faster |
| operator.xor | 3 elements | 237.8 | 109.2 | 2.18× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,092.0 | 5,542.5 | 2.18× faster |
| maximum | 3 elements | 220.5 | 101.0 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,581.0 | 4,837.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,318.0 | 1,058.0 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,379.0 | 4,736.0 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,872.0 | 1,310.0 | 2.19× faster |
| shape | 1,024 elements | 157.5 | 71.7 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,217.0 | 1,008.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,217.0 | 1,008.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,217.0 | 1,008.0 | 2.20× faster |
| interp.periodic | 1,024 elements | 21,021.3 | 9,549.2 | 2.20× faster |
| isscalar | 3 elements | 507.0 | 230.2 | 2.20× faster |
| integer remainder | 3 elements, int64 | 219.4 | 99.6 | 2.20× faster |
| integer greater | 3 elements, int64 | 222.8 | 100.9 | 2.21× faster |
| integer not equal | 3 elements, int64 | 221.4 | 100.2 | 2.21× faster |
| shape | 3 elements | 157.5 | 71.2 | 2.21× faster |
| operator.right shift | 1,024 elements | 501.2 | 226.5 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,247.0 | 2,822.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,124.0 | 1,411.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,124.0 | 1,411.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,124.0 | 1,411.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,124.0 | 1,411.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,124.0 | 1,411.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,124.0 | 1,411.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,123.0 | 1,410.5 | 2.21× faster |
| integer less equal | 3 elements, int64 | 220.7 | 99.6 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,665.0 | 9,774.0 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,294.0 | 5,542.0 | 2.22× faster |
| integer positive | 3 elements, int64 | 198.5 | 89.4 | 2.22× faster |
| Output reuse: add | 8 × 3, float64 | 400.9 | 180.4 | 2.22× faster |
| Output reuse: multiply | 8 × 3, float64 | 401.0 | 180.4 | 2.22× faster |
| integer operator.power | 3 elements, int64 | 233.9 | 104.9 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,922.0 | 1,310.0 | 2.23× faster |
| arccos | 3 elements | 206.9 | 92.7 | 2.23× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,915.0 | 857.0 | 2.23× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,915.0 | 856.5 | 2.24× faster |
| greater equal | 3 elements | 223.7 | 100.0 | 2.24× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,915.0 | 856.0 | 2.24× faster |
| operator.floordiv | 3 elements | 230.1 | 102.8 | 2.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,821.0 | 1,259.5 | 2.24× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,121.7 | 500.7 | 2.24× faster |
| equal | 3 elements | 219.8 | 98.0 | 2.24× faster |
| atleast 1d | 3 elements | 174.4 | 77.7 | 2.24× faster |
| sign | 3 elements | 199.4 | 88.8 | 2.25× faster |
| less equal | 3 elements | 221.2 | 98.5 | 2.25× faster |
| greater | 3 elements | 221.7 | 98.7 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,814.0 | 807.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,814.0 | 806.5 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,721.0 | 1,209.5 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,720.0 | 1,209.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,720.5 | 1,209.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,720.5 | 1,209.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,628.0 | 1,612.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,721.0 | 1,209.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,814.0 | 806.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,814.0 | 806.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,814.0 | 806.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,814.0 | 806.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,814.0 | 806.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,814.0 | 806.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,814.0 | 806.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,814.0 | 806.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,814.0 | 806.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,803.0 | 801.0 | 2.25× faster |
| vstack | 1,024 elements | 1,404.8 | 622.9 | 2.26× faster |
| Output reuse: power | 8 × 3, float64 | 531.2 | 235.5 | 2.26× faster |
| bitwise not | 3 elements | 201.0 | 89.1 | 2.26× faster |
| integer negative | 3 elements, int64 | 201.5 | 89.3 | 2.26× faster |
| invert | 3 elements | 196.8 | 87.2 | 2.26× faster |
| Output reuse: right shift | 512 × 3, int64 | 701.6 | 310.7 | 2.26× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,533.8 | 1,121.7 | 2.26× faster |
| atleast 1d | 1,024 elements | 174.9 | 77.2 | 2.27× faster |
| positive | 3 elements | 197.6 | 87.1 | 2.27× faster |
| integer absolute | 3 elements, int64 | 195.7 | 86.2 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,519.0 | 1,109.0 | 2.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,519.0 | 1,108.5 | 2.27× faster |
| integer positive | 1,024 elements, int64 | 390.6 | 171.5 | 2.28× faster |
| integer divmod | 3 elements, int64 | 546.0 | 239.5 | 2.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,418.5 | 1,058.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,224.5 | 1,410.5 | 2.29× faster |
| less | 3 elements | 226.4 | 98.9 | 2.29× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,851.0 | 8,666.0 | 2.29× faster |
| Output reuse: subtract | 8 × 3, float64 | 390.9 | 170.4 | 2.29× faster |
| Output reuse: divide | 8 × 3, float64 | 390.9 | 170.4 | 2.29× faster |
| Output reuse: hypot | 8 × 3, float64 | 461.0 | 200.5 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,318.0 | 1,008.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,318.0 | 1,008.0 | 2.30× faster |
| copysign | 3 elements | 234.2 | 101.8 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,477.0 | 1,511.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,023.0 | 1,310.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,023.0 | 1,310.0 | 2.31× faster |
| sum method: out | 8 × 4 × 3, float64 | 906.9 | 393.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,023.5 | 1,310.0 | 2.31× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 253.8 | 109.8 | 2.31× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,864.0 | 806.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,864.0 | 806.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,864.0 | 806.0 | 2.31× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,864.0 | 806.0 | 2.31× faster |
| integer abs | 3 elements, int64 | 200.5 | 86.6 | 2.32× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,570.0 | 1,109.0 | 2.32× faster |
| integer absolute | 1,024 elements, int64 | 395.3 | 170.3 | 2.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 721.0 | 310.5 | 2.32× faster |
| Output reuse: left shift | 512 × 3, int64 | 721.6 | 310.7 | 2.32× faster |
| fmin.different | 3 elements | 240.2 | 103.3 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,441.9 | 4,049.4 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,411.0 | 605.0 | 2.33× faster |
| result type | 1,024 elements | 149.5 | 64.0 | 2.34× faster |
| operator.left shift | 3 elements | 240.1 | 102.6 | 2.34× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,540.5 | 1,934.5 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,515.0 | 3,627.5 | 2.35× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,015.0 | 857.0 | 2.35× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,015.0 | 857.0 | 2.35× faster |
| integer operator.bitwise or | 3 elements, int64 | 240.2 | 102.1 | 2.35× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.9 | 170.4 | 2.35× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.9 | 170.4 | 2.35× faster |
| Arguments: astype dtype | 512 × 3, float64 | 600.9 | 255.4 | 2.35× faster |
| atleast 2d | 1,024 elements | 327.8 | 139.3 | 2.35× faster |
| log | 1,024 elements | 3,225.9 | 1,370.7 | 2.35× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,016.0 | 856.5 | 2.35× faster |
| result type | 3 elements | 150.0 | 63.7 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,325.0 | 1,411.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,325.0 | 1,411.0 | 2.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,326.0 | 1,411.0 | 2.36× faster |
| integer operator.bitwise and | 3 elements, int64 | 240.0 | 101.8 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,918.0 | 3,779.0 | 2.36× faster |
| sqrt | 3 elements | 193.8 | 82.1 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,620.0 | 1,109.0 | 2.36× faster |
| power | 3 elements | 223.5 | 94.6 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,619.5 | 1,108.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,620.0 | 1,108.0 | 2.36× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,522.8 | 2,335.4 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,774.0 | 4,132.0 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,775.0 | 4,131.0 | 2.37× faster |
| 2D vector absolute value | pre-existing rows | 202.0 | 85.3 | 2.37× faster |
| pow | 3 elements | 215.7 | 91.0 | 2.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,448.0 | 2,720.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,914.5 | 807.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,915.0 | 807.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,915.0 | 807.0 | 2.37× faster |
| atleast 2d | 3 elements | 331.8 | 139.8 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,915.0 | 806.5 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,914.0 | 806.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,914.0 | 806.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,914.0 | 806.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,914.0 | 806.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,914.0 | 806.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,914.0 | 806.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,914.0 | 806.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,914.0 | 806.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,914.0 | 806.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,914.0 | 806.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,914.0 | 806.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,914.0 | 806.0 | 2.37× faster |
| Arguments: reshape copy | 512 × 3, float64 | 951.4 | 400.6 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,914.5 | 806.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,914.5 | 806.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,914.5 | 806.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,914.5 | 806.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,914.5 | 806.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,914.5 | 806.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,915.0 | 806.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,915.0 | 806.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,915.0 | 806.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,915.0 | 806.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,915.0 | 806.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,915.0 | 806.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,915.0 | 806.0 | 2.38× faster |
| Output reuse: cos | 512 × 3, float64 | 4,906.3 | 2,064.8 | 2.38× faster |
| integer operator.remainder | 3 elements, int64 | 236.9 | 99.6 | 2.38× faster |
| vstack | 3 elements | 1,070.5 | 449.5 | 2.38× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,315.4 | 972.2 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,123.0 | 1,310.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,123.5 | 1,310.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,124.0 | 1,310.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,124.0 | 1,310.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,124.0 | 1,310.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,124.0 | 1,310.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,333.0 | 1,813.0 | 2.39× faster |
| integer operator.less | 3 elements, int64 | 238.2 | 99.6 | 2.39× faster |
| integer operator.positive | 1,024 elements, int64 | 393.7 | 164.6 | 2.39× faster |
| unravel index | 3 elements | 454.9 | 190.1 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,127.0 | 4,232.0 | 2.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,549.0 | 8,162.0 | 2.40× faster |
| integer operator.greater | 3 elements, int64 | 240.7 | 100.4 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,418.0 | 1,008.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,418.0 | 1,008.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,418.0 | 1,008.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,418.0 | 1,008.0 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,419.0 | 1,008.0 | 2.40× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,068.0 | 3,778.5 | 2.40× faster |
| integer operator.not equal | 3 elements, int64 | 239.9 | 99.9 | 2.40× faster |
| negative | 3 elements | 197.7 | 82.3 | 2.40× faster |
| nonzero | 3 elements | 358.1 | 149.0 | 2.40× faster |
| integer operator.equal | 3 elements, int64 | 239.7 | 99.7 | 2.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,670.0 | 1,109.0 | 2.41× faster |
| abs | 3 elements | 204.7 | 85.0 | 2.41× faster |
| integer operator.greater equal | 3 elements, int64 | 241.9 | 100.4 | 2.41× faster |
| integer operator.less equal | 3 elements, int64 | 240.0 | 99.6 | 2.41× faster |
| copysign | 1,024 elements | 675.6 | 279.9 | 2.41× faster |
| bitwise invert | 1,024 elements | 400.9 | 166.0 | 2.42× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,370.5 | 3,879.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,766.0 | 3,628.0 | 2.42× faster |
| column stack | 3 elements | 1,002.3 | 414.5 | 2.42× faster |
| Output reuse: copysign | 512 × 3, float64 | 922.2 | 380.9 | 2.42× faster |
| 3D vector absolute value | pre-existing rows | 205.6 | 84.9 | 2.42× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,983.0 | 4,535.0 | 2.42× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,983.0 | 4,534.5 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,174.0 | 1,310.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,174.0 | 1,310.0 | 2.42× faster |
| count nonzero | 3 elements | 195.6 | 80.7 | 2.42× faster |
| reshape | 3 elements | 483.0 | 199.1 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,426.0 | 1,411.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,426.0 | 1,411.0 | 2.43× faster |
| integer operator.absolute | 1,024 elements, int64 | 405.0 | 166.7 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,817.0 | 3,628.0 | 2.43× faster |
| divmod | 1,024 elements | 4,409.7 | 1,813.9 | 2.43× faster |
| log2 | 1,024 elements | 3,327.7 | 1,368.2 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,573.0 | 3,929.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,965.0 | 806.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,965.0 | 806.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,965.0 | 806.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,965.0 | 806.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,965.0 | 806.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,965.0 | 806.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,965.0 | 806.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,965.0 | 806.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,965.0 | 806.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,965.0 | 806.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,965.0 | 806.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,965.0 | 806.0 | 2.44× faster |
| bitwise not | 1,024 elements | 409.5 | 167.9 | 2.44× faster |
| absolute | 3 elements | 206.2 | 84.5 | 2.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,182.8 | 484.0 | 2.44× faster |
| invert | 1,024 elements | 396.9 | 162.3 | 2.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,623.0 | 3,929.9 | 2.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,379.0 | 4,232.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,721.0 | 1,109.0 | 2.45× faster |
| Array method: min | 3 elements | 320.8 | 130.7 | 2.45× faster |
| pow | 1,024 elements | 5,803.4 | 2,364.3 | 2.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,720.0 | 1,108.0 | 2.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,720.0 | 1,108.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,387.0 | 4,635.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,224.0 | 1,310.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,224.0 | 1,310.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,224.0 | 1,310.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,224.0 | 1,310.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,224.5 | 1,310.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,224.5 | 1,310.0 | 2.46× faster |
| not equal | 3 elements | 225.0 | 91.3 | 2.46× faster |
| power | 1,024 elements | 6,097.4 | 2,474.0 | 2.46× faster |
| Array method: max | 3 elements | 321.0 | 130.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,464.0 | 3,426.5 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,232.0 | 1,713.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,232.0 | 1,713.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,231.5 | 1,712.5 | 2.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,116.0 | 856.0 | 2.47× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,116.0 | 856.0 | 2.47× faster |
| full | 1,024 elements | 598.9 | 242.1 | 2.47× faster |
| integer operator.negative | 3 elements, int64 | 212.9 | 86.0 | 2.48× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,620.0 | 1,058.0 | 2.48× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,620.0 | 1,058.0 | 2.48× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,620.0 | 1,058.0 | 2.48× faster |
| bool | scalar 3 | 159.0 | 64.2 | 2.48× faster |
| operator.right shift | 3 elements | 263.2 | 105.9 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,515.0 | 3,426.0 | 2.49× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,018.0 | 3,627.0 | 2.49× faster |
| floor | 3 elements | 197.7 | 79.2 | 2.50× faster |
| integer operator.invert | 3 elements, int64 | 214.6 | 85.9 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,015.0 | 806.5 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,015.0 | 806.5 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,015.0 | 806.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,015.0 | 806.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,015.0 | 806.5 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,015.0 | 806.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,519.0 | 1,008.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,519.0 | 1,008.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,015.0 | 806.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,015.0 | 806.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,015.0 | 806.0 | 2.50× faster |
| Output reuse: equal | 8 × 3, float64 | 401.0 | 160.4 | 2.50× faster |
| around.decimals | 1,024 elements | 1,863.7 | 745.3 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,015.5 | 806.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,015.5 | 806.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,015.5 | 806.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,771.0 | 1,108.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,016.0 | 806.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,016.0 | 806.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,016.0 | 806.0 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,588.3 | 1,433.4 | 2.50× faster |
| arange | 3 elements | 241.0 | 96.2 | 2.51× faster |
| add | 3 elements | 217.9 | 86.8 | 2.51× faster |
| integer abs | 1,024 elements, int64 | 395.4 | 157.5 | 2.51× faster |
| frombuffer | 3 elements | 190.1 | 75.7 | 2.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,631.0 | 4,232.5 | 2.51× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,379.0 | 4,132.0 | 2.51× faster |
| integer divmod | 1,024 elements, int64 | 1,681.0 | 669.0 | 2.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,875.0 | 3,930.0 | 2.51× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,370.0 | 3,728.0 | 2.51× faster |
| ceil | 3 elements | 204.4 | 81.3 | 2.51× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,426.0 | 1,360.5 | 2.52× faster |
| array equal | 1,024 elements | 920.3 | 364.6 | 2.52× faster |
| hypot | 1,024 elements | 3,657.3 | 1,447.6 | 2.53× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,585.0 | 1,814.0 | 2.53× faster |
| frombuffer | 1,024 elements | 189.1 | 74.7 | 2.53× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,914.0 | 756.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,325.0 | 1,310.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,325.0 | 1,310.0 | 2.54× faster |
| diag | 3 elements | 669.6 | 263.8 | 2.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,976.0 | 3,930.0 | 2.54× faster |
| bitwise invert | 3 elements | 218.4 | 86.0 | 2.54× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,822.0 | 1,109.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,821.0 | 1,108.5 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,822.0 | 1,108.5 | 2.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,821.0 | 1,108.0 | 2.55× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,821.0 | 1,108.0 | 2.55× faster |
| integer operator.invert | 1,024 elements, int64 | 414.2 | 162.6 | 2.55× faster |
| arctan2 | 1,024 elements | 6,985.9 | 2,740.9 | 2.55× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 977.5 | 382.9 | 2.55× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,636.0 | 1,814.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,542.0 | 2,166.5 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,224.0 | 1,260.0 | 2.56× faster |
| round.decimals | 1,024 elements | 1,898.3 | 741.3 | 2.56× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.9 | 160.4 | 2.56× faster |
| operator.divmod | 1,024 elements | 1,688.9 | 659.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,066.0 | 806.0 | 2.56× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,412.1 | 550.8 | 2.56× faster |
| Output reuse: less | 8 × 3, float64 | 411.0 | 160.3 | 2.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,077.0 | 3,930.0 | 2.56× faster |
| squeeze | 1 × 3 | 199.6 | 77.7 | 2.57× faster |
| integer greater equal | 3 elements, int64 | 244.2 | 95.0 | 2.57× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,720.0 | 1,058.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,883.0 | 4,232.0 | 2.57× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,721.0 | 1,058.0 | 2.57× faster |
| 2D vector unary plus | pre-existing rows | 219.7 | 85.4 | 2.57× faster |
| searchsorted | 1,024 elements | 8,212.6 | 3,189.8 | 2.57× faster |
| 3D vector unary plus | pre-existing rows | 221.0 | 85.8 | 2.58× faster |
| integer operator.absolute | 3 elements, int64 | 215.2 | 83.5 | 2.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,782.0 | 4,182.0 | 2.58× faster |
| operator.floordiv | 1,024 elements | 1,078.4 | 418.1 | 2.58× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,303.4 | 891.3 | 2.58× faster |
| Arguments: unique equal nan | 512 elements | 5,968.8 | 2,303.4 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,984.0 | 4,232.0 | 2.60× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,352.0 | 520.7 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,620.0 | 1,008.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,620.0 | 1,008.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,620.0 | 1,008.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,620.0 | 1,007.5 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,620.0 | 1,007.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,620.0 | 1,007.0 | 2.60× faster |
| around.decimals | 3 elements | 1,419.8 | 543.2 | 2.61× faster |
| unravel index | 1,024 elements | 1,714.7 | 656.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,425.0 | 1,310.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,426.0 | 1,310.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,426.0 | 1,310.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,426.0 | 1,310.0 | 2.62× faster |
| array equiv | 1,024 elements | 1,154.5 | 441.3 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,542.0 | 2,116.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,542.0 | 2,116.0 | 2.62× faster |
| round.decimals | 3 elements | 1,414.8 | 539.1 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,115.5 | 806.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,116.0 | 806.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,116.0 | 806.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,116.0 | 806.0 | 2.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,116.0 | 806.0 | 2.63× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,116.0 | 806.0 | 2.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,922.0 | 1,109.0 | 2.63× faster |
| where(condition): 2d | 512 × 2 | 3,638.0 | 1,380.7 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,922.0 | 1,108.0 | 2.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,728.0 | 1,411.0 | 2.64× faster |
| transpose | 1 × 3 | 306.4 | 115.9 | 2.64× faster |
| diag | 32 elements | 904.3 | 342.0 | 2.64× faster |
| multiply | 3 elements | 216.6 | 81.9 | 2.64× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,006.5 | 380.5 | 2.65× faster |
| array equiv | 3 elements | 926.3 | 350.1 | 2.65× faster |
| Array method: prod | 3 elements | 402.2 | 152.0 | 2.65× faster |
| subtract | 3 elements | 219.4 | 82.9 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,681.0 | 4,031.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,681.5 | 4,031.0 | 2.65× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,086.1 | 786.1 | 2.65× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,418.5 | 907.0 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,016.0 | 756.0 | 2.67× faster |
| Arguments: reshape copy | 8 × 3, float64 | 721.1 | 270.4 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,822.0 | 1,058.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,225.0 | 1,209.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,225.0 | 1,209.0 | 2.67× faster |
| 3D vector negation | pre-existing rows | 223.1 | 83.6 | 2.67× faster |
| sin out | 512 elements | 1,964.9 | 735.6 | 2.67× faster |
| eye | 32 × 32 | 864.0 | 322.7 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,779.0 | 1,411.0 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,933.0 | 4,081.0 | 2.68× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 671.0 | 250.4 | 2.68× faster |
| 2D vector negation | pre-existing rows | 223.0 | 83.2 | 2.68× faster |
| integer pow | 1,024 elements, int64 | 1,279.7 | 476.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,581.0 | 3,930.0 | 2.69× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,602.3 | 594.6 | 2.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,124.0 | 1,159.0 | 2.70× faster |
| full like | 1,024 elements | 722.7 | 268.1 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,720.0 | 1,008.0 | 2.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,720.0 | 1,008.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,720.0 | 1,008.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,721.0 | 1,008.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,721.0 | 1,008.0 | 2.70× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,721.0 | 1,008.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,883.0 | 4,030.5 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,441.0 | 2,015.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,721.0 | 1,007.5 | 2.70× faster |
| cos | 1,024 elements | 4,070.9 | 1,506.6 | 2.70× faster |
| Array method: any | 3 elements | 615.4 | 227.7 | 2.70× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,743.5 | 645.0 | 2.70× faster |
| Output reuse: positive | 512 × 3, float64 | 731.7 | 270.6 | 2.70× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,894.6 | 700.4 | 2.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,612.4 | 594.6 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,914.0 | 705.5 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,829.0 | 1,411.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,914.0 | 705.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,914.0 | 705.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,914.5 | 705.0 | 2.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,915.0 | 705.0 | 2.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,024.0 | 1,109.0 | 2.73× faster |
| Output reuse: sin | 512 × 3, float64 | 5,031.7 | 1,844.3 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,024.0 | 1,108.0 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,349.4 | 3,057.1 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,794.0 | 2,116.5 | 2.74× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,620.0 | 957.0 | 2.74× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,620.0 | 957.0 | 2.74× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,728.5 | 1,360.5 | 2.74× faster |
| diagonal | 1 × 3 | 465.9 | 170.0 | 2.74× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,438.0 | 1,252.9 | 2.74× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,108.4 | 403.1 | 2.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,325.0 | 1,209.0 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,325.0 | 1,209.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,682.0 | 3,879.0 | 2.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,929.0 | 6,147.0 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,248.0 | 2,267.0 | 2.76× faster |
| eye | 2 × 2 | 645.0 | 234.0 | 2.76× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,975.2 | 715.5 | 2.76× faster |
| Output reuse: logical not | 512 × 3, float64 | 831.9 | 300.7 | 2.77× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,814.0 | 655.0 | 2.77× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,413.6 | 871.3 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,147.0 | 2,217.0 | 2.77× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,874.4 | 675.2 | 2.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,225.0 | 1,159.0 | 2.78× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,965.0 | 706.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,965.0 | 705.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,965.0 | 705.0 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,376.0 | 1,209.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,821.5 | 1,008.0 | 2.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,822.0 | 1,008.0 | 2.80× faster |
| Arguments: take clip | 8 × 3, float64 | 701.1 | 250.4 | 2.80× faster |
| Arguments: index range | 512 × 3, float64 | 16,539.5 | 5,888.7 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,945.0 | 2,116.0 | 2.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,946.0 | 2,116.0 | 2.81× faster |
| Output reuse: right shift | 8 × 3, int64 | 451.1 | 160.4 | 2.81× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,072.5 | 380.9 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,124.0 | 1,109.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,124.0 | 1,109.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,124.0 | 1,109.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,124.0 | 1,109.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,124.0 | 1,109.0 | 2.82× faster |
| sin | 1,024 elements | 3,719.9 | 1,320.4 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,247.0 | 2,217.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,247.0 | 2,217.0 | 2.82× faster |
| sinh | 1,024 elements | 5,779.2 | 2,050.8 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,124.0 | 1,108.5 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,124.0 | 1,108.5 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,123.0 | 1,108.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,123.9 | 1,108.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,124.0 | 1,108.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,124.0 | 1,108.0 | 2.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,550.0 | 2,317.5 | 2.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,426.0 | 1,209.0 | 2.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,720.0 | 957.0 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,728.0 | 1,310.0 | 2.85× faster |
| trace | 32 × 32 | 685.6 | 240.7 | 2.85× faster |
| flip | 1,024 elements | 341.0 | 119.4 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,015.0 | 705.5 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,015.0 | 705.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,015.0 | 705.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,015.0 | 705.0 | 2.86× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,174.0 | 1,108.0 | 2.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,334.0 | 1,512.0 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,650.0 | 2,317.0 | 2.87× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 461.1 | 160.4 | 2.87× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 461.1 | 160.4 | 2.87× faster |
| Output reuse: left shift | 8 × 3, int64 | 461.1 | 160.4 | 2.87× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 461.1 | 160.3 | 2.88× faster |
| 3D vector addition | pre-existing rows | 245.1 | 85.0 | 2.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,620.0 | 907.0 | 2.89× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 321.8 | 111.3 | 2.89× faster |
| Output reuse: sum | 512 × 3, float64 | 4,290.0 | 1,483.4 | 2.89× faster |
| diagonal | 32 × 32 | 471.4 | 163.0 | 2.89× faster |
| nanmax | 1,024 elements, finite/NaN | 1,524.7 | 527.1 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,844.0 | 2,016.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,922.0 | 1,008.0 | 2.90× faster |
| normalize | 1,024 elements | 1,580.9 | 545.3 | 2.90× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,384.0 | 1,512.0 | 2.90× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 871.3 | 300.5 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,923.0 | 1,008.0 | 2.90× faster |
| sort | 3 elements, non-monotonic | 484.5 | 167.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,922.0 | 1,007.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,224.0 | 1,109.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,224.5 | 1,109.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,224.0 | 1,108.0 | 2.91× faster |
| 2D vector addition | pre-existing rows | 246.8 | 84.8 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,502.5 | 4,635.0 | 2.91× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,054.0 | 2,418.5 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,527.0 | 1,209.0 | 2.92× faster |
| integer operator.positive | 3 elements, int64 | 232.4 | 79.6 | 2.92× faster |
| Arguments: take wrap | 8 × 3, float64 | 731.1 | 250.3 | 2.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,592.5 | 1,914.0 | 2.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,593.0 | 1,914.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,829.0 | 1,310.0 | 2.92× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,945.0 | 2,015.5 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,945.0 | 2,015.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,945.0 | 2,015.0 | 2.95× faster |
| ones | 1,024 elements | 685.8 | 232.2 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,550.0 | 2,217.0 | 2.95× faster |
| int64 | scalar 3 | 185.6 | 62.7 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,728.5 | 1,259.5 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,452.5 | 4,534.0 | 2.97× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,945.0 | 655.0 | 2.97× faster |
| transpose | 16 × 64 | 297.9 | 100.3 | 2.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,996.0 | 2,015.0 | 2.98× faster |
| intp | scalar 3 | 186.6 | 62.7 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,201.0 | 4,434.0 | 2.98× faster |
| 2D vector component-wise multiplication | pre-existing rows | 242.3 | 81.2 | 2.98× faster |
| bool | scalar 1,024 | 191.6 | 64.2 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,100.0 | 4,383.5 | 2.99× faster |
| divmod | 3 elements | 476.1 | 158.9 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,023.0 | 1,008.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,023.0 | 1,008.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,023.0 | 1,008.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,023.0 | 1,008.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,023.0 | 1,008.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,023.0 | 1,008.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,023.0 | 1,008.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,232.0 | 1,411.0 | 3.00× faster |
| Output reuse: greater | 8 × 3, float64 | 481.1 | 160.4 | 3.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 481.1 | 160.4 | 3.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,837.0 | 1,612.5 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,418.0 | 806.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,023.0 | 1,007.5 | 3.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 541.3 | 180.4 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,325.0 | 1,108.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,325.0 | 1,108.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,325.0 | 1,108.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,325.0 | 1,108.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,352.0 | 4,434.0 | 3.01× faster |
| Output reuse: std | 512 × 3, float64 | 12,649.3 | 4,189.7 | 3.02× faster |
| random.randint | 1,024 elements | 8,058.3 | 2,666.9 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,701.0 | 2,217.0 | 3.02× faster |
| Output reuse: clip | 8 × 3, float64 | 1,242.9 | 411.0 | 3.02× faster |
| 3D vector component-wise multiplication | pre-existing rows | 244.1 | 80.6 | 3.03× faster |
| array equal | 3 elements | 732.2 | 240.7 | 3.04× faster |
| 2D vector subtraction | pre-existing rows | 244.3 | 80.3 | 3.04× faster |
| Arguments: interp period | 512 elements | 8,142.0 | 2,674.0 | 3.04× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,751.0 | 2,217.0 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,502.5 | 4,434.0 | 3.05× faster |
| arange | 1,024 elements | 529.8 | 173.6 | 3.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,602.9 | 525.1 | 3.05× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,146.7 | 375.6 | 3.05× faster |
| integer power | 1,024 elements, int64 | 1,269.9 | 415.9 | 3.05× faster |
| Array method: sum | 1,024 elements | 476.9 | 155.8 | 3.06× faster |
| stack | 1,024 elements | 1,600.0 | 522.5 | 3.06× faster |
| Output reuse: less equal | 8 × 3, float64 | 491.2 | 160.4 | 3.06× faster |
| integer operator.power | 1,024 elements, int64 | 1,276.9 | 416.6 | 3.07× faster |
| logical xor | 1,024 elements | 786.2 | 256.1 | 3.07× faster |
| isneginf | 1,024 elements | 958.9 | 312.0 | 3.07× faster |
| outer | 1,024 elements | 6,000.3 | 1,950.5 | 3.08× faster |
| 3D vector subtraction | pre-existing rows | 244.0 | 79.3 | 3.08× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,171.7 | 380.6 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,518.0 | 5,038.0 | 3.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,593.0 | 1,814.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,728.0 | 1,209.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,728.0 | 1,209.0 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,426.0 | 1,109.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,426.0 | 1,108.0 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,100.0 | 4,232.0 | 3.10× faster |
| positive | 1,024 elements | 524.9 | 169.5 | 3.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,248.0 | 2,016.0 | 3.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,248.0 | 2,016.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,945.0 | 1,915.0 | 3.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,821.0 | 907.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,643.0 | 1,814.0 | 3.11× faster |
| flip | 3 elements | 318.5 | 102.3 | 3.11× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,617.5 | 519.0 | 3.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,872.7 | 600.8 | 3.12× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,842.7 | 590.8 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,518.5 | 806.0 | 3.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,778.0 | 1,209.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,519.0 | 806.0 | 3.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,519.0 | 806.0 | 3.13× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,136.6 | 2,280.3 | 3.13× faster |
| in-place mod | 1,024 elements | 2,203.0 | 701.0 | 3.14× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,108.5 | 352.7 | 3.14× faster |
| frombuffer.offset | 1,024 elements | 354.6 | 112.8 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,217.0 | 705.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,608.0 | 2,419.0 | 3.15× faster |
| matmul | 3 elements | 399.9 | 127.1 | 3.15× faster |
| Output reuse: round | 512 × 3, float64 | 852.0 | 270.6 | 3.15× faster |
| Output reuse: stack | 8 × 3, float64 | 1,483.5 | 471.1 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,348.0 | 2,015.5 | 3.15× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,143.8 | 363.1 | 3.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,022.0 | 957.0 | 3.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,829.0 | 1,209.0 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,829.0 | 1,209.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,527.0 | 1,109.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,526.5 | 1,108.0 | 3.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,527.0 | 1,108.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,527.0 | 1,108.0 | 3.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,527.0 | 1,108.0 | 3.18× faster |
| trace | 1 × 3 | 669.0 | 209.6 | 3.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,225.0 | 1,008.0 | 3.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,419.0 | 756.0 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,223.9 | 1,007.5 | 3.20× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,882.8 | 585.9 | 3.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,922.0 | 907.0 | 3.22× faster |
| Array protocol: iter | 3 int64 elements | 400.8 | 124.4 | 3.22× faster |
| fliplr | 3 elements | 252.3 | 78.2 | 3.23× faster |
| random.rand | 3 elements | 361.3 | 111.9 | 3.23× faster |
| Arguments: index range | 8 × 3, float64 | 1,261.8 | 390.6 | 3.23× faster |
| Arguments: searchsorted right | 512 elements | 681.0 | 210.3 | 3.24× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,081.0 | 1,259.5 | 3.24× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,930.0 | 1,210.0 | 3.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,930.0 | 1,209.0 | 3.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,930.0 | 1,209.0 | 3.25× faster |
| broadcast arrays | 1,024 elements | 797.9 | 244.8 | 3.26× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 751.1 | 230.3 | 3.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,628.0 | 1,109.0 | 3.27× faster |
| Array method: any | 1,024 elements | 761.3 | 232.7 | 3.27× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,082.5 | 330.8 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,627.0 | 1,108.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,627.5 | 1,108.0 | 3.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,643.0 | 1,713.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,325.0 | 1,008.0 | 3.30× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,074.1 | 1,834.3 | 3.31× faster |
| frombuffer.offset | 3 elements | 373.6 | 112.8 | 3.31× faster |
| linspace: dtype=float64 | 512 samples | 2,877.2 | 866.6 | 3.32× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,015.0 | 605.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,031.0 | 1,209.5 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,023.0 | 907.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,023.0 | 907.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,023.0 | 906.5 | 3.33× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,783.7 | 534.1 | 3.34× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,682.9 | 503.8 | 3.34× faster |
| Arguments: full like shape | 8 × 3, float64 | 771.1 | 230.3 | 3.35× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,376.0 | 1,008.0 | 3.35× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,079.5 | 1,217.8 | 3.35× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 876.3 | 260.4 | 3.37× faster |
| 2D vector addition | indexed row, tuple as left operand | 469.2 | 139.0 | 3.38× faster |
| all | 1,024 elements | 1,254.3 | 371.3 | 3.38× faster |
| Arguments: index tuple | 8 × 3, float64 | 931.4 | 275.4 | 3.38× faster |
| flatnonzero | 3 elements | 707.7 | 209.1 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,434.0 | 1,310.0 | 3.38× faster |
| cumprod | 1,024 elements | 3,739.5 | 1,103.2 | 3.39× faster |
| Arguments: index tuple | 512 × 3, float64 | 951.4 | 280.4 | 3.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,426.0 | 1,008.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,426.0 | 1,007.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,426.0 | 1,007.0 | 3.40× faster |
| Arguments: std correction | 512 × 3, float64 | 13,745.3 | 4,035.9 | 3.41× faster |
| integer mod | 1,024 elements, int64 | 1,412.9 | 414.8 | 3.41× faster |
| nonzero | 1,024 elements | 1,936.4 | 568.2 | 3.41× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,526.0 | 4,837.0 | 3.42× faster |
| int64 | scalar 1,024 | 217.7 | 63.7 | 3.42× faster |
| Array method: sum | 3 elements | 322.4 | 94.3 | 3.42× faster |
| Array method: prod | 1,024 elements | 1,442.9 | 421.8 | 3.42× faster |
| argmax | 1,024 elements | 935.9 | 273.3 | 3.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,419.0 | 706.0 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,837.0 | 1,411.0 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,838.0 | 1,411.0 | 3.43× faster |
| intp | scalar 1,024 | 217.2 | 63.2 | 3.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,477.0 | 1,008.0 | 3.45× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,879.4 | 544.2 | 3.45× faster |
| integer remainder | 1,024 elements, int64 | 1,444.6 | 417.4 | 3.46× faster |
| squared distance | 1,024 elements | 1,065.9 | 307.2 | 3.47× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,451.2 | 417.9 | 3.47× faster |
| Arguments: searchsorted right | 8 elements | 661.0 | 190.3 | 3.47× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,110.8 | 4,056.0 | 3.48× faster |
| broadcast arrays | 3 elements | 854.6 | 245.3 | 3.48× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,582.2 | 453.5 | 3.49× faster |
| log10 | 1,024 elements | 4,912.5 | 1,407.3 | 3.49× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,527.0 | 1,008.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,527.0 | 1,008.0 | 3.50× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 455.8 | 130.2 | 3.50× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 475.1 | 135.7 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,822.0 | 806.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,527.0 | 1,007.0 | 3.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,592.3 | 453.5 | 3.51× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,180.9 | 4,036.0 | 3.51× faster |
| fliplr | 1,024 elements | 274.8 | 78.2 | 3.51× faster |
| diff | 3 elements | 1,209.7 | 344.1 | 3.52× faster |
| diff | 1,024 elements | 1,446.4 | 409.7 | 3.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,341.0 | 1,512.0 | 3.53× faster |
| take | 3 elements | 600.8 | 170.0 | 3.53× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,783.7 | 503.9 | 3.54× faster |
| identity | 32 × 32 | 1,191.8 | 336.3 | 3.54× faster |
| Arguments: ones like shape | 8 × 3, float64 | 781.1 | 220.4 | 3.54× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,597.4 | 450.6 | 3.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,577.0 | 1,007.1 | 3.55× faster |
| meshgrid | two 32-element vectors | 6,950.7 | 1,956.0 | 3.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,039.0 | 1,411.0 | 3.57× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,039.0 | 1,411.0 | 3.57× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 468.4 | 131.1 | 3.57× faster |
| ix  | 1,024 elements | 1,510.5 | 422.6 | 3.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,520.0 | 705.0 | 3.57× faster |
| mod | 1,024 elements | 4,076.2 | 1,138.6 | 3.58× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 471.5 | 131.7 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,332.0 | 1,209.0 | 3.58× faster |
| broadcast shapes | 1,024 elements | 777.4 | 216.2 | 3.60× faster |
| vecdot | 3 elements | 348.1 | 96.8 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,627.0 | 1,008.0 | 3.60× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 721.1 | 200.3 | 3.60× faster |
| remainder | 1,024 elements | 4,104.7 | 1,138.3 | 3.61× faster |
| ravel multi index | 3 elements | 530.1 | 147.0 | 3.61× faster |
| 2D vector addition | indexed row, tuple as right operand | 477.1 | 132.0 | 3.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,735.0 | 1,310.0 | 3.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,736.0 | 1,310.0 | 3.62× faster |
| linalg.norm | 1,024 elements | 1,004.3 | 277.5 | 3.62× faster |
| integer operator.matmul | 3 elements, int64 | 409.0 | 113.0 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 476.2 | 131.3 | 3.63× faster |
| ones like | 1,024 elements | 896.6 | 247.1 | 3.63× faster |
| matmul | 1,024 elements | 743.2 | 204.8 | 3.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,031.0 | 1,108.5 | 3.64× faster |
| Output reuse: radians | 512 × 3, float64 | 1,458.4 | 400.9 | 3.64× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,031.0 | 1,108.0 | 3.64× faster |
| where | 3 elements | 441.6 | 120.8 | 3.66× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 469.1 | 128.3 | 3.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,511.6 | 413.2 | 3.66× faster |
| where | 1,024 elements | 979.9 | 267.5 | 3.66× faster |
| stack | 3 elements | 1,192.6 | 325.3 | 3.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,433.0 | 1,209.0 | 3.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,326.0 | 907.0 | 3.67× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,134.0 | 1,672.5 | 3.67× faster |
| fromiter | 1,024 elements | 12,661.4 | 3,451.8 | 3.67× faster |
| 3D vector addition | indexed row, tuple as right operand | 491.4 | 133.2 | 3.69× faster |
| 3D vector addition | indexed row, tuple as left operand | 485.8 | 131.5 | 3.69× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 490.8 | 132.5 | 3.70× faster |
| linspace: dtype=bool | 512 samples | 3,083.8 | 831.4 | 3.71× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 481.9 | 129.7 | 3.72× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 492.8 | 132.6 | 3.72× faster |
| flatnonzero | 1,024 elements | 2,294.5 | 616.4 | 3.72× faster |
| moveaxis | 1 × 3 | 1,871.2 | 502.5 | 3.72× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,109.6 | 1,102.5 | 3.73× faster |
| linspace: dtype=int64 | 512 samples | 3,461.7 | 927.1 | 3.73× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,177.0 | 2,721.0 | 3.74× faster |
| moveaxis | 16 × 64 | 1,870.2 | 499.0 | 3.75× faster |
| linspace: retstep=True | 512 samples | 2,645.4 | 705.5 | 3.75× faster |
| ix  | 3 elements | 1,510.8 | 402.6 | 3.75× faster |
| Output reuse: take | 512 × 3, float64 | 1,769.1 | 471.0 | 3.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 496.8 | 131.9 | 3.77× faster |
| identity | 2 × 2 | 962.2 | 255.1 | 3.77× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 489.5 | 129.6 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,427.0 | 907.0 | 3.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,829.1 | 483.8 | 3.78× faster |
| Array protocol: repr | 1,024 int64 elements | 17,715.9 | 4,650.3 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,379.0 | 2,721.0 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,379.0 | 2,720.5 | 3.82× faster |
| radians | 1,024 elements | 984.8 | 258.0 | 3.82× faster |
| deg2rad | 1,024 elements | 1,019.4 | 267.0 | 3.82× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,111.6 | 290.4 | 3.83× faster |
| Output reuse: mean | 512 × 3, float64 | 5,703.3 | 1,483.5 | 3.84× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,320.1 | 342.6 | 3.85× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,067.5 | 1,311.9 | 3.86× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,473.4 | 380.9 | 3.87× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,202.8 | 310.7 | 3.87× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,723.0 | 1,994.6 | 3.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,124.0 | 806.0 | 3.88× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 382.7 | 98.6 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,526.5 | 907.0 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,581.0 | 2,721.0 | 3.89× faster |
| rad2deg | 1,024 elements | 986.6 | 252.9 | 3.90× faster |
| degrees | 1,024 elements | 982.6 | 251.8 | 3.90× faster |
| 2D vector addition | existing row, tuple as left operand | 390.7 | 99.9 | 3.91× faster |
| 2D vector addition | existing row, tuple as right operand | 393.1 | 100.2 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,681.0 | 2,720.5 | 3.93× faster |
| hstack | 1,024 elements | 1,221.8 | 311.1 | 3.93× faster |
| rollaxis | 1 × 3 | 443.4 | 112.8 | 3.93× faster |
| Arguments: fromiter count | 512 Python integers | 6,865.2 | 1,742.6 | 3.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,577.0 | 907.0 | 3.94× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 393.1 | 99.4 | 3.95× faster |
| 2D vector subtraction | existing row, tuple as left operand | 394.0 | 99.6 | 3.96× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 468.8 | 118.5 | 3.96× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,976.0 | 2,519.0 | 3.96× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 396.5 | 99.7 | 3.98× faster |
| integer divide | 3 elements, int64 | 474.8 | 118.8 | 4.00× faster |
| isposinf | 1,024 elements | 1,245.3 | 311.5 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,030.0 | 1,008.0 | 4.00× faster |
| zeros like: dtype=float | 8 elements | 705.4 | 176.4 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,627.0 | 907.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,628.0 | 907.0 | 4.00× faster |
| zeros like: dtype=bool | 8 elements | 725.6 | 181.4 | 4.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,202.8 | 300.7 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,031.0 | 1,007.5 | 4.00× faster |
| Output reuse: var | 512 × 3, float64 | 12,108.1 | 3,022.0 | 4.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 406.1 | 100.8 | 4.03× faster |
| 2D vector subtraction | existing row, tuple as right operand | 397.3 | 98.6 | 4.03× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,587.1 | 393.0 | 4.04× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,062.0 | 4,950.2 | 4.05× faster |
| repeat | 1,024 elements | 1,601.9 | 395.2 | 4.05× faster |
| integer true divide | 3 elements, int64 | 473.1 | 116.7 | 4.05× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 390.3 | 96.0 | 4.07× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 409.7 | 100.6 | 4.07× faster |
| rollaxis | 16 × 64 | 459.9 | 112.8 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,340.5 | 1,309.5 | 4.08× faster |
| Array method: all | 3 elements | 533.6 | 130.4 | 4.09× faster |
| 3D vector addition | existing row, tuple as left operand | 413.3 | 101.0 | 4.09× faster |
| 3D vector subtraction | existing row, tuple as left operand | 411.4 | 100.3 | 4.10× faster |
| ptp | 1,024 elements | 1,319.0 | 321.5 | 4.10× faster |
| broadcast shapes | 3 elements | 834.1 | 203.1 | 4.11× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,491.4 | 362.8 | 4.11× faster |
| Output reuse: argmax | 8 × 3, float64 | 827.0 | 200.5 | 4.12× faster |
| Array protocol: iter | 1,024 int64 elements | 20,321.0 | 4,921.6 | 4.13× faster |
| 3D vector subtraction | existing row, tuple as right operand | 412.6 | 99.7 | 4.14× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 402.8 | 97.2 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,922.0 | 705.0 | 4.14× faster |
| Output reuse: argmin | 8 × 3, float64 | 831.9 | 200.5 | 4.15× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,501.6 | 1,081.6 | 4.16× faster |
| zeros like: dtype=bool | 512 elements | 755.8 | 181.4 | 4.17× faster |
| 3D vector addition | existing row, tuple as right operand | 408.4 | 97.9 | 4.17× faster |
| around | 1,024 elements | 769.3 | 184.1 | 4.18× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,092.5 | 260.6 | 4.19× faster |
| zeros like: dtype=int | 8 elements | 720.6 | 171.3 | 4.21× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,155.0 | 511.2 | 4.22× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 422.0 | 99.8 | 4.23× faster |
| full | 3 elements | 410.5 | 96.7 | 4.25× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,184.7 | 982.2 | 4.26× faster |
| full like | 3 elements | 535.2 | 125.3 | 4.27× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,406.5 | 1,031.5 | 4.27× faster |
| expand dims | 1,024 elements | 1,066.8 | 249.3 | 4.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,023.0 | 706.0 | 4.28× faster |
| integer operator.true divide | 3 elements, int64 | 494.2 | 115.2 | 4.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,990.3 | 463.5 | 4.29× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,976.0 | 2,318.0 | 4.30× faster |
| unique: return index | 512 elements | 7,371.8 | 1,708.2 | 4.32× faster |
| bincount | 1,024 elements | 1,081.3 | 248.8 | 4.35× faster |
| operator.matmul | 3 elements | 373.6 | 85.8 | 4.35× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,721.9 | 1,081.6 | 4.37× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,567.0 | 357.7 | 4.38× faster |
| linspace: endpoint=False | 512 samples | 2,479.1 | 564.3 | 4.39× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,435.1 | 781.2 | 4.40× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,022.4 | 1,141.7 | 4.40× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,440.1 | 781.2 | 4.40× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,773.5 | 2,217.0 | 4.41× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,774.0 | 2,217.0 | 4.41× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,774.0 | 2,216.5 | 4.41× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,489.2 | 564.4 | 4.41× faster |
| cumsum | 1,024 elements | 3,830.2 | 867.7 | 4.41× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,463.4 | 330.8 | 4.42× faster |
| Output reuse: stack | 512 × 3, float64 | 4,766.1 | 1,072.5 | 4.44× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,702.9 | 382.9 | 4.45× faster |
| Output reuse: round | 8 × 3, float64 | 671.6 | 150.4 | 4.47× faster |
| interp.unordered | 3 elements | 468.4 | 104.8 | 4.47× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,301.9 | 290.4 | 4.48× faster |
| broadcast to | 3 elements | 1,484.5 | 330.5 | 4.49× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,627.0 | 806.0 | 4.50× faster |
| 2D vector cross product | pre-existing rows | 303.5 | 67.2 | 4.52× faster |
| zeros like: dtype=int | 512 elements | 866.7 | 191.5 | 4.53× faster |
| zeros like: dtype=float | 512 elements | 866.6 | 191.4 | 4.53× faster |
| meshgrid | two 3-element vectors | 6,312.8 | 1,392.8 | 4.53× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 917.0 | 201.5 | 4.55× faster |
| array split | 1,024 elements | 3,991.2 | 876.7 | 4.55× faster |
| interp | 3 elements | 465.9 | 102.3 | 4.55× faster |
| broadcast to | 1,024 elements | 1,488.0 | 326.5 | 4.56× faster |
| clip | 1,024 elements | 1,476.1 | 323.8 | 4.56× faster |
| split | 3 elements | 3,860.3 | 843.6 | 4.58× faster |
| array | 1,024 elements | 16,679.3 | 3,641.5 | 4.58× faster |
| round | 1,024 elements | 773.3 | 168.8 | 4.58× faster |
| expand dims | 3 elements | 1,141.0 | 248.3 | 4.60× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,613.7 | 350.8 | 4.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,181.5 | 907.0 | 4.61× faster |
| Output reuse: prod | 512 × 3, float64 | 3,884.0 | 841.9 | 4.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,092.0 | 2,620.0 | 4.62× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 27,894.8 | 6,036.5 | 4.62× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,439.8 | 2,904.3 | 4.63× faster |
| array split | 3 elements | 3,456.6 | 746.3 | 4.63× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,314.7 | 2,864.2 | 4.65× faster |
| Array method: mean | 1,024 elements | 1,439.4 | 308.9 | 4.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,232.0 | 907.0 | 4.67× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,116.3 | 453.5 | 4.67× faster |
| interp | 1,024 elements | 2,840.2 | 607.9 | 4.67× faster |
| Arguments: var correction | 512 × 3, float64 | 13,695.2 | 2,924.3 | 4.68× faster |
| split | 1,024 elements | 4,423.0 | 944.4 | 4.68× faster |
| vecdot | 1,024 elements | 745.3 | 159.0 | 4.69× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,164.5 | 6,005.7 | 4.69× faster |
| dot | 3 elements | 311.8 | 65.3 | 4.77× faster |
| operator.matmul | 1,024 elements | 744.8 | 155.0 | 4.81× faster |
| argwhere | 1,024 elements | 2,969.6 | 617.7 | 4.81× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,596.0 | 2,620.0 | 4.81× faster |
| prod | 1,024 elements | 1,869.3 | 386.7 | 4.83× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,475.7 | 511.2 | 4.84× faster |
| repeat | 3 elements | 593.3 | 122.4 | 4.85× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,181.1 | 856.2 | 4.88× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,151.5 | 5,139.1 | 4.89× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,005.5 | 408.2 | 4.91× faster |
| Output reuse: amax | 512 × 3, float64 | 8,549.8 | 1,739.0 | 4.92× faster |
| squared length | 1,024 elements | 697.2 | 141.7 | 4.92× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,035.7 | 413.2 | 4.93× faster |
| inner | 1,024 elements | 751.3 | 152.0 | 4.94× faster |
| 2D vector dot product | pre-existing rows | 329.3 | 66.5 | 4.95× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,643.8 | 330.8 | 4.97× faster |
| amax | 1,024 elements | 922.4 | 185.2 | 4.98× faster |
| Output reuse: isneginf | 8 × 3, float64 | 751.8 | 150.4 | 5.00× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 25,559.7 | 5,098.9 | 5.01× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,665.4 | 731.1 | 5.01× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,358.1 | 270.6 | 5.02× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,532.3 | 300.4 | 5.10× faster |
| inner | 3 elements | 405.7 | 79.2 | 5.12× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,542.3 | 300.4 | 5.13× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,136.7 | 220.3 | 5.16× faster |
| std | 1,024 elements | 5,239.5 | 1,011.6 | 5.18× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,307.8 | 443.5 | 5.20× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,727.9 | 1,483.5 | 5.21× faster |
| vector norm: ord=1, axis=0 | 8 elements | 947.3 | 181.4 | 5.22× faster |
| ravel multi index | 1,024 elements | 3,505.2 | 670.5 | 5.23× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,583.9 | 490.7 | 5.27× faster |
| determinant | 32 × 32 | 5,275.6 | 1,000.5 | 5.27× faster |
| Output reuse: take | 8 × 3, float64 | 952.2 | 180.4 | 5.28× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,293.0 | 2,317.0 | 5.31× faster |
| linalg.det | 32 × 32 | 5,280.8 | 995.1 | 5.31× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,449.0 | 1,209.0 | 5.33× faster |
| 3D vector dot product | pre-existing rows | 360.9 | 67.4 | 5.35× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,891.0 | 2,217.0 | 5.36× faster |
| Array method: mean | 3 elements | 1,208.7 | 225.2 | 5.37× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,229.8 | 600.8 | 5.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,991.0 | 2,217.0 | 5.41× faster |
| amin | 1,024 elements | 924.7 | 170.7 | 5.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,549.5 | 1,209.0 | 5.42× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,851.7 | 524.0 | 5.44× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,209.0 | 5.46× faster |
| Arguments: index memoryview | 8 × 3, float64 | 931.4 | 170.2 | 5.47× faster |
| argmin | 1,024 elements | 917.8 | 167.5 | 5.48× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,223.3 | 405.6 | 5.48× faster |
| diagflat | 32 elements | 2,316.1 | 422.3 | 5.48× faster |
| distance | 1,024 elements | 1,695.7 | 307.8 | 5.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,146.5 | 1,108.0 | 5.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,147.0 | 1,108.0 | 5.55× faster |
| squared length | 3 elements | 353.1 | 63.2 | 5.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,395.0 | 2,217.0 | 5.59× faster |
| 3D vector squared length | pre-existing rows | 356.8 | 63.8 | 5.59× faster |
| 2D vector squared length | pre-existing rows | 355.6 | 63.5 | 5.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,248.0 | 1,108.5 | 5.64× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,324.7 | 1,102.6 | 5.74× faster |
| Arguments: unique options | 512 elements | 14,216.0 | 2,453.7 | 5.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,845.0 | 1,007.0 | 5.80× faster |
| Output reuse: isposinf | 8 × 3, float64 | 932.2 | 160.3 | 5.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,449.5 | 1,108.0 | 5.82× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,436.1 | 2,474.0 | 5.84× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,747.0 | 811.2 | 5.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,895.0 | 1,007.0 | 5.85× faster |
| Array protocol: contains | 1,024 int64 elements | 1,030.3 | 175.0 | 5.89× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,438.6 | 413.2 | 5.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,945.5 | 1,007.0 | 5.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,549.5 | 1,109.0 | 5.91× faster |
| Output reuse: amin | 512 × 3, float64 | 7,291.9 | 1,232.9 | 5.91× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,067.5 | 180.4 | 5.92× faster |
| around | 3 elements | 630.9 | 106.3 | 5.94× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,672.4 | 280.5 | 5.96× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,143.8 | 191.5 | 5.97× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,707.0 | 1,451.1 | 6.00× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,882.0 | 1,813.5 | 6.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,383.2 | 230.5 | 6.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,046.0 | 1,007.5 | 6.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,908.6 | 1,481.4 | 6.01× faster |
| argmax | 3 elements | 673.1 | 111.8 | 6.02× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,368.0 | 393.0 | 6.03× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,712.1 | 1,441.1 | 6.05× faster |
| isclose | 1,024 elements | 9,168.5 | 1,510.1 | 6.07× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,327.7 | 382.9 | 6.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,147.0 | 1,008.0 | 6.10× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,527.3 | 250.4 | 6.10× faster |
| argmin | 3 elements | 664.5 | 108.8 | 6.11× faster |
| random.uniform | 3 elements | 960.6 | 156.6 | 6.13× faster |
| hstack | 3 elements | 824.5 | 134.0 | 6.15× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,544.6 | 413.2 | 6.16× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,118.6 | 181.4 | 6.17× faster |
| Output reuse: amax | 8 × 3, float64 | 1,433.4 | 230.5 | 6.22× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,062.4 | 170.4 | 6.23× faster |
| Output reuse: prod | 8 × 3, float64 | 1,313.0 | 210.5 | 6.24× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,127.6 | 180.4 | 6.25× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,072.5 | 170.4 | 6.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,348.0 | 1,008.0 | 6.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,348.0 | 1,008.0 | 6.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,349.0 | 1,008.0 | 6.30× faster |
| ones | 3 elements | 504.3 | 79.9 | 6.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,743.0 | 907.0 | 6.33× faster |
| unique: return index | 8 elements | 2,428.7 | 383.0 | 6.34× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,449.0 | 1,007.0 | 6.40× faster |
| Output reuse: all | 8 × 3, float64 | 1,353.2 | 210.5 | 6.43× faster |
| sum | 1,024 elements | 1,016.2 | 157.8 | 6.44× faster |
| zeros like | 1,024 elements | 805.0 | 124.7 | 6.46× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,329.3 | 971.5 | 6.51× faster |
| Output reuse: amin | 8 × 3, float64 | 1,438.4 | 220.5 | 6.52× faster |
| linspace: dtype=float64 | 8 samples | 2,469.0 | 372.9 | 6.62× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 22,869.1 | 3,451.3 | 6.63× faster |
| linspace: dtype=int64 | 8 samples | 2,821.7 | 423.3 | 6.67× faster |
| ones like | 3 elements | 681.6 | 102.2 | 6.67× faster |
| Output reuse: any | 8 × 3, float64 | 1,373.2 | 205.4 | 6.69× faster |
| diagflat | 3 elements | 2,083.9 | 310.9 | 6.70× faster |
| outer | 3 elements | 996.0 | 148.5 | 6.71× faster |
| isneginf | 3 elements | 718.2 | 106.8 | 6.72× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,882.0 | 1,612.0 | 6.75× faster |
| argsort | 3 elements, non-monotonic | 795.4 | 117.4 | 6.78× faster |
| searchsorted | 3 elements | 571.2 | 83.8 | 6.82× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,845.0 | 856.5 | 6.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,542.0 | 806.0 | 6.88× faster |
| ptp | 3 elements | 1,194.1 | 173.0 | 6.90× faster |
| linspace: dtype=bool | 8 samples | 2,645.4 | 383.0 | 6.91× faster |
| linspace: endpoint=False | 8 samples | 2,116.3 | 302.3 | 7.00× faster |
| linspace | 1,024 elements | 2,728.8 | 389.6 | 7.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,196.8 | 170.3 | 7.03× faster |
| round | 3 elements | 606.5 | 86.3 | 7.03× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,693.0 | 806.0 | 7.06× faster |
| linspace: retstep=True | 8 samples | 2,307.8 | 322.5 | 7.16× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,794.0 | 806.0 | 7.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,794.5 | 806.0 | 7.19× faster |
| any | 3 elements | 1,031.4 | 143.3 | 7.20× faster |
| tile | 1,024 elements | 2,032.2 | 281.4 | 7.22× faster |
| allclose | 1,024 elements | 10,273.9 | 1,415.8 | 7.26× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,756.8 | 2,013.0 | 7.33× faster |
| cumsum | 3 elements | 890.2 | 120.9 | 7.36× faster |
| zeros like | 3 elements | 604.0 | 81.3 | 7.43× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,882.0 | 382.9 | 7.53× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,307.6 | 3,476.8 | 7.57× faster |
| Arguments: interp period | 8 elements | 4,962.3 | 650.9 | 7.62× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,146.0 | 806.0 | 7.63× faster |
| isposinf | 3 elements | 883.7 | 115.4 | 7.66× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,612.4 | 210.3 | 7.67× faster |
| nansum | 1,024 elements, finite/NaN | 3,781.1 | 490.0 | 7.72× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,347.5 | 806.0 | 7.88× faster |
| interp.unordered | 1,024 elements | 36,281.9 | 4,602.1 | 7.88× faster |
| any | 1,024 elements | 1,181.2 | 149.3 | 7.91× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,839.3 | 230.5 | 7.98× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,886.9 | 2,992.7 | 7.98× faster |
| prod | 3 elements | 886.6 | 110.8 | 8.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,603.8 | 200.4 | 8.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,030.7 | 246.9 | 8.22× faster |
| amax | 3 elements | 803.1 | 97.1 | 8.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,516.7 | 2,962.6 | 8.28× faster |
| indices | 2 × 2 | 1,487.6 | 179.5 | 8.29× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,005.5 | 241.9 | 8.29× faster |
| 2D vector squared distance | pre-existing rows | 564.8 | 67.9 | 8.32× faster |
| squared distance | 3 elements | 554.4 | 66.5 | 8.34× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,839.3 | 220.5 | 8.34× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,834.0 | 2,962.6 | 8.38× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,436.0 | 171.3 | 8.38× faster |
| amin | 3 elements | 804.0 | 95.8 | 8.39× faster |
| 3D vector squared distance | pre-existing rows | 570.1 | 67.7 | 8.42× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,695.1 | 1,385.7 | 8.44× faster |
| interp.periodic | 3 elements | 4,839.8 | 566.7 | 8.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,939.7 | 3,003.2 | 8.64× faster |
| cumprod | 3 elements | 865.5 | 99.4 | 8.71× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,040.5 | 2,982.9 | 8.73× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,116.0 | 2,983.0 | 8.75× faster |
| mean | 1,024 elements | 1,659.8 | 189.4 | 8.76× faster |
| sum | 3 elements | 871.0 | 97.8 | 8.91× faster |
| clip | 3 elements | 1,181.4 | 131.0 | 9.02× faster |
| distance | 3 elements | 926.8 | 101.0 | 9.18× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,934.5 | 210.5 | 9.19× faster |
| linalg.norm | 3 elements | 677.3 | 73.5 | 9.21× faster |
| roll | 1,024 elements | 3,929.5 | 422.3 | 9.30× faster |
| fabs | 1,024 elements | 1,913.9 | 204.6 | 9.35× faster |
| all | 3 elements | 1,010.7 | 107.8 | 9.38× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,733.4 | 181.4 | 9.56× faster |
| cross | 1,024 × 3 | 14,600.1 | 1,510.8 | 9.66× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,656.2 | 270.6 | 9.82× faster |
| 3D vector distance | pre-existing rows | 942.2 | 95.5 | 9.87× faster |
| 2D vector distance | pre-existing rows | 957.5 | 95.5 | 10.03× faster |
| 2D vector length (norm) | pre-existing rows | 750.4 | 74.3 | 10.10× faster |
| 3D vector length (norm) | pre-existing rows | 753.3 | 74.4 | 10.12× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,306.2 | 695.3 | 10.51× faster |
| nansum | 3 elements, finite/NaN | 2,031.2 | 193.1 | 10.52× faster |
| tan | 1,024 elements | 4,030.5 | 380.4 | 10.60× faster |
| mean | 3 elements | 1,490.0 | 140.3 | 10.62× faster |
| Output reuse: any | 512 × 3, float64 | 4,941.4 | 461.1 | 10.72× faster |
| Output reuse: mean | 8 × 3, float64 | 2,375.5 | 220.5 | 10.77× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,989.4 | 1,396.8 | 11.45× faster |
| Output reuse: var | 8 × 3, float64 | 4,495.4 | 390.9 | 11.50× faster |
| 2D vector normalization | pre-existing rows | 1,011.2 | 86.4 | 11.70× faster |
| Output reuse: all | 512 × 3, float64 | 5,071.8 | 431.0 | 11.77× faster |
| Output reuse: std | 8 × 3, float64 | 4,731.0 | 395.9 | 11.95× faster |
| 3D vector normalization | pre-existing rows | 1,043.7 | 86.8 | 12.02× faster |
| normalize | 3 elements | 1,027.6 | 84.6 | 12.15× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,201.2 | 917.1 | 12.21× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,947.0 | 1,597.4 | 12.49× faster |
| random.randint | 3 elements | 2,371.3 | 189.7 | 12.50× faster |
| determinant | 3 × 3 | 1,293.6 | 103.4 | 12.51× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,806.5 | 220.5 | 12.73× faster |
| linspace | 3 elements | 2,144.0 | 167.8 | 12.78× faster |
| unique: return counts | 8 elements | 4,383.8 | 342.6 | 12.80× faster |
| roll | 3 elements | 3,700.8 | 286.4 | 12.92× faster |
| Arguments: unique equal nan | 8 elements | 4,276.3 | 330.5 | 12.94× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 29,124.3 | 2,191.8 | 13.29× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,636.8 | 340.5 | 13.62× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,772.1 | 493.8 | 13.71× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 29,555.0 | 2,151.3 | 13.74× faster |
| argwhere | 3 elements | 1,371.6 | 99.1 | 13.84× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,899.5 | 1,814.0 | 14.28× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 26,960.3 | 1,884.4 | 14.31× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,619.8 | 460.7 | 14.37× faster |
| tile | 3 elements | 1,766.4 | 122.9 | 14.37× faster |
| Arguments: var correction | 8 × 3, float64 | 4,606.8 | 320.5 | 14.37× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,262.2 | 1,824.0 | 14.40× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,538.1 | 513.9 | 14.67× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,862.2 | 330.5 | 14.71× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,637.8 | 1,793.6 | 14.85× faster |
| nanmax | 3 elements, finite/NaN | 1,445.4 | 97.3 | 14.86× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,527.0 | 1,783.6 | 14.87× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 27,529.7 | 1,844.1 | 14.93× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,787.1 | 320.5 | 14.94× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,551.7 | 300.5 | 15.15× faster |
| linalg.det | 3 × 3 | 1,487.8 | 98.2 | 15.15× faster |
| nanmin | 3 elements, finite/NaN | 1,529.7 | 98.8 | 15.48× faster |
| Arguments: std correction | 8 × 3, float64 | 4,857.2 | 310.5 | 15.64× faster |
| Arguments: unique options | 8 elements | 7,541.1 | 480.7 | 15.69× faster |
| dot | 1,024 elements | 2,298.1 | 134.8 | 17.05× faster |
| sum method: out | 512 × 4 × 3, float64 | 23,962.4 | 1,390.6 | 17.23× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,103.5 | 1,390.6 | 17.33× faster |
| Array protocol: contains | 3 int64 elements | 1,022.0 | 57.8 | 17.68× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,955.0 | 1,370.5 | 18.21× faster |
| unique | 1,024 elements | 7,087.0 | 388.3 | 18.25× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,212.0 | 1,360.4 | 18.53× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,242.7 | 721.7 | 22.51× faster |
| std | 3 elements | 4,575.0 | 197.6 | 23.15× faster |
| unique | 3 elements | 4,419.5 | 180.8 | 24.44× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,524.4 | 570.8 | 28.95× faster |
| isclose | 3 elements | 7,500.4 | 238.7 | 31.42× faster |
| unique: axis=0, return index | 8 × 2 | 13,665.2 | 433.3 | 31.54× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,754.4 | 564.4 | 33.23× faster |
| unique: axis=0, return counts | 512 × 2 | 126,529.2 | 3,698.5 | 34.21× faster |
| unique: axis=0, return counts | 8 × 2 | 15,494.3 | 443.4 | 34.94× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 139,856.9 | 3,920.2 | 35.68× faster |
| unique: axis=0, return index | 512 × 2 | 132,399.5 | 3,330.6 | 39.75× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 176,240.3 | 4,396.5 | 40.09× faster |
| coplanar | 4 points | 11,714.4 | 273.0 | 42.91× faster |
| allclose | 3 elements | 8,473.4 | 142.4 | 59.50× faster |
| cross | 3 elements | 9,863.6 | 86.6 | 113.90× faster |
| 3D vector cross product | pre-existing rows | 10,005.8 | 87.3 | 114.61× faster |
| Array protocol: repr | 3 int64 elements | 11,910.7 | 96.5 | 123.43× faster |
| coplanar | 1,024 points | 608,038.4 | 837.6 | 725.93× faster |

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
