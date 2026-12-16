# nvarray full benchmark (aarch64, linux)

**2026-12-16 07:09 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1983/1997**
Median nvarray vs NumPy: **2.42× faster** · Average nvarray vs NumPy: **3.93× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D logical xor with broadcast output **NumPy wins** | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 3,631.0 | 3.27× slower |
| floor divide **NumPy wins** | 3 elements | 223.8 | 567.5 | 2.54× slower |
| 2D var reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,185.0 | 20,370.0 | 2.00× slower |
| Output reuse: divmod **NumPy wins** | 8 × 3, float64 | 723.0 | 994.0 | 1.37× slower |
| Output reuse: concatenate **NumPy wins** | 8 × 3, float64 | 512.1 | 702.9 | 1.37× slower |
| Output reuse: vecdot **NumPy wins** | 8 × 3, float64 | 522.1 | 662.7 | 1.27× slower |
| Output reuse: dot **NumPy wins** | 8 × 3, float64 and 3 × 1 | 361.5 | 441.8 | 1.22× slower |
| asarray **NumPy wins** | 1,024 elements | 57.8 | 60.3 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.3 | 60.3 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 60.3 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 57.8 | 59.3 | 1.03× slower |
| Array method: transpose **NumPy wins** | 1,024 elements | 160.8 | 161.3 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.2 | 47.3 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 47.7 | 47.7 | same speed |
| Array method: tobytes | 1,024 elements | 187.5 | 182.3 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 76,635.6 | 74,017.7 | 1.04× faster |
| Array method: tolist | 3 elements | 115.8 | 110.3 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 66,584.9 | 62,789.4 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 150.6 | 140.6 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.6 | 140.6 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.6 | 140.6 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.6 | 140.6 | 1.07× faster |
| Array method: tolist | 1,024 elements | 14,767.7 | 13,757.5 | 1.07× faster |
| Array method: tobytes | 3 elements | 85.9 | 79.3 | 1.08× faster |
| Output reuse: sqrt | 512 × 3, float64 | 712.9 | 642.6 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,207.7 | 58,218.7 | 1.12× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,074.4 | 953.9 | 1.13× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 908.0 | 806.0 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,140.3 | 1,006.8 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 53,238.9 | 46,610.4 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.7 | 140.5 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,038.6 | 906.7 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 231.1 | 200.7 | 1.15× faster |
| zeros | 1,024 elements | 171.3 | 148.5 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 193.5 | 167.4 | 1.16× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 680.0 | 582.5 | 1.17× faster |
| Array method: reshape | 1,024 elements | 146.7 | 125.3 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 126.7 | 107.6 | 1.18× faster |
| Output reuse: isfinite | 512 × 3, float64 | 391.6 | 331.4 | 1.18× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 451.9 | 381.6 | 1.18× faster |
| Output reuse: left shift | 8 × 3, int64 | 456.8 | 381.6 | 1.20× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,546.3 | 1,285.3 | 1.20× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 532.2 | 441.8 | 1.20× faster |
| Output reuse: right shift | 8 × 3, int64 | 461.8 | 381.6 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.7 | 140.5 | 1.21× faster |
| Array method: transpose | 3 elements | 166.4 | 136.7 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,109.0 | 908.0 | 1.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,069.0 | 874.0 | 1.22× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 728.5 | 583.0 | 1.25× faster |
| Output reuse: clip | 8 × 3, float64 | 1,255.2 | 1,004.1 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,008.0 | 806.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,009.0 | 806.0 | 1.25× faster |
| Array method: ravel | 3 elements | 97.2 | 77.6 | 1.25× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,576.5 | 1,255.2 | 1.26× faster |
| Array method: ravel | 1,024 elements | 99.7 | 78.2 | 1.27× faster |
| Output reuse: stack | 8 × 3, float64 | 1,471.0 | 1,144.7 | 1.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 908.0 | 706.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 908.0 | 706.0 | 1.29× faster |
| zeros | 3 elements | 110.7 | 85.4 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,311.0 | 1,009.0 | 1.30× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,150.2 | 4,719.4 | 1.30× faster |
| Output reuse: isinf | 512 × 3, float64 | 411.7 | 311.3 | 1.32× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,331.9 | 4,026.6 | 1.32× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,210.0 | 908.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,210.0 | 908.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 777.0 | 583.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 777.0 | 583.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 777.0 | 583.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 777.0 | 583.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 777.0 | 583.0 | 1.33× faster |
| in-place power | 3 elements | 803.0 | 602.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 777.0 | 582.5 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,166.0 | 874.0 | 1.33× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,267.6 | 3,193.1 | 1.34× faster |
| Array method: reshape | 3 elements | 146.3 | 109.4 | 1.34× faster |
| Output reuse: signbit | 512 × 3, float64 | 376.5 | 281.2 | 1.34× faster |
| Output reuse: subtract | 512 × 3, float64 | 592.4 | 441.8 | 1.34× faster |
| Output reuse: multiply | 512 × 3, float64 | 592.4 | 441.8 | 1.34× faster |
| Output reuse: add | 512 × 3, float64 | 592.5 | 441.8 | 1.34× faster |
| Output reuse: isnan | 512 × 3, float64 | 421.7 | 311.3 | 1.35× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 958.0 | 706.0 | 1.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 10,868.2 | 8,007.9 | 1.36× faster |
| iterable | 3 elements | 97.0 | 71.3 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,457.0 | 1,068.0 | 1.36× faster |
| Output reuse: square | 512 × 3, float64 | 431.8 | 316.3 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,109.0 | 807.0 | 1.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,109.5 | 807.0 | 1.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 806.5 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,109.0 | 806.5 | 1.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,110.0 | 807.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,110.0 | 807.0 | 1.38× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,110.0 | 807.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,110.0 | 807.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,110.0 | 807.0 | 1.38× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,069.0 | 777.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,109.0 | 806.0 | 1.38× faster |
| in-place power | 1,024 elements | 1,105.0 | 803.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,109.5 | 806.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.5 | 806.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,109.5 | 806.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,110.0 | 806.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,282.5 | 1,651.0 | 1.38× faster |
| Output reuse: abs | 512 × 3, float64 | 431.8 | 311.3 | 1.39× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 10,751.6 | 7,721.4 | 1.39× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,359.5 | 971.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,360.0 | 971.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,360.0 | 971.0 | 1.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,360.0 | 971.0 | 1.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,360.0 | 971.0 | 1.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,360.0 | 971.0 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 10,975.1 | 7,808.8 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,370.0 | 5,949.0 | 1.41× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 2,420.0 | 1,714.5 | 1.41× faster |
| Output reuse: maximum | 512 × 3, float64 | 753.1 | 532.2 | 1.42× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 825.5 | 583.0 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,715.0 | 1,210.0 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,651.5 | 1,165.0 | 1.42× faster |
| nvarray | 3 elements | 114.2 | 80.3 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,471.0 | 5,950.0 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,008.0 | 706.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,008.0 | 706.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,008.0 | 706.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,008.0 | 706.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,008.0 | 706.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,008.0 | 706.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,008.0 | 706.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,008.0 | 706.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 971.0 | 680.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,008.5 | 706.0 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,008.5 | 706.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,008.0 | 705.5 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,009.0 | 706.0 | 1.43× faster |
| Output reuse: trunc | 512 × 3, float64 | 431.7 | 301.3 | 1.43× faster |
| Output reuse: rint | 512 × 3, float64 | 431.7 | 301.3 | 1.43× faster |
| Output reuse: floor | 512 × 3, float64 | 431.8 | 301.2 | 1.43× faster |
| Output reuse: ceil | 512 × 3, float64 | 431.8 | 301.2 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,311.0 | 908.0 | 1.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,263.0 | 874.0 | 1.45× faster |
| greater equal | 1,024 elements | 357.2 | 246.2 | 1.45× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 612.5 | 421.8 | 1.45× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,044.8 | 4,162.1 | 1.45× faster |
| random.seed | seed value | 1,185.3 | 815.3 | 1.45× faster |
| Output reuse: divide | 512 × 3, float64 | 642.6 | 441.8 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,554.0 | 1,068.0 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,282.8 | 1,557.5 | 1.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,109.0 | 756.0 | 1.47× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,109.0 | 756.0 | 1.47× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,109.0 | 756.0 | 1.47× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,110.0 | 756.0 | 1.47× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,110.0 | 756.0 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,428.0 | 1,652.0 | 1.47× faster |
| empty | 3 elements | 111.5 | 75.7 | 1.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,360.0 | 923.0 | 1.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,360.0 | 922.5 | 1.47× faster |
| sqrt | 1,024 elements | 491.9 | 329.6 | 1.49× faster |
| empty | 1,024 elements | 136.0 | 90.9 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 874.0 | 583.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 874.0 | 583.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 874.0 | 583.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 874.0 | 583.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 874.0 | 583.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 874.0 | 583.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 874.0 | 583.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 874.0 | 583.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 874.0 | 583.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 874.0 | 583.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 874.0 | 583.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 874.0 | 583.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 874.0 | 583.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 874.0 | 583.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,165.0 | 777.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,165.0 | 777.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,165.0 | 777.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,165.0 | 777.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,165.0 | 777.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,210.0 | 807.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.0 | 807.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,210.0 | 807.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 807.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.0 | 807.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,210.0 | 807.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.0 | 807.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,210.0 | 807.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,210.0 | 807.0 | 1.50× faster |
| Output reuse: negative | 512 × 3, float64 | 451.9 | 301.3 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,165.5 | 777.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,040.0 | 1,360.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,331.0 | 1,554.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 874.5 | 583.0 | 1.50× faster |
| Arguments: bincount weights | 8 elements | 361.5 | 241.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,026.0 | 2,017.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 806.5 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,210.0 | 806.5 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,166.0 | 777.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,166.0 | 777.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,166.0 | 777.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,166.0 | 777.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,166.0 | 777.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,166.0 | 777.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,166.0 | 777.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,166.0 | 777.0 | 1.50× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,027.1 | 6,014.7 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,210.0 | 806.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,210.0 | 806.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,166.0 | 776.5 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,297.7 | 2,861.8 | 1.50× faster |
| nvarray | 1,024 elements | 178.1 | 118.4 | 1.50× faster |
| multiply | 1,024 elements | 362.1 | 240.5 | 1.51× faster |
| float64 | scalar 3 | 107.0 | 70.3 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,076.0 | 2,017.0 | 1.53× faster |
| Output reuse: degrees | 8 × 3, float64 | 291.2 | 190.7 | 1.53× faster |
| Output reuse: tan | 512 × 3, float64 | 5,000.5 | 3,273.5 | 1.53× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,311.0 | 857.0 | 1.53× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,311.0 | 857.0 | 1.53× faster |
| isinf | 1,024 elements | 319.0 | 208.0 | 1.53× faster |
| isnan | 1,024 elements | 321.5 | 208.5 | 1.54× faster |
| fabs | 3 elements | 209.0 | 135.1 | 1.55× faster |
| float64 | scalar 1,024 | 108.0 | 69.8 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 311.3 | 200.9 | 1.55× faster |
| sqrt out | 512 elements | 422.5 | 272.0 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,412.0 | 908.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,360.0 | 874.5 | 1.56× faster |
| in-place bitwise or | 1,024 elements | 1,406.0 | 904.0 | 1.56× faster |
| vector norm: ord=3, axis=0 | 512 elements | 4,865.9 | 3,127.4 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 2,824.0 | 1,815.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,360.0 | 874.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,360.0 | 874.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,360.0 | 874.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,360.0 | 874.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,360.0 | 874.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,360.0 | 874.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,360.0 | 874.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,360.0 | 874.0 | 1.56× faster |
| var | 3 elements | 4,068.8 | 2,614.4 | 1.56× faster |
| Output reuse: divmod | 512 × 3, float64 | 6,868.2 | 4,408.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,214.0 | 777.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,260.5 | 806.5 | 1.56× faster |
| add | 1,024 elements | 402.1 | 256.9 | 1.57× faster |
| random.rand | 1,024 elements | 3,579.4 | 2,279.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 706.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 706.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 706.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 706.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 706.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 706.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 706.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 706.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 706.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 706.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 706.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 706.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 706.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 706.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 706.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 706.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 706.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 706.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 706.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 706.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 706.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 706.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 706.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 706.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 706.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,437.0 | 2,824.0 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 331.4 | 210.9 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,109.5 | 706.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,109.5 | 706.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,109.5 | 706.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,437.0 | 2,823.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,069.0 | 680.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,110.0 | 706.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,110.0 | 706.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,110.0 | 706.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,110.0 | 706.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,110.0 | 706.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,110.0 | 706.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,110.0 | 706.0 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 301.2 | 190.8 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,908.0 | 8,168.0 | 1.58× faster |
| trunc | 3 elements | 214.5 | 135.6 | 1.58× faster |
| in-place bitwise and | 3 elements | 954.0 | 602.5 | 1.58× faster |
| var | 1,024 elements | 4,722.9 | 2,982.1 | 1.58× faster |
| iterable | 1,024 elements | 96.5 | 60.8 | 1.59× faster |
| deg2rad | 3 elements | 171.6 | 107.9 | 1.59× faster |
| Arguments: bincount weights | 512 elements | 833.4 | 522.2 | 1.60× faster |
| Output reuse: exp | 512 × 3, float64 | 3,976.3 | 2,490.2 | 1.60× faster |
| ndim | 3 elements | 141.2 | 88.4 | 1.60× faster |
| in-place bitwise and | 1,024 elements | 1,205.0 | 753.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,554.0 | 971.0 | 1.60× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.0 | 756.0 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,166.0 | 728.5 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,166.0 | 728.5 | 1.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,166.0 | 728.5 | 1.60× faster |
| take | 1,024 elements | 1,132.4 | 707.3 | 1.60× faster |
| Output reuse: sign | 512 × 3, float64 | 853.5 | 532.2 | 1.60× faster |
| array | 3 elements | 189.7 | 118.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,594.0 | 2,234.0 | 1.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,408.0 | 874.5 | 1.61× faster |
| Arguments: empty like shape | 512 × 3, float64 | 331.4 | 205.8 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,039.0 | 1,263.0 | 1.61× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,797.9 | 4,207.3 | 1.62× faster |
| radians | 3 elements | 190.8 | 117.9 | 1.62× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 4,875.7 | 3,010.9 | 1.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,169.0 | 5,042.0 | 1.62× faster |
| sin out | 8 elements | 291.4 | 179.7 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.0 | 807.0 | 1.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,269.0 | 5,092.5 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,262.0 | 777.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,262.0 | 777.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,311.0 | 807.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,311.0 | 807.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.0 | 807.0 | 1.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,263.0 | 777.0 | 1.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,263.0 | 777.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,263.0 | 777.0 | 1.63× faster |
| true divide | 3 elements | 209.6 | 128.3 | 1.63× faster |
| integer greater | 1,024 elements, int64 | 357.5 | 218.7 | 1.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,269.0 | 5,042.0 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 543.4 | 330.8 | 1.64× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,160.0 | 706.0 | 1.64× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,320.0 | 1,412.0 | 1.64× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,160.0 | 706.0 | 1.64× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,160.0 | 706.0 | 1.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,160.0 | 706.0 | 1.64× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,160.0 | 706.0 | 1.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,160.0 | 706.0 | 1.64× faster |
| integer greater equal | 1,024 elements, int64 | 359.6 | 218.5 | 1.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,360.0 | 825.5 | 1.65× faster |
| integer equal | 1,024 elements, int64 | 353.7 | 214.5 | 1.65× faster |
| bincount | 3 elements | 250.2 | 151.7 | 1.65× faster |
| arcsin | 1,024 elements | 3,783.4 | 2,291.8 | 1.65× faster |
| Array method: all | 1,024 elements | 679.9 | 410.8 | 1.66× faster |
| integer less equal | 1,024 elements, int64 | 358.6 | 216.1 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,369.5 | 5,042.0 | 1.66× faster |
| greater | 1,024 elements | 350.0 | 210.7 | 1.66× faster |
| less equal | 1,024 elements | 352.7 | 211.8 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 971.0 | 583.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 971.0 | 583.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 971.0 | 583.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 971.0 | 583.0 | 1.67× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 351.4 | 210.9 | 1.67× faster |
| Output reuse: minimum | 512 × 3, float64 | 753.1 | 451.9 | 1.67× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,204.9 | 723.0 | 1.67× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 502.1 | 301.2 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,428.0 | 1,456.5 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,457.0 | 874.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 972.0 | 583.0 | 1.67× faster |
| in-place floor divide | 3 elements | 1,004.0 | 602.0 | 1.67× faster |
| in-place mod | 3 elements | 1,004.0 | 602.0 | 1.67× faster |
| in-place bitwise or | 3 elements | 1,004.0 | 602.0 | 1.67× faster |
| in-place bitwise xor | 3 elements | 1,004.0 | 602.0 | 1.67× faster |
| in-place left shift | 3 elements | 1,004.0 | 602.0 | 1.67× faster |
| in-place right shift | 3 elements | 1,004.0 | 602.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 971.0 | 582.0 | 1.67× faster |
| integer less | 1,024 elements, int64 | 355.8 | 213.2 | 1.67× faster |
| fmax | 1,024 elements | 397.9 | 238.1 | 1.67× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,225.1 | 733.0 | 1.67× faster |
| less | 1,024 elements | 353.5 | 211.0 | 1.68× faster |
| Array method: flatten | 3 elements | 155.4 | 92.7 | 1.68× faster |
| Array method: copy | 3 elements | 153.9 | 91.7 | 1.68× faster |
| arctan | 1,024 elements | 3,097.7 | 1,845.7 | 1.68× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 421.8 | 251.0 | 1.68× faster |
| equal | 1,024 elements | 356.1 | 211.8 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,108.0 | 1,845.0 | 1.68× faster |
| integer operator.multiply | 1,024 elements, int64 | 555.7 | 329.7 | 1.69× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,311.0 | 777.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 655.5 | 1.69× faster |
| Output reuse: arctan | 8 × 3, float64 | 331.4 | 195.8 | 1.69× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,305.9 | 3,725.3 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 655.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,109.0 | 655.0 | 1.69× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,069.0 | 631.0 | 1.69× faster |
| arcsinh | 1,024 elements | 5,870.8 | 3,461.4 | 1.70× faster |
| integer operator.less | 1,024 elements, int64 | 370.8 | 218.5 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,714.0 | 1,009.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,714.5 | 1,009.0 | 1.70× faster |
| Array method: copy | 1,024 elements | 295.5 | 173.9 | 1.70× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 341.4 | 200.9 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,651.0 | 971.0 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,067.5 | 4,740.0 | 1.70× faster |
| remainder | 3 elements | 214.8 | 126.2 | 1.70× faster |
| fmin | 1,024 elements | 393.4 | 230.6 | 1.71× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,079.4 | 632.5 | 1.71× faster |
| Array method: flatten | 1,024 elements | 299.4 | 174.9 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,165.0 | 680.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,210.0 | 706.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 706.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,210.0 | 706.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,210.0 | 706.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 706.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,210.0 | 706.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 706.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,210.0 | 706.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,210.0 | 706.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,210.0 | 706.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 706.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,210.0 | 706.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 706.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,210.0 | 706.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 706.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,210.0 | 706.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,210.0 | 706.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 706.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 706.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.0 | 706.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 706.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.0 | 706.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,210.0 | 706.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 706.0 | 1.71× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,210.0 | 706.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,205.0 | 703.0 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,205.0 | 703.0 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 361.5 | 210.9 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,166.0 | 680.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,166.0 | 680.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,166.0 | 680.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.0 | 705.5 | 1.72× faster |
| Array protocol: unpickle | 3 int64 elements | 2,043.9 | 1,191.7 | 1.72× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,166.0 | 679.5 | 1.72× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,166.0 | 679.0 | 1.72× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,166.0 | 679.0 | 1.72× faster |
| mod | 3 elements | 219.7 | 127.9 | 1.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,671.0 | 1,554.0 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,428.0 | 1,408.0 | 1.72× faster |
| integer operator.subtract | 1,024 elements, int64 | 442.8 | 256.1 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 422.7 | 244.3 | 1.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,185.0 | 1,262.5 | 1.73× faster |
| degrees | 3 elements | 181.2 | 104.6 | 1.73× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,311.0 | 756.0 | 1.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,311.0 | 756.0 | 1.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,219.0 | 4,739.5 | 1.73× faster |
| integer operator.equal | 1,024 elements, int64 | 372.1 | 214.3 | 1.74× faster |
| integer operator.greater equal | 1,024 elements, int64 | 377.7 | 217.3 | 1.74× faster |
| integer operator.greater | 1,024 elements, int64 | 375.9 | 215.7 | 1.74× faster |
| expm1 | 3 elements | 215.5 | 123.6 | 1.74× faster |
| true divide | 1,024 elements | 385.6 | 221.1 | 1.74× faster |
| indices | 32 × 32 | 1,987.4 | 1,138.9 | 1.75× faster |
| isfinite | 1,024 elements | 309.0 | 176.8 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,359.0 | 777.0 | 1.75× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 351.4 | 200.9 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,039.0 | 1,165.5 | 1.75× faster |
| sqrt out | 8 elements | 271.9 | 155.4 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,359.5 | 777.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,412.0 | 807.0 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 429.4 | 245.4 | 1.75× faster |
| Output reuse: sign | 8 × 3, float64 | 281.2 | 160.7 | 1.75× faster |
| Output reuse: square | 8 × 3, float64 | 281.2 | 160.7 | 1.75× faster |
| Output reuse: logical not | 8 × 3, float64 | 281.2 | 160.7 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 281.1 | 160.6 | 1.75× faster |
| where(condition): 1d | 8 elements | 272.0 | 155.4 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,360.0 | 777.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,360.0 | 777.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,236.0 | 2,420.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,764.5 | 1,008.0 | 1.75× faster |
| integer operator.less equal | 1,024 elements, int64 | 374.7 | 214.0 | 1.75× faster |
| concatenate | 1,024 elements | 586.8 | 335.1 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,412.0 | 806.0 | 1.75× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,107.2 | 631.3 | 1.75× faster |
| Arguments: fromiter count | 8 Python integers | 512.1 | 291.2 | 1.76× faster |
| log1p | 3 elements | 220.0 | 125.1 | 1.76× faster |
| divide | 3 elements | 200.4 | 113.8 | 1.76× faster |
| Output reuse: greater | 512 × 3, float64 | 532.2 | 301.2 | 1.77× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,631.7 | 922.6 | 1.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,319.0 | 1,311.0 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,596.0 | 2,032.7 | 1.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,319.5 | 1,311.0 | 1.77× faster |
| bitwise or | 1,024 elements | 429.7 | 242.6 | 1.77× faster |
| bitwise and | 1,024 elements | 427.9 | 241.2 | 1.77× faster |
| Output reuse: power | 512 × 3, float64 | 8,695.7 | 4,895.1 | 1.78× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,020.6 | 2,821.6 | 1.78× faster |
| Arguments: astype dtype | 8 × 3, float64 | 251.0 | 140.6 | 1.79× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,260.5 | 706.0 | 1.79× faster |
| integer add | 3 elements, int64 | 205.9 | 115.3 | 1.79× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,261.0 | 706.0 | 1.79× faster |
| not equal | 1,024 elements | 378.5 | 211.9 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,471.0 | 4,739.0 | 1.79× faster |
| rad2deg | 3 elements | 192.3 | 107.5 | 1.79× faster |
| Output reuse: log | 8 × 3, float64 | 341.4 | 190.8 | 1.79× faster |
| integer not equal | 1,024 elements, int64 | 383.7 | 214.3 | 1.79× faster |
| operator.xor | 1,024 elements | 439.8 | 245.2 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,521.0 | 4,739.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,622.0 | 1,457.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,622.0 | 1,457.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,630.0 | 2,017.0 | 1.80× faster |
| Output reuse: greater equal | 512 × 3, float64 | 542.2 | 301.2 | 1.80× faster |
| exp | 3 elements | 213.5 | 118.6 | 1.80× faster |
| Output reuse: expm1 | 8 × 3, float64 | 361.5 | 200.8 | 1.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,723.0 | 1,512.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,723.0 | 1,512.0 | 1.80× faster |
| signbit | 1,024 elements | 297.9 | 165.3 | 1.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,370.0 | 1,311.0 | 1.81× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,370.0 | 1,311.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,572.0 | 4,739.0 | 1.81× faster |
| integer negative | 1,024 elements, int64 | 337.8 | 186.6 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,817.0 | 1,554.0 | 1.81× faster |
| subtract | 1,024 elements | 394.7 | 217.5 | 1.81× faster |
| Output reuse: equal | 512 × 3, float64 | 542.2 | 296.2 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,068.0 | 583.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,068.0 | 583.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,068.0 | 583.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,068.0 | 583.0 | 1.83× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 552.2 | 301.3 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,068.5 | 583.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,068.5 | 583.0 | 1.83× faster |
| Output reuse: exp | 8 × 3, float64 | 331.4 | 180.8 | 1.83× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 552.3 | 301.3 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.0 | 605.0 | 1.83× faster |
| rint | 1,024 elements | 338.1 | 184.4 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,069.0 | 583.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,069.0 | 583.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,069.0 | 583.0 | 1.83× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,069.0 | 583.0 | 1.83× faster |
| divide | 1,024 elements | 407.4 | 221.9 | 1.84× faster |
| integer maximum | 1,024 elements, int64 | 396.5 | 215.8 | 1.84× faster |
| Arguments: take clip | 512 × 3, float64 | 1,626.6 | 883.7 | 1.84× faster |
| Output reuse: cos | 8 × 3, float64 | 351.4 | 190.8 | 1.84× faster |
| Output reuse: tan | 8 × 3, float64 | 351.4 | 190.8 | 1.84× faster |
| Output reuse: log2 | 8 × 3, float64 | 351.4 | 190.8 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 351.4 | 190.8 | 1.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,740.0 | 2,571.0 | 1.84× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,165.0 | 631.5 | 1.84× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,420.0 | 1,311.0 | 1.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,420.0 | 1,311.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,420.0 | 1,311.0 | 1.85× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.0 | 655.5 | 1.85× faster |
| ndim | 1,024 elements | 139.2 | 75.4 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,331.0 | 1,262.0 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,571.0 | 4,639.0 | 1.85× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 612.5 | 331.4 | 1.85× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 190.0 | 102.7 | 1.85× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,262.0 | 680.0 | 1.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,262.0 | 680.0 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,311.0 | 706.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,622.0 | 1,412.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,622.0 | 1,412.0 | 1.86× faster |
| integer minimum | 1,024 elements, int64 | 398.6 | 214.5 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,310.5 | 705.0 | 1.86× faster |
| fmin.different | 1,024 elements | 377.8 | 203.0 | 1.86× faster |
| Output reuse: round | 8 × 3, float64 | 672.8 | 361.5 | 1.86× faster |
| Output reuse: less equal | 512 × 3, float64 | 542.3 | 291.2 | 1.86× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 768.1 | 411.6 | 1.87× faster |
| Output reuse: sqrt | 8 × 3, float64 | 281.1 | 150.6 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 281.1 | 150.6 | 1.87× faster |
| Output reuse: abs | 8 × 3, float64 | 281.2 | 150.6 | 1.87× faster |
| Output reuse: negative | 8 × 3, float64 | 281.2 | 150.6 | 1.87× faster |
| Output reuse: isinf | 8 × 3, float64 | 281.2 | 150.6 | 1.87× faster |
| Output reuse: isfinite | 8 × 3, float64 | 281.2 | 150.6 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 281.2 | 150.6 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 753.1 | 401.7 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,025.0 | 1,613.5 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,025.0 | 1,613.5 | 1.87× faster |
| Output reuse: cos | 512 × 3, float64 | 4,744.5 | 2,530.4 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,914.0 | 1,554.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,025.0 | 1,613.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,025.5 | 1,613.0 | 1.88× faster |
| fmin | 3 elements | 235.6 | 125.6 | 1.88× faster |
| integer operator.not equal | 1,024 elements, int64 | 402.2 | 214.3 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,739.0 | 2,521.0 | 1.88× faster |
| unique: return counts | 512 elements | 5,973.1 | 3,171.1 | 1.88× faster |
| integer subtract | 1,024 elements, int64 | 469.0 | 248.9 | 1.88× faster |
| fmax | 3 elements | 239.6 | 127.1 | 1.89× faster |
| size | 1,024 elements | 174.3 | 92.4 | 1.89× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,714.0 | 908.0 | 1.89× faster |
| integer pow | 3 elements, int64 | 215.4 | 114.1 | 1.89× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,320.9 | 699.3 | 1.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,651.0 | 874.0 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 361.5 | 190.8 | 1.89× faster |
| Output reuse: less | 512 × 3, float64 | 552.2 | 291.2 | 1.90× faster |
| minimum | 1,024 elements | 389.1 | 204.7 | 1.90× faster |
| Output reuse: clip | 512 × 3, float64 | 1,586.5 | 833.4 | 1.90× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 803.3 | 421.8 | 1.90× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 768.1 | 401.6 | 1.91× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,311.0 | 6,958.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,234.0 | 1,166.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,234.0 | 1,165.0 | 1.92× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 366.5 | 190.8 | 1.92× faster |
| logical xor | 3 elements | 212.9 | 110.8 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,883.0 | 5,142.5 | 1.92× faster |
| logical or | 1,024 elements | 663.9 | 345.3 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,521.0 | 1,311.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,521.0 | 1,311.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,521.0 | 1,311.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,521.0 | 1,311.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,521.0 | 1,311.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,521.5 | 1,311.0 | 1.92× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,622.0 | 1,360.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,622.0 | 1,360.0 | 1.93× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,891.0 | 5,647.0 | 1.93× faster |
| integer subtract | 3 elements, int64 | 210.8 | 109.3 | 1.93× faster |
| in-place bitwise xor | 1,024 elements | 1,356.0 | 703.0 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,623.0 | 1,359.0 | 1.93× faster |
| Output reuse: trunc | 8 × 3, float64 | 291.2 | 150.7 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 291.1 | 150.6 | 1.93× faster |
| Output reuse: positive | 8 × 3, float64 | 291.2 | 150.6 | 1.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 291.2 | 150.6 | 1.93× faster |
| Output reuse: isnan | 8 × 3, float64 | 291.2 | 150.6 | 1.93× faster |
| exp | 1,024 elements | 3,001.7 | 1,551.3 | 1.93× faster |
| arcsinh | 3 elements | 227.6 | 117.6 | 1.94× faster |
| integer operator.add | 1,024 elements, int64 | 428.5 | 221.4 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 301.2 | 155.6 | 1.94× faster |
| empty like | 3 elements | 183.9 | 95.0 | 1.94× faster |
| arctan2 | 3 elements | 227.1 | 117.1 | 1.94× faster |
| fromiter | 3 elements | 379.0 | 195.0 | 1.94× faster |
| integer multiply | 3 elements, int64 | 210.3 | 108.2 | 1.94× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 702.9 | 361.5 | 1.94× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 702.9 | 361.5 | 1.94× faster |
| integer add | 1,024 elements, int64 | 423.6 | 217.4 | 1.95× faster |
| sinh | 3 elements | 231.1 | 118.6 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 391.6 | 200.9 | 1.95× faster |
| Output reuse: log10 | 8 × 3, float64 | 391.6 | 200.8 | 1.95× faster |
| Array method: astype | 3 elements | 198.9 | 101.6 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,681.0 | 4,941.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,084.5 | 5,143.0 | 1.96× faster |
| where(condition): 1d | 512 elements | 971.3 | 495.3 | 1.96× faster |
| Arguments: astype dtype | 512 × 3, float64 | 512.1 | 261.1 | 1.96× faster |
| integer divmod | 3 elements, int64 | 472.6 | 240.9 | 1.96× faster |
| integer true divide | 1,024 elements, int64 | 1,059.1 | 539.7 | 1.96× faster |
| logical and | 1,024 elements | 683.3 | 347.6 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 592.4 | 301.2 | 1.97× faster |
| logical or | 3 elements | 214.4 | 109.0 | 1.97× faster |
| trunc | 1,024 elements | 367.2 | 186.4 | 1.97× faster |
| maximum | 1,024 elements | 364.2 | 184.8 | 1.97× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 713.0 | 361.5 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,782.0 | 4,941.5 | 1.98× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,051.0 | 9,075.0 | 1.99× faster |
| rint | 3 elements | 208.0 | 104.5 | 1.99× faster |
| copy | 1,024 elements | 405.9 | 203.5 | 1.99× faster |
| abs | 1,024 elements | 333.1 | 166.7 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,165.0 | 583.0 | 2.00× faster |
| random.uniform | 1,024 elements | 4,531.4 | 2,267.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,165.5 | 583.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,823.0 | 1,412.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,823.0 | 1,412.0 | 2.00× faster |
| Arguments: transpose axes | 8 × 3, float64 | 401.7 | 200.9 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 401.7 | 200.9 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 522.1 | 261.1 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,621.5 | 1,311.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,621.5 | 1,311.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,622.0 | 1,311.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,622.0 | 1,311.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,210.0 | 605.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,210.0 | 605.0 | 2.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,029.6 | 514.8 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,360.0 | 680.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,360.0 | 680.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,360.0 | 680.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,748.0 | 874.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,359.0 | 679.5 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,166.0 | 583.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,457.0 | 728.5 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,166.0 | 583.0 | 2.00× faster |
| Array method: min | 1,024 elements | 413.4 | 206.7 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 482.0 | 241.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,428.5 | 1,714.0 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 417.7 | 208.8 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 361.5 | 180.7 | 2.00× faster |
| expm1 | 1,024 elements | 3,283.0 | 1,640.3 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,360.0 | 679.0 | 2.00× faster |
| concatenate | 3 elements | 338.1 | 168.8 | 2.00× faster |
| arccos | 3 elements | 196.6 | 98.1 | 2.00× faster |
| integer divide | 1,024 elements, int64 | 1,079.2 | 538.0 | 2.01× faster |
| left shift | 3 elements | 470.4 | 234.5 | 2.01× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 319.2 | 158.8 | 2.01× faster |
| Output reuse: fmin | 512 × 3, float64 | 788.2 | 391.7 | 2.01× faster |
| negative | 1,024 elements | 336.5 | 167.1 | 2.01× faster |
| 2D vector component-wise division | pre-existing rows | 226.2 | 112.1 | 2.02× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,542.7 | 2,741.2 | 2.02× faster |
| right shift | 3 elements | 210.7 | 104.2 | 2.02× faster |
| square | 1,024 elements | 341.6 | 168.8 | 2.02× faster |
| logical not | 1,024 elements | 595.8 | 293.6 | 2.03× faster |
| Array method: max | 1,024 elements | 414.8 | 204.2 | 2.03× faster |
| signbit | 3 elements | 210.5 | 103.5 | 2.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,899.0 | 5,848.5 | 2.03× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,672.0 | 1,311.0 | 2.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,689.0 | 5,244.0 | 2.04× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 512.1 | 251.1 | 2.04× faster |
| absolute | 1,024 elements | 340.1 | 166.7 | 2.04× faster |
| Output reuse: remainder | 8 × 3, float64 | 471.9 | 231.0 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,479.0 | 4,638.0 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,479.0 | 4,638.0 | 2.04× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,097.7 | 536.6 | 2.05× faster |
| log2 | 3 elements | 214.0 | 104.5 | 2.05× faster |
| Output reuse: var | 8 × 3, float64 | 4,503.5 | 2,199.0 | 2.05× faster |
| logical not | 3 elements | 184.0 | 89.7 | 2.05× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 803.3 | 391.6 | 2.05× faster |
| log10 | 3 elements | 223.6 | 109.0 | 2.05× faster |
| integer power | 3 elements, int64 | 216.6 | 105.5 | 2.05× faster |
| floor | 1,024 elements | 352.5 | 171.3 | 2.06× faster |
| integer floor divide | 3 elements, int64 | 215.0 | 104.3 | 2.06× faster |
| log1p | 1,024 elements | 4,372.2 | 2,119.5 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,252.0 | 3,026.0 | 2.07× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,993.2 | 964.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,816.5 | 1,360.0 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 3,329.6 | 1,604.2 | 2.08× faster |
| bitwise xor | 3 elements | 210.9 | 101.6 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,722.0 | 1,311.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,722.0 | 1,311.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,722.0 | 1,311.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,722.0 | 1,311.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,722.0 | 1,311.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,722.5 | 1,311.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,722.5 | 1,311.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,722.5 | 1,311.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,722.5 | 1,311.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,623.0 | 1,263.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,723.0 | 1,311.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,723.0 | 1,311.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,723.0 | 1,311.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,723.0 | 1,311.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,723.0 | 1,311.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,723.0 | 1,311.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,723.0 | 1,311.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,723.0 | 1,311.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,723.0 | 1,311.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,723.0 | 1,311.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,723.0 | 1,311.0 | 2.08× faster |
| bitwise or | 3 elements | 211.6 | 101.6 | 2.08× faster |
| arctan | 3 elements | 213.5 | 102.5 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,428.5 | 1,165.5 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,234.0 | 1,069.0 | 2.09× faster |
| cos | 3 elements | 191.9 | 91.8 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,319.0 | 1,109.0 | 2.09× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,319.0 | 1,109.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,319.5 | 1,109.0 | 2.09× faster |
| 3D vector component-wise division | pre-existing rows | 236.0 | 112.8 | 2.09× faster |
| sin | 3 elements | 192.3 | 91.9 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,219.0 | 1,059.0 | 2.10× faster |
| operator.right shift | 1,024 elements | 515.1 | 245.4 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,118.0 | 1,008.5 | 2.10× faster |
| minimum | 3 elements | 206.9 | 98.5 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,118.0 | 1,008.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,118.0 | 1,008.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,118.0 | 1,008.0 | 2.10× faster |
| integer operator.add | 3 elements, int64 | 237.4 | 112.9 | 2.10× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 401.7 | 190.8 | 2.11× faster |
| Output reuse: fmax | 8 × 3, float64 | 401.7 | 190.7 | 2.11× faster |
| copy | 3 elements | 264.8 | 125.6 | 2.11× faster |
| Array method: astype | 1,024 elements | 405.3 | 192.2 | 2.11× faster |
| bitwise and | 3 elements | 212.9 | 100.9 | 2.11× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,335.4 | 632.6 | 2.11× faster |
| integer operator.negative | 1,024 elements, int64 | 353.4 | 167.4 | 2.11× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,773.0 | 1,311.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,631.0 | 1,714.0 | 2.12× faster |
| Output reuse: std | 8 × 3, float64 | 4,744.5 | 2,239.2 | 2.12× faster |
| logical and | 3 elements | 216.8 | 102.3 | 2.12× faster |
| isinf | 3 elements | 213.5 | 100.5 | 2.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,429.0 | 1,614.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,428.0 | 1,613.0 | 2.13× faster |
| fmin.different | 3 elements | 210.5 | 99.0 | 2.13× faster |
| frombuffer.writable | 3 elements | 158.3 | 74.4 | 2.13× faster |
| log | 3 elements | 216.0 | 101.5 | 2.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 888.7 | 417.6 | 2.13× faster |
| tan | 3 elements | 194.6 | 91.2 | 2.13× faster |
| integer operator.power | 3 elements, int64 | 222.6 | 104.2 | 2.14× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,479.0 | 4,437.0 | 2.14× faster |
| Output reuse: isneginf | 8 × 3, float64 | 773.1 | 361.5 | 2.14× faster |
| isscalar | 3 elements | 454.6 | 212.5 | 2.14× faster |
| integer operator.multiply | 3 elements, int64 | 237.2 | 110.8 | 2.14× faster |
| isnan | 3 elements | 219.5 | 102.5 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,588.5 | 4,941.0 | 2.14× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,168.0 | 1,009.0 | 2.15× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,295.4 | 602.5 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,168.0 | 1,008.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,823.0 | 1,311.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,823.0 | 1,311.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,824.0 | 1,311.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,824.0 | 1,311.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,824.0 | 1,311.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,823.0 | 1,310.5 | 2.15× faster |
| integer maximum | 3 elements, int64 | 217.5 | 100.9 | 2.16× faster |
| integer operator.positive | 1,024 elements, int64 | 398.7 | 184.9 | 2.16× faster |
| frombuffer.writable | 1,024 elements | 158.3 | 73.4 | 2.16× faster |
| integer minimum | 3 elements, int64 | 218.3 | 101.2 | 2.16× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 411.7 | 190.8 | 2.16× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,723.0 | 1,260.5 | 2.16× faster |
| integer operator.subtract | 3 elements, int64 | 236.9 | 109.5 | 2.16× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,622.0 | 1,211.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.0 | 605.5 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,311.0 | 605.5 | 2.17× faster |
| isscalar | 1,024 elements | 454.7 | 210.0 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 391.6 | 180.7 | 2.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,525.0 | 1,165.0 | 2.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,966.0 | 907.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,975.0 | 4,135.0 | 2.17× faster |
| empty like | 1,024 elements | 206.0 | 94.9 | 2.17× faster |
| Arguments: reshape copy | 512 × 3, float64 | 893.7 | 411.6 | 2.17× faster |
| 2D vector absolute value | pre-existing rows | 194.8 | 89.7 | 2.17× faster |
| isfinite | 3 elements | 221.0 | 101.5 | 2.18× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,917.9 | 878.6 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,479.0 | 4,336.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,479.0 | 4,336.0 | 2.19× faster |
| integer mod | 3 elements, int64 | 217.6 | 99.5 | 2.19× faster |
| integer remainder | 3 elements, int64 | 218.2 | 99.7 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,319.0 | 1,059.0 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,605.5 | 5,748.0 | 2.19× faster |
| operator.floordiv | 3 elements | 222.7 | 101.4 | 2.20× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,748.0 | 5,345.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,218.5 | 1,009.0 | 2.20× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,548.6 | 2,068.5 | 2.20× faster |
| Output reuse: log | 512 × 3, float64 | 4,548.7 | 2,068.5 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,218.5 | 1,008.5 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,218.0 | 1,008.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,218.0 | 1,008.0 | 2.20× faster |
| invert | 3 elements | 181.1 | 82.3 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,219.0 | 1,008.0 | 2.20× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,454.0 | 8,370.0 | 2.20× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,672.0 | 1,211.0 | 2.21× faster |
| Output reuse: power | 8 × 3, float64 | 532.2 | 241.0 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,353.0 | 2,874.0 | 2.21× faster |
| squeeze | 1 × 16 × 64 | 206.5 | 93.4 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,126.0 | 1,412.0 | 2.21× faster |
| less | 3 elements | 211.9 | 95.5 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,176.0 | 4,135.0 | 2.22× faster |
| integer equal | 3 elements, int64 | 215.8 | 97.2 | 2.22× faster |
| sign | 3 elements | 194.3 | 87.5 | 2.22× faster |
| Output reuse: fmin | 8 × 3, float64 | 401.6 | 180.8 | 2.22× faster |
| Output reuse: copysign | 8 × 3, float64 | 401.6 | 180.8 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,017.0 | 907.0 | 2.22× faster |
| interp.periodic | 1,024 elements | 21,055.8 | 9,462.5 | 2.23× faster |
| integer negative | 3 elements, int64 | 196.1 | 88.1 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,924.0 | 1,311.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,924.0 | 1,311.0 | 2.23× faster |
| integer greater | 3 elements, int64 | 219.7 | 98.5 | 2.23× faster |
| Output reuse: sin | 512 × 3, float64 | 5,040.7 | 2,259.3 | 2.23× faster |
| not equal | 3 elements | 212.3 | 95.0 | 2.23× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,916.0 | 857.0 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,386.0 | 4,639.0 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,387.0 | 4,639.0 | 2.24× faster |
| positive | 3 elements | 191.7 | 85.6 | 2.24× faster |
| bitwise not | 3 elements | 189.6 | 84.5 | 2.24× faster |
| maximum | 3 elements | 206.4 | 91.9 | 2.25× faster |
| copysign | 1,024 elements | 611.9 | 272.3 | 2.25× faster |
| atleast 1d | 1,024 elements | 176.3 | 78.4 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,630.0 | 1,614.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,815.0 | 807.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,815.0 | 807.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,815.0 | 807.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,059.0 | 1,360.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,748.0 | 777.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,815.5 | 807.0 | 2.25× faster |
| arcsin | 3 elements | 235.1 | 104.5 | 2.25× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,176.0 | 1,411.5 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,816.0 | 807.0 | 2.25× faster |
| atleast 1d | 3 elements | 175.3 | 77.9 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,723.0 | 1,210.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,723.0 | 1,210.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,723.0 | 1,210.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,723.0 | 1,210.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,723.0 | 1,210.0 | 2.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,723.0 | 1,210.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,749.0 | 777.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,749.0 | 777.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,749.0 | 777.0 | 2.25× faster |
| integer less equal | 3 elements, int64 | 219.6 | 97.5 | 2.25× faster |
| integer not equal | 3 elements, int64 | 219.2 | 97.3 | 2.25× faster |
| equal | 3 elements | 216.7 | 96.1 | 2.25× faster |
| Output reuse: take | 8 × 3, float64 | 974.0 | 431.8 | 2.26× faster |
| result type | 3 elements | 142.2 | 63.0 | 2.26× faster |
| integer abs | 3 elements, int64 | 191.9 | 85.0 | 2.26× faster |
| integer greater equal | 3 elements, int64 | 221.3 | 97.9 | 2.26× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,520.4 | 1,114.6 | 2.26× faster |
| arange | 3 elements | 236.4 | 104.4 | 2.26× faster |
| greater equal | 3 elements | 218.7 | 96.5 | 2.27× faster |
| diag | 32 elements | 822.4 | 362.7 | 2.27× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 903.2 | 398.2 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,521.0 | 1,109.0 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,521.0 | 1,109.0 | 2.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,521.0 | 1,109.0 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,428.0 | 1,068.0 | 2.27× faster |
| column stack | 1,024 elements | 1,538.3 | 674.7 | 2.28× faster |
| operator.divmod | 3 elements | 575.7 | 252.5 | 2.28× faster |
| sqrt | 3 elements | 183.1 | 80.3 | 2.28× faster |
| integer less | 3 elements, int64 | 219.4 | 96.1 | 2.28× faster |
| operator.left shift | 1,024 elements | 461.9 | 202.3 | 2.28× faster |
| operator.xor | 3 elements | 233.0 | 101.9 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,227.0 | 1,411.0 | 2.29× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,840.0 | 7,361.5 | 2.29× faster |
| operator.right shift | 3 elements | 233.8 | 102.2 | 2.29× faster |
| integer positive | 3 elements, int64 | 215.9 | 94.1 | 2.29× faster |
| square | 3 elements | 212.0 | 92.4 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,011.0 | 1,311.0 | 2.30× faster |
| greater | 3 elements | 211.4 | 92.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,319.0 | 1,009.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,320.0 | 1,009.0 | 2.30× faster |
| bitwise invert | 3 elements | 184.5 | 80.2 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,320.0 | 1,008.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,913.0 | 1,263.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,025.0 | 1,311.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,026.0 | 1,311.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,026.0 | 1,311.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,781.0 | 4,236.0 | 2.31× faster |
| bitwise xor | 1,024 elements | 548.0 | 237.2 | 2.31× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 246.3 | 106.6 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,866.0 | 807.0 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,866.0 | 807.0 | 2.31× faster |
| integer absolute | 3 elements, int64 | 196.6 | 85.0 | 2.31× faster |
| integer positive | 1,024 elements, int64 | 370.9 | 160.3 | 2.31× faster |
| integer absolute | 1,024 elements, int64 | 387.8 | 167.5 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 384.6 | 166.1 | 2.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 723.0 | 311.3 | 2.32× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,144.7 | 492.0 | 2.33× faster |
| right shift | 1,024 elements | 493.0 | 211.6 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,720.0 | 1,166.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,399.0 | 1,457.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,039.5 | 874.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,473.9 | 4,056.7 | 2.34× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,374.4 | 3,584.7 | 2.34× faster |
| divmod | 1,024 elements | 4,357.4 | 1,864.0 | 2.34× faster |
| Output reuse: logical not | 512 × 3, float64 | 833.4 | 356.5 | 2.34× faster |
| result type | 1,024 elements | 145.8 | 62.3 | 2.34× faster |
| sum method: out | 8 × 4 × 3, float64 | 864.5 | 369.1 | 2.34× faster |
| integer operator.bitwise and | 3 elements, int64 | 237.4 | 101.3 | 2.34× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,076.0 | 1,311.0 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,874.0 | 3,782.0 | 2.35× faster |
| reshape | 1,024 elements | 490.8 | 209.0 | 2.35× faster |
| Output reuse: hypot | 8 × 3, float64 | 471.9 | 200.9 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,370.0 | 1,008.0 | 2.35× faster |
| Output reuse: multiply | 8 × 3, float64 | 401.7 | 170.7 | 2.35× faster |
| atleast 2d | 1,024 elements | 317.0 | 134.6 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,328.0 | 1,412.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,328.0 | 1,412.0 | 2.36× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,278.0 | 3,933.0 | 2.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,278.0 | 3,933.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,572.0 | 3,630.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,525.0 | 1,069.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,487.0 | 4,437.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,622.0 | 1,109.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,622.0 | 1,109.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,622.0 | 1,109.0 | 2.36× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,916.0 | 807.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,916.0 | 807.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,916.0 | 807.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,916.0 | 807.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,916.0 | 807.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,916.0 | 807.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,916.0 | 807.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,916.0 | 807.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,916.0 | 807.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,916.0 | 807.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,916.0 | 807.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,916.0 | 807.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,916.0 | 807.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,916.0 | 807.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,916.0 | 807.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,916.0 | 807.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,916.0 | 807.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,916.0 | 807.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,916.0 | 807.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,916.0 | 807.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,916.0 | 807.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,916.0 | 807.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,916.0 | 807.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,916.0 | 807.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,916.0 | 807.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,916.0 | 807.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,916.0 | 807.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,845.0 | 777.0 | 2.37× faster |
| in-place floor divide | 1,024 elements | 1,907.0 | 803.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,916.0 | 806.5 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,916.0 | 806.5 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,916.0 | 806.5 | 2.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,538.0 | 6,958.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,916.0 | 806.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,916.0 | 806.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,916.0 | 806.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,916.0 | 806.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,916.0 | 806.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,916.0 | 806.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,916.0 | 806.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,916.0 | 806.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,916.0 | 806.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,126.0 | 1,311.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,126.0 | 1,311.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,126.0 | 1,311.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,126.0 | 1,311.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,126.0 | 1,311.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,126.5 | 1,311.0 | 2.38× faster |
| vstack | 1,024 elements | 1,354.4 | 566.2 | 2.39× faster |
| integer operator.less | 3 elements, int64 | 234.4 | 97.9 | 2.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,420.5 | 1,009.0 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,331.0 | 971.5 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,331.0 | 971.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,420.0 | 1,008.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,420.0 | 1,008.0 | 2.40× faster |
| bitwise invert | 1,024 elements | 374.7 | 155.9 | 2.40× faster |
| sign | 1,024 elements | 685.9 | 285.3 | 2.40× faster |
| negative | 3 elements | 191.1 | 79.4 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,672.0 | 1,109.5 | 2.41× faster |
| ceil | 1,024 elements | 355.5 | 147.6 | 2.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,672.0 | 1,109.0 | 2.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,672.0 | 1,109.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,479.0 | 3,933.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,479.0 | 3,932.5 | 2.41× faster |
| Output reuse: maximum | 8 × 3, float64 | 411.7 | 170.7 | 2.41× faster |
| atleast 2d | 3 elements | 324.0 | 134.1 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,773.0 | 3,630.0 | 2.42× faster |
| power | 1,024 elements | 6,744.9 | 2,788.7 | 2.42× faster |
| integer operator.remainder | 3 elements, int64 | 538.0 | 222.4 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,882.0 | 4,084.0 | 2.42× faster |
| integer operator.equal | 3 elements, int64 | 237.7 | 98.2 | 2.42× faster |
| Output reuse: copysign | 512 × 3, float64 | 923.8 | 381.6 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,176.5 | 1,311.0 | 2.42× faster |
| power | 3 elements | 229.0 | 94.5 | 2.42× faster |
| hypot | 1,024 elements | 3,550.1 | 1,464.7 | 2.42× faster |
| operator.left shift | 3 elements | 236.6 | 97.6 | 2.42× faster |
| invert | 1,024 elements | 381.4 | 157.2 | 2.43× faster |
| pow | 3 elements | 229.3 | 94.5 | 2.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,339.6 | 964.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,428.0 | 1,412.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,302.0 | 1,360.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,429.0 | 1,412.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,302.0 | 1,359.5 | 2.43× faster |
| arccos | 1,024 elements | 4,282.0 | 1,762.9 | 2.43× faster |
| Output reuse: positive | 512 × 3, float64 | 733.0 | 301.3 | 2.43× faster |
| abs | 3 elements | 195.0 | 80.1 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,824.0 | 1,160.0 | 2.43× faster |
| copysign | 3 elements | 228.6 | 93.9 | 2.43× faster |
| searchsorted | 1,024 elements | 9,165.4 | 3,763.8 | 2.44× faster |
| integer operator.not equal | 3 elements, int64 | 237.7 | 97.6 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,966.0 | 807.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,966.0 | 807.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,966.0 | 807.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,966.0 | 807.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,966.0 | 807.0 | 2.44× faster |
| bitwise not | 1,024 elements | 383.7 | 157.5 | 2.44× faster |
| integer operator.greater equal | 3 elements, int64 | 237.8 | 97.5 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 416.7 | 170.7 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,874.0 | 3,631.0 | 2.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,031.8 | 422.0 | 2.45× faster |
| count nonzero | 3 elements | 195.4 | 79.9 | 2.45× faster |
| integer operator.greater | 3 elements, int64 | 237.4 | 96.9 | 2.45× faster |
| log | 1,024 elements | 3,239.3 | 1,320.8 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,723.0 | 1,110.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,722.5 | 1,109.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,723.0 | 1,109.0 | 2.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,723.0 | 1,109.0 | 2.46× faster |
| 3D vector unary plus | pre-existing rows | 208.6 | 84.9 | 2.46× faster |
| integer operator.less equal | 3 elements, int64 | 237.9 | 96.8 | 2.46× faster |
| integer operator.positive | 3 elements, int64 | 210.9 | 85.7 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,226.5 | 1,311.0 | 2.46× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,227.0 | 1,311.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,227.0 | 1,311.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,227.0 | 1,311.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,227.0 | 1,311.0 | 2.46× faster |
| diag | 3 elements | 655.1 | 265.8 | 2.46× faster |
| integer operator.negative | 3 elements, int64 | 209.7 | 85.0 | 2.47× faster |
| integer operator.invert | 1,024 elements, int64 | 383.7 | 155.4 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,471.0 | 3,429.0 | 2.47× faster |
| Output reuse: subtract | 8 × 3, float64 | 421.7 | 170.7 | 2.47× faster |
| Output reuse: minimum | 8 × 3, float64 | 421.7 | 170.7 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,235.0 | 1,714.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,235.0 | 1,714.0 | 2.47× faster |
| absolute | 3 elements | 197.7 | 80.0 | 2.47× faster |
| pow | 1,024 elements | 6,059.4 | 2,451.1 | 2.47× faster |
| 2D vector unary plus | pre-existing rows | 211.4 | 85.5 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,370.0 | 958.0 | 2.47× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,622.0 | 1,059.0 | 2.48× faster |
| floor | 3 elements | 191.2 | 77.2 | 2.48× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,094.5 | 441.8 | 2.48× faster |
| ceil | 3 elements | 192.6 | 77.3 | 2.49× faster |
| 3D vector absolute value | pre-existing rows | 199.3 | 79.9 | 2.49× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,016.0 | 807.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,016.0 | 807.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,016.0 | 807.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,016.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,016.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,016.0 | 807.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,016.0 | 807.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,016.5 | 807.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,016.5 | 807.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,016.5 | 807.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,016.5 | 807.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,016.5 | 807.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,286.0 | 1,715.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,942.0 | 777.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,942.0 | 777.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,942.0 | 777.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,017.0 | 807.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,017.0 | 807.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,017.0 | 807.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,017.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,017.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,017.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,017.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,017.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,017.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,017.0 | 807.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,017.0 | 807.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,277.0 | 1,311.0 | 2.50× faster |
| Output reuse: not equal | 8 × 3, float64 | 401.7 | 160.7 | 2.50× faster |
| Output reuse: less equal | 8 × 3, float64 | 401.7 | 160.7 | 2.50× faster |
| Output reuse: greater equal | 8 × 3, float64 | 401.7 | 160.7 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,016.0 | 806.5 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,016.0 | 806.5 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,025.0 | 1,210.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,076.0 | 3,630.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,076.0 | 3,630.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,016.5 | 806.5 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,428.0 | 971.0 | 2.50× faster |
| Output reuse: right shift | 512 × 3, int64 | 702.9 | 281.1 | 2.50× faster |
| integer operator.invert | 3 elements, int64 | 197.8 | 79.1 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,017.0 | 806.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,017.0 | 806.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,017.0 | 806.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,017.0 | 806.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,017.0 | 806.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,017.0 | 806.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,017.0 | 806.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,017.0 | 806.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,017.0 | 806.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,017.0 | 806.0 | 2.50× faster |
| operator.divmod | 1,024 elements | 1,632.7 | 652.4 | 2.50× faster |
| Array method: max | 3 elements | 323.3 | 129.1 | 2.50× faster |
| add | 3 elements | 212.8 | 84.9 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,471.0 | 3,378.0 | 2.51× faster |
| around.decimals | 1,024 elements | 1,820.1 | 724.3 | 2.51× faster |
| integer operator.absolute | 1,024 elements, int64 | 386.8 | 153.8 | 2.51× faster |
| hypot | 3 elements | 242.2 | 96.2 | 2.52× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,395.7 | 552.3 | 2.53× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,093.0 | 4,387.0 | 2.53× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,916.0 | 756.0 | 2.53× faster |
| unravel index | 3 elements | 430.5 | 169.8 | 2.54× faster |
| Array method: min | 3 elements | 327.9 | 129.3 | 2.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,205.0 | 1,263.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,328.0 | 1,311.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,328.0 | 1,311.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,328.0 | 1,311.0 | 2.54× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 937.2 | 369.1 | 2.54× faster |
| left shift | 1,024 elements | 499.6 | 196.5 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,823.0 | 1,109.0 | 2.55× faster |
| size | 3 elements | 201.0 | 78.9 | 2.55× faster |
| operator.floordiv | 1,024 elements | 1,049.5 | 411.6 | 2.55× faster |
| Arguments: full like shape | 512 × 3, float64 | 974.0 | 381.6 | 2.55× faster |
| around.decimals | 3 elements | 1,375.3 | 538.8 | 2.55× faster |
| Arguments: ones like shape | 512 × 3, float64 | 974.0 | 381.5 | 2.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,681.0 | 3,781.5 | 2.56× faster |
| round.decimals | 1,024 elements | 1,863.9 | 727.8 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,067.0 | 807.0 | 2.56× faster |
| Output reuse: equal | 8 × 3, float64 | 411.7 | 160.7 | 2.56× faster |
| Output reuse: less | 8 × 3, float64 | 411.7 | 160.7 | 2.56× faster |
| Output reuse: greater | 8 × 3, float64 | 411.7 | 160.7 | 2.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,084.0 | 3,933.0 | 2.56× faster |
| integer divmod | 1,024 elements, int64 | 1,663.0 | 648.3 | 2.57× faster |
| Arguments: reshape copy | 8 × 3, float64 | 722.9 | 281.2 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 27,479.0 | 10,689.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,446.0 | 2,118.0 | 2.57× faster |
| bool | scalar 1,024 | 160.3 | 62.3 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,387.0 | 4,033.5 | 2.58× faster |
| integer operator.absolute | 3 elements, int64 | 197.6 | 76.6 | 2.58× faster |
| shape | 3 elements | 157.2 | 60.8 | 2.59× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,355.6 | 522.2 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,622.0 | 1,009.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,622.0 | 1,009.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,622.0 | 1,009.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,622.0 | 1,008.5 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,621.5 | 1,008.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,622.0 | 1,008.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,622.0 | 1,008.0 | 2.60× faster |
| full | 1,024 elements | 602.4 | 231.1 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 3,448.0 | 1,320.9 | 2.61× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,564.0 | 1,748.0 | 2.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,849.0 | 4,538.0 | 2.61× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,565.0 | 1,748.0 | 2.61× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,370.0 | 907.0 | 2.61× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,302.0 | 1,263.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,428.0 | 1,311.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,428.0 | 1,311.0 | 2.61× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 682.8 | 261.1 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,429.0 | 1,311.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,546.0 | 2,117.5 | 2.62× faster |
| column stack | 3 elements | 987.7 | 376.8 | 2.62× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 974.0 | 371.5 | 2.62× faster |
| log2 | 1,024 elements | 3,293.6 | 1,255.9 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,117.0 | 807.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,117.0 | 807.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,117.5 | 807.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,235.0 | 1,614.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,118.0 | 807.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,118.0 | 806.5 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,336.0 | 3,933.0 | 2.63× faster |
| arctan2 | 1,024 elements | 7,024.3 | 2,672.4 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,639.0 | 4,033.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,731.0 | 1,412.0 | 2.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,797.0 | 680.0 | 2.64× faster |
| bool | scalar 3 | 163.8 | 61.8 | 2.65× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,010.5 | 757.6 | 2.65× faster |
| Arguments: unique equal nan | 512 elements | 6,079.9 | 2,289.4 | 2.66× faster |
| unravel index | 1,024 elements | 1,537.8 | 578.7 | 2.66× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,058.7 | 398.2 | 2.66× faster |
| round.decimals | 3 elements | 1,373.8 | 516.7 | 2.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,017.0 | 756.0 | 2.67× faster |
| Array method: prod | 3 elements | 373.0 | 139.7 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,042.0 | 4,135.0 | 2.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,539.4 | 573.0 | 2.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,176.0 | 1,554.0 | 2.69× faster |
| 2D vector negation | pre-existing rows | 216.8 | 80.6 | 2.69× faster |
| Output reuse: left shift | 512 × 3, int64 | 702.9 | 261.1 | 2.69× faster |
| sin out | 512 elements | 1,884.2 | 699.3 | 2.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,722.5 | 1,009.0 | 2.70× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,421.0 | 5,344.5 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,723.0 | 1,009.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,891.0 | 4,034.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,723.0 | 1,008.5 | 2.70× faster |
| array equal | 1,024 elements | 914.3 | 338.6 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,722.0 | 1,008.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,722.5 | 1,008.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,723.0 | 1,008.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,723.0 | 1,008.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,723.0 | 1,008.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,723.0 | 1,008.0 | 2.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,723.0 | 1,008.0 | 2.70× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,811.3 | 670.1 | 2.70× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,389.8 | 883.6 | 2.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,554.5 | 2,421.0 | 2.71× faster |
| less equal | 3 elements | 246.8 | 91.1 | 2.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,538.0 | 6,101.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 29,799.0 | 10,992.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,916.0 | 706.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,916.0 | 706.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,916.0 | 706.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,916.0 | 706.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,832.0 | 1,412.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,916.0 | 706.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,916.0 | 706.0 | 2.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,690.0 | 1,359.0 | 2.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,916.0 | 705.5 | 2.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,916.0 | 705.5 | 2.72× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,916.0 | 705.5 | 2.72× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,383.9 | 1,245.1 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,690.0 | 3,932.5 | 2.72× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,534.6 | 563.3 | 2.72× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,914.0 | 1,068.5 | 2.73× faster |
| subtract | 3 elements | 204.6 | 75.0 | 2.73× faster |
| nonzero | 3 elements | 366.2 | 134.1 | 2.73× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,884.2 | 689.5 | 2.73× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,704.5 | 621.6 | 2.74× faster |
| shape | 1,024 elements | 171.3 | 62.3 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,546.0 | 2,017.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,546.5 | 2,017.0 | 2.75× faster |
| Output reuse: sum | 512 × 3, float64 | 4,096.8 | 1,486.1 | 2.76× faster |
| sinh | 1,024 elements | 5,654.3 | 2,050.2 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,991.5 | 3,983.0 | 2.76× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,796.8 | 650.8 | 2.76× faster |
| frombuffer | 1,024 elements | 190.5 | 68.9 | 2.76× faster |
| frombuffer | 3 elements | 191.0 | 68.9 | 2.77× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,521.0 | 908.0 | 2.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,521.0 | 907.5 | 2.78× faster |
| transpose | 16 × 64 | 295.9 | 106.5 | 2.78× faster |
| 3D vector addition | pre-existing rows | 228.1 | 82.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,788.0 | 1,360.0 | 2.79× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.5 | 95.3 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,689.0 | 3,832.0 | 2.79× faster |
| squeeze | 1 × 3 | 200.5 | 71.8 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,740.0 | 3,832.0 | 2.80× faster |
| vstack | 3 elements | 1,100.7 | 392.4 | 2.81× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,075.0 | 2,158.8 | 2.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,790.0 | 3,832.0 | 2.82× faster |
| random.randint | 1,024 elements | 7,572.5 | 2,687.7 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,252.0 | 2,219.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,253.0 | 2,218.5 | 2.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,126.0 | 1,109.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,126.0 | 1,109.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,126.0 | 1,109.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,126.0 | 1,109.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,126.0 | 1,109.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,126.0 | 1,109.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,126.0 | 1,109.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,126.0 | 1,109.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,126.0 | 1,109.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,126.0 | 1,109.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,126.0 | 1,109.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,126.5 | 1,109.0 | 2.82× faster |
| array equiv | 1,024 elements | 1,159.5 | 410.4 | 2.83× faster |
| random.rand | 3 elements | 335.8 | 118.6 | 2.83× faster |
| Arguments: take clip | 8 × 3, float64 | 713.0 | 251.0 | 2.84× faster |
| ones | 1,024 elements | 665.8 | 234.3 | 2.84× faster |
| 3D vector negation | pre-existing rows | 230.1 | 80.9 | 2.84× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,594.0 | 1,263.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,731.5 | 1,311.0 | 2.85× faster |
| flip | 3 elements | 330.6 | 116.1 | 2.85× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,501.7 | 2,279.4 | 2.85× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,016.0 | 706.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,016.5 | 706.0 | 2.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,025.0 | 1,059.0 | 2.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,914.0 | 1,020.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,017.0 | 706.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,017.0 | 706.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,017.0 | 706.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,943.0 | 680.0 | 2.86× faster |
| fliplr | 1,024 elements | 237.1 | 82.9 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,176.0 | 1,109.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,176.0 | 1,109.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,177.0 | 1,109.0 | 2.86× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,176.0 | 1,457.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,319.1 | 807.0 | 2.87× faster |
| eye | 32 × 32 | 852.0 | 295.9 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,252.0 | 2,168.0 | 2.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,622.0 | 908.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,622.0 | 908.0 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,622.0 | 908.0 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,622.0 | 908.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,622.0 | 908.0 | 2.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,526.0 | 874.5 | 2.89× faster |
| reshape | 3 elements | 473.2 | 163.3 | 2.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,925.0 | 1,009.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,849.0 | 2,017.0 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,816.5 | 971.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,817.0 | 971.0 | 2.90× faster |
| full like | 1,024 elements | 747.0 | 257.2 | 2.90× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,227.0 | 1,110.0 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,108.0 | 1,069.0 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,108.0 | 1,069.0 | 2.91× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,227.0 | 1,109.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,227.0 | 1,109.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,227.0 | 1,109.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,227.0 | 1,109.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,227.0 | 1,109.0 | 2.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,108.0 | 1,068.0 | 2.91× faster |
| fliplr | 3 elements | 243.1 | 83.4 | 2.91× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,832.0 | 1,311.0 | 2.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,899.0 | 2,017.0 | 2.92× faster |
| 2D vector addition | pre-existing rows | 238.0 | 81.1 | 2.93× faster |
| Arguments: index range | 512 × 3, float64 | 16,050.9 | 5,467.4 | 2.94× faster |
| matmul | 3 elements | 389.4 | 132.6 | 2.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,949.0 | 2,017.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,949.5 | 2,017.0 | 2.95× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,599.7 | 1,220.0 | 2.95× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,429.0 | 1,160.0 | 2.96× faster |
| normalize | 1,024 elements | 1,591.4 | 537.4 | 2.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,000.0 | 2,016.0 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,513.0 | 4,538.0 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,513.0 | 4,538.0 | 2.98× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,884.2 | 631.3 | 2.98× faster |
| nanmin | 1,024 elements, finite/NaN | 1,564.9 | 523.5 | 2.99× faster |
| Array method: any | 3 elements | 632.3 | 211.1 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,025.0 | 1,009.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,025.0 | 1,009.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,039.5 | 680.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,933.0 | 1,311.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,630.0 | 1,210.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,866.0 | 2,622.0 | 3.00× faster |
| intp | scalar 1,024 | 185.4 | 61.8 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,025.0 | 1,008.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,025.0 | 1,008.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,025.0 | 1,008.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,025.0 | 1,008.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,025.1 | 1,008.0 | 3.00× faster |
| divmod | 3 elements | 473.3 | 157.7 | 3.00× faster |
| flip | 1,024 elements | 305.4 | 101.5 | 3.01× faster |
| nanmax | 1,024 elements, finite/NaN | 1,573.9 | 523.0 | 3.01× faster |
| 2D vector component-wise multiplication | pre-existing rows | 233.4 | 77.5 | 3.01× faster |
| intp | scalar 3 | 184.9 | 61.3 | 3.02× faster |
| floor divide | 1,024 elements | 8,740.2 | 2,895.9 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,706.0 | 2,218.5 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,412.0 | 4,437.0 | 3.02× faster |
| 2D vector subtraction | pre-existing rows | 235.5 | 77.9 | 3.02× faster |
| 3D vector component-wise multiplication | pre-existing rows | 235.2 | 77.8 | 3.02× faster |
| int64 | scalar 3 | 185.4 | 61.3 | 3.02× faster |
| int64 | scalar 1,024 | 185.4 | 61.3 | 3.02× faster |
| outer | 1,024 elements | 6,019.5 | 1,989.9 | 3.03× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,950.0 | 1,966.0 | 3.03× faster |
| all | 1,024 elements | 1,134.3 | 373.8 | 3.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 318.1 | 104.8 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,664.0 | 2,521.5 | 3.04× faster |
| Arguments: take wrap | 8 × 3, float64 | 733.0 | 241.0 | 3.04× faster |
| sort | 3 elements, non-monotonic | 481.8 | 158.3 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,756.0 | 2,219.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,605.0 | 2,168.0 | 3.05× faster |
| Array method: sum | 1,024 elements | 469.0 | 153.8 | 3.05× faster |
| Arguments: interp period | 512 elements | 8,178.6 | 2,676.0 | 3.06× faster |
| eye | 2 × 2 | 654.1 | 214.0 | 3.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,470.5 | 806.5 | 3.06× faster |
| stack | 1,024 elements | 1,592.0 | 518.7 | 3.07× faster |
| integer power | 1,024 elements, int64 | 1,267.7 | 412.8 | 3.07× faster |
| diagonal | 1 × 3 | 449.1 | 146.2 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,210.5 | 4,286.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,731.0 | 1,210.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,059.0 | 4,235.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,732.0 | 1,210.0 | 3.08× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,428.0 | 1,109.0 | 3.09× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,534.6 | 495.4 | 3.10× faster |
| trace | 1 × 3 | 659.6 | 212.5 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,949.0 | 1,916.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,950.0 | 1,916.0 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,950.0 | 1,916.0 | 3.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,823.0 | 908.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,647.0 | 1,815.5 | 3.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,719.0 | 874.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,647.0 | 1,815.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,647.0 | 1,815.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,034.0 | 5,142.5 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,210.5 | 4,236.0 | 3.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,932.5 | 1,260.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,521.0 | 807.0 | 3.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,781.5 | 1,210.0 | 3.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,521.0 | 806.5 | 3.13× faster |
| diagonal | 32 × 32 | 459.2 | 146.7 | 3.13× faster |
| positive | 1,024 elements | 521.0 | 166.4 | 3.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,109.0 | 4,185.0 | 3.13× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,479.0 | 1,109.0 | 3.14× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 5,546.0 | 1,765.0 | 3.14× faster |
| in-place mod | 1,024 elements | 2,209.0 | 703.0 | 3.14× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,068.3 | 339.9 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,219.0 | 706.0 | 3.14× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,141.0 | 361.5 | 3.16× faster |
| integer operator.power | 1,024 elements, int64 | 1,279.9 | 405.4 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,050.5 | 1,916.0 | 3.16× faster |
| logical xor | 1,024 elements | 788.8 | 249.6 | 3.16× faster |
| transpose | 1 × 3 | 298.4 | 94.4 | 3.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,747.5 | 1,815.0 | 3.17× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,832.0 | 1,210.0 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,832.0 | 1,210.0 | 3.17× faster |
| array equiv | 3 elements | 942.5 | 297.4 | 3.17× faster |
| Output reuse: round | 512 × 3, float64 | 843.5 | 266.1 | 3.17× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,847.6 | 582.4 | 3.17× faster |
| count nonzero | 1,024 elements | 436.1 | 137.1 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,529.0 | 1,109.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,529.0 | 1,109.0 | 3.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,529.0 | 1,109.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,530.0 | 1,109.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,530.0 | 1,109.0 | 3.18× faster |
| Output reuse: std | 512 × 3, float64 | 13,570.7 | 4,257.4 | 3.19× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,003.3 | 4,076.7 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,210.5 | 4,135.0 | 3.19× faster |
| Output reuse: radians | 512 × 3, float64 | 1,476.1 | 461.9 | 3.20× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,862.6 | 582.4 | 3.20× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,108.0 | 971.5 | 3.20× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,227.0 | 1,008.5 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,227.0 | 1,008.0 | 3.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,882.0 | 1,210.0 | 3.21× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,466.0 | 456.9 | 3.21× faster |
| Array protocol: iter | 3 int64 elements | 367.6 | 114.5 | 3.21× faster |
| Arguments: index range | 8 × 3, float64 | 1,265.2 | 391.6 | 3.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,353.0 | 1,966.0 | 3.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,353.0 | 1,966.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,933.0 | 1,210.5 | 3.25× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,044.3 | 321.3 | 3.25× faster |
| isneginf | 1,024 elements | 994.7 | 305.4 | 3.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,630.0 | 1,109.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,630.0 | 1,109.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,630.0 | 1,109.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,630.0 | 1,109.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,630.0 | 1,109.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,630.0 | 1,109.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,975.0 | 908.0 | 3.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 15,883.0 | 4,841.0 | 3.28× faster |
| Array protocol: repr | 1,024 int64 elements | 14,812.9 | 4,514.2 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,454.0 | 1,966.0 | 3.28× faster |
| Arguments: searchsorted right | 512 elements | 692.9 | 210.9 | 3.29× faster |
| array equal | 3 elements | 731.5 | 222.6 | 3.29× faster |
| linspace: dtype=float64 | 512 samples | 2,719.5 | 825.5 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,647.0 | 1,714.0 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,720.0 | 825.5 | 3.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,205.0 | 972.0 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,328.0 | 1,009.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,328.0 | 1,008.5 | 3.30× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 763.2 | 230.9 | 3.31× faster |
| where | 1,024 elements | 904.9 | 273.1 | 3.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,680.5 | 1,109.5 | 3.32× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,612.3 | 485.6 | 3.32× faster |
| diff | 1,024 elements | 1,419.7 | 427.0 | 3.32× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,714.3 | 514.8 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,025.0 | 908.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,025.0 | 908.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,033.0 | 1,210.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,025.0 | 907.5 | 3.33× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,787.1 | 534.2 | 3.35× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 873.6 | 261.1 | 3.35× faster |
| Arguments: ones like shape | 8 × 3, float64 | 773.2 | 231.0 | 3.35× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,565.0 | 1,360.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,454.0 | 1,916.0 | 3.37× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,505.5 | 446.7 | 3.37× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 712.9 | 210.8 | 3.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 883.6 | 261.1 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,437.0 | 1,311.0 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,437.0 | 1,310.5 | 3.39× faster |
| trace | 32 × 32 | 698.3 | 206.0 | 3.39× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,766.5 | 4,056.6 | 3.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,428.5 | 1,008.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,428.5 | 1,008.0 | 3.40× faster |
| cumprod | 1,024 elements | 3,765.3 | 1,107.0 | 3.40× faster |
| 3D vector subtraction | pre-existing rows | 266.0 | 78.2 | 3.40× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 444.3 | 130.5 | 3.40× faster |
| Array method: prod | 1,024 elements | 1,409.4 | 413.7 | 3.41× faster |
| Arguments: index tuple | 8 × 3, float64 | 923.8 | 271.1 | 3.41× faster |
| Arguments: index tuple | 512 × 3, float64 | 923.8 | 271.1 | 3.41× faster |
| Arguments: full like shape | 8 × 3, float64 | 753.1 | 220.9 | 3.41× faster |
| Arguments: std correction | 512 × 3, float64 | 13,871.9 | 4,066.7 | 3.41× faster |
| integer mod | 1,024 elements, int64 | 1,411.2 | 413.4 | 3.41× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,495.7 | 437.1 | 3.42× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,662.0 | 1,360.0 | 3.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,662.0 | 1,360.0 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,662.0 | 1,359.5 | 3.43× faster |
| Array method: any | 1,024 elements | 746.4 | 217.6 | 3.43× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,218.0 | 4,135.0 | 3.44× faster |
| broadcast shapes | 1,024 elements | 810.8 | 235.6 | 3.44× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,556.4 | 451.8 | 3.44× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,405.7 | 407.7 | 3.45× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,709.4 | 495.3 | 3.45× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 478.7 | 138.7 | 3.45× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,479.0 | 1,008.0 | 3.45× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,832.0 | 1,110.0 | 3.45× faster |
| Arguments: fromiter count | 512 Python integers | 5,994.6 | 1,732.1 | 3.46× faster |
| integer remainder | 1,024 elements, int64 | 1,410.1 | 407.3 | 3.46× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,710.5 | 1,360.0 | 3.46× faster |
| argmax | 1,024 elements | 1,062.0 | 305.9 | 3.47× faster |
| arange | 1,024 elements | 580.7 | 167.1 | 3.48× faster |
| Array method: sum | 3 elements | 325.3 | 93.3 | 3.49× faster |
| Output reuse: mean | 512 × 3, float64 | 5,186.3 | 1,486.1 | 3.49× faster |
| 2D vector addition | existing row, tuple as right operand | 372.8 | 106.7 | 3.49× faster |
| frombuffer.offset | 3 elements | 356.4 | 102.0 | 3.49× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,529.0 | 1,009.0 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 702.9 | 200.9 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,530.0 | 1,008.5 | 3.50× faster |
| Output reuse: argmin | 8 × 3, float64 | 702.9 | 200.8 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,236.0 | 1,210.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,529.0 | 1,008.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,530.0 | 1,008.0 | 3.50× faster |
| frombuffer.offset | 1,024 elements | 354.4 | 101.0 | 3.51× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,867.7 | 532.2 | 3.51× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 454.5 | 129.3 | 3.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,026.0 | 857.0 | 3.53× faster |
| 2D vector addition | indexed row, tuple as left operand | 457.0 | 128.4 | 3.56× faster |
| broadcast arrays | 1,024 elements | 796.8 | 223.6 | 3.56× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 460.5 | 129.2 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,428.0 | 680.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,428.0 | 680.0 | 3.57× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 384.2 | 107.6 | 3.57× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 464.2 | 129.7 | 3.58× faster |
| stack | 3 elements | 1,153.7 | 322.1 | 3.58× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,837.5 | 512.1 | 3.59× faster |
| ix  | 1,024 elements | 1,479.9 | 412.1 | 3.59× faster |
| mod | 1,024 elements | 4,101.2 | 1,141.7 | 3.59× faster |
| integer operator.matmul | 3 elements, int64 | 401.7 | 111.8 | 3.59× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 461.0 | 128.2 | 3.60× faster |
| 2D vector addition | indexed row, tuple as right operand | 461.1 | 128.2 | 3.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,630.0 | 1,009.0 | 3.60× faster |
| remainder | 1,024 elements | 4,128.4 | 1,146.7 | 3.60× faster |
| log10 | 1,024 elements | 4,881.6 | 1,352.4 | 3.61× faster |
| squared distance | 1,024 elements | 1,065.2 | 295.0 | 3.61× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 465.5 | 128.9 | 3.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,740.0 | 1,311.0 | 3.62× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 471.9 | 130.5 | 3.62× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,442.3 | 398.2 | 3.62× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,387.0 | 1,210.0 | 3.63× faster |
| 3D vector addition | existing row, tuple as right operand | 392.3 | 108.0 | 3.63× faster |
| 3D vector addition | indexed row, tuple as left operand | 470.2 | 129.2 | 3.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,571.0 | 705.0 | 3.65× faster |
| fromiter | 1,024 elements | 12,688.6 | 3,472.9 | 3.65× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 455.4 | 124.6 | 3.65× faster |
| meshgrid | two 32-element vectors | 7,856.2 | 2,146.7 | 3.66× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,834.9 | 1,320.4 | 3.66× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 475.0 | 129.1 | 3.68× faster |
| integer pow | 1,024 elements, int64 | 1,496.5 | 406.6 | 3.68× faster |
| 3D vector addition | indexed row, tuple as right operand | 478.6 | 129.6 | 3.69× faster |
| linspace: retstep=True | 512 samples | 2,549.5 | 689.6 | 3.70× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 478.7 | 129.1 | 3.71× faster |
| flatnonzero | 3 elements | 670.7 | 180.4 | 3.72× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,622.0 | 705.0 | 3.72× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,378.0 | 908.0 | 3.72× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,378.0 | 908.0 | 3.72× faster |
| linalg.norm | 1,024 elements | 1,008.9 | 270.7 | 3.73× faster |
| where | 3 elements | 431.4 | 115.6 | 3.73× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 476.0 | 127.0 | 3.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,025.0 | 807.0 | 3.75× faster |
| ix  | 3 elements | 1,488.1 | 396.3 | 3.75× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,787.1 | 475.9 | 3.76× faster |
| linspace: dtype=bool | 512 samples | 2,991.4 | 796.4 | 3.76× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,036.6 | 1,074.4 | 3.76× faster |
| ones like | 1,024 elements | 908.3 | 241.1 | 3.77× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 400.2 | 106.2 | 3.77× faster |
| linspace: dtype=int64 | 512 samples | 3,297.4 | 874.1 | 3.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,428.5 | 908.0 | 3.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,429.0 | 908.0 | 3.78× faster |
| ravel multi index | 3 elements | 528.0 | 139.7 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,147.0 | 1,360.0 | 3.78× faster |
| moveaxis | 16 × 64 | 1,797.5 | 474.8 | 3.79× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,104.5 | 291.2 | 3.79× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,252.9 | 330.2 | 3.79× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,106.8 | 1,079.4 | 3.80× faster |
| vecdot | 3 elements | 367.7 | 96.5 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,386.0 | 2,723.0 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,387.0 | 2,723.0 | 3.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 371.7 | 97.4 | 3.82× faster |
| moveaxis | 1 × 3 | 1,822.1 | 476.8 | 3.82× faster |
| matmul | 1,024 elements | 751.1 | 195.9 | 3.83× faster |
| diff | 3 elements | 1,229.3 | 319.0 | 3.85× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,049.8 | 1,566.4 | 3.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,746.8 | 1,998.2 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,529.0 | 908.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,529.0 | 908.0 | 3.89× faster |
| radians | 1,024 elements | 990.0 | 254.7 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,588.0 | 2,722.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,530.0 | 907.0 | 3.89× faster |
| identity | 32 × 32 | 1,186.1 | 304.4 | 3.90× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,476.3 | 378.8 | 3.90× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,672.0 | 2,219.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,336.0 | 1,109.0 | 3.91× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 372.8 | 95.3 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,739.0 | 1,210.0 | 3.92× faster |
| zeros like: dtype=bool | 8 elements | 684.7 | 174.8 | 3.92× faster |
| 2D vector addition | existing row, tuple as left operand | 382.7 | 97.7 | 3.92× faster |
| Arguments: searchsorted right | 8 elements | 748.0 | 190.8 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,689.0 | 2,723.0 | 3.93× faster |
| 2D vector subtraction | existing row, tuple as left operand | 384.4 | 97.9 | 3.93× faster |
| zeros like: dtype=bool | 512 elements | 728.5 | 184.5 | 3.95× faster |
| broadcast shapes | 3 elements | 799.8 | 202.0 | 3.96× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,322.7 | 1,084.4 | 3.99× faster |
| 3D vector subtraction | existing row, tuple as right operand | 384.9 | 96.5 | 3.99× faster |
| broadcast arrays | 3 elements | 874.6 | 219.0 | 3.99× faster |
| isposinf | 1,024 elements | 1,210.7 | 302.9 | 4.00× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,471.0 | 2,118.0 | 4.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,420.0 | 605.0 | 4.00× faster |
| zeros like: dtype=float | 8 elements | 699.3 | 174.8 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,631.0 | 907.5 | 4.00× faster |
| rad2deg | 1,024 elements | 988.6 | 246.1 | 4.02× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 387.9 | 96.5 | 4.02× faster |
| deg2rad | 1,024 elements | 993.9 | 247.2 | 4.02× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 394.9 | 98.2 | 4.02× faster |
| 3D vector addition | existing row, tuple as left operand | 396.6 | 98.5 | 4.03× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 371.2 | 92.1 | 4.03× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,044.8 | 4,725.0 | 4.03× faster |
| 3D vector subtraction | existing row, tuple as left operand | 401.1 | 99.0 | 4.05× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,418.0 | 349.7 | 4.05× faster |
| Array method: all | 3 elements | 532.9 | 131.1 | 4.06× faster |
| degrees | 1,024 elements | 988.1 | 242.4 | 4.08× faster |
| integer divide | 3 elements, int64 | 465.5 | 114.0 | 4.08× faster |
| identity | 2 × 2 | 953.5 | 233.1 | 4.09× faster |
| take | 3 elements | 588.8 | 143.7 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,731.0 | 908.0 | 4.11× faster |
| hstack | 1,024 elements | 1,234.0 | 299.9 | 4.11× faster |
| zeros like: dtype=int | 8 elements | 699.3 | 169.9 | 4.12× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,108.6 | 512.1 | 4.12× faster |
| Output reuse: var | 512 × 3, float64 | 12,963.2 | 3,147.9 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,530.0 | 857.0 | 4.12× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 391.7 | 95.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,925.0 | 706.0 | 4.14× faster |
| rollaxis | 1 × 3 | 449.6 | 108.5 | 4.14× faster |
| integer true divide | 3 elements, int64 | 473.9 | 114.0 | 4.16× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,253.5 | 777.0 | 4.19× faster |
| Array protocol: iter | 1,024 int64 elements | 19,107.2 | 4,562.6 | 4.19× faster |
| repeat | 1,024 elements | 1,593.0 | 380.3 | 4.19× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,548.7 | 1,084.4 | 4.19× faster |
| Output reuse: amax | 512 × 3, float64 | 7,295.0 | 1,737.1 | 4.20× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,471.0 | 2,017.0 | 4.20× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,092.7 | 733.0 | 4.22× faster |
| rollaxis | 16 × 64 | 462.2 | 108.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,025.0 | 706.0 | 4.28× faster |
| Output reuse: invert | 8 × 3, int64 | 1,551.3 | 361.5 | 4.29× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,586.7 | 2,932.0 | 4.29× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,698.0 | 2,722.5 | 4.30× faster |
| interp | 1,024 elements | 2,860.5 | 665.2 | 4.30× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,269.0 | 1,916.0 | 4.32× faster |
| unique: return index | 512 elements | 7,109.5 | 1,646.3 | 4.32× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,129.6 | 261.1 | 4.33× faster |
| ptp | 1,024 elements | 1,321.8 | 304.9 | 4.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,243.5 | 514.7 | 4.36× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,950.0 | 2,723.0 | 4.39× faster |
| 2D vector dot product | pre-existing rows | 318.9 | 72.6 | 4.39× faster |
| operator.matmul | 3 elements | 448.1 | 102.0 | 4.39× faster |
| linspace: endpoint=False | 512 samples | 2,394.1 | 543.9 | 4.40× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,374.7 | 539.0 | 4.41× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,305.4 | 296.2 | 4.41× faster |
| around | 1,024 elements | 777.6 | 176.4 | 4.41× faster |
| integer operator.true divide | 3 elements, int64 | 491.8 | 111.5 | 4.41× faster |
| cumsum | 1,024 elements | 3,812.5 | 864.1 | 4.41× faster |
| clip | 1,024 elements | 1,369.8 | 310.1 | 4.42× faster |
| zeros like: dtype=float | 512 elements | 859.5 | 194.3 | 4.42× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,466.0 | 331.4 | 4.42× faster |
| Output reuse: prod | 512 × 3, float64 | 3,690.2 | 833.5 | 4.43× faster |
| array split | 1,024 elements | 3,939.7 | 889.7 | 4.43× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,505.4 | 339.9 | 4.43× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,474.3 | 783.2 | 4.44× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,479.3 | 783.2 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,034.0 | 908.0 | 4.44× faster |
| distance | 1,024 elements | 1,457.4 | 327.0 | 4.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,084.0 | 908.0 | 4.50× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,621.9 | 359.4 | 4.51× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,586.5 | 351.4 | 4.51× faster |
| bincount | 1,024 elements | 1,274.0 | 281.8 | 4.52× faster |
| Output reuse: take | 512 × 3, float64 | 1,777.3 | 391.6 | 4.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,135.0 | 908.0 | 4.55× faster |
| 2D vector cross product | pre-existing rows | 298.5 | 65.5 | 4.56× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,135.0 | 907.0 | 4.56× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 26,442.1 | 5,798.3 | 4.56× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 3,906.1 | 853.5 | 4.58× faster |
| Arguments: var correction | 512 × 3, float64 | 13,354.8 | 2,912.0 | 4.59× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 893.5 | 194.2 | 4.60× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,214.3 | 2,871.8 | 4.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,185.0 | 908.0 | 4.61× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 26,471.2 | 5,730.3 | 4.62× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,286.0 | 2,218.0 | 4.64× faster |
| vecdot | 1,024 elements | 745.5 | 160.3 | 4.65× faster |
| broadcast to | 1,024 elements | 1,520.2 | 326.0 | 4.66× faster |
| expand dims | 3 elements | 1,069.6 | 229.1 | 4.67× faster |
| 2D vector subtraction | existing row, tuple as right operand | 433.0 | 92.4 | 4.69× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 23,295.2 | 4,963.0 | 4.69× faster |
| interp.unordered | 3 elements | 474.2 | 101.0 | 4.70× faster |
| multiply | 3 elements | 354.5 | 75.3 | 4.71× faster |
| zeros like: dtype=int | 512 elements | 869.3 | 184.6 | 4.71× faster |
| expand dims | 1,024 elements | 1,080.6 | 229.1 | 4.72× faster |
| argwhere | 1,024 elements | 2,915.9 | 618.2 | 4.72× faster |
| round | 1,024 elements | 759.7 | 160.9 | 4.72× faster |
| full | 3 elements | 425.0 | 89.9 | 4.73× faster |
| array | 1,024 elements | 16,332.6 | 3,454.6 | 4.73× faster |
| full like | 3 elements | 543.6 | 114.5 | 4.75× faster |
| interp | 3 elements | 472.7 | 99.5 | 4.75× faster |
| split | 3 elements | 3,773.4 | 792.8 | 4.76× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,257.5 | 893.7 | 4.76× faster |
| dot | 1,024 elements | 669.0 | 140.3 | 4.77× faster |
| dot | 3 elements | 314.7 | 65.7 | 4.79× faster |
| operator.matmul | 1,024 elements | 881.7 | 183.9 | 4.79× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,689.0 | 2,218.5 | 4.82× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 23,737.2 | 4,924.2 | 4.82× faster |
| meshgrid | two 3-element vectors | 7,331.7 | 1,520.7 | 4.82× faster |
| split | 1,024 elements | 4,353.6 | 901.3 | 4.83× faster |
| Output reuse: logical xor | 8 × 3, float64 | 873.6 | 180.7 | 4.83× faster |
| inner | 3 elements | 380.8 | 78.4 | 4.86× faster |
| array split | 3 elements | 3,412.2 | 696.8 | 4.90× faster |
| repeat | 3 elements | 599.3 | 121.6 | 4.93× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,015.3 | 407.9 | 4.94× faster |
| mean method: out | 8 × 4 × 3, float64 | 1,971.6 | 398.3 | 4.95× faster |
| inner | 1,024 elements | 759.1 | 153.2 | 4.95× faster |
| prod | 1,024 elements | 1,881.4 | 378.8 | 4.97× faster |
| 3D vector dot product | pre-existing rows | 318.4 | 64.0 | 4.97× faster |
| squared length | 3 elements | 343.0 | 68.7 | 4.99× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,656.8 | 331.4 | 5.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,942.5 | 383.6 | 5.06× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,172.2 | 823.4 | 5.07× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,375.7 | 271.1 | 5.07× faster |
| broadcast to | 3 elements | 1,515.2 | 297.9 | 5.09× faster |
| Output reuse: logical or | 8 × 3, float64 | 893.7 | 175.7 | 5.09× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,536.3 | 301.2 | 5.10× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,134.7 | 220.9 | 5.14× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,556.4 | 301.2 | 5.17× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,731.7 | 1,486.1 | 5.20× faster |
| Output reuse: stack | 512 × 3, float64 | 4,654.1 | 893.7 | 5.21× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,087.7 | 592.4 | 5.21× faster |
| vector norm: ord=1, axis=0 | 8 elements | 913.0 | 174.8 | 5.22× faster |
| Output reuse: sum | 8 × 3, float64 | 1,154.8 | 220.9 | 5.23× faster |
| Output reuse: logical and | 8 × 3, float64 | 893.7 | 170.7 | 5.24× faster |
| Output reuse: prod | 8 × 3, float64 | 1,104.6 | 210.8 | 5.24× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,084.0 | 1,916.0 | 5.26× faster |
| determinant | 32 × 32 | 5,327.4 | 1,009.4 | 5.28× faster |
| nonzero | 1,024 elements | 1,946.2 | 368.7 | 5.28× faster |
| squared length | 1,024 elements | 696.9 | 131.8 | 5.29× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,135.0 | 1,916.0 | 5.29× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,724.4 | 514.8 | 5.29× faster |
| linalg.det | 32 × 32 | 5,355.0 | 1,000.0 | 5.35× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,302.7 | 803.3 | 5.36× faster |
| amin | 1,024 elements | 908.8 | 169.6 | 5.36× faster |
| std | 1,024 elements | 5,160.4 | 960.0 | 5.38× faster |
| amax | 1,024 elements | 912.3 | 169.5 | 5.38× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,387.0 | 1,916.0 | 5.42× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,615.8 | 482.0 | 5.43× faster |
| flatnonzero | 1,024 elements | 2,274.3 | 418.5 | 5.43× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,019.7 | 1,104.5 | 5.45× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,233.8 | 407.9 | 5.48× faster |
| Array method: mean | 1,024 elements | 1,403.4 | 255.9 | 5.48× faster |
| Output reuse: amax | 8 × 3, float64 | 1,220.0 | 220.9 | 5.52× faster |
| Output reuse: all | 8 × 3, float64 | 1,144.7 | 205.9 | 5.56× faster |
| 2D vector squared length | pre-existing rows | 347.5 | 62.1 | 5.60× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,249.2 | 401.6 | 5.60× faster |
| Arguments: index memoryview | 8 × 3, float64 | 928.8 | 165.7 | 5.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,361.0 | 1,311.0 | 5.61× faster |
| Array method: mean | 3 elements | 1,207.9 | 215.1 | 5.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,252.0 | 1,109.0 | 5.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,252.0 | 1,109.0 | 5.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,253.0 | 1,109.0 | 5.64× faster |
| Output reuse: amin | 8 × 3, float64 | 1,225.0 | 215.9 | 5.67× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,078.1 | 189.4 | 5.69× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,661.8 | 291.2 | 5.71× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 25,362.0 | 4,437.0 | 5.72× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,506.1 | 261.0 | 5.77× faster |
| Output reuse: any | 8 × 3, float64 | 1,164.8 | 200.9 | 5.80× faster |
| argmin | 1,024 elements | 1,074.1 | 184.9 | 5.81× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,379.5 | 407.9 | 5.83× faster |
| unique: return index, return counts, return inverse | 512 elements | 13,971.3 | 2,394.1 | 5.84× faster |
| Array protocol: contains | 1,024 int64 elements | 995.1 | 170.5 | 5.84× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 24,807.0 | 4,236.0 | 5.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,555.0 | 1,110.0 | 5.91× faster |
| Arguments: unique options | 512 elements | 14,268.6 | 2,409.9 | 5.92× faster |
| Output reuse: amin | 512 × 3, float64 | 7,290.0 | 1,225.1 | 5.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,815.0 | 1,311.0 | 5.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,357.5 | 1,398.5 | 5.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,656.0 | 1,109.0 | 6.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,580.9 | 1,427.7 | 6.01× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,372.1 | 1,388.9 | 6.03× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,807.0 | 2,117.0 | 6.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,756.0 | 1,109.5 | 6.09× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,478.4 | 733.0 | 6.11× faster |
| isclose | 1,024 elements | 9,144.8 | 1,493.1 | 6.12× faster |
| 3D vector squared length | pre-existing rows | 385.3 | 62.8 | 6.14× faster |
| ones | 3 elements | 486.6 | 79.2 | 6.14× faster |
| hstack | 3 elements | 817.9 | 133.0 | 6.15× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,272.7 | 369.1 | 6.16× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,243.5 | 364.2 | 6.16× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,087.8 | 174.8 | 6.22× faster |
| diagflat | 32 elements | 2,309.4 | 369.7 | 6.25× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,428.1 | 388.5 | 6.25× faster |
| ravel multi index | 1,024 elements | 3,399.6 | 543.6 | 6.25× faster |
| around | 3 elements | 628.8 | 100.5 | 6.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,353.0 | 1,008.0 | 6.30× faster |
| zeros like | 1,024 elements | 787.4 | 124.7 | 6.31× faster |
| argmax | 3 elements | 774.7 | 121.6 | 6.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,798.0 | 908.0 | 6.39× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,453.9 | 1,008.0 | 6.40× faster |
| sum | 1,024 elements | 997.3 | 155.5 | 6.41× faster |
| argmin | 3 elements | 778.2 | 121.1 | 6.43× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,260.7 | 964.0 | 6.49× faster |
| unique: return index | 8 elements | 2,340.7 | 359.4 | 6.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,949.0 | 908.0 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,949.5 | 908.0 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,950.0 | 908.0 | 6.55× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,756.0 | 1,916.0 | 6.66× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 2,620.8 | 391.6 | 6.69× faster |
| random.uniform | 3 elements | 958.6 | 142.8 | 6.71× faster |
| linspace | 1,024 elements | 2,661.2 | 395.7 | 6.73× faster |
| searchsorted | 3 elements | 639.0 | 94.5 | 6.76× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 2,590.7 | 381.6 | 6.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 17,899.0 | 2,622.0 | 6.83× faster |
| linspace: dtype=float64 | 8 samples | 2,389.3 | 349.7 | 6.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,546.0 | 807.0 | 6.87× faster |
| linspace: dtype=int64 | 8 samples | 2,743.8 | 398.2 | 6.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,958.0 | 1,008.0 | 6.90× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,676.8 | 241.0 | 6.96× faster |
| linspace: dtype=bool | 8 samples | 2,568.9 | 369.1 | 6.96× faster |
| argsort | 3 elements, non-monotonic | 777.7 | 111.5 | 6.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,353.0 | 908.0 | 7.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,647.0 | 807.0 | 7.00× faster |
| round | 3 elements | 594.3 | 84.9 | 7.00× faster |
| linspace: retstep=True | 8 samples | 2,209.6 | 315.6 | 7.00× faster |
| linspace: endpoint=False | 8 samples | 2,049.3 | 291.4 | 7.03× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,293.7 | 2,018.3 | 7.08× faster |
| diagflat | 3 elements | 2,016.5 | 283.8 | 7.11× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,215.0 | 170.7 | 7.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,504.0 | 907.0 | 7.17× faster |
| ones like | 3 elements | 705.8 | 98.0 | 7.20× faster |
| tile | 1,024 elements | 1,998.0 | 276.3 | 7.23× faster |
| isneginf | 3 elements | 731.5 | 101.0 | 7.24× faster |
| zeros like | 3 elements | 578.6 | 78.9 | 7.33× faster |
| outer | 3 elements | 972.6 | 132.1 | 7.36× faster |
| ptp | 3 elements | 1,184.6 | 160.8 | 7.37× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,756.5 | 908.0 | 7.44× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,782.6 | 369.0 | 7.54× faster |
| isposinf | 3 elements | 905.8 | 120.1 | 7.54× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,857.0 | 908.0 | 7.55× faster |
| cumsum | 3 elements | 900.8 | 119.1 | 7.56× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,606.6 | 210.8 | 7.62× faster |
| Arguments: interp period | 8 elements | 4,925.2 | 642.6 | 7.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 21,857.7 | 2,845.8 | 7.68× faster |
| any | 3 elements | 1,048.5 | 136.1 | 7.70× faster |
| prod | 3 elements | 814.4 | 105.5 | 7.72× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,252.7 | 3,399.4 | 7.72× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 21,911.2 | 2,826.3 | 7.75× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,320.7 | 3,365.4 | 7.82× faster |
| nansum | 1,024 elements, finite/NaN | 3,721.1 | 468.2 | 7.95× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,042.8 | 2,874.8 | 8.02× faster |
| squared distance | 3 elements | 527.9 | 65.8 | 8.02× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,408.3 | 174.8 | 8.06× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,086.4 | 2,860.3 | 8.07× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,361.5 | 908.0 | 8.11× faster |
| interp.unordered | 1,024 elements | 36,899.5 | 4,448.0 | 8.30× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 1,942.5 | 233.1 | 8.33× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,596.5 | 190.8 | 8.37× faster |
| 3D vector squared distance | pre-existing rows | 548.4 | 65.5 | 8.37× faster |
| vector norm: ord=3, axis=0 | 8 elements | 1,952.2 | 233.1 | 8.37× faster |
| mean | 1,024 elements | 1,583.0 | 188.9 | 8.38× faster |
| amax | 3 elements | 795.8 | 94.8 | 8.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,247.1 | 2,865.1 | 8.46× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,693.8 | 1,374.3 | 8.51× faster |
| amin | 3 elements | 808.8 | 94.8 | 8.53× faster |
| 2D vector squared distance | pre-existing rows | 556.5 | 65.2 | 8.54× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,660.9 | 311.2 | 8.55× faster |
| cumprod | 3 elements | 834.7 | 97.5 | 8.56× faster |
| sum | 3 elements | 827.0 | 95.8 | 8.63× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,866.0 | 908.0 | 8.66× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 24,873.5 | 2,845.7 | 8.74× faster |
| any | 1,024 elements | 1,190.1 | 135.1 | 8.81× faster |
| indices | 2 × 2 | 1,440.3 | 161.8 | 8.90× faster |
| 3D vector distance | pre-existing rows | 923.1 | 102.4 | 9.01× faster |
| Output reuse: any | 512 × 3, float64 | 4,207.2 | 461.9 | 9.11× faster |
| Output reuse: mean | 8 × 3, float64 | 2,028.4 | 220.9 | 9.18× faster |
| fabs | 1,024 elements | 1,823.1 | 193.9 | 9.40× faster |
| cross | 1,024 × 3 | 14,362.0 | 1,517.4 | 9.46× faster |
| linalg.norm | 3 elements | 670.7 | 70.6 | 9.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,670.6 | 174.8 | 9.56× faster |
| clip | 3 elements | 1,160.9 | 119.9 | 9.68× faster |
| roll | 1,024 elements | 3,866.8 | 398.9 | 9.69× faster |
| 2D vector distance | pre-existing rows | 928.8 | 95.6 | 9.72× faster |
| 3D vector length (norm) | pre-existing rows | 682.8 | 69.9 | 9.77× faster |
| interp.periodic | 3 elements | 4,859.7 | 495.1 | 9.82× faster |
| all | 3 elements | 974.7 | 98.8 | 9.87× faster |
| distance | 3 elements | 923.3 | 92.7 | 9.96× faster |
| 2D vector length (norm) | pre-existing rows | 686.2 | 68.0 | 10.09× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,915.6 | 1,614.6 | 10.48× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 6,983.2 | 660.4 | 10.57× faster |
| tan | 1,024 elements | 3,969.6 | 372.5 | 10.66× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,399.8 | 210.9 | 11.38× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,041.5 | 1,405.7 | 11.41× faster |
| nansum | 3 elements, finite/NaN | 2,007.5 | 175.8 | 11.42× faster |
| mean | 3 elements | 1,476.5 | 128.6 | 11.48× faster |
| sin | 1,024 elements | 3,664.9 | 319.2 | 11.48× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,169.0 | 883.8 | 11.51× faster |
| Output reuse: all | 512 × 3, float64 | 5,040.7 | 431.7 | 11.68× faster |
| allclose | 3 elements | 8,426.4 | 721.4 | 11.68× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 23,597.0 | 2,017.0 | 11.70× faster |
| normalize | 3 elements | 1,005.7 | 81.4 | 12.36× faster |
| cos | 1,024 elements | 5,024.2 | 399.8 | 12.57× faster |
| linspace | 3 elements | 2,097.7 | 164.8 | 12.73× faster |
| linalg.det | 3 × 3 | 1,314.7 | 103.2 | 12.74× faster |
| 3D vector normalization | pre-existing rows | 1,052.1 | 82.4 | 12.77× faster |
| unique: return counts | 8 elements | 4,224.9 | 330.2 | 12.79× faster |
| determinant | 3 × 3 | 1,264.3 | 98.7 | 12.81× faster |
| 2D vector normalization | pre-existing rows | 1,054.4 | 82.1 | 12.84× faster |
| Arguments: unique equal nan | 8 elements | 4,272.5 | 331.4 | 12.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 35,546.5 | 2,672.0 | 13.30× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,598.9 | 341.4 | 13.47× faster |
| argwhere | 3 elements | 1,292.8 | 94.9 | 13.62× faster |
| allclose | 1,024 elements | 23,884.1 | 1,720.6 | 13.88× faster |
| mean function: out | 512 × 4 × 3, float64 | 23,868.2 | 1,719.1 | 13.88× faster |
| mean method: out | 512 × 4 × 3, float64 | 24,494.7 | 1,748.2 | 14.01× faster |
| Arguments: var correction | 8 × 3, float64 | 4,593.9 | 326.3 | 14.08× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 25,368.9 | 1,796.8 | 14.12× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,522.0 | 456.5 | 14.29× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 24,747.2 | 1,728.9 | 14.31× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,627.2 | 461.9 | 14.35× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,925.2 | 341.4 | 14.43× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 25,169.7 | 1,728.8 | 14.56× faster |
| random.randint | 3 elements | 2,505.7 | 171.9 | 14.58× faster |
| roll | 3 elements | 3,634.7 | 248.7 | 14.61× faster |
| Array protocol: contains | 3 int64 elements | 837.1 | 57.2 | 14.63× faster |
| tile | 3 elements | 1,715.6 | 117.1 | 14.65× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,274.6 | 495.3 | 14.69× faster |
| Output reuse: isposinf | 8 × 3, float64 | 5,326.9 | 361.5 | 14.74× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 26,097.3 | 1,767.7 | 14.76× faster |
| Arguments: unique options | 8 elements | 7,400.4 | 492.0 | 15.04× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,844.9 | 321.3 | 15.08× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 27,471.6 | 1,821.1 | 15.09× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,578.8 | 301.2 | 15.20× faster |
| nanmax | 3 elements, finite/NaN | 1,458.9 | 94.5 | 15.44× faster |
| nanmin | 3 elements, finite/NaN | 1,450.4 | 93.9 | 15.45× faster |
| Arguments: std correction | 8 × 3, float64 | 4,865.0 | 311.3 | 15.63× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 28,093.2 | 1,767.7 | 15.89× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 22,809.6 | 1,340.3 | 17.02× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 23,013.5 | 1,306.3 | 17.62× faster |
| sum method: out | 512 × 4 × 3, float64 | 23,280.6 | 1,320.9 | 17.62× faster |
| sum function: out | 512 × 4 × 3, float64 | 23,324.4 | 1,291.8 | 18.06× faster |
| unique | 1,024 elements | 6,984.0 | 367.4 | 19.01× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,907.1 | 713.0 | 19.51× faster |
| unique | 3 elements | 4,381.0 | 180.3 | 24.30× faster |
| std | 3 elements | 4,405.9 | 180.4 | 24.42× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,844.1 | 662.7 | 25.42× faster |
| unique: axis=0, return index | 8 × 2 | 13,170.1 | 408.0 | 32.28× faster |
| isclose | 3 elements | 7,361.4 | 222.5 | 33.08× faster |
| unique: axis=0, return counts | 512 × 2 | 119,074.4 | 3,574.1 | 33.32× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,176.8 | 543.9 | 33.42× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 130,942.9 | 3,807.3 | 34.39× faster |
| unique: axis=0, return counts | 8 × 2 | 15,034.8 | 427.3 | 35.19× faster |
| unique: axis=0, return index | 512 × 2 | 122,833.1 | 3,214.8 | 38.21× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 173,532.2 | 4,302.7 | 40.33× faster |
| cross | 3 elements | 9,616.9 | 83.6 | 115.03× faster |
| Array protocol: repr | 3 int64 elements | 10,622.5 | 89.0 | 119.35× faster |
| 3D vector cross product | pre-existing rows | 9,662.4 | 79.4 | 121.69× faster |
| coplanar | 4 points | 11,493.3 | 45.7 | 251.49× faster |
| coplanar | 1,024 points | 604,477.5 | 839.3 | 720.22× faster |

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
