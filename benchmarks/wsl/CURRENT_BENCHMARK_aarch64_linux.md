# nvarray full benchmark (aarch64, linux)

**2026-12-16 03:54 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.28× faster** · Average nvarray vs NumPy: **3.81× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 57.8 | 59.8 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 57.8 | 59.8 | 1.03× slower |
| Array method: tolist.rows **NumPy wins** | 3 × 3 float64 | 193.1 | 198.1 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 59.8 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.8 | 59.8 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.6 | 52.8 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 52.8 | 52.9 | 1.00× slower |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 758.0 | 758.0 | same speed |
| Array method: tolist.rows.int | 3 × 3 int64 | 126.2 | 126.2 | same speed |
| arccos | 3 elements | 218.2 | 217.1 | 1.01× faster |
| trunc | 3 elements | 241.7 | 239.2 | 1.01× faster |
| Array method: tolist | 3 elements | 122.9 | 120.7 | 1.02× faster |
| Arguments: astype copy | 512 × 3, float64 | 165.7 | 160.7 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 82,888.9 | 79,013.9 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 70,585.2 | 66,843.4 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,275.4 | 14,417.1 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 170.7 | 160.7 | 1.06× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.7 | 160.7 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 170.7 | 160.7 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 170.7 | 160.7 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 206.3 | 192.3 | 1.07× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,213.0 | 1,112.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 93.0 | 85.0 | 1.09× faster |
| Array method: transpose | 3 elements | 174.0 | 158.9 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 260.7 | 237.8 | 1.10× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,933.5 | 50,964.9 | 1.10× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,112.0 | 1,011.0 | 1.10× faster |
| in-place mod | 1,024 elements | 2,209.0 | 2,008.0 | 1.10× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,011.0 | 910.0 | 1.11× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,011.0 | 910.0 | 1.11× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,011.0 | 909.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,121.1 | 61,725.6 | 1.12× faster |
| Array method: reshape | 1,024 elements | 161.1 | 143.5 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 910.0 | 809.0 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 910.0 | 809.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 910.0 | 809.0 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 910.0 | 808.0 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,042.6 | 924.9 | 1.13× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 809.0 | 707.5 | 1.14× faster |
| Output reuse: isfinite | 512 × 3, float64 | 391.6 | 341.4 | 1.15× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 960.0 | 1.16× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 708.0 | 607.0 | 1.17× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,314.0 | 1,112.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,269.6 | 1,060.4 | 1.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,213.0 | 1,011.0 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,213.0 | 1,010.5 | 1.20× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.0 | 1,010.0 | 1.20× faster |
| Output reuse: radians | 8 × 3, float64 | 291.2 | 241.0 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 170.7 | 140.6 | 1.21× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,112.0 | 910.0 | 1.22× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,112.0 | 909.5 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,112.0 | 909.5 | 1.22× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,112.0 | 909.5 | 1.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,591.0 | 6,974.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 183.5 | 148.3 | 1.24× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,315.0 | 1,061.0 | 1.24× faster |
| Arguments: empty like shape | 8 × 3, float64 | 311.3 | 251.0 | 1.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,010.0 | 809.0 | 1.25× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,010.0 | 809.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,010.5 | 809.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,011.0 | 809.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,516.0 | 1,213.0 | 1.25× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 702.8 | 562.3 | 1.25× faster |
| in-place floor divide | 3 elements | 1,004.0 | 803.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,213.0 | 960.0 | 1.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,213.0 | 960.0 | 1.26× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 622.6 | 492.0 | 1.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,415.0 | 1,112.0 | 1.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,415.0 | 1,112.0 | 1.27× faster |
| zeros | 1,024 elements | 189.5 | 148.5 | 1.28× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 833.4 | 652.6 | 1.28× faster |
| Array method: ravel | 1,024 elements | 109.0 | 85.3 | 1.28× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,162.0 | 909.0 | 1.28× faster |
| Output reuse: sqrt | 512 × 3, float64 | 823.3 | 642.6 | 1.28× faster |
| isnan | 1,024 elements | 317.5 | 247.2 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 909.5 | 708.0 | 1.28× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 910.0 | 708.0 | 1.29× faster |
| in-place left shift | 3 elements | 904.0 | 703.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 910.0 | 707.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,133.0 | 2,426.0 | 1.29× faster |
| Array method: ravel | 3 elements | 110.3 | 85.4 | 1.29× faster |
| empty | 1,024 elements | 138.7 | 106.9 | 1.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,314.0 | 1,011.0 | 1.30× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,314.0 | 1,011.0 | 1.30× faster |
| in-place power | 1,024 elements | 1,305.0 | 1,004.0 | 1.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,314.0 | 1,010.5 | 1.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,314.0 | 1,010.5 | 1.30× faster |
| Arguments: bincount weights | 512 elements | 823.4 | 632.6 | 1.30× faster |
| divide | 1,024 elements | 438.1 | 335.0 | 1.31× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,141.0 | 865.5 | 1.32× faster |
| Output reuse: multiply | 512 × 3, float64 | 577.3 | 436.8 | 1.32× faster |
| Output reuse: isinf | 512 × 3, float64 | 411.7 | 311.3 | 1.32× faster |
| float64 | scalar 3 | 107.0 | 80.9 | 1.32× faster |
| nvarray | 3 elements | 123.7 | 93.1 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,213.0 | 910.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,213.0 | 910.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,213.0 | 910.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,213.0 | 910.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,213.0 | 910.0 | 1.33× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,234.0 | 2,426.0 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,021.5 | 1,516.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,213.0 | 909.5 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,213.0 | 909.5 | 1.33× faster |
| in-place bitwise or | 1,024 elements | 1,205.0 | 903.5 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 1,011.0 | 758.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,213.0 | 909.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,213.0 | 909.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,213.0 | 909.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,213.0 | 909.0 | 1.33× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,213.0 | 909.0 | 1.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,213.0 | 909.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 809.0 | 606.0 | 1.33× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,305.3 | 973.9 | 1.34× faster |
| iterable | 3 elements | 96.5 | 71.9 | 1.34× faster |
| minimum | 1,024 elements | 429.2 | 318.8 | 1.35× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,364.5 | 1,011.0 | 1.35× faster |
| true divide | 1,024 elements | 442.2 | 326.4 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,297.1 | 9,804.8 | 1.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,476.5 | 1,819.0 | 1.36× faster |
| atleast 1d | 3 elements | 202.5 | 148.7 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,516.0 | 1,112.0 | 1.36× faster |
| maximum | 1,024 elements | 433.0 | 316.3 | 1.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,474.0 | 9,825.0 | 1.37× faster |
| Array method: reshape | 3 elements | 170.3 | 124.0 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 809.0 | 1.37× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,112.0 | 809.0 | 1.37× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 809.0 | 1.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,112.0 | 809.0 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,112.0 | 809.0 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 809.0 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 809.0 | 1.37× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,112.0 | 809.0 | 1.37× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,112.0 | 809.0 | 1.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,224.0 | 1,617.0 | 1.38× faster |
| in-place mod | 3 elements | 1,105.0 | 803.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 808.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,287.0 | 9,622.8 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 910.0 | 657.0 | 1.39× faster |
| zeros | 3 elements | 124.8 | 90.1 | 1.39× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,263.5 | 910.0 | 1.39× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,263.5 | 910.0 | 1.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,263.5 | 910.0 | 1.39× faster |
| integer floor divide | 1,024 elements, int64 | 1,123.2 | 807.0 | 1.39× faster |
| flip | 3 elements | 349.2 | 250.2 | 1.40× faster |
| count nonzero | 1,024 elements | 433.6 | 310.5 | 1.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,415.0 | 1,011.0 | 1.40× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,415.0 | 1,011.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,415.0 | 1,011.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,415.0 | 1,011.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,415.0 | 1,011.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,415.0 | 1,011.0 | 1.40× faster |
| Output reuse: square | 8 × 3, float64 | 281.1 | 200.8 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,415.0 | 1,010.5 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,415.0 | 1,010.5 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,415.0 | 1,010.5 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,415.0 | 1,010.5 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,416.0 | 1,011.0 | 1.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,415.5 | 1,010.5 | 1.40× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,415.0 | 1,010.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,415.0 | 1,010.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,415.0 | 1,010.0 | 1.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,628.0 | 1,870.0 | 1.41× faster |
| empty | 3 elements | 120.2 | 85.3 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.5 | 5,291.6 | 1.41× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,213.0 | 859.0 | 1.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,213.0 | 859.0 | 1.41× faster |
| Output reuse: degrees | 8 × 3, float64 | 291.2 | 205.8 | 1.41× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 859.0 | 607.0 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,718.0 | 1,213.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,436.5 | 2,426.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,436.0 | 2,425.5 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,729.0 | 1,920.0 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 421.7 | 296.2 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,490.0 | 5,963.0 | 1.42× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.1 | 863.5 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,011.0 | 708.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 1,011.0 | 708.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,011.0 | 708.0 | 1.43× faster |
| operator.floordiv | 1,024 elements | 1,153.5 | 807.6 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,162.0 | 809.0 | 1.44× faster |
| add | 1,024 elements | 425.7 | 296.3 | 1.44× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 461.9 | 321.3 | 1.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,325.0 | 1,617.0 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,162.0 | 808.0 | 1.44× faster |
| Arguments: astype dtype | 512 × 3, float64 | 592.4 | 411.7 | 1.44× faster |
| Arguments: transpose axes | 8 × 3, float64 | 391.6 | 271.1 | 1.44× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,314.0 | 909.0 | 1.45× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,314.0 | 909.0 | 1.45× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,314.0 | 909.0 | 1.45× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,314.0 | 909.0 | 1.45× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,314.0 | 909.0 | 1.45× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,314.0 | 909.0 | 1.45× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,314.0 | 909.0 | 1.45× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,314.0 | 909.0 | 1.45× faster |
| where(condition): 1d | 8 elements | 293.1 | 202.2 | 1.45× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,466.0 | 1,010.0 | 1.45× faster |
| Arguments: transpose axes | 512 × 3, float64 | 451.9 | 311.3 | 1.45× faster |
| random.seed | seed value | 1,186.6 | 815.5 | 1.46× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,537.0 | 2,426.0 | 1.46× faster |
| nvarray | 1,024 elements | 189.6 | 130.0 | 1.46× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,921.0 | 1,314.0 | 1.46× faster |
| pow | 3 elements | 229.4 | 156.9 | 1.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 758.0 | 1.47× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,112.0 | 758.0 | 1.47× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,112.0 | 758.0 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,375.5 | 1,617.5 | 1.47× faster |
| Arguments: fromiter count | 8 Python integers | 532.1 | 361.5 | 1.47× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 813.3 | 552.3 | 1.47× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,186.5 | 5,558.9 | 1.47× faster |
| bincount | 3 elements | 244.2 | 165.8 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,830.0 | 1,921.0 | 1.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,415.0 | 960.5 | 1.47× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,415.0 | 960.0 | 1.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,415.0 | 960.0 | 1.47× faster |
| copysign | 3 elements | 223.6 | 151.7 | 1.47× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 823.3 | 557.3 | 1.48× faster |
| square | 3 elements | 208.5 | 140.7 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,695.0 | 2,480.1 | 1.49× faster |
| array | 3 elements | 208.0 | 139.5 | 1.49× faster |
| multiply | 1,024 elements | 428.3 | 286.4 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,695.9 | 1,802.6 | 1.50× faster |
| Array method: copy | 1,024 elements | 281.3 | 187.9 | 1.50× faster |
| var | 3 elements | 4,450.6 | 2,972.4 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,212.5 | 809.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,122.0 | 1,415.5 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 910.0 | 607.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 910.0 | 607.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,213.0 | 809.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,213.0 | 809.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,213.0 | 809.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,213.0 | 809.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,213.0 | 809.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,213.0 | 809.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,213.0 | 809.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,213.0 | 809.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,364.5 | 910.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,516.0 | 1,011.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,516.0 | 1,011.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,516.0 | 1,011.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,516.0 | 1,011.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,638.0 | 2,426.0 | 1.50× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 542.2 | 361.5 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,668.0 | 1,112.0 | 1.50× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,365.0 | 910.0 | 1.50× faster |
| Output reuse: subtract | 512 × 3, float64 | 662.7 | 441.8 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,516.0 | 1,010.5 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,729.0 | 1,819.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 910.0 | 606.5 | 1.50× faster |
| in-place bitwise xor | 1,024 elements | 1,205.0 | 803.0 | 1.50× faster |
| in-place left shift | 1,024 elements | 1,205.0 | 803.0 | 1.50× faster |
| in-place power | 3 elements | 903.5 | 602.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,516.0 | 1,010.0 | 1.50× faster |
| integer equal | 1,024 elements, int64 | 378.7 | 252.3 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,213.0 | 808.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,213.0 | 808.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,213.0 | 808.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,213.0 | 808.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 910.0 | 606.0 | 1.50× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,269.2 | 1,511.1 | 1.50× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 562.3 | 371.5 | 1.51× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 381.6 | 251.1 | 1.52× faster |
| Output reuse: expm1 | 8 × 3, float64 | 351.4 | 231.0 | 1.52× faster |
| var | 1,024 elements | 5,252.0 | 3,445.2 | 1.52× faster |
| Output reuse: sign | 8 × 3, float64 | 291.2 | 190.7 | 1.53× faster |
| float64 | scalar 1,024 | 113.0 | 73.9 | 1.53× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,314.0 | 859.0 | 1.53× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,314.0 | 859.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,204.4 | 4,709.2 | 1.53× faster |
| random.rand | 1,024 elements | 3,718.6 | 2,429.0 | 1.53× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,162.0 | 758.0 | 1.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,325.0 | 1,516.0 | 1.53× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 1,011.0 | 657.0 | 1.54× faster |
| power | 3 elements | 247.0 | 160.1 | 1.54× faster |
| iterable | 1,024 elements | 111.0 | 71.9 | 1.54× faster |
| sqrt | 1,024 elements | 531.7 | 344.3 | 1.54× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,719.0 | 1,112.0 | 1.55× faster |
| remainder | 3 elements | 239.9 | 155.1 | 1.55× faster |
| integer less equal | 1,024 elements, int64 | 380.7 | 245.8 | 1.55× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,566.5 | 1,011.0 | 1.55× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,415.0 | 910.0 | 1.55× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,415.0 | 910.0 | 1.55× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,415.0 | 910.0 | 1.55× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,415.0 | 910.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,415.0 | 910.0 | 1.55× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,415.0 | 910.0 | 1.55× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,415.0 | 910.0 | 1.55× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,415.0 | 910.0 | 1.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,415.0 | 910.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,415.0 | 910.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,415.0 | 910.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,415.0 | 910.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,415.0 | 910.0 | 1.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,415.0 | 910.0 | 1.55× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,415.0 | 910.0 | 1.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,415.0 | 910.0 | 1.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,415.0 | 909.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,415.0 | 909.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,415.0 | 909.0 | 1.56× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,415.0 | 909.0 | 1.56× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,415.0 | 909.0 | 1.56× faster |
| Arguments: bincount weights | 8 elements | 391.6 | 251.1 | 1.56× faster |
| radians | 3 elements | 213.2 | 136.7 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,942.0 | 2,526.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,263.5 | 809.0 | 1.56× faster |
| greater | 1,024 elements | 386.0 | 247.1 | 1.56× faster |
| mod | 3 elements | 241.9 | 154.8 | 1.56× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,263.5 | 808.0 | 1.56× faster |
| Output reuse: greater | 512 × 3, float64 | 542.2 | 346.4 | 1.57× faster |
| Array method: copy | 3 elements | 168.4 | 107.5 | 1.57× faster |
| deg2rad | 3 elements | 212.8 | 135.8 | 1.57× faster |
| degrees | 3 elements | 213.4 | 136.1 | 1.57× faster |
| in-place right shift | 3 elements | 1,104.0 | 703.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,112.0 | 708.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,112.0 | 708.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 708.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 708.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,112.0 | 708.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 708.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 708.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,112.0 | 708.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 708.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 708.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 708.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,112.0 | 708.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,112.0 | 708.0 | 1.57× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 1,112.0 | 708.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,447.0 | 2,830.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,447.0 | 2,830.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,112.0 | 707.5 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,112.0 | 707.5 | 1.57× faster |
| in-place bitwise or | 3 elements | 1,105.0 | 703.0 | 1.57× faster |
| in-place bitwise xor | 3 elements | 1,105.0 | 703.0 | 1.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,590.0 | 5,457.5 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,010.4 | 3,183.0 | 1.57× faster |
| frombuffer | 3 elements | 188.5 | 119.7 | 1.57× faster |
| Array method: astype | 1,024 elements | 438.8 | 278.2 | 1.58× faster |
| integer less | 1,024 elements, int64 | 381.2 | 241.6 | 1.58× faster |
| sin out | 8 elements | 303.2 | 192.1 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,032.0 | 1,920.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,516.0 | 960.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,516.0 | 960.0 | 1.58× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,906.0 | 6,267.0 | 1.58× faster |
| rad2deg | 3 elements | 214.5 | 135.7 | 1.58× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,359.5 | 859.2 | 1.58× faster |
| operator.divmod | 1,024 elements | 1,824.9 | 1,153.3 | 1.58× faster |
| integer minimum | 1,024 elements, int64 | 381.8 | 240.9 | 1.58× faster |
| integer divmod | 1,024 elements, int64 | 1,803.2 | 1,135.6 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,263.0 | 9,603.0 | 1.59× faster |
| Output reuse: tan | 8 × 3, float64 | 351.5 | 220.9 | 1.59× faster |
| greater equal | 1,024 elements | 388.0 | 243.8 | 1.59× faster |
| floor divide | 1,024 elements | 4,445.0 | 2,791.7 | 1.59× faster |
| Array method: flatten | 3 elements | 167.2 | 105.0 | 1.59× faster |
| flip | 1,024 elements | 351.2 | 220.1 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 387.7 | 242.9 | 1.60× faster |
| bitwise xor | 1,024 elements | 438.6 | 274.6 | 1.60× faster |
| equal | 1,024 elements | 384.9 | 240.9 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,617.0 | 1,011.0 | 1.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,212.5 | 758.0 | 1.60× faster |
| subtract | 3 elements | 233.4 | 145.9 | 1.60× faster |
| Output reuse: arctan | 8 × 3, float64 | 401.6 | 251.0 | 1.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.0 | 758.0 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,426.0 | 1,516.0 | 1.60× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 602.5 | 376.5 | 1.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,213.0 | 757.5 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 389.9 | 243.4 | 1.60× faster |
| add | 3 elements | 241.3 | 150.6 | 1.60× faster |
| fmax | 1,024 elements | 438.1 | 273.3 | 1.60× faster |
| less equal | 1,024 elements | 389.1 | 242.5 | 1.60× faster |
| integer multiply | 1,024 elements, int64 | 584.4 | 363.7 | 1.61× faster |
| less | 1,024 elements | 388.5 | 241.6 | 1.61× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 371.5 | 231.0 | 1.61× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,602.0 | 5,963.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,465.5 | 909.5 | 1.61× faster |
| Output reuse: fabs | 8 × 3, float64 | 291.2 | 180.7 | 1.61× faster |
| atleast 1d | 1,024 elements | 206.5 | 128.1 | 1.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,527.0 | 1,567.0 | 1.61× faster |
| Output reuse: maximum | 512 × 3, float64 | 858.5 | 532.2 | 1.61× faster |
| integer subtract | 1,024 elements, int64 | 457.7 | 283.5 | 1.61× faster |
| Output reuse: divmod | 8 × 3, float64 | 843.4 | 522.2 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,437.0 | 2,123.0 | 1.62× faster |
| bitwise or | 1,024 elements | 444.1 | 274.0 | 1.62× faster |
| fabs | 3 elements | 232.1 | 143.2 | 1.62× faster |
| isinf | 1,024 elements | 350.2 | 216.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,313.0 | 809.0 | 1.62× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,314.0 | 809.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,314.0 | 809.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,314.0 | 809.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,314.0 | 809.0 | 1.62× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,314.0 | 809.0 | 1.62× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,314.0 | 809.0 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,314.0 | 809.0 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,314.0 | 809.0 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,314.0 | 809.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,314.0 | 809.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,314.0 | 809.0 | 1.62× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 717.9 | 441.9 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,942.5 | 2,426.0 | 1.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,628.0 | 1,617.0 | 1.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,628.0 | 1,617.0 | 1.63× faster |
| signbit | 1,024 elements | 325.1 | 200.0 | 1.63× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 325.3 | 200.1 | 1.63× faster |
| fmin | 1,024 elements | 456.7 | 280.4 | 1.63× faster |
| Array method: flatten | 1,024 elements | 312.0 | 191.4 | 1.63× faster |
| isfinite | 1,024 elements | 352.2 | 216.0 | 1.63× faster |
| multiply | 3 elements | 237.1 | 145.4 | 1.63× faster |
| arctan | 3 elements | 206.5 | 126.6 | 1.63× faster |
| indices | 32 × 32 | 2,124.3 | 1,302.3 | 1.63× faster |
| Arguments: empty like shape | 512 × 3, float64 | 401.6 | 246.0 | 1.63× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 361.5 | 220.9 | 1.64× faster |
| operator.xor | 1,024 elements | 474.0 | 288.6 | 1.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,325.0 | 1,415.0 | 1.64× faster |
| Output reuse: logical not | 512 × 3, float64 | 974.0 | 592.5 | 1.64× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,415.0 | 859.0 | 1.65× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,415.0 | 859.0 | 1.65× faster |
| Output reuse: rint | 8 × 3, float64 | 281.2 | 170.7 | 1.65× faster |
| integer operator.less | 1,024 elements, int64 | 404.9 | 245.3 | 1.65× faster |
| arctan | 1,024 elements | 3,337.2 | 2,018.8 | 1.65× faster |
| round.decimals | 1,024 elements | 2,065.4 | 1,249.4 | 1.65× faster |
| take | 1,024 elements | 1,311.4 | 791.3 | 1.66× faster |
| Output reuse: not equal | 512 × 3, float64 | 582.4 | 351.4 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,184.0 | 1,921.0 | 1.66× faster |
| around.decimals | 1,024 elements | 2,052.9 | 1,238.4 | 1.66× faster |
| logical xor | 1,024 elements | 835.4 | 503.9 | 1.66× faster |
| concatenate | 1,024 elements | 674.8 | 407.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,056.5 | 6,064.0 | 1.66× faster |
| Output reuse: arcsin | 8 × 3, float64 | 416.7 | 251.0 | 1.66× faster |
| Output reuse: signbit | 512 × 3, float64 | 416.7 | 251.0 | 1.66× faster |
| where(condition): 2d | 8 × 2 | 469.9 | 283.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,204.5 | 3,133.0 | 1.66× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,943.3 | 4,177.0 | 1.66× faster |
| integer operator.equal | 1,024 elements, int64 | 399.1 | 239.9 | 1.66× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,011.0 | 607.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 1,011.0 | 607.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,011.0 | 607.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,011.0 | 607.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,011.0 | 607.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,527.0 | 1,517.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,516.0 | 910.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,516.0 | 910.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,516.0 | 910.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,527.0 | 1,516.5 | 1.67× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,613.5 | 6,368.5 | 1.67× faster |
| Arguments: astype dtype | 8 × 3, float64 | 251.0 | 150.6 | 1.67× faster |
| Output reuse: rint | 512 × 3, float64 | 502.0 | 301.2 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,011.0 | 606.5 | 1.67× faster |
| in-place bitwise and | 3 elements | 1,004.0 | 602.0 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 404.2 | 242.2 | 1.67× faster |
| atleast 2d | 1,024 elements | 355.2 | 212.5 | 1.67× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 462.7 | 276.6 | 1.67× faster |
| integer operator.subtract | 1,024 elements, int64 | 476.8 | 284.9 | 1.67× faster |
| Array protocol: unpickle | 3 int64 elements | 2,474.8 | 1,474.7 | 1.68× faster |
| Output reuse: floor divide | 8 × 3, float64 | 472.0 | 281.1 | 1.68× faster |
| frombuffer.writable | 3 elements | 176.0 | 104.6 | 1.68× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 468.8 | 278.2 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,730.0 | 1,618.0 | 1.69× faster |
| log10 | 3 elements | 222.1 | 131.6 | 1.69× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,364.5 | 808.5 | 1.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,729.0 | 1,617.0 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,729.0 | 1,617.0 | 1.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 271.1 | 160.6 | 1.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,730.0 | 1,617.0 | 1.69× faster |
| sqrt out | 8 elements | 273.0 | 161.7 | 1.69× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,754.5 | 5,761.0 | 1.69× faster |
| integer operator.multiply | 1,024 elements, int64 | 614.0 | 362.6 | 1.69× faster |
| Output reuse: floor | 512 × 3, float64 | 502.0 | 296.2 | 1.69× faster |
| integer operator.greater equal | 1,024 elements, int64 | 412.9 | 243.6 | 1.69× faster |
| Output reuse: exp | 8 × 3, float64 | 391.5 | 230.9 | 1.70× faster |
| pow | 1,024 elements | 6,575.3 | 3,877.9 | 1.70× faster |
| bitwise and | 1,024 elements | 460.9 | 271.3 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,718.0 | 1,011.0 | 1.70× faster |
| Output reuse: logical not | 8 × 3, float64 | 341.3 | 200.8 | 1.70× faster |
| square | 1,024 elements | 384.4 | 226.1 | 1.70× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,718.0 | 1,010.5 | 1.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,718.0 | 1,010.5 | 1.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,577.5 | 1,516.0 | 1.70× faster |
| floor divide | 3 elements | 240.3 | 141.0 | 1.70× faster |
| not equal | 1,024 elements | 436.6 | 255.6 | 1.71× faster |
| exp | 3 elements | 211.5 | 123.6 | 1.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,602.0 | 5,609.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,213.0 | 708.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,213.0 | 708.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.0 | 708.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,213.0 | 708.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.0 | 708.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,213.0 | 708.0 | 1.71× faster |
| in-place bitwise and | 1,024 elements | 1,205.0 | 703.0 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,205.0 | 703.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,213.0 | 707.5 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,426.0 | 1,415.0 | 1.71× faster |
| 3D vector addition | pre-existing rows | 256.0 | 149.3 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,213.0 | 707.0 | 1.72× faster |
| power | 1,024 elements | 6,613.1 | 3,851.1 | 1.72× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 189.3 | 110.1 | 1.72× faster |
| atleast 2d | 3 elements | 377.8 | 219.6 | 1.72× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,133.0 | 1,819.0 | 1.72× faster |
| integer not equal | 1,024 elements, int64 | 416.5 | 241.8 | 1.72× faster |
| Output reuse: sign | 512 × 3, float64 | 918.8 | 532.2 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,840.0 | 2,223.0 | 1.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,011.5 | 1,162.4 | 1.73× faster |
| fmin | 3 elements | 271.8 | 156.8 | 1.73× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,314.0 | 758.0 | 1.73× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,314.0 | 758.0 | 1.73× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,314.0 | 758.0 | 1.73× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,497.5 | 10,664.0 | 1.73× faster |
| Output reuse: isnan | 8 × 3, float64 | 296.3 | 170.7 | 1.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,335.0 | 1,920.0 | 1.74× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,129.0 | 6,975.0 | 1.74× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,247.1 | 8,765.8 | 1.74× faster |
| Output reuse: add | 512 × 3, float64 | 672.7 | 386.6 | 1.74× faster |
| copy | 3 elements | 262.8 | 150.7 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,080.9 | 2,339.1 | 1.74× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,415.0 | 809.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,415.0 | 809.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,415.0 | 809.0 | 1.75× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,415.0 | 809.0 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,415.0 | 809.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,415.0 | 809.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,415.0 | 809.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,415.0 | 809.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,415.0 | 809.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,122.5 | 1,213.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,122.5 | 1,213.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,415.0 | 808.5 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,123.0 | 1,213.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,416.0 | 809.0 | 1.75× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,857.6 | 3,345.8 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,831.0 | 1,617.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,415.0 | 808.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,415.0 | 808.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,415.0 | 808.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,415.0 | 808.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,415.0 | 808.0 | 1.75× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,265.5 | 3,574.6 | 1.75× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 502.1 | 286.2 | 1.75× faster |
| fromiter | 3 elements | 435.9 | 248.4 | 1.75× faster |
| rint | 1,024 elements | 381.9 | 217.6 | 1.76× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,040.5 | 2,871.7 | 1.76× faster |
| trunc | 1,024 elements | 397.9 | 226.6 | 1.76× faster |
| log | 3 elements | 218.1 | 124.1 | 1.76× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,224.0 | 1,263.0 | 1.76× faster |
| diagonal | 32 × 32 | 504.4 | 286.4 | 1.76× faster |
| 2D vector component-wise multiplication | pre-existing rows | 256.2 | 145.2 | 1.76× faster |
| 3D vector component-wise multiplication | pre-existing rows | 257.1 | 145.6 | 1.77× faster |
| Array method: all | 1,024 elements | 746.5 | 422.6 | 1.77× faster |
| 2D vector addition | pre-existing rows | 262.6 | 148.6 | 1.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,325.0 | 1,314.5 | 1.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,324.5 | 1,314.0 | 1.77× faster |
| operator.divmod | 3 elements | 506.3 | 286.2 | 1.77× faster |
| Output reuse: fmax | 8 × 3, float64 | 391.6 | 220.9 | 1.77× faster |
| arcsin | 1,024 elements | 3,982.3 | 2,244.4 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,588.0 | 2,022.0 | 1.77× faster |
| Output reuse: isnan | 512 × 3, float64 | 482.0 | 271.1 | 1.78× faster |
| frombuffer.writable | 1,024 elements | 185.5 | 104.1 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 437.5 | 245.5 | 1.78× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,847.5 | 3,280.1 | 1.78× faster |
| diagonal | 1 × 3 | 511.0 | 286.4 | 1.78× faster |
| Output reuse: square | 512 × 3, float64 | 502.0 | 281.2 | 1.79× faster |
| sqrt out | 512 elements | 505.4 | 283.1 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,527.0 | 1,415.0 | 1.79× faster |
| 3D vector subtraction | pre-existing rows | 258.5 | 144.7 | 1.79× faster |
| integer operator.not equal | 1,024 elements, int64 | 432.9 | 242.3 | 1.79× faster |
| 2D vector subtraction | pre-existing rows | 259.9 | 145.1 | 1.79× faster |
| integer operator.less equal | 1,024 elements, int64 | 418.0 | 233.3 | 1.79× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 918.8 | 512.0 | 1.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 622.5 | 346.4 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,540.5 | 4,750.0 | 1.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,728.5 | 1,516.0 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,096.5 | 5,054.0 | 1.80× faster |
| Arguments: take clip | 512 × 3, float64 | 1,897.7 | 1,054.3 | 1.80× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,728.9 | 1,516.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,729.0 | 1,516.0 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,820.0 | 1,011.0 | 1.80× faster |
| Output reuse: less equal | 512 × 3, float64 | 632.6 | 351.4 | 1.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,819.5 | 1,010.5 | 1.80× faster |
| in-place floor divide | 1,024 elements | 1,808.0 | 1,004.0 | 1.80× faster |
| integer add | 3 elements, int64 | 230.8 | 127.9 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,285.0 | 1,819.0 | 1.81× faster |
| sinh | 3 elements | 249.7 | 138.2 | 1.81× faster |
| empty like | 3 elements | 176.4 | 97.5 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,147.0 | 5,053.0 | 1.81× faster |
| divide | 3 elements | 226.7 | 125.2 | 1.81× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,465.5 | 809.0 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,713.5 | 5,912.5 | 1.81× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,466.0 | 809.0 | 1.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,931.0 | 1,617.0 | 1.81× faster |
| arctan2 | 3 elements | 254.5 | 140.4 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,348.5 | 5,155.0 | 1.81× faster |
| true divide | 3 elements | 228.3 | 125.8 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,508.5 | 3,032.0 | 1.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,022.0 | 1,112.0 | 1.82× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 401.7 | 220.9 | 1.82× faster |
| subtract | 1,024 elements | 421.3 | 230.8 | 1.83× faster |
| ndim | 3 elements | 162.3 | 88.9 | 1.83× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 421.7 | 230.9 | 1.83× faster |
| Output reuse: negative | 512 × 3, float64 | 477.0 | 261.1 | 1.83× faster |
| Output reuse: fmax | 512 × 3, float64 | 863.5 | 471.9 | 1.83× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,028.0 | 6,570.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,112.0 | 607.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,112.0 | 607.0 | 1.83× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,112.0 | 607.0 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,112.0 | 607.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,223.0 | 1,213.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,334.9 | 1,819.0 | 1.83× faster |
| Output reuse: negative | 8 × 3, float64 | 331.3 | 180.7 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,112.0 | 606.5 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,780.0 | 1,516.0 | 1.83× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,534.0 | 6,823.0 | 1.84× faster |
| integer add | 1,024 elements, int64 | 454.5 | 247.4 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,410.0 | 5,660.0 | 1.84× faster |
| rint | 3 elements | 230.1 | 125.1 | 1.84× faster |
| Output reuse: fmin | 512 × 3, float64 | 868.5 | 471.9 | 1.84× faster |
| ndim | 1,024 elements | 162.8 | 88.4 | 1.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,537.0 | 1,920.0 | 1.84× faster |
| Output reuse: log2 | 8 × 3, float64 | 351.5 | 190.8 | 1.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,538.0 | 1,920.0 | 1.84× faster |
| arcsinh | 3 elements | 259.3 | 140.7 | 1.84× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,500.5 | 5,155.0 | 1.84× faster |
| integer multiply | 3 elements, int64 | 230.2 | 124.8 | 1.84× faster |
| Array method: astype | 3 elements | 210.3 | 114.0 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,426.0 | 1,315.0 | 1.84× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,213.0 | 657.0 | 1.85× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,213.0 | 657.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,426.0 | 1,314.0 | 1.85× faster |
| integer pow | 1,024 elements, int64 | 1,278.9 | 691.0 | 1.85× faster |
| integer subtract | 3 elements, int64 | 230.1 | 124.3 | 1.85× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,870.0 | 1,010.0 | 1.85× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 502.0 | 271.1 | 1.85× faster |
| integer power | 1,024 elements, int64 | 1,278.7 | 690.1 | 1.85× faster |
| logical xor | 3 elements | 235.0 | 126.8 | 1.85× faster |
| Output reuse: less | 512 × 3, float64 | 642.6 | 346.4 | 1.86× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,314.0 | 708.0 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,314.0 | 708.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,314.0 | 708.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,314.0 | 708.0 | 1.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,314.0 | 708.0 | 1.86× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,627.0 | 1,415.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,314.5 | 708.0 | 1.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,627.5 | 1,415.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,628.0 | 1,415.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,628.0 | 1,415.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,628.0 | 1,415.0 | 1.86× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,628.0 | 1,415.0 | 1.86× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 411.7 | 220.9 | 1.86× faster |
| arcsinh | 1,024 elements | 6,431.7 | 3,450.8 | 1.86× faster |
| Output reuse: abs | 8 × 3, float64 | 281.1 | 150.6 | 1.87× faster |
| Output reuse: ceil | 8 × 3, float64 | 281.1 | 150.6 | 1.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,830.0 | 1,516.0 | 1.87× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,415.0 | 758.0 | 1.87× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,830.0 | 1,516.0 | 1.87× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,830.0 | 1,516.0 | 1.87× faster |
| Output reuse: trunc | 8 × 3, float64 | 281.2 | 150.6 | 1.87× faster |
| Output reuse: floor | 8 × 3, float64 | 281.2 | 150.6 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,831.0 | 1,516.0 | 1.87× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,359.5 | 727.8 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,588.5 | 1,921.0 | 1.87× faster |
| size | 3 elements | 170.8 | 91.4 | 1.87× faster |
| Output reuse: round | 512 × 3, float64 | 1,004.1 | 537.2 | 1.87× faster |
| integer operator.power | 1,024 elements, int64 | 1,324.6 | 708.6 | 1.87× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,987.5 | 4,267.4 | 1.87× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,516.0 | 809.0 | 1.87× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,516.0 | 809.0 | 1.87× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,516.0 | 809.0 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,032.0 | 1,617.0 | 1.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,516.0 | 808.5 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,033.0 | 1,617.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,033.0 | 1,617.0 | 1.88× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,877.0 | 6,317.5 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,375.5 | 1,263.5 | 1.88× faster |
| Output reuse: signbit | 8 × 3, float64 | 321.3 | 170.7 | 1.88× faster |
| integer divmod | 3 elements, int64 | 520.9 | 276.5 | 1.88× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,497.5 | 9,805.0 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,437.0 | 1,820.0 | 1.89× faster |
| random.uniform | 1,024 elements | 4,729.2 | 2,501.4 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 883.6 | 466.8 | 1.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,091.7 | 576.1 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,320.0 | 5,963.0 | 1.90× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,920.0 | 1,011.0 | 1.90× faster |
| integer negative | 1,024 elements, int64 | 356.6 | 187.6 | 1.90× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,920.5 | 1,010.0 | 1.90× faster |
| abs | 1,024 elements | 365.5 | 192.0 | 1.90× faster |
| Output reuse: divide | 8 × 3, float64 | 401.6 | 210.8 | 1.91× faster |
| logical and | 1,024 elements | 733.4 | 384.5 | 1.91× faster |
| Output reuse: abs | 512 × 3, float64 | 517.1 | 271.1 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,122.0 | 1,112.0 | 1.91× faster |
| Output reuse: tan | 512 × 3, float64 | 5,853.9 | 3,067.5 | 1.91× faster |
| Output reuse: arccos | 8 × 3, float64 | 421.8 | 220.9 | 1.91× faster |
| arcsin | 3 elements | 245.7 | 128.6 | 1.91× faster |
| Output reuse: minimum | 512 × 3, float64 | 863.5 | 451.9 | 1.91× faster |
| expm1 | 3 elements | 243.2 | 127.1 | 1.91× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,768.0 | 8,238.0 | 1.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,325.0 | 1,213.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,325.0 | 1,213.0 | 1.92× faster |
| integer operator.add | 1,024 elements, int64 | 469.9 | 244.8 | 1.92× faster |
| negative | 1,024 elements | 368.8 | 192.1 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,527.0 | 1,314.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,527.0 | 1,314.0 | 1.92× faster |
| where(condition): 1d | 512 elements | 1,010.8 | 525.6 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,673.5 | 6,064.0 | 1.93× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,364.0 | 708.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,348.5 | 4,852.0 | 1.93× faster |
| logical or | 3 elements | 236.5 | 122.7 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,729.0 | 1,415.5 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,729.0 | 1,415.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,728.9 | 1,414.5 | 1.93× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,365.0 | 707.0 | 1.93× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,405.7 | 728.0 | 1.93× faster |
| signbit | 3 elements | 238.7 | 123.6 | 1.93× faster |
| copy | 1,024 elements | 480.3 | 248.7 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,931.0 | 1,516.0 | 1.93× faster |
| minimum | 3 elements | 235.1 | 121.5 | 1.93× faster |
| Output reuse: concatenate | 8 × 3, float64 | 602.5 | 311.3 | 1.94× faster |
| hypot | 3 elements | 235.0 | 121.4 | 1.94× faster |
| Array method: min | 1,024 elements | 438.5 | 226.4 | 1.94× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,133.5 | 1,617.0 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,804.0 | 5,054.0 | 1.94× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,960.6 | 5,130.9 | 1.94× faster |
| Array method: max | 1,024 elements | 439.7 | 226.4 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,612.5 | 5,458.0 | 1.94× faster |
| Output reuse: divide | 512 × 3, float64 | 723.0 | 371.5 | 1.95× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 371.5 | 190.8 | 1.95× faster |
| absolute | 1,024 elements | 371.1 | 190.3 | 1.95× faster |
| Output reuse: cos | 8 × 3, float64 | 411.7 | 210.9 | 1.95× faster |
| log1p | 3 elements | 250.2 | 128.1 | 1.95× faster |
| Output reuse: exp | 512 × 3, float64 | 4,659.0 | 2,384.7 | 1.95× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,837.0 | 6,570.0 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 238.7 | 122.1 | 1.95× faster |
| log2 | 3 elements | 242.7 | 124.1 | 1.96× faster |
| integer floor divide | 3 elements, int64 | 230.6 | 117.9 | 1.96× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,375.0 | 1,213.0 | 1.96× faster |
| unique: return counts | 512 elements | 6,514.5 | 3,325.5 | 1.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,577.0 | 1,314.0 | 1.96× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,577.5 | 1,314.0 | 1.96× faster |
| Output reuse: power | 8 × 3, float64 | 532.2 | 271.1 | 1.96× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,184.0 | 1,617.0 | 1.97× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,184.0 | 1,617.0 | 1.97× faster |
| maximum | 3 elements | 235.7 | 119.7 | 1.97× faster |
| bitwise xor | 3 elements | 229.8 | 116.5 | 1.97× faster |
| right shift | 3 elements | 233.3 | 118.2 | 1.97× faster |
| Output reuse: log1p | 8 × 3, float64 | 416.7 | 210.8 | 1.98× faster |
| logical or | 1,024 elements | 720.0 | 363.8 | 1.98× faster |
| integer pow | 3 elements, int64 | 229.3 | 115.8 | 1.98× faster |
| isnan | 3 elements | 211.0 | 106.5 | 1.98× faster |
| left shift | 3 elements | 233.1 | 117.5 | 1.98× faster |
| integer operator.negative | 1,024 elements, int64 | 371.6 | 186.8 | 1.99× faster |
| isfinite | 3 elements | 247.2 | 124.1 | 1.99× faster |
| logical and | 3 elements | 237.9 | 119.1 | 2.00× faster |
| fmin.different | 1,024 elements | 421.5 | 211.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,213.0 | 607.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,415.0 | 708.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,415.0 | 708.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,415.0 | 708.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,415.0 | 708.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,021.0 | 1,011.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,021.0 | 1,011.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,415.5 | 708.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,032.0 | 1,516.5 | 2.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,021.5 | 1,011.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 421.7 | 210.9 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,628.0 | 1,314.0 | 2.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,628.0 | 1,314.0 | 2.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,820.0 | 910.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,032.0 | 1,516.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,729.0 | 1,364.5 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,426.0 | 1,213.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,234.0 | 1,617.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,032.0 | 1,516.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,032.0 | 1,516.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,628.0 | 1,314.0 | 2.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 930.0 | 465.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,618.0 | 809.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,842.0 | 1,921.0 | 2.00× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 502.0 | 251.0 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 542.2 | 271.1 | 2.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 542.2 | 271.1 | 2.00× faster |
| Output reuse: ceil | 512 × 3, float64 | 502.0 | 251.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,437.0 | 1,718.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 321.3 | 160.6 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,729.0 | 1,364.0 | 2.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,628.0 | 1,313.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,617.0 | 808.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,415.0 | 707.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,415.0 | 707.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,628.0 | 1,313.0 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,719.2 | 1,857.7 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,618.0 | 808.0 | 2.00× faster |
| integer power | 3 elements, int64 | 231.3 | 115.4 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,125.5 | 3,538.0 | 2.01× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,299.3 | 1,139.7 | 2.02× faster |
| bitwise or | 3 elements | 230.6 | 114.3 | 2.02× faster |
| fmax | 3 elements | 267.8 | 132.6 | 2.02× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,904.0 | 4,901.5 | 2.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,898.5 | 6,873.0 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,591.0 | 4,245.0 | 2.02× faster |
| integer operator.add | 3 elements, int64 | 256.6 | 126.6 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,258.5 | 5,053.0 | 2.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,547.6 | 2,731.1 | 2.03× faster |
| exp | 1,024 elements | 3,188.0 | 1,568.1 | 2.03× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,082.5 | 1,516.0 | 2.03× faster |
| integer true divide | 1,024 elements, int64 | 1,150.1 | 565.2 | 2.03× faster |
| sin | 3 elements | 218.0 | 106.9 | 2.04× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,577.5 | 1,263.0 | 2.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,584.0 | 6,166.0 | 2.04× faster |
| fmin.different | 3 elements | 242.2 | 118.6 | 2.04× faster |
| integer operator.multiply | 3 elements, int64 | 256.1 | 125.1 | 2.05× faster |
| integer divide | 1,024 elements, int64 | 1,155.5 | 564.0 | 2.05× faster |
| Output reuse: maximum | 8 × 3, float64 | 411.7 | 200.8 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,941.5 | 1,920.0 | 2.05× faster |
| tan | 3 elements | 218.2 | 106.2 | 2.05× faster |
| empty like | 1,024 elements | 204.5 | 99.5 | 2.06× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,220.0 | 5,458.0 | 2.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,220.0 | 5,458.0 | 2.06× faster |
| column stack | 1,024 elements | 1,660.1 | 806.9 | 2.06× faster |
| sign | 1,024 elements | 688.8 | 334.6 | 2.06× faster |
| log1p | 1,024 elements | 4,807.4 | 2,334.8 | 2.06× faster |
| integer operator.subtract | 3 elements, int64 | 257.0 | 124.7 | 2.06× faster |
| integer mod | 3 elements, int64 | 231.7 | 112.4 | 2.06× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,668.0 | 809.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,335.0 | 1,617.0 | 2.06× faster |
| cos | 3 elements | 217.5 | 105.4 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,234.0 | 1,567.0 | 2.06× faster |
| ceil | 1,024 elements | 368.0 | 178.3 | 2.06× faster |
| 3D vector component-wise division | pre-existing rows | 253.3 | 122.7 | 2.06× faster |
| integer remainder | 3 elements, int64 | 232.1 | 112.4 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,133.0 | 1,516.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,133.0 | 1,516.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,133.0 | 1,516.0 | 2.07× faster |
| Output reuse: equal | 512 × 3, float64 | 622.5 | 301.2 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,134.0 | 1,516.0 | 2.07× faster |
| isscalar | 1,024 elements | 520.0 | 251.2 | 2.07× faster |
| bitwise and | 3 elements | 237.5 | 114.7 | 2.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,931.0 | 1,415.0 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,729.0 | 1,315.0 | 2.08× faster |
| expm1 | 1,024 elements | 3,659.3 | 1,762.6 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,729.0 | 1,314.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,729.0 | 1,314.0 | 2.08× faster |
| floor | 1,024 elements | 369.3 | 177.7 | 2.08× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,208.0 | 4,901.5 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,526.5 | 1,213.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,526.5 | 1,212.0 | 2.08× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,588.5 | 1,718.0 | 2.09× faster |
| Output reuse: vecdot | 8 × 3, float64 | 587.4 | 281.2 | 2.09× faster |
| 2D vector component-wise division | pre-existing rows | 252.6 | 120.9 | 2.09× faster |
| integer not equal | 3 elements, int64 | 229.0 | 109.5 | 2.09× faster |
| right shift | 1,024 elements | 526.1 | 251.5 | 2.09× faster |
| integer maximum | 3 elements, int64 | 224.3 | 107.2 | 2.09× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,182.5 | 565.0 | 2.09× faster |
| bitwise invert | 3 elements | 209.1 | 99.8 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,244.0 | 2,022.0 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,122.0 | 1,011.0 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,367.0 | 3,033.0 | 2.10× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,184.0 | 1,516.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,245.0 | 2,021.0 | 2.10× faster |
| Output reuse: log | 8 × 3, float64 | 401.6 | 190.8 | 2.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,021.0 | 960.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,021.0 | 960.0 | 2.11× faster |
| Output reuse: fmin | 8 × 3, float64 | 401.7 | 190.8 | 2.11× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,304.8 | 3,469.2 | 2.11× faster |
| integer less equal | 3 elements, int64 | 234.4 | 111.3 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,920.0 | 910.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,920.0 | 910.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,921.0 | 910.0 | 2.11× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,921.0 | 910.0 | 2.11× faster |
| integer less | 3 elements, int64 | 233.6 | 110.6 | 2.11× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,920.5 | 909.0 | 2.11× faster |
| integer minimum | 3 elements, int64 | 238.0 | 112.6 | 2.11× faster |
| integer greater | 3 elements, int64 | 237.3 | 112.1 | 2.12× faster |
| integer greater equal | 3 elements, int64 | 238.0 | 112.4 | 2.12× faster |
| integer equal | 3 elements, int64 | 232.3 | 109.7 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,915.5 | 5,154.0 | 2.12× faster |
| greater | 3 elements | 237.7 | 112.2 | 2.12× faster |
| not equal | 3 elements | 238.1 | 112.3 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,431.5 | 5,862.0 | 2.12× faster |
| logical not | 1,024 elements | 665.2 | 313.4 | 2.12× faster |
| Output reuse: positive | 8 × 3, float64 | 341.4 | 160.6 | 2.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,107.0 | 4,750.0 | 2.13× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,335.5 | 1,567.0 | 2.13× faster |
| less equal | 3 elements | 238.4 | 111.9 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,234.0 | 1,516.0 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,234.0 | 1,516.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,234.0 | 1,516.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,234.0 | 1,516.0 | 2.13× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,234.0 | 1,516.0 | 2.13× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,234.0 | 1,516.0 | 2.13× faster |
| integer positive | 3 elements, int64 | 209.5 | 98.2 | 2.13× faster |
| Output reuse: isfinite | 8 × 3, float64 | 321.3 | 150.6 | 2.13× faster |
| Output reuse: invert | 8 × 3, int64 | 321.3 | 150.6 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,234.5 | 1,516.0 | 2.13× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,234.5 | 1,516.0 | 2.13× faster |
| size | 1,024 elements | 199.5 | 93.5 | 2.13× faster |
| Output reuse: sinh | 8 × 3, float64 | 471.9 | 220.9 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,133.0 | 1,465.5 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 253.0 | 118.3 | 2.14× faster |
| left shift | 1,024 elements | 497.6 | 232.5 | 2.14× faster |
| less | 3 elements | 239.3 | 111.6 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,995.0 | 4,194.0 | 2.14× faster |
| Output reuse: clip | 512 × 3, float64 | 1,852.5 | 863.5 | 2.15× faster |
| operator.floordiv | 3 elements | 248.9 | 116.0 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,894.0 | 4,143.0 | 2.15× faster |
| positive | 3 elements | 213.9 | 99.5 | 2.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,173.5 | 1,011.0 | 2.15× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 863.6 | 401.7 | 2.15× faster |
| bitwise not | 3 elements | 211.0 | 98.1 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,006.0 | 4,649.0 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,662.5 | 4,952.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,830.0 | 1,314.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,830.0 | 1,314.0 | 2.15× faster |
| sum method: out | 8 × 4 × 3, float64 | 914.8 | 424.5 | 2.16× faster |
| invert | 3 elements | 212.5 | 98.6 | 2.16× faster |
| operator.right shift | 3 elements | 257.0 | 119.1 | 2.16× faster |
| tan | 1,024 elements | 4,366.5 | 2,023.5 | 2.16× faster |
| equal | 3 elements | 235.0 | 108.9 | 2.16× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,143.5 | 1,920.0 | 2.16× faster |
| Output reuse: greater equal | 8 × 3, float64 | 411.7 | 190.7 | 2.16× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,729.0 | 1,263.5 | 2.16× faster |
| logical not | 3 elements | 215.6 | 99.8 | 2.16× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,455.9 | 672.7 | 2.16× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,314.0 | 607.0 | 2.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,971.0 | 910.0 | 2.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,971.0 | 910.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,627.5 | 1,213.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,628.0 | 1,213.0 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,628.0 | 1,213.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,628.0 | 1,213.0 | 2.17× faster |
| concatenate | 3 elements | 390.9 | 180.4 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,285.0 | 1,516.0 | 2.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,628.5 | 1,213.0 | 2.17× faster |
| Output reuse: copysign | 8 × 3, float64 | 391.6 | 180.7 | 2.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,971.0 | 909.0 | 2.17× faster |
| sign | 3 elements | 216.8 | 99.9 | 2.17× faster |
| copysign | 1,024 elements | 690.4 | 317.5 | 2.17× faster |
| Output reuse: minimum | 8 × 3, float64 | 436.7 | 200.8 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,229.0 | 5,608.5 | 2.18× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,130.0 | 5,560.0 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,128.0 | 5,559.0 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,538.0 | 1,617.5 | 2.19× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,650.0 | 2,123.0 | 2.19× faster |
| frombuffer | 1,024 elements | 222.7 | 101.6 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,436.0 | 1,566.5 | 2.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,223.0 | 1,011.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,223.0 | 1,011.0 | 2.20× faster |
| Arguments: full like shape | 512 × 3, float64 | 994.1 | 451.9 | 2.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,223.0 | 1,010.5 | 2.20× faster |
| interp.periodic | 1,024 elements | 21,822.4 | 9,919.5 | 2.20× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,336.0 | 1,516.0 | 2.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,224.0 | 1,010.5 | 2.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,223.0 | 1,010.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,223.0 | 1,010.0 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,223.5 | 1,010.0 | 2.20× faster |
| bool | scalar 1,024 | 161.8 | 73.4 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,346.0 | 1,971.0 | 2.20× faster |
| operator.left shift | 1,024 elements | 506.4 | 229.1 | 2.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,245.0 | 1,920.0 | 2.21× faster |
| Arguments: ones like shape | 512 × 3, float64 | 999.1 | 451.8 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,966.0 | 4,953.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,133.0 | 1,415.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,133.0 | 1,415.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,133.0 | 1,415.0 | 2.21× faster |
| operator.left shift | 3 elements | 267.9 | 120.8 | 2.22× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,962.0 | 1,335.4 | 2.22× faster |
| integer operator.bitwise and | 3 elements, int64 | 259.1 | 116.8 | 2.22× faster |
| integer absolute | 3 elements, int64 | 209.7 | 94.5 | 2.22× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,021.0 | 910.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,021.0 | 910.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,021.0 | 910.0 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,021.0 | 910.0 | 2.22× faster |
| reshape | 1,024 elements | 488.9 | 220.1 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,021.5 | 910.0 | 2.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,022.0 | 910.0 | 2.22× faster |
| integer operator.bitwise or | 3 elements, int64 | 258.9 | 116.5 | 2.22× faster |
| isscalar | 3 elements | 510.0 | 229.1 | 2.23× faster |
| isinf | 3 elements | 241.2 | 108.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,157.5 | 4,548.0 | 2.23× faster |
| Output reuse: isinf | 8 × 3, float64 | 336.4 | 150.6 | 2.23× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,523.0 | 5,155.0 | 2.24× faster |
| integer abs | 3 elements, int64 | 210.8 | 94.3 | 2.24× faster |
| integer positive | 1,024 elements, int64 | 416.8 | 186.4 | 2.24× faster |
| operator.xor | 3 elements | 257.9 | 115.3 | 2.24× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,079.4 | 482.0 | 2.24× faster |
| sqrt | 3 elements | 208.5 | 93.1 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,662.5 | 4,750.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,728.5 | 1,213.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,728.5 | 1,213.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,820.0 | 809.0 | 2.25× faster |
| Output reuse: log10 | 8 × 3, float64 | 451.8 | 200.8 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,819.0 | 808.0 | 2.25× faster |
| integer negative | 3 elements, int64 | 215.1 | 95.5 | 2.25× faster |
| Output reuse: left shift | 512 × 3, int64 | 702.8 | 311.3 | 2.26× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,537.0 | 1,566.5 | 2.26× faster |
| integer absolute | 1,024 elements, int64 | 417.7 | 184.3 | 2.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,436.0 | 1,516.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,436.0 | 1,516.0 | 2.27× faster |
| integer operator.remainder | 3 elements, int64 | 256.2 | 112.9 | 2.27× faster |
| vstack | 1,024 elements | 1,572.6 | 692.9 | 2.27× faster |
| Arguments: tobytes order | 512 × 3, float64 | 843.5 | 371.5 | 2.27× faster |
| greater equal | 3 elements | 245.2 | 107.9 | 2.27× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,527.0 | 1,112.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,527.0 | 1,112.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,527.0 | 1,111.5 | 2.27× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 17,083.0 | 7,480.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,396.5 | 1,921.0 | 2.29× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,265.2 | 552.3 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 5,562.7 | 2,424.9 | 2.29× faster |
| Output reuse: round | 8 × 3, float64 | 783.2 | 341.4 | 2.29× faster |
| integer operator.less | 3 elements, int64 | 256.5 | 111.6 | 2.30× faster |
| integer operator.invert | 3 elements, int64 | 227.8 | 99.1 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,324.0 | 1,011.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,324.5 | 1,011.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,325.0 | 1,011.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,325.0 | 1,011.0 | 2.30× faster |
| Output reuse: hypot | 8 × 3, float64 | 461.9 | 200.8 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,325.0 | 1,010.5 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,325.0 | 1,010.5 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,324.0 | 1,010.0 | 2.30× faster |
| 2D vector absolute value | pre-existing rows | 212.4 | 92.3 | 2.30× faster |
| arange | 3 elements | 255.2 | 110.8 | 2.30× faster |
| integer operator.equal | 3 elements, int64 | 254.1 | 110.3 | 2.30× faster |
| Output reuse: invert | 512 × 3, int64 | 602.4 | 261.1 | 2.31× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,032.0 | 1,314.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,032.0 | 1,314.0 | 2.31× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,032.0 | 1,314.0 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,032.0 | 1,314.0 | 2.31× faster |
| integer operator.greater equal | 3 elements, int64 | 257.6 | 111.5 | 2.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,739.0 | 1,617.0 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,870.0 | 808.5 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,764.0 | 4,649.0 | 2.32× faster |
| integer operator.not equal | 3 elements, int64 | 258.4 | 111.6 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,894.0 | 3,840.5 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,894.0 | 3,840.0 | 2.32× faster |
| 3D vector absolute value | pre-existing rows | 214.9 | 92.7 | 2.32× faster |
| integer operator.greater | 3 elements, int64 | 258.0 | 111.2 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,638.0 | 1,567.0 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,993.0 | 1,718.0 | 2.32× faster |
| diag | 32 elements | 945.1 | 406.0 | 2.33× faster |
| unravel index | 3 elements | 497.4 | 213.5 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,713.5 | 4,598.5 | 2.33× faster |
| negative | 3 elements | 217.2 | 93.2 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,122.0 | 910.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,122.0 | 910.0 | 2.33× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,538.0 | 1,517.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,830.0 | 1,213.0 | 2.33× faster |
| integer operator.positive | 3 elements, int64 | 228.0 | 97.7 | 2.33× faster |
| abs | 3 elements | 217.2 | 92.8 | 2.34× faster |
| integer operator.positive | 1,024 elements, int64 | 431.6 | 184.0 | 2.35× faster |
| absolute | 3 elements | 217.5 | 92.7 | 2.35× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,917.0 | 4,650.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,375.0 | 1,011.0 | 2.35× faster |
| integer operator.invert | 1,024 elements, int64 | 420.4 | 178.8 | 2.35× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,021.0 | 859.0 | 2.35× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,021.0 | 859.0 | 2.35× faster |
| Output reuse: subtract | 8 × 3, float64 | 401.7 | 170.7 | 2.35× faster |
| Output reuse: greater | 8 × 3, float64 | 401.7 | 170.7 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,044.0 | 1,718.0 | 2.35× faster |
| log | 1,024 elements | 3,414.6 | 1,450.0 | 2.35× faster |
| result type | 1,024 elements | 159.9 | 67.9 | 2.35× faster |
| 2D vector unary plus | pre-existing rows | 231.1 | 98.1 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,335.0 | 1,415.0 | 2.36× faster |
| invert | 1,024 elements | 426.1 | 180.7 | 2.36× faster |
| integer operator.negative | 3 elements, int64 | 228.5 | 96.9 | 2.36× faster |
| bitwise invert | 1,024 elements | 424.2 | 179.8 | 2.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,963.0 | 2,527.0 | 2.36× faster |
| integer operator.less equal | 3 elements, int64 | 259.7 | 110.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,591.0 | 3,638.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,627.5 | 1,112.0 | 2.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,628.0 | 1,112.0 | 2.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,628.0 | 1,112.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,628.0 | 1,112.0 | 2.36× faster |
| result type | 3 elements | 160.5 | 67.9 | 2.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,628.0 | 1,111.0 | 2.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,628.0 | 1,111.0 | 2.37× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,017.5 | 4,650.0 | 2.37× faster |
| Output reuse: right shift | 8 × 3, int64 | 451.9 | 190.7 | 2.37× faster |
| divmod | 1,024 elements | 4,765.5 | 2,009.8 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,309.0 | 4,346.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,920.0 | 809.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,920.0 | 809.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,920.0 | 809.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,920.0 | 809.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,920.0 | 809.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,920.0 | 809.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,920.5 | 809.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,920.5 | 809.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,921.0 | 809.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,921.0 | 809.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,921.0 | 809.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,921.0 | 809.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,920.0 | 808.5 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,920.5 | 808.5 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,921.0 | 808.5 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,920.0 | 808.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,920.0 | 808.0 | 2.38× faster |
| integer abs | 1,024 elements, int64 | 421.7 | 177.4 | 2.38× faster |
| ceil | 3 elements | 214.9 | 90.4 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,921.0 | 808.0 | 2.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,133.0 | 1,314.0 | 2.38× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,266.0 | 2,628.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,133.0 | 1,314.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,133.5 | 1,314.0 | 2.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,266.5 | 2,627.5 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,133.0 | 1,313.5 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,572.5 | 4,851.0 | 2.39× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,740.0 | 1,567.0 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,346.0 | 1,819.0 | 2.39× faster |
| floor | 3 elements | 215.6 | 90.2 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,117.0 | 4,649.0 | 2.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,559.0 | 2,324.0 | 2.39× faster |
| Output reuse: power | 512 × 3, float64 | 9,920.4 | 4,136.9 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,426.0 | 1,011.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,638.0 | 1,516.0 | 2.40× faster |
| repeat | 1,024 elements | 1,770.1 | 737.6 | 2.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,779.0 | 6,975.0 | 2.41× faster |
| bitwise not | 1,024 elements | 434.9 | 180.6 | 2.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,678.0 | 1,112.0 | 2.41× faster |
| 3D vector unary plus | pre-existing rows | 236.3 | 98.0 | 2.41× faster |
| integer operator.absolute | 3 elements, int64 | 229.6 | 95.1 | 2.41× faster |
| transpose | 1 × 3 | 280.4 | 116.1 | 2.42× faster |
| Arguments: take wrap | 8 × 3, float64 | 728.0 | 301.2 | 2.42× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,324.0 | 960.5 | 2.42× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,101.7 | 454.9 | 2.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,183.5 | 1,314.0 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,551.5 | 3,942.0 | 2.42× faster |
| integer operator.absolute | 1,024 elements, int64 | 444.7 | 183.5 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,521.5 | 4,750.0 | 2.43× faster |
| searchsorted | 1,024 elements | 9,196.7 | 3,787.9 | 2.43× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,436.5 | 1,415.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,971.0 | 809.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,971.0 | 809.0 | 2.44× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,409.8 | 989.0 | 2.44× faster |
| round.decimals | 3 elements | 1,506.3 | 617.9 | 2.44× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,942.0 | 1,617.0 | 2.44× faster |
| Array method: max | 3 elements | 346.0 | 141.8 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,223.0 | 910.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,223.0 | 910.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,224.0 | 910.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,224.0 | 910.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,224.0 | 910.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,224.0 | 910.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,224.0 | 910.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,224.0 | 910.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,224.0 | 910.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,224.0 | 910.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,224.0 | 910.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,224.0 | 910.0 | 2.44× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,447.0 | 1,819.0 | 2.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,335.0 | 1,364.0 | 2.45× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,224.0 | 909.5 | 2.45× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,224.0 | 909.0 | 2.45× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,594.7 | 1,466.0 | 2.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,569.0 | 2,678.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,729.0 | 1,112.0 | 2.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,729.0 | 1,112.0 | 2.45× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,915.0 | 4,447.0 | 2.45× faster |
| nonzero | 3 elements | 414.5 | 168.8 | 2.46× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,056.5 | 4,093.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,234.0 | 1,314.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,234.0 | 1,314.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,234.0 | 1,314.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,234.0 | 1,314.0 | 2.46× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,631.7 | 662.7 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,740.0 | 1,516.5 | 2.47× faster |
| hypot | 1,024 elements | 3,945.7 | 1,599.7 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,245.0 | 1,718.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,006.0 | 4,043.0 | 2.47× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,133.5 | 1,263.0 | 2.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,639.0 | 1,466.0 | 2.48× faster |
| Arguments: reshape copy | 8 × 3, float64 | 722.9 | 291.1 | 2.48× faster |
| operator.right shift | 1,024 elements | 561.6 | 225.4 | 2.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,021.0 | 809.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,021.0 | 809.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,021.0 | 809.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,021.0 | 809.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,021.0 | 809.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,021.0 | 809.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,021.0 | 809.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,021.5 | 809.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,022.0 | 809.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,022.0 | 809.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,022.0 | 809.0 | 2.50× faster |
| Output reuse: left shift | 8 × 3, int64 | 451.9 | 180.8 | 2.50× faster |
| Output reuse: equal | 8 × 3, float64 | 401.7 | 160.7 | 2.50× faster |
| Output reuse: less equal | 8 × 3, float64 | 401.7 | 160.7 | 2.50× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,204.9 | 482.0 | 2.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,223.8 | 889.5 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,559.0 | 2,223.5 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,033.0 | 1,213.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,021.0 | 808.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,021.0 | 808.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,021.0 | 808.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,021.0 | 808.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,021.0 | 808.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,021.5 | 808.0 | 2.50× faster |
| diag | 3 elements | 752.2 | 300.0 | 2.51× faster |
| reshape | 3 elements | 502.4 | 200.0 | 2.51× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,146.5 | 3,638.0 | 2.51× faster |
| Array method: min | 3 elements | 354.8 | 140.9 | 2.52× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 682.8 | 271.1 | 2.52× faster |
| eye | 2 × 2 | 690.9 | 274.3 | 2.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,724.0 | 4,649.0 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,346.0 | 1,718.0 | 2.53× faster |
| Output reuse: not equal | 8 × 3, float64 | 406.6 | 160.7 | 2.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,335.5 | 1,314.0 | 2.54× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,336.0 | 1,314.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,083.0 | 1,213.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,830.0 | 1,112.0 | 2.54× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,660.0 | 2,224.0 | 2.54× faster |
| sort | 3 elements, non-monotonic | 488.4 | 191.9 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,735.0 | 5,003.0 | 2.55× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,213.6 | 869.3 | 2.55× faster |
| 3D vector negation | pre-existing rows | 234.7 | 92.1 | 2.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,569.5 | 2,577.5 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,324.0 | 910.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,324.0 | 910.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,324.0 | 910.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,324.0 | 910.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,324.0 | 910.0 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,324.0 | 910.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,324.5 | 910.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,324.5 | 910.0 | 2.55× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,324.5 | 910.0 | 2.55× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,324.5 | 910.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,325.0 | 910.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,325.0 | 910.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,325.0 | 910.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,325.0 | 910.0 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,325.0 | 910.0 | 2.55× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,650.0 | 1,820.0 | 2.55× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,324.0 | 909.5 | 2.56× faster |
| Output reuse: add | 8 × 3, float64 | 461.9 | 180.7 | 2.56× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,325.0 | 909.5 | 2.56× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,325.0 | 909.0 | 2.56× faster |
| around.decimals | 3 elements | 1,552.6 | 606.9 | 2.56× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,558.0 | 4,126.8 | 2.56× faster |
| Array method: any | 3 elements | 695.9 | 272.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,468.0 | 2,527.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,072.0 | 809.0 | 2.56× faster |
| arccos | 1,024 elements | 4,338.0 | 1,693.6 | 2.56× faster |
| unravel index | 1,024 elements | 1,805.8 | 704.9 | 2.56× faster |
| Output reuse: less | 8 × 3, float64 | 411.7 | 160.7 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,072.0 | 808.0 | 2.56× faster |
| 2D vector negation | pre-existing rows | 234.9 | 91.6 | 2.56× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,159.7 | 451.8 | 2.57× faster |
| log2 | 1,024 elements | 3,589.9 | 1,397.8 | 2.57× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,664.9 | 1,425.8 | 2.57× faster |
| array equal | 1,024 elements | 1,054.1 | 410.0 | 2.57× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,728.5 | 1,061.0 | 2.57× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,091.7 | 424.5 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,290.5 | 5,155.0 | 2.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,862.0 | 2,273.5 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,133.0 | 1,213.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,133.0 | 1,213.0 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,134.0 | 1,213.0 | 2.58× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,481.4 | 2,505.2 | 2.59× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,224.0 | 859.0 | 2.59× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,224.0 | 859.0 | 2.59× faster |
| Output reuse: log | 512 × 3, float64 | 5,331.7 | 2,058.4 | 2.59× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,331.7 | 2,058.4 | 2.59× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,537.0 | 1,364.5 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,538.0 | 1,364.0 | 2.59× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 481.9 | 185.7 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,017.0 | 4,245.0 | 2.60× faster |
| bool | scalar 3 | 191.9 | 73.9 | 2.60× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,461.0 | 562.3 | 2.60× faster |
| column stack | 3 elements | 1,120.4 | 431.1 | 2.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,628.0 | 1,010.5 | 2.60× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,263.5 | 485.2 | 2.60× faster |
| Output reuse: clip | 8 × 3, float64 | 1,335.5 | 512.1 | 2.61× faster |
| Arguments: index tuple | 512 × 3, float64 | 943.9 | 361.4 | 2.61× faster |
| int64 | scalar 3 | 188.9 | 72.3 | 2.61× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,437.0 | 1,314.0 | 2.62× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,437.0 | 1,314.0 | 2.62× faster |
| eye | 32 × 32 | 900.4 | 343.2 | 2.62× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,122.5 | 809.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,612.0 | 4,043.0 | 2.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,184.0 | 1,213.0 | 2.62× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,122.0 | 808.0 | 2.63× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,365.3 | 899.6 | 2.63× faster |
| Array method: prod | 3 elements | 432.4 | 164.4 | 2.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,862.0 | 2,224.0 | 2.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,931.0 | 1,112.0 | 2.64× faster |
| shape | 1,024 elements | 185.4 | 70.3 | 2.64× faster |
| array equiv | 1,024 elements | 1,282.7 | 485.9 | 2.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,671.0 | 2,526.5 | 2.64× faster |
| cos | 1,024 elements | 4,218.9 | 1,597.8 | 2.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,739.5 | 1,415.0 | 2.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,418.0 | 2,426.0 | 2.65× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,455.0 | 5,458.0 | 2.65× faster |
| vstack | 3 elements | 1,243.0 | 469.3 | 2.65× faster |
| Arguments: index range | 8 × 3, float64 | 1,305.3 | 492.0 | 2.65× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,166.0 | 2,324.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,381.0 | 4,649.0 | 2.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,426.0 | 910.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,234.0 | 1,213.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,234.0 | 1,213.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,234.0 | 1,213.0 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,234.5 | 1,213.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,319.5 | 4,244.5 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,234.0 | 1,212.5 | 2.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,660.0 | 2,122.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,234.0 | 1,212.0 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,109.7 | 6,406.1 | 2.67× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,758.8 | 657.0 | 2.68× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 296.1 | 110.6 | 2.68× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,790.0 | 1,415.0 | 2.68× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 753.1 | 281.1 | 2.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,981.5 | 1,112.0 | 2.68× faster |
| arctan2 | 1,024 elements | 7,984.2 | 2,976.2 | 2.68× faster |
| Arguments: index tuple | 8 × 3, float64 | 943.8 | 351.4 | 2.69× faster |
| sin out | 512 elements | 1,971.0 | 732.8 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,537.0 | 1,314.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,538.0 | 1,314.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,538.0 | 1,314.0 | 2.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,538.0 | 1,314.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,729.0 | 1,011.0 | 2.70× faster |
| transpose | 16 × 64 | 315.0 | 116.6 | 2.70× faster |
| Output reuse: multiply | 8 × 3, float64 | 461.8 | 170.7 | 2.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,014.0 | 2,223.0 | 2.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,285.0 | 1,213.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,920.0 | 708.0 | 2.71× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,672.9 | 616.6 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,920.0 | 707.5 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,841.0 | 1,415.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,920.0 | 707.0 | 2.72× faster |
| intp | scalar 3 | 192.4 | 70.8 | 2.72× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,540.8 | 2,771.2 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,508.0 | 2,022.0 | 2.72× faster |
| shape | 3 elements | 164.3 | 60.3 | 2.72× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,032.0 | 1,112.0 | 2.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,032.0 | 1,112.0 | 2.73× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,032.0 | 1,112.0 | 2.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,620.0 | 2,426.0 | 2.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,588.0 | 1,314.0 | 2.73× faster |
| squeeze | 1 × 3 | 213.5 | 77.9 | 2.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,447.0 | 1,618.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,779.0 | 1,011.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,224.0 | 809.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,224.0 | 809.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,224.0 | 809.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,224.0 | 809.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,224.0 | 809.0 | 2.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,223.5 | 808.5 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,223.5 | 808.5 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,224.0 | 808.5 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,224.0 | 808.0 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,266.5 | 2,274.0 | 2.76× faster |
| Arguments: ones like shape | 8 × 3, float64 | 778.2 | 281.2 | 2.77× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,147.2 | 414.4 | 2.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,638.0 | 1,314.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,638.0 | 1,314.0 | 2.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,082.5 | 1,112.0 | 2.77× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,054.1 | 1,819.5 | 2.78× faster |
| Output reuse: positive | 512 × 3, float64 | 753.1 | 271.1 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,527.0 | 909.0 | 2.78× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,193.5 | 788.4 | 2.78× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,711.1 | 974.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,971.0 | 707.5 | 2.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,942.0 | 1,415.0 | 2.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,309.7 | 828.8 | 2.79× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 532.2 | 190.8 | 2.79× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,079.4 | 386.6 | 2.79× faster |
| divmod | 3 elements | 547.6 | 196.1 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,830.0 | 1,011.0 | 2.80× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,831.0 | 1,011.0 | 2.80× faster |
| Output reuse: argmax | 8 × 3, float64 | 702.9 | 251.0 | 2.80× faster |
| Arguments: unique equal nan | 512 elements | 6,556.7 | 2,339.5 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,885.2 | 672.2 | 2.80× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,689.0 | 1,314.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,200.0 | 5,053.0 | 2.81× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,274.0 | 809.0 | 2.81× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,274.0 | 809.0 | 2.81× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 364.3 | 129.6 | 2.81× faster |
| sinh | 1,024 elements | 6,210.2 | 2,209.2 | 2.81× faster |
| Arguments: interp period | 512 elements | 9,117.2 | 3,243.2 | 2.81× faster |
| sin | 1,024 elements | 3,965.5 | 1,408.8 | 2.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,841.0 | 1,364.5 | 2.81× faster |
| normalize | 1,024 elements | 1,689.3 | 600.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,133.0 | 1,112.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,133.0 | 1,112.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,133.5 | 1,112.0 | 2.82× faster |
| Arguments: take clip | 8 × 3, float64 | 738.0 | 261.1 | 2.83× faster |
| arange | 1,024 elements | 555.5 | 195.5 | 2.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,739.0 | 1,314.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,740.0 | 1,314.0 | 2.85× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,740.0 | 1,314.0 | 2.85× faster |
| count nonzero | 3 elements | 191.9 | 67.3 | 2.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,064.0 | 2,122.5 | 2.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,184.0 | 1,112.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,346.0 | 1,516.0 | 2.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,346.0 | 1,516.0 | 2.87× faster |
| full | 1,024 elements | 696.4 | 242.7 | 2.87× faster |
| stack | 1,024 elements | 1,674.4 | 583.4 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,324.0 | 809.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,324.0 | 809.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,324.5 | 809.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,324.5 | 809.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,324.5 | 809.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,324.5 | 809.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,324.5 | 809.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,325.0 | 809.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,325.0 | 809.0 | 2.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,325.0 | 809.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,325.0 | 809.0 | 2.87× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,325.0 | 809.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,325.0 | 808.5 | 2.88× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,325.0 | 808.5 | 2.88× faster |
| int64 | scalar 1,024 | 208.0 | 72.3 | 2.88× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,325.0 | 808.0 | 2.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,114.5 | 2,122.0 | 2.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,953.0 | 1,718.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,442.0 | 4,649.5 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,862.0 | 2,021.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,644.5 | 4,700.5 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,261.5 | 5,256.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,234.5 | 1,112.0 | 2.91× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,235.0 | 1,112.0 | 2.91× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,852.5 | 1,668.0 | 2.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,538.0 | 1,213.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,537.0 | 1,212.5 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,537.0 | 1,212.5 | 2.92× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,890.2 | 646.9 | 2.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,840.0 | 1,314.0 | 2.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,840.0 | 1,314.0 | 2.92× faster |
| trace | 32 × 32 | 753.2 | 256.8 | 2.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,447.0 | 1,516.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,375.0 | 809.0 | 2.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,569.5 | 2,223.0 | 2.96× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,067.0 | 3,739.5 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,261.5 | 5,155.0 | 2.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,710.5 | 1,920.0 | 2.97× faster |
| Output reuse: sin | 512 × 3, float64 | 5,914.1 | 1,988.1 | 2.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,426.0 | 809.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,335.0 | 1,112.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,276.5 | 2,426.0 | 3.00× faster |
| Output reuse: right shift | 512 × 3, int64 | 813.3 | 271.1 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,245.0 | 1,415.0 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,942.0 | 1,314.0 | 3.00× faster |
| where(condition): 2d | 512 × 2 | 4,215.0 | 1,405.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,336.0 | 1,112.0 | 3.00× faster |
| ones | 1,024 elements | 729.7 | 242.8 | 3.01× faster |
| Array protocol: iter | 3 int64 elements | 430.3 | 143.0 | 3.01× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 999.1 | 331.3 | 3.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,287.8 | 3,077.6 | 3.02× faster |
| array equal | 3 elements | 823.5 | 272.3 | 3.02× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,837.5 | 607.5 | 3.02× faster |
| trace | 1 × 3 | 751.2 | 248.2 | 3.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,840.0 | 1,263.0 | 3.04× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,688.5 | 1,213.0 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,846.5 | 4,549.0 | 3.04× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,537.0 | 1,162.0 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,537.0 | 1,162.0 | 3.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,386.0 | 1,111.5 | 3.05× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,178.9 | 712.9 | 3.06× faster |
| frombuffer.offset | 1,024 elements | 404.7 | 132.2 | 3.06× faster |
| Array method: sum | 1,024 elements | 502.0 | 163.9 | 3.06× faster |
| outer | 1,024 elements | 6,313.2 | 2,059.0 | 3.07× faster |
| stack | 3 elements | 1,257.8 | 408.2 | 3.08× faster |
| linspace: retstep=True | 512 samples | 2,678.6 | 869.2 | 3.08× faster |
| positive | 1,024 elements | 583.9 | 189.4 | 3.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,740.0 | 1,213.0 | 3.08× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,183.3 | 707.5 | 3.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.0 | 1,112.0 | 3.09× faster |
| fliplr | 1,024 elements | 277.9 | 89.9 | 3.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,133.0 | 1,011.0 | 3.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,377.5 | 2,375.0 | 3.11× faster |
| full like | 1,024 elements | 814.0 | 261.8 | 3.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,830.0 | 910.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,831.0 | 910.0 | 3.11× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,112.6 | 677.3 | 3.12× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,942.0 | 1,263.5 | 3.12× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,986.3 | 1,275.2 | 3.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,527.0 | 808.0 | 3.13× faster |
| Output reuse: std | 512 × 3, float64 | 14,659.8 | 4,684.1 | 3.13× faster |
| matmul | 3 elements | 433.5 | 138.4 | 3.13× faster |
| broadcast arrays | 1,024 elements | 865.7 | 276.3 | 3.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,750.0 | 1,516.0 | 3.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,750.0 | 1,516.0 | 3.13× faster |
| array equiv | 3 elements | 1,040.6 | 331.6 | 3.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,223.5 | 708.0 | 3.14× faster |
| fliplr | 3 elements | 280.9 | 89.4 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,447.0 | 1,415.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,447.0 | 1,415.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,183.5 | 1,011.0 | 3.15× faster |
| linspace: dtype=float64 | 512 samples | 2,875.7 | 909.7 | 3.16× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,743.6 | 550.9 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,841.0 | 1,213.0 | 3.17× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,019.2 | 321.3 | 3.17× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,669.8 | 4,623.9 | 3.17× faster |
| random.randint | 1,024 elements | 8,757.5 | 2,754.3 | 3.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,537.0 | 1,112.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,537.5 | 1,112.0 | 3.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,538.0 | 1,112.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,538.0 | 1,112.0 | 3.18× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,577.0 | 808.5 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,771.0 | 2,122.5 | 3.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,043.0 | 1,263.5 | 3.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,844.7 | 576.1 | 3.20× faster |
| nanmin | 1,024 elements, finite/NaN | 1,679.2 | 523.5 | 3.21× faster |
| Arguments: full like shape | 8 × 3, float64 | 773.2 | 241.0 | 3.21× faster |
| Arguments: std correction | 512 × 3, float64 | 14,795.2 | 4,608.7 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,670.5 | 2,072.5 | 3.22× faster |
| Output reuse: sum | 512 × 3, float64 | 4,784.5 | 1,486.1 | 3.22× faster |
| broadcast arrays | 3 elements | 893.3 | 277.3 | 3.22× faster |
| Output reuse: stack | 8 × 3, float64 | 1,636.7 | 507.0 | 3.23× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,588.5 | 1,111.0 | 3.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,245.0 | 1,314.0 | 3.23× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,245.0 | 1,313.0 | 3.23× faster |
| Array protocol: repr | 1,024 int64 elements | 17,003.4 | 5,248.8 | 3.24× faster |
| nanmax | 1,024 elements, finite/NaN | 1,702.8 | 524.5 | 3.25× faster |
| flatnonzero | 3 elements | 633.1 | 194.9 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,598.5 | 1,415.0 | 3.25× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,102.4 | 646.9 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,410.0 | 3,184.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,639.0 | 1,112.0 | 3.27× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 482.1 | 147.3 | 3.27× faster |
| all | 1,024 elements | 1,255.5 | 383.6 | 3.27× faster |
| Array method: any | 1,024 elements | 850.7 | 259.9 | 3.27× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,325.0 | 708.0 | 3.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,486.5 | 1,061.0 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,830.5 | 859.0 | 3.30× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,661.0 | 1,718.0 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,346.0 | 1,313.5 | 3.31× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 498.5 | 150.5 | 3.31× faster |
| random.rand | 3 elements | 439.9 | 132.7 | 3.31× faster |
| integer mod | 1,024 elements, int64 | 1,521.0 | 458.4 | 3.32× faster |
| cumprod | 1,024 elements | 3,733.5 | 1,125.0 | 3.32× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,631.1 | 2,299.3 | 3.32× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,410.0 | 3,133.0 | 3.32× faster |
| ix  | 1,024 elements | 1,620.9 | 487.5 | 3.32× faster |
| Arguments: searchsorted right | 512 elements | 702.8 | 210.9 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,043.0 | 1,213.0 | 3.33× faster |
| ix  | 3 elements | 1,593.8 | 477.9 | 3.34× faster |
| 2D vector addition | indexed row, tuple as left operand | 496.4 | 148.6 | 3.34× faster |
| Array method: prod | 1,024 elements | 1,445.5 | 431.4 | 3.35× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 498.7 | 148.4 | 3.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,739.0 | 1,112.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,739.0 | 1,112.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,739.0 | 1,112.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,739.0 | 1,112.0 | 3.36× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 499.6 | 148.5 | 3.36× faster |
| argmax | 1,024 elements | 1,031.5 | 306.0 | 3.37× faster |
| moveaxis | 1 × 3 | 1,960.0 | 581.3 | 3.37× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,875.7 | 4,403.0 | 3.38× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 374.4 | 110.8 | 3.38× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,577.0 | 4,902.5 | 3.38× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 508.5 | 149.9 | 3.39× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,436.0 | 1,011.0 | 3.40× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,083.5 | 612.5 | 3.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,436.5 | 1,010.0 | 3.40× faster |
| integer remainder | 1,024 elements, int64 | 1,529.3 | 449.3 | 3.40× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 501.4 | 146.8 | 3.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,144.0 | 1,213.0 | 3.42× faster |
| Array method: sum | 3 elements | 346.1 | 101.3 | 3.42× faster |
| 3D vector addition | indexed row, tuple as left operand | 512.7 | 150.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,569.5 | 1,920.5 | 3.42× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 505.5 | 147.7 | 3.42× faster |
| diff | 3 elements | 1,340.5 | 391.4 | 3.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,426.0 | 708.0 | 3.43× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,573.1 | 456.8 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,973.0 | 2,022.0 | 3.45× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,487.0 | 1,011.0 | 3.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,974.0 | 2,022.0 | 3.45× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 511.9 | 148.3 | 3.45× faster |
| diff | 1,024 elements | 1,694.7 | 490.9 | 3.45× faster |
| meshgrid | two 32-element vectors | 6,722.7 | 1,947.0 | 3.45× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,761.0 | 1,668.0 | 3.45× faster |
| isneginf | 1,024 elements | 1,069.2 | 309.0 | 3.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,548.0 | 1,313.0 | 3.46× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,261.5 | 4,396.5 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,378.0 | 2,122.0 | 3.48× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 494.1 | 142.0 | 3.48× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,830.0 | 809.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,537.0 | 1,011.0 | 3.50× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,089.4 | 311.3 | 3.50× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,108.6 | 602.5 | 3.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,830.0 | 808.5 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,660.0 | 1,617.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,537.0 | 1,010.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,831.0 | 808.0 | 3.50× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 517.5 | 147.6 | 3.51× faster |
| linspace: dtype=int64 | 512 samples | 3,477.2 | 990.6 | 3.51× faster |
| squared distance | 1,024 elements | 1,131.8 | 322.4 | 3.51× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 528.8 | 150.6 | 3.51× faster |
| 2D vector addition | indexed row, tuple as right operand | 510.7 | 145.4 | 3.51× faster |
| intp | scalar 1,024 | 217.1 | 61.8 | 3.51× faster |
| 3D vector addition | indexed row, tuple as right operand | 516.3 | 146.9 | 3.51× faster |
| Arguments: fromiter count | 512 Python integers | 7,023.6 | 1,998.1 | 3.52× faster |
| log10 | 1,024 elements | 5,223.9 | 1,483.7 | 3.52× faster |
| identity | 32 × 32 | 1,322.4 | 375.3 | 3.52× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,173.2 | 616.6 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,479.0 | 2,122.0 | 3.52× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,198.9 | 622.6 | 3.53× faster |
| matmul | 1,024 elements | 775.3 | 219.4 | 3.53× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,941.0 | 1,112.0 | 3.54× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 507.9 | 143.3 | 3.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,941.5 | 1,112.0 | 3.54× faster |
| moveaxis | 16 × 64 | 1,943.4 | 545.6 | 3.56× faster |
| 2D vector subtraction | existing row, tuple as left operand | 416.2 | 116.5 | 3.57× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,437.0 | 960.0 | 3.58× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,774.0 | 495.2 | 3.58× faster |
| where | 3 elements | 467.7 | 130.2 | 3.59× faster |
| mod | 1,024 elements | 4,388.2 | 1,220.9 | 3.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,638.0 | 1,011.0 | 3.60× faster |
| integer operator.matmul | 3 elements, int64 | 443.0 | 123.1 | 3.60× faster |
| remainder | 1,024 elements | 4,377.5 | 1,216.3 | 3.60× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 723.0 | 200.8 | 3.60× faster |
| Output reuse: radians | 512 × 3, float64 | 1,465.9 | 406.7 | 3.60× faster |
| Arguments: searchsorted right | 8 elements | 687.8 | 190.8 | 3.60× faster |
| linalg.norm | 1,024 elements | 1,083.4 | 299.5 | 3.62× faster |
| radians | 1,024 elements | 1,079.5 | 298.2 | 3.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,931.0 | 808.5 | 3.63× faster |
| linspace: dtype=bool | 512 samples | 3,153.7 | 869.3 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,042.0 | 1,112.0 | 3.63× faster |
| vecdot | 3 elements | 352.7 | 97.0 | 3.64× faster |
| deg2rad | 1,024 elements | 1,081.8 | 296.6 | 3.65× faster |
| 2D vector addition | existing row, tuple as right operand | 402.9 | 110.3 | 3.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,801.0 | 1,314.0 | 3.65× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,804.0 | 2,678.5 | 3.66× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,336.0 | 909.5 | 3.67× faster |
| broadcast shapes | 1,024 elements | 861.2 | 234.6 | 3.67× faster |
| 2D vector addition | existing row, tuple as left operand | 414.5 | 112.5 | 3.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,739.5 | 1,011.0 | 3.70× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,154.7 | 311.2 | 3.71× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,769.4 | 1,285.3 | 3.71× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,867.6 | 502.0 | 3.72× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,143.5 | 1,112.0 | 3.73× faster |
| frombuffer.offset | 3 elements | 416.3 | 111.6 | 3.73× faster |
| rollaxis | 1 × 3 | 500.9 | 134.2 | 3.73× faster |
| broadcast shapes | 3 elements | 881.8 | 236.2 | 3.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,077.5 | 3,234.0 | 3.73× faster |
| take | 3 elements | 663.2 | 177.4 | 3.74× faster |
| 2D vector subtraction | existing row, tuple as right operand | 413.8 | 110.5 | 3.74× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,032.0 | 809.0 | 3.75× faster |
| nonzero | 1,024 elements | 2,291.6 | 611.0 | 3.75× faster |
| fromiter | 1,024 elements | 13,564.2 | 3,612.5 | 3.75× faster |
| integer divide | 3 elements, int64 | 495.0 | 131.8 | 3.76× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 403.5 | 107.4 | 3.76× faster |
| integer true divide | 3 elements, int64 | 497.1 | 132.1 | 3.76× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,637.4 | 434.7 | 3.77× faster |
| isposinf | 1,024 elements | 1,326.9 | 351.7 | 3.77× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,436.5 | 909.0 | 3.78× faster |
| rollaxis | 16 × 64 | 506.5 | 133.7 | 3.79× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,255.1 | 331.3 | 3.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,639.0 | 960.0 | 3.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,598.5 | 1,213.0 | 3.79× faster |
| ravel multi index | 3 elements | 616.0 | 162.3 | 3.80× faster |
| where | 1,024 elements | 1,051.9 | 276.0 | 3.81× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,244.5 | 1,112.0 | 3.82× faster |
| flatnonzero | 1,024 elements | 2,283.6 | 597.9 | 3.82× faster |
| 3D vector addition | existing row, tuple as left operand | 431.5 | 112.7 | 3.83× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,587.0 | 414.4 | 3.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,649.0 | 1,213.0 | 3.83× faster |
| 3D vector subtraction | existing row, tuple as right operand | 433.9 | 113.1 | 3.84× faster |
| 3D vector subtraction | existing row, tuple as left operand | 435.8 | 113.2 | 3.85× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,295.5 | 1,112.0 | 3.86× faster |
| hstack | 1,024 elements | 1,318.8 | 341.3 | 3.86× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,648.0 | 1,460.9 | 3.87× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,083.9 | 1,827.4 | 3.88× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,285.2 | 331.3 | 3.88× faster |
| Output reuse: argmin | 8 × 3, float64 | 818.4 | 210.8 | 3.88× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,537.0 | 910.0 | 3.89× faster |
| zeros like: dtype=int | 8 elements | 707.5 | 182.0 | 3.89× faster |
| 3D vector addition | existing row, tuple as right operand | 428.8 | 110.2 | 3.89× faster |
| zeros like: dtype=bool | 512 elements | 748.0 | 192.1 | 3.89× faster |
| ones like | 1,024 elements | 949.1 | 243.7 | 3.89× faster |
| full | 3 elements | 450.7 | 115.6 | 3.90× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,501.1 | 384.1 | 3.91× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 410.3 | 104.9 | 3.91× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 434.2 | 110.6 | 3.93× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,389.8 | 353.8 | 3.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 421.7 | 107.2 | 3.93× faster |
| Output reuse: var | 512 × 3, float64 | 14,177.8 | 3,594.6 | 3.94× faster |
| zeros like: dtype=float | 8 elements | 717.7 | 181.9 | 3.95× faster |
| Output reuse: mean | 512 × 3, float64 | 5,929.2 | 1,496.1 | 3.96× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 425.9 | 107.0 | 3.98× faster |
| ptp | 1,024 elements | 1,438.0 | 359.7 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,042.0 | 1,011.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,533.0 | 3,133.0 | 4.00× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 435.9 | 108.9 | 4.00× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,946.0 | 984.0 | 4.01× faster |
| integer operator.true divide | 3 elements, int64 | 521.9 | 129.4 | 4.03× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,920.5 | 475.1 | 4.04× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,941.1 | 973.9 | 4.05× faster |
| unique: return index | 512 elements | 7,717.4 | 1,905.3 | 4.05× faster |
| Array method: all | 3 elements | 592.5 | 145.7 | 4.07× faster |
| broadcast to | 1,024 elements | 1,558.1 | 381.9 | 4.08× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,010.0 | 7,100.8 | 4.09× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,343.4 | 3,509.3 | 4.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,143.0 | 1,011.0 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,144.0 | 1,011.0 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,144.0 | 1,011.0 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,144.0 | 1,010.0 | 4.10× faster |
| identity | 2 × 2 | 1,087.3 | 264.8 | 4.11× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,228.0 | 3,459.1 | 4.11× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,001.4 | 485.2 | 4.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,267.0 | 1,517.0 | 4.13× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,867.6 | 451.9 | 4.13× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,578.6 | 1,104.5 | 4.15× faster |
| zeros like: dtype=bool | 8 elements | 838.9 | 202.2 | 4.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,649.0 | 1,112.0 | 4.18× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,408.0 | 1,054.3 | 4.18× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,105.8 | 1,220.0 | 4.19× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,200.1 | 5,061.8 | 4.19× faster |
| full like | 3 elements | 569.8 | 135.7 | 4.20× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,018.6 | 1,656.7 | 4.24× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,702.0 | 401.6 | 4.24× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,065.6 | 1,194.9 | 4.24× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 418.9 | 98.6 | 4.25× faster |
| Arguments: var correction | 512 × 3, float64 | 14,177.8 | 3,328.6 | 4.26× faster |
| broadcast to | 3 elements | 1,589.2 | 372.8 | 4.26× faster |
| array split | 1,024 elements | 4,250.6 | 994.8 | 4.27× faster |
| bincount | 1,024 elements | 1,218.4 | 283.9 | 4.29× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,681.8 | 391.6 | 4.29× faster |
| Array protocol: iter | 1,024 int64 elements | 21,453.8 | 4,967.0 | 4.32× faster |
| rad2deg | 1,024 elements | 1,082.5 | 250.1 | 4.33× faster |
| degrees | 1,024 elements | 1,083.8 | 250.2 | 4.33× faster |
| cumsum | 1,024 elements | 3,784.4 | 872.7 | 4.34× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,550.7 | 6,812.8 | 4.34× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,900.9 | 667.1 | 4.35× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,108.0 | 2,324.0 | 4.35× faster |
| dot | 1,024 elements | 682.5 | 156.2 | 4.37× faster |
| Output reuse: prod | 512 × 3, float64 | 4,347.7 | 994.0 | 4.37× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,208.0 | 2,325.0 | 4.39× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,066.3 | 242.6 | 4.40× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,841.0 | 2,008.2 | 4.40× faster |
| expand dims | 1,024 elements | 1,168.2 | 265.3 | 4.40× faster |
| array split | 3 elements | 3,673.3 | 831.5 | 4.42× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,476.0 | 331.3 | 4.46× faster |
| operator.matmul | 3 elements | 441.6 | 99.0 | 4.46× faster |
| split | 1,024 elements | 4,744.5 | 1,062.2 | 4.47× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,122.7 | 475.1 | 4.47× faster |
| split | 3 elements | 4,180.3 | 933.0 | 4.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,183.5 | 707.5 | 4.50× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,365.2 | 525.6 | 4.50× faster |
| expand dims | 3 elements | 1,168.2 | 259.3 | 4.51× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,139.9 | 6,014.2 | 4.51× faster |
| clip | 1,024 elements | 1,592.6 | 352.6 | 4.52× faster |
| 2D vector cross product | pre-existing rows | 322.5 | 71.3 | 4.52× faster |
| Arguments: index memoryview | 8 × 3, float64 | 933.8 | 205.8 | 4.54× faster |
| zeros like: dtype=float | 512 elements | 894.5 | 197.1 | 4.54× faster |
| distance | 1,024 elements | 1,613.9 | 355.1 | 4.54× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,021.6 | 444.8 | 4.54× faster |
| linspace: endpoint=False | 512 samples | 2,673.5 | 586.3 | 4.56× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,236.4 | 1,144.7 | 4.57× faster |
| round | 1,024 elements | 853.5 | 186.0 | 4.59× faster |
| interp | 3 elements | 554.1 | 120.7 | 4.59× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,669.1 | 1,014.1 | 4.60× faster |
| vecdot | 1,024 elements | 728.0 | 157.8 | 4.61× faster |
| interp.unordered | 3 elements | 472.1 | 102.1 | 4.62× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,124.1 | 5,604.9 | 4.66× faster |
| squared length | 1,024 elements | 707.8 | 150.9 | 4.69× faster |
| 3D vector dot product | pre-existing rows | 337.9 | 71.9 | 4.70× faster |
| dot | 3 elements | 336.4 | 71.3 | 4.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,216.0 | 1,314.0 | 4.73× faster |
| Array method: mean | 1,024 elements | 1,521.9 | 319.8 | 4.76× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,829.5 | 384.1 | 4.76× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,653.0 | 2,021.0 | 4.78× faster |
| Output reuse: logical xor | 8 × 3, float64 | 863.6 | 180.7 | 4.78× faster |
| 2D vector dot product | pre-existing rows | 339.9 | 71.1 | 4.78× faster |
| array | 1,024 elements | 17,912.5 | 3,717.4 | 4.82× faster |
| operator.matmul | 1,024 elements | 877.3 | 181.9 | 4.82× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,122.0 | 232.5 | 4.83× faster |
| repeat | 3 elements | 613.5 | 127.1 | 4.83× faster |
| meshgrid | two 3-element vectors | 7,433.6 | 1,540.0 | 4.83× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,511.1 | 311.3 | 4.85× faster |
| prod | 1,024 elements | 1,862.5 | 382.9 | 4.86× faster |
| Output reuse: all | 8 × 3, float64 | 1,174.8 | 241.0 | 4.87× faster |
| around | 1,024 elements | 879.9 | 180.5 | 4.87× faster |
| Output reuse: amax | 512 × 3, float64 | 8,534.8 | 1,747.2 | 4.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,469.0 | 1,314.0 | 4.92× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,729.3 | 953.9 | 4.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,537.0 | 708.0 | 5.00× faster |
| zeros like: dtype=int | 512 elements | 1,010.8 | 202.2 | 5.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,355.5 | 271.1 | 5.00× faster |
| argwhere | 1,024 elements | 3,253.6 | 649.8 | 5.01× faster |
| inner | 3 elements | 460.7 | 91.9 | 5.01× faster |
| inner | 1,024 elements | 786.3 | 156.8 | 5.01× faster |
| Output reuse: stack | 512 × 3, float64 | 4,784.5 | 953.9 | 5.02× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,034.2 | 205.8 | 5.03× faster |
| Output reuse: amin | 8 × 3, float64 | 1,265.1 | 251.0 | 5.04× faster |
| interp | 1,024 elements | 3,344.5 | 663.2 | 5.04× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,739.3 | 928.8 | 5.10× faster |
| Output reuse: take | 512 × 3, float64 | 2,068.4 | 401.7 | 5.15× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,656.7 | 321.3 | 5.16× faster |
| amin | 1,024 elements | 981.3 | 188.6 | 5.20× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,671.8 | 321.3 | 5.20× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,814.5 | 2,072.0 | 5.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,873.0 | 1,314.0 | 5.23× faster |
| Output reuse: logical or | 8 × 3, float64 | 893.7 | 170.7 | 5.24× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,631.7 | 311.3 | 5.24× faster |
| Array method: mean | 3 elements | 1,340.9 | 255.4 | 5.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,862.0 | 1,112.0 | 5.27× faster |
| amax | 1,024 elements | 997.3 | 188.5 | 5.29× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,476.5 | 465.0 | 5.33× faster |
| squared length | 3 elements | 365.8 | 67.6 | 5.41× faster |
| std | 1,024 elements | 5,621.8 | 1,036.0 | 5.43× faster |
| 3D vector squared length | pre-existing rows | 370.0 | 68.0 | 5.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,064.0 | 1,112.0 | 5.45× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,987.2 | 547.2 | 5.46× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,938.3 | 1,270.2 | 5.46× faster |
| diagflat | 32 elements | 2,537.3 | 462.7 | 5.48× faster |
| 2D vector squared length | pre-existing rows | 369.0 | 67.2 | 5.49× faster |
| hstack | 3 elements | 877.8 | 159.5 | 5.50× faster |
| Arguments: unique options | 512 elements | 15,312.3 | 2,771.2 | 5.53× faster |
| Output reuse: prod | 8 × 3, float64 | 1,194.8 | 215.9 | 5.53× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,249.7 | 586.3 | 5.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,165.0 | 1,112.0 | 5.54× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,471.5 | 444.7 | 5.56× faster |
| linalg.det | 32 × 32 | 5,693.8 | 1,023.8 | 5.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,216.0 | 1,112.0 | 5.59× faster |
| around | 3 elements | 668.7 | 119.2 | 5.61× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,183.8 | 1,809.3 | 5.63× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,300.3 | 231.0 | 5.63× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,976.8 | 525.6 | 5.66× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,749.4 | 485.2 | 5.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,367.0 | 1,112.0 | 5.73× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,496.1 | 261.1 | 5.73× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,732.1 | 301.2 | 5.75× faster |
| ones | 3 elements | 524.5 | 90.8 | 5.78× faster |
| Output reuse: amin | 512 × 3, float64 | 8,374.1 | 1,445.9 | 5.79× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,331.0 | 2,123.0 | 5.81× faster |
| determinant | 32 × 32 | 5,961.2 | 1,024.2 | 5.82× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,269.7 | 1,758.8 | 5.84× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,595.6 | 441.8 | 5.88× faster |
| ravel multi index | 1,024 elements | 3,700.5 | 629.6 | 5.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,254.6 | 1,738.6 | 5.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,963.0 | 1,010.0 | 5.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,569.0 | 1,112.0 | 5.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,176.0 | 1,213.0 | 5.92× faster |
| Output reuse: isneginf | 8 × 3, float64 | 893.6 | 150.6 | 5.93× faster |
| unique: return index | 8 elements | 2,461.3 | 414.4 | 5.94× faster |
| unique: return index, return counts, return inverse | 512 elements | 15,753.3 | 2,648.3 | 5.95× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,916.3 | 1,496.1 | 5.96× faster |
| linspace: dtype=float64 | 8 samples | 2,921.2 | 485.2 | 6.02× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,088.9 | 1,174.7 | 6.03× faster |
| Array protocol: contains | 1,024 int64 elements | 1,125.6 | 186.2 | 6.05× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,106.9 | 182.0 | 6.08× faster |
| argmax | 3 elements | 757.7 | 124.1 | 6.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,826.0 | 1,920.0 | 6.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,479.0 | 1,212.5 | 6.17× faster |
| isclose | 1,024 elements | 9,616.2 | 1,554.5 | 6.19× faster |
| Output reuse: amax | 8 × 3, float64 | 1,435.9 | 230.9 | 6.22× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,660.0 | 910.0 | 6.22× faster |
| Output reuse: take | 8 × 3, float64 | 1,124.6 | 180.8 | 6.22× faster |
| linspace: dtype=bool | 8 samples | 3,057.7 | 485.2 | 6.30× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,761.0 | 910.0 | 6.33× faster |
| random.uniform | 3 elements | 1,125.7 | 176.5 | 6.38× faster |
| zeros like | 1,024 elements | 866.6 | 135.7 | 6.39× faster |
| argmin | 1,024 elements | 1,019.0 | 159.3 | 6.40× faster |
| argsort | 3 elements, non-monotonic | 800.4 | 125.1 | 6.40× faster |
| zeros like | 3 elements | 573.1 | 89.3 | 6.42× faster |
| sum | 1,024 elements | 1,071.3 | 166.9 | 6.42× faster |
| searchsorted | 3 elements | 629.1 | 98.0 | 6.42× faster |
| diagflat | 3 elements | 2,282.6 | 354.7 | 6.44× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,752.1 | 271.1 | 6.46× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,912.5 | 910.0 | 6.50× faster |
| Output reuse: any | 8 × 3, float64 | 1,375.6 | 210.8 | 6.53× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,245.1 | 190.8 | 6.53× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,245.1 | 190.7 | 6.53× faster |
| linspace: dtype=int64 | 8 samples | 3,305.3 | 505.4 | 6.54× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,729.2 | 414.4 | 6.59× faster |
| ones like | 3 elements | 672.8 | 102.0 | 6.60× faster |
| isneginf | 3 elements | 816.5 | 123.6 | 6.61× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,713.0 | 1,617.0 | 6.63× faster |
| linspace: retstep=True | 8 samples | 2,345.1 | 353.8 | 6.63× faster |
| outer | 3 elements | 1,145.6 | 172.3 | 6.65× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,671.8 | 251.0 | 6.66× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,479.0 | 1,112.0 | 6.73× faster |
| argmin | 3 elements | 704.4 | 104.0 | 6.77× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,676.8 | 246.0 | 6.82× faster |
| tile | 1,024 elements | 2,177.1 | 318.5 | 6.84× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,034.2 | 150.6 | 6.87× faster |
| round | 3 elements | 661.1 | 96.2 | 6.87× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,170.7 | 1,900.3 | 6.93× faster |
| linspace | 1,024 elements | 2,962.2 | 426.7 | 6.94× faster |
| linspace: endpoint=False | 8 samples | 2,274.3 | 323.4 | 7.03× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,862.0 | 809.0 | 7.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,862.0 | 809.0 | 7.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,862.0 | 808.0 | 7.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,378.0 | 1,010.0 | 7.30× faster |
| cumsum | 3 elements | 1,010.9 | 138.2 | 7.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,670.5 | 910.0 | 7.33× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,339.3 | 182.0 | 7.36× faster |
| prod | 3 elements | 930.5 | 124.6 | 7.47× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,802.3 | 241.0 | 7.48× faster |
| ptp | 3 elements | 1,272.2 | 169.8 | 7.49× faster |
| any | 3 elements | 1,254.6 | 166.3 | 7.54× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,133.5 | 414.4 | 7.56× faster |
| allclose | 1,024 elements | 10,931.1 | 1,416.4 | 7.72× faster |
| indices | 2 × 2 | 1,531.9 | 196.5 | 7.80× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,317.0 | 809.0 | 7.81× faster |
| Arguments: interp period | 8 elements | 5,708.2 | 722.9 | 7.90× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,134.6 | 1,536.4 | 7.90× faster |
| interp.unordered | 1,024 elements | 35,101.5 | 4,420.5 | 7.94× faster |
| nansum | 1,024 elements, finite/NaN | 4,122.5 | 516.5 | 7.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,468.5 | 809.0 | 8.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,378.0 | 910.0 | 8.11× faster |
| 2D vector squared distance | pre-existing rows | 584.6 | 72.0 | 8.12× faster |
| isposinf | 3 elements | 1,022.5 | 125.6 | 8.14× faster |
| 3D vector squared distance | pre-existing rows | 588.2 | 71.6 | 8.22× faster |
| fabs | 1,024 elements | 1,819.3 | 218.1 | 8.34× faster |
| cumprod | 3 elements | 943.4 | 113.0 | 8.35× faster |
| roll | 1,024 elements | 4,303.4 | 509.0 | 8.45× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,455.6 | 171.9 | 8.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,522.7 | 3,012.2 | 8.47× faster |
| amax | 3 elements | 885.4 | 104.4 | 8.48× faster |
| interp.periodic | 3 elements | 5,065.6 | 594.8 | 8.52× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,588.4 | 3,002.1 | 8.52× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,660.8 | 311.3 | 8.55× faster |
| amin | 3 elements | 883.7 | 103.1 | 8.57× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,623.7 | 2,981.8 | 8.59× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,862.0 | 3,123.4 | 8.60× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,092.3 | 242.6 | 8.62× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,024.0 | 809.0 | 8.68× faster |
| squared distance | 3 elements | 595.8 | 68.3 | 8.72× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,240.3 | 2,997.0 | 8.76× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,947.9 | 3,022.3 | 8.92× faster |
| clip | 3 elements | 1,271.2 | 142.4 | 8.93× faster |
| Output reuse: any | 512 × 3, float64 | 4,940.1 | 552.3 | 8.94× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,241.0 | 3,017.2 | 9.03× faster |
| Output reuse: mean | 8 × 3, float64 | 2,093.5 | 231.0 | 9.06× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,031.7 | 222.4 | 9.14× faster |
| any | 1,024 elements | 1,300.8 | 142.2 | 9.15× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,463.4 | 3,002.1 | 9.15× faster |
| 3D vector length (norm) | pre-existing rows | 709.1 | 76.8 | 9.23× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,355.2 | 252.7 | 9.32× faster |
| sum | 3 elements | 949.1 | 101.8 | 9.32× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,450.1 | 261.1 | 9.38× faster |
| linalg.norm | 3 elements | 718.0 | 76.4 | 9.40× faster |
| mean | 1,024 elements | 1,825.9 | 193.9 | 9.42× faster |
| cross | 1,024 × 3 | 15,675.6 | 1,642.1 | 9.55× faster |
| 2D vector distance | pre-existing rows | 983.2 | 102.5 | 9.59× faster |
| 2D vector length (norm) | pre-existing rows | 748.1 | 77.0 | 9.72× faster |
| 3D vector distance | pre-existing rows | 991.1 | 102.0 | 9.72× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,817.4 | 185.8 | 9.78× faster |
| distance | 3 elements | 996.3 | 101.0 | 9.86× faster |
| all | 3 elements | 1,080.8 | 108.7 | 9.94× faster |
| unique: return counts | 8 elements | 4,629.5 | 444.8 | 10.41× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,033.9 | 1,538.0 | 10.43× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,798.7 | 1,842.2 | 10.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,177.4 | 748.0 | 10.93× faster |
| Output reuse: var | 8 × 3, float64 | 5,206.2 | 456.9 | 11.39× faster |
| Output reuse: all | 512 × 3, float64 | 5,065.6 | 441.8 | 11.47× faster |
| linalg.det | 3 × 3 | 1,390.9 | 121.2 | 11.48× faster |
| determinant | 3 × 3 | 1,399.7 | 121.0 | 11.57× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,955.0 | 667.1 | 11.92× faster |
| nansum | 3 elements, finite/NaN | 2,223.8 | 186.4 | 11.93× faster |
| mean | 3 elements | 1,664.1 | 139.2 | 11.95× faster |
| linspace | 3 elements | 2,318.9 | 191.5 | 12.11× faster |
| Arguments: unique equal nan | 8 elements | 4,744.3 | 386.6 | 12.27× faster |
| 3D vector normalization | pre-existing rows | 1,130.6 | 91.7 | 12.33× faster |
| random.randint | 3 elements | 2,837.2 | 229.8 | 12.35× faster |
| 2D vector normalization | pre-existing rows | 1,129.1 | 91.3 | 12.37× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,872.8 | 2,233.8 | 12.48× faster |
| Output reuse: std | 8 × 3, float64 | 5,422.0 | 431.8 | 12.56× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,631.6 | 606.5 | 12.58× faster |
| roll | 3 elements | 4,001.9 | 308.5 | 12.97× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,246.4 | 401.6 | 13.06× faster |
| normalize | 3 elements | 1,148.8 | 87.8 | 13.08× faster |
| argwhere | 3 elements | 1,484.3 | 113.1 | 13.12× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,136.3 | 2,193.4 | 13.28× faster |
| tile | 3 elements | 1,905.3 | 142.2 | 13.40× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,726.3 | 2,021.6 | 13.72× faster |
| Arguments: unique options | 8 elements | 8,369.1 | 607.5 | 13.78× faster |
| Arguments: var correction | 8 × 3, float64 | 5,311.6 | 381.6 | 13.92× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,731.3 | 1,981.1 | 14.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,950.6 | 2,183.3 | 14.18× faster |
| Arguments: std correction | 8 × 3, float64 | 5,653.1 | 386.6 | 14.62× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,487.4 | 371.5 | 14.77× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,628.8 | 1,708.2 | 15.00× faster |
| nanmin | 3 elements, finite/NaN | 1,613.3 | 107.5 | 15.01× faster |
| Array protocol: contains | 3 int64 elements | 961.2 | 63.8 | 15.07× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,721.1 | 1,839.6 | 15.07× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,035.6 | 311.3 | 16.18× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,693.2 | 351.4 | 16.20× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,248.8 | 1,900.3 | 16.44× faster |
| nanmax | 3 elements, finite/NaN | 1,570.1 | 94.0 | 16.70× faster |
| unique | 1,024 elements | 7,590.2 | 440.9 | 17.22× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,487.2 | 1,465.7 | 17.39× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,472.9 | 1,455.5 | 18.19× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,623.8 | 1,389.8 | 18.44× faster |
| unique | 3 elements | 4,386.5 | 212.9 | 20.60× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,477.8 | 1,243.3 | 21.30× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,704.0 | 722.9 | 21.72× faster |
| std | 3 elements | 4,917.9 | 222.1 | 22.14× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 18,861.8 | 612.5 | 30.79× faster |
| unique: axis=0, return index | 8 × 2 | 15,136.7 | 475.1 | 31.86× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 20,281.7 | 631.8 | 32.10× faster |
| isclose | 3 elements | 7,637.1 | 231.6 | 32.98× faster |
| unique: axis=0, return counts | 8 × 2 | 17,001.6 | 485.2 | 35.04× faster |
| unique: axis=0, return counts | 512 × 2 | 132,455.1 | 3,760.2 | 35.23× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 184,637.4 | 5,090.8 | 36.27× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 146,110.9 | 4,002.8 | 36.50× faster |
| unique: axis=0, return index | 512 × 2 | 138,823.1 | 3,391.2 | 40.94× faster |
| allclose | 3 elements | 9,550.9 | 153.2 | 62.34× faster |
| 3D vector cross product | pre-existing rows | 10,579.0 | 94.3 | 112.18× faster |
| cross | 3 elements | 10,640.7 | 93.5 | 113.80× faster |
| Array protocol: repr | 3 int64 elements | 12,528.1 | 103.8 | 120.69× faster |
| coplanar | 4 points | 11,824.0 | 45.8 | 258.17× faster |
| coplanar | 1,024 points | 672,152.3 | 939.8 | 715.21× faster |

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
