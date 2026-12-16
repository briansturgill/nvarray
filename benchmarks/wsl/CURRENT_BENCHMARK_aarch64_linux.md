# nvarray full benchmark (aarch64, linux)

**2026-12-16 07:17 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.38× faster** · Average nvarray vs NumPy: **4.00× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: tobytes **NumPy wins** | 1,024 elements | 186.1 | 201.6 | 1.08× slower |
| asarray **NumPy wins** | 1,024 elements | 57.3 | 59.3 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 57.8 | 59.3 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 57.8 | 59.3 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.8 | 59.8 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.6 | 46.9 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 52.6 | 51.9 | 1.01× faster |
| Array method: tolist | 3 elements | 109.5 | 107.2 | 1.02× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,188.5 | 1,140.5 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 76,738.8 | 72,856.6 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 65,667.5 | 61,943.9 | 1.06× faster |
| Array method: tolist | 1,024 elements | 14,357.8 | 13,414.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 152.7 | 142.6 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 152.7 | 142.6 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 152.7 | 142.6 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 152.8 | 142.6 | 1.07× faster |
| Array method: tobytes | 3 elements | 84.9 | 78.5 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 60,892.2 | 55,749.6 | 1.09× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 49,785.4 | 44,296.2 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 909.0 | 807.0 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,041.2 | 918.1 | 1.13× faster |
| Arguments: astype copy | 8 × 3, float64 | 162.9 | 142.6 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 162.9 | 142.6 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 688.5 | 590.0 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 121.6 | 104.2 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 235.0 | 201.3 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 689.0 | 590.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 689.0 | 590.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 163.5 | 139.6 | 1.17× faster |
| Array method: reshape | 1,024 elements | 139.6 | 119.1 | 1.17× faster |
| Array method: transpose | 3 elements | 165.0 | 140.1 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 203.9 | 171.9 | 1.19× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,081.0 | 885.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,110.0 | 908.0 | 1.22× faster |
| zeros | 1,024 elements | 171.9 | 139.2 | 1.23× faster |
| Array method: ravel | 1,024 elements | 99.4 | 79.1 | 1.26× faster |
| bincount | 3 elements | 204.8 | 161.5 | 1.27× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,377.0 | 1,081.0 | 1.27× faster |
| Array method: ravel | 3 elements | 98.3 | 77.0 | 1.28× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 10,867.6 | 8,483.7 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 884.0 | 688.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 909.0 | 707.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,312.0 | 1,010.0 | 1.30× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,312.0 | 1,009.0 | 1.30× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,060.0 | 807.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 707.4 | 538.1 | 1.31× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,005.3 | 8,267.4 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 786.0 | 590.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 786.0 | 590.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,009.0 | 757.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,180.0 | 885.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,211.0 | 908.0 | 1.33× faster |
| in-place power | 3 elements | 815.0 | 611.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 787.0 | 590.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 787.0 | 590.0 | 1.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 787.0 | 590.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,180.0 | 884.5 | 1.33× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,108.5 | 8,326.5 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 786.5 | 589.5 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,180.0 | 884.0 | 1.33× faster |
| Array method: reshape | 3 elements | 139.7 | 104.1 | 1.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 959.0 | 707.0 | 1.36× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 959.0 | 706.5 | 1.36× faster |
| integer greater equal | 1,024 elements, int64 | 346.3 | 254.1 | 1.36× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,081.0 | 787.0 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,111.0 | 808.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,111.0 | 808.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 807.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,110.0 | 807.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,110.5 | 807.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,111.0 | 807.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,111.0 | 807.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,111.0 | 807.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,111.0 | 807.0 | 1.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,064.0 | 1,475.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,376.0 | 983.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,413.5 | 1,009.0 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,378.0 | 5,955.0 | 1.41× faster |
| Output reuse: isfinite | 512 × 3, float64 | 393.6 | 279.0 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 858.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,180.0 | 836.0 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.5 | 858.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,180.0 | 835.5 | 1.41× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 835.5 | 590.0 | 1.42× faster |
| empty | 1,024 elements | 134.2 | 94.3 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,479.0 | 5,956.0 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,009.0 | 707.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,009.0 | 707.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,009.0 | 707.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,009.0 | 707.0 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,009.0 | 707.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,009.0 | 707.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,009.0 | 707.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,009.0 | 706.5 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,009.0 | 706.5 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,010.0 | 707.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 983.0 | 688.0 | 1.43× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,047.7 | 4,217.2 | 1.43× faster |
| fmin | 3 elements | 228.8 | 159.5 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,161.0 | 807.0 | 1.44× faster |
| nvarray | 3 elements | 110.9 | 76.8 | 1.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,278.0 | 885.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.0 | 908.5 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,312.0 | 908.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,312.5 | 908.0 | 1.45× faster |
| random.seed | seed value | 1,171.2 | 810.2 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,573.0 | 1,081.0 | 1.46× faster |
| nvarray | 1,024 elements | 172.8 | 118.5 | 1.46× faster |
| empty | 3 elements | 111.8 | 76.6 | 1.46× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 641.5 | 438.1 | 1.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 757.0 | 1.47× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 757.0 | 1.47× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,111.0 | 757.0 | 1.47× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,111.0 | 757.0 | 1.47× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,111.0 | 757.0 | 1.47× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,361.5 | 4,334.3 | 1.47× faster |
| Arguments: bincount weights | 8 elements | 366.5 | 249.6 | 1.47× faster |
| sqrt | 1,024 elements | 484.6 | 329.7 | 1.47× faster |
| isinf | 1,024 elements | 368.8 | 250.7 | 1.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,129.0 | 2,120.0 | 1.48× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,087.8 | 4,100.1 | 1.48× faster |
| isnan | 1,024 elements | 372.3 | 249.7 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,264.5 | 2,849.6 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 884.0 | 590.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 884.0 | 590.0 | 1.50× faster |
| add | 1,024 elements | 385.4 | 257.2 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.0 | 808.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 808.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.0 | 808.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,211.0 | 808.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,211.0 | 808.0 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 336.0 | 224.1 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,180.0 | 787.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,180.0 | 787.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,180.0 | 787.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,180.0 | 787.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,180.0 | 787.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,180.0 | 787.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,180.0 | 787.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,180.0 | 787.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,180.0 | 787.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.5 | 808.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.5 | 808.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,359.0 | 1,573.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,179.5 | 786.5 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 807.5 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,211.0 | 807.5 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,211.0 | 807.5 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 885.0 | 590.1 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 885.0 | 590.1 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,514.0 | 1,009.5 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,212.0 | 808.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,212.0 | 808.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 885.0 | 590.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 885.0 | 590.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 885.0 | 590.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 885.0 | 590.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,179.0 | 786.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 885.0 | 590.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 885.0 | 590.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 885.0 | 590.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 885.0 | 590.0 | 1.50× faster |
| in-place left shift | 3 elements | 916.5 | 611.0 | 1.50× faster |
| float64 | scalar 3 | 106.2 | 70.8 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,065.0 | 1,376.5 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,180.0 | 786.5 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,180.0 | 786.5 | 1.50× faster |
| in-place bitwise xor | 1,024 elements | 1,221.5 | 814.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 807.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 807.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 807.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.0 | 807.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.0 | 807.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 807.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 807.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,211.0 | 807.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,211.0 | 807.0 | 1.50× faster |
| in-place floor divide | 3 elements | 917.0 | 611.0 | 1.50× faster |
| in-place mod | 3 elements | 917.0 | 611.0 | 1.50× faster |
| in-place bitwise and | 3 elements | 917.0 | 611.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 917.0 | 611.0 | 1.50× faster |
| in-place right shift | 3 elements | 917.0 | 611.0 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,222.0 | 814.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,180.0 | 786.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,180.0 | 786.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,180.0 | 786.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,180.0 | 786.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,180.0 | 786.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,180.0 | 786.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,180.0 | 786.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,180.0 | 786.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,180.0 | 786.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,180.0 | 786.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,180.0 | 786.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,180.0 | 786.0 | 1.50× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,180.0 | 786.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,212.0 | 807.0 | 1.50× faster |
| Output reuse: divmod | 512 × 3, float64 | 6,615.9 | 4,394.0 | 1.51× faster |
| Arguments: empty like shape | 8 × 3, float64 | 315.6 | 208.8 | 1.51× faster |
| iterable | 1,024 elements | 95.7 | 63.3 | 1.51× faster |
| arctan | 1,024 elements | 2,881.3 | 1,897.5 | 1.52× faster |
| Output reuse: isnan | 512 × 3, float64 | 408.5 | 269.0 | 1.52× faster |
| Output reuse: isinf | 512 × 3, float64 | 408.5 | 269.0 | 1.52× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,366.2 | 1,555.9 | 1.52× faster |
| float64 | scalar 1,024 | 106.2 | 69.8 | 1.52× faster |
| Output reuse: subtract | 512 × 3, float64 | 568.0 | 368.7 | 1.54× faster |
| Output reuse: signbit | 512 × 3, float64 | 368.6 | 239.2 | 1.54× faster |
| take | 1,024 elements | 1,219.1 | 791.0 | 1.54× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 346.2 | 224.1 | 1.54× faster |
| vector norm: ord=3, axis=0 | 512 elements | 4,895.6 | 3,165.4 | 1.55× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,523.5 | 983.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,129.5 | 2,019.0 | 1.55× faster |
| multiply | 1,024 elements | 398.2 | 256.8 | 1.55× faster |
| Output reuse: add | 512 × 3, float64 | 587.9 | 378.6 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,413.0 | 909.0 | 1.55× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,300.7 | 3,407.6 | 1.56× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,234.6 | 2,710.1 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,229.0 | 786.5 | 1.56× faster |
| Output reuse: square | 512 × 3, float64 | 428.4 | 274.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,229.0 | 786.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,229.0 | 786.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,229.0 | 786.0 | 1.56× faster |
| Arguments: bincount weights | 512 elements | 845.1 | 539.8 | 1.57× faster |
| integer multiply | 1,024 elements, int64 | 509.4 | 325.1 | 1.57× faster |
| Output reuse: multiply | 512 × 3, float64 | 577.9 | 368.7 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 707.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 707.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 707.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 707.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 707.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 707.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 707.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 707.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 707.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 707.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.5 | 707.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.5 | 707.0 | 1.57× faster |
| in-place power | 1,024 elements | 1,120.0 | 713.0 | 1.57× faster |
| sqrt out | 512 elements | 444.1 | 282.7 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 706.5 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,081.0 | 688.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,111.0 | 707.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,111.0 | 707.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,111.0 | 707.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,111.0 | 707.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,111.0 | 707.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,442.0 | 2,826.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,081.5 | 688.0 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,163.0 | 1,376.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 706.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,082.0 | 688.0 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 298.9 | 189.4 | 1.58× faster |
| integer subtract | 1,024 elements, int64 | 396.7 | 251.2 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,921.0 | 8,176.0 | 1.58× faster |
| rint | 3 elements | 195.4 | 123.6 | 1.58× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 934.0 | 590.0 | 1.58× faster |
| fmax | 1,024 elements | 384.8 | 242.2 | 1.59× faster |
| Output reuse: abs | 512 × 3, float64 | 428.5 | 269.0 | 1.59× faster |
| trunc | 3 elements | 200.4 | 125.6 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 757.0 | 1.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 757.0 | 1.60× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.0 | 757.0 | 1.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 757.0 | 1.60× faster |
| log1p | 3 elements | 209.8 | 131.1 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,212.0 | 757.0 | 1.60× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 4,900.5 | 3,057.3 | 1.60× faster |
| isfinite | 1,024 elements | 351.9 | 219.3 | 1.60× faster |
| array | 3 elements | 191.4 | 119.2 | 1.61× faster |
| integer greater | 1,024 elements, int64 | 407.2 | 253.3 | 1.61× faster |
| arcsin | 1,024 elements | 3,680.3 | 2,288.7 | 1.61× faster |
| greater | 1,024 elements | 340.9 | 211.2 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,064.0 | 1,278.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,064.5 | 1,278.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,065.0 | 1,278.0 | 1.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,277.9 | 787.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.0 | 808.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,312.0 | 808.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.0 | 808.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,278.0 | 787.0 | 1.62× faster |
| deg2rad | 3 elements | 187.9 | 115.7 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,277.9 | 786.5 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,278.0 | 786.5 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,278.0 | 786.5 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,278.0 | 786.5 | 1.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,312.0 | 807.0 | 1.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,278.0 | 786.0 | 1.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,278.0 | 786.0 | 1.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,278.0 | 786.0 | 1.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,278.0 | 786.0 | 1.63× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,278.0 | 786.0 | 1.63× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,278.0 | 786.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,441.0 | 2,726.0 | 1.63× faster |
| radians | 3 elements | 188.8 | 115.7 | 1.63× faster |
| fmin | 1,024 elements | 392.3 | 240.2 | 1.63× faster |
| fabs | 3 elements | 201.9 | 123.6 | 1.63× faster |
| indices | 32 × 32 | 2,040.0 | 1,248.5 | 1.63× faster |
| arcsin | 3 elements | 212.8 | 130.1 | 1.64× faster |
| Array method: all | 1,024 elements | 670.3 | 409.2 | 1.64× faster |
| integer equal | 1,024 elements, int64 | 353.2 | 215.5 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,277.0 | 5,047.5 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,277.0 | 5,047.0 | 1.64× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,161.0 | 707.0 | 1.64× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,161.0 | 707.0 | 1.64× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,161.0 | 707.0 | 1.64× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,322.0 | 1,413.0 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 336.1 | 204.3 | 1.65× faster |
| random.rand | 1,024 elements | 3,540.1 | 2,146.5 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,328.0 | 5,047.0 | 1.65× faster |
| floor divide | 1,024 elements | 4,133.1 | 2,501.3 | 1.65× faster |
| Output reuse: trunc | 512 × 3, float64 | 428.4 | 259.1 | 1.65× faster |
| Output reuse: rint | 512 × 3, float64 | 428.5 | 259.1 | 1.65× faster |
| Array method: copy | 3 elements | 150.6 | 91.0 | 1.65× faster |
| signbit | 1,024 elements | 333.9 | 201.4 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,378.0 | 5,047.0 | 1.66× faster |
| integer less | 1,024 elements, int64 | 359.0 | 216.0 | 1.66× faster |
| less | 1,024 elements | 354.6 | 213.0 | 1.66× faster |
| concatenate | 1,024 elements | 576.7 | 346.4 | 1.66× faster |
| greater equal | 1,024 elements | 353.5 | 212.3 | 1.67× faster |
| integer less equal | 1,024 elements, int64 | 360.7 | 216.6 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,474.0 | 885.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 983.0 | 590.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 983.0 | 590.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 983.0 | 590.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 983.0 | 590.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 983.0 | 590.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 983.0 | 590.0 | 1.67× faster |
| in-place bitwise or | 3 elements | 1,018.0 | 611.0 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 747.3 | 448.4 | 1.67× faster |
| equal | 1,024 elements | 353.4 | 212.0 | 1.67× faster |
| Output reuse: degrees | 8 × 3, float64 | 298.9 | 179.3 | 1.67× faster |
| Array protocol: unpickle | 3 int64 elements | 2,166.2 | 1,295.8 | 1.67× faster |
| Array method: flatten | 3 elements | 153.2 | 91.4 | 1.68× faster |
| Array method: copy | 1,024 elements | 287.2 | 171.1 | 1.68× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 418.5 | 249.1 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,145.5 | 1,868.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,146.0 | 1,868.0 | 1.68× faster |
| Arguments: tobytes order | 8 × 3, float64 | 274.9 | 162.9 | 1.69× faster |
| integer operator.greater | 1,024 elements, int64 | 366.1 | 216.9 | 1.69× faster |
| Output reuse: minimum | 512 × 3, float64 | 757.2 | 448.4 | 1.69× faster |
| less equal | 1,024 elements | 356.2 | 210.8 | 1.69× faster |
| Output reuse: floor | 512 × 3, float64 | 438.4 | 259.1 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 656.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,163.0 | 1,278.0 | 1.69× faster |
| Output reuse: ceil | 512 × 3, float64 | 438.4 | 259.0 | 1.69× faster |
| Array method: flatten | 1,024 elements | 291.6 | 172.2 | 1.69× faster |
| integer operator.multiply | 1,024 elements, int64 | 559.0 | 330.1 | 1.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,126.0 | 4,795.0 | 1.69× faster |
| Output reuse: arctan | 8 × 3, float64 | 338.8 | 199.3 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 627.7 | 368.7 | 1.70× faster |
| Output reuse: negative | 512 × 3, float64 | 458.3 | 269.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,261.0 | 1,327.0 | 1.70× faster |
| bitwise and | 1,024 elements | 405.0 | 237.1 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,180.0 | 689.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 707.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 707.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 707.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 707.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 707.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 707.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,211.0 | 707.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,211.0 | 707.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 707.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,211.0 | 707.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 707.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 707.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 707.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 707.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 707.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 707.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 707.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 707.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.0 | 707.0 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,211.0 | 707.0 | 1.71× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,211.0 | 707.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,179.0 | 688.0 | 1.71× faster |
| in-place bitwise or | 1,024 elements | 1,222.0 | 713.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,222.0 | 713.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,422.0 | 1,413.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,422.0 | 1,413.0 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,212.0 | 707.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,212.0 | 707.0 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 358.7 | 209.2 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.5 | 706.5 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,221.0 | 712.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,180.0 | 688.0 | 1.72× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,180.0 | 688.0 | 1.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,180.0 | 688.0 | 1.72× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,180.0 | 688.0 | 1.72× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,180.0 | 688.0 | 1.72× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.0 | 706.0 | 1.72× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,211.0 | 706.0 | 1.72× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,211.0 | 706.0 | 1.72× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.0 | 706.0 | 1.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,211.5 | 706.0 | 1.72× faster |
| arcsinh | 1,024 elements | 5,838.4 | 3,401.7 | 1.72× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,212.0 | 706.0 | 1.72× faster |
| Output reuse: divmod | 8 × 3, float64 | 712.5 | 413.5 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,176.5 | 4,744.0 | 1.72× faster |
| ndim | 1,024 elements | 151.5 | 87.7 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 427.9 | 247.5 | 1.73× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,109.7 | 641.7 | 1.73× faster |
| mod | 3 elements | 221.4 | 128.0 | 1.73× faster |
| integer operator.equal | 1,024 elements, int64 | 373.5 | 215.8 | 1.73× faster |
| zeros | 3 elements | 128.2 | 73.9 | 1.73× faster |
| integer operator.less equal | 1,024 elements, int64 | 376.4 | 216.5 | 1.74× faster |
| remainder | 3 elements | 220.8 | 127.0 | 1.74× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 549.8 | 315.8 | 1.74× faster |
| sinh | 3 elements | 210.3 | 120.6 | 1.74× faster |
| bitwise or | 1,024 elements | 416.1 | 238.6 | 1.74× faster |
| rint | 1,024 elements | 331.4 | 189.9 | 1.75× faster |
| integer operator.less | 1,024 elements, int64 | 377.5 | 216.2 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,376.0 | 787.0 | 1.75× faster |
| bitwise xor | 1,024 elements | 419.7 | 240.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,413.0 | 808.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,766.0 | 1,009.5 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,376.0 | 786.5 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,064.5 | 1,180.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,377.0 | 787.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,413.0 | 807.5 | 1.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,826.0 | 1,615.0 | 1.75× faster |
| sqrt out | 8 elements | 282.6 | 161.5 | 1.75× faster |
| fmin.different | 1,024 elements | 376.8 | 215.3 | 1.75× faster |
| Output reuse: sqrt | 8 × 3, float64 | 279.0 | 159.4 | 1.75× faster |
| Output reuse: floor | 8 × 3, float64 | 279.0 | 159.4 | 1.75× faster |
| Output reuse: square | 8 × 3, float64 | 279.0 | 159.4 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,376.0 | 786.0 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,413.0 | 807.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,376.5 | 786.0 | 1.75× faster |
| degrees | 3 elements | 188.4 | 107.4 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,634.0 | 2,069.0 | 1.76× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,641.7 | 933.9 | 1.76× faster |
| Arguments: fromiter count | 8 Python integers | 529.4 | 300.5 | 1.76× faster |
| not equal | 1,024 elements | 381.4 | 216.4 | 1.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,028.0 | 1,716.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 8,967.4 | 5,081.5 | 1.76× faster |
| Output reuse: less equal | 512 × 3, float64 | 528.1 | 298.9 | 1.77× faster |
| Output reuse: greater equal | 512 × 3, float64 | 528.1 | 298.9 | 1.77× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 430.7 | 243.7 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,261.0 | 1,278.0 | 1.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,130.6 | 639.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,261.5 | 1,278.0 | 1.77× faster |
| integer not equal | 1,024 elements, int64 | 381.8 | 215.7 | 1.77× faster |
| fromiter | 3 elements | 374.5 | 211.4 | 1.77× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 560.0 | 315.8 | 1.77× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 548.0 | 308.9 | 1.77× faster |
| rad2deg | 3 elements | 189.8 | 106.8 | 1.78× faster |
| integer add | 3 elements, int64 | 207.3 | 116.6 | 1.78× faster |
| iterable | 3 elements | 112.6 | 63.3 | 1.78× faster |
| arcsinh | 3 elements | 214.8 | 120.6 | 1.78× faster |
| operator.xor | 1,024 elements | 424.9 | 238.4 | 1.78× faster |
| Arguments: astype dtype | 8 × 3, float64 | 254.6 | 142.6 | 1.79× faster |
| Output reuse: vecdot | 8 × 3, float64 | 498.2 | 279.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,524.0 | 1,413.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,524.0 | 1,413.0 | 1.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,229.0 | 688.0 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,479.0 | 4,744.0 | 1.79× faster |
| Output reuse: log2 | 8 × 3, float64 | 338.8 | 189.4 | 1.79× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 621.1 | 346.4 | 1.79× faster |
| empty like | 3 elements | 178.9 | 99.7 | 1.79× faster |
| true divide | 3 elements | 210.5 | 117.2 | 1.80× faster |
| divide | 3 elements | 205.0 | 114.0 | 1.80× faster |
| Output reuse: rint | 8 × 3, float64 | 269.0 | 149.5 | 1.80× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 366.6 | 203.7 | 1.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,725.0 | 1,514.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,634.0 | 2,019.0 | 1.80× faster |
| Output reuse: less | 512 × 3, float64 | 538.1 | 298.9 | 1.80× faster |
| Output reuse: greater | 512 × 3, float64 | 538.1 | 298.9 | 1.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,726.0 | 1,514.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,726.0 | 1,514.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,817.0 | 1,009.0 | 1.80× faster |
| integer minimum | 1,024 elements, int64 | 385.3 | 213.7 | 1.80× faster |
| integer maximum | 1,024 elements, int64 | 389.0 | 215.4 | 1.81× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 809.5 | 448.2 | 1.81× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,372.0 | 1,313.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,744.0 | 2,624.5 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,851.0 | 1,573.0 | 1.81× faster |
| Output reuse: sign | 8 × 3, float64 | 289.0 | 159.4 | 1.81× faster |
| Output reuse: fabs | 8 × 3, float64 | 289.0 | 159.4 | 1.81× faster |
| ndim | 3 elements | 137.6 | 75.8 | 1.82× faster |
| integer operator.subtract | 1,024 elements, int64 | 464.0 | 255.6 | 1.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,530.0 | 4,694.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,028.0 | 1,665.5 | 1.82× faster |
| divide | 1,024 elements | 405.3 | 222.1 | 1.82× faster |
| isscalar | 3 elements | 453.6 | 248.2 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 465.6 | 254.7 | 1.83× faster |
| Output reuse: clip | 512 × 3, float64 | 1,569.2 | 856.9 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 606.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 606.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,110.0 | 606.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,110.0 | 606.0 | 1.83× faster |
| size | 3 elements | 168.0 | 91.7 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,081.0 | 590.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,081.5 | 590.0 | 1.83× faster |
| Output reuse: equal | 512 × 3, float64 | 548.0 | 298.9 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,082.0 | 590.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,082.0 | 590.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,082.0 | 590.0 | 1.83× faster |
| Arguments: take clip | 512 × 3, float64 | 1,649.4 | 896.5 | 1.84× faster |
| true divide | 1,024 elements | 414.7 | 225.4 | 1.84× faster |
| sin out | 8 elements | 353.3 | 191.8 | 1.84× faster |
| Output reuse: log | 8 × 3, float64 | 348.7 | 189.3 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 348.7 | 189.3 | 1.84× faster |
| Output reuse: expm1 | 8 × 3, float64 | 348.8 | 189.3 | 1.84× faster |
| Output reuse: logical not | 8 × 3, float64 | 293.9 | 159.5 | 1.84× faster |
| integer add | 1,024 elements, int64 | 408.6 | 221.7 | 1.84× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,978.0 | 1,615.0 | 1.84× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,422.5 | 1,313.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,422.5 | 1,313.0 | 1.85× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,609.5 | 1,956.3 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,359.0 | 1,278.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,845.0 | 2,624.5 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,422.5 | 1,312.0 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,580.0 | 4,644.0 | 1.85× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 376.7 | 203.8 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,681.0 | 4,694.0 | 1.85× faster |
| signbit | 3 elements | 233.3 | 126.1 | 1.85× faster |
| fmin.different | 3 elements | 206.8 | 111.6 | 1.85× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,312.0 | 707.0 | 1.86× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,312.0 | 707.0 | 1.86× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,312.0 | 707.0 | 1.86× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,312.0 | 707.0 | 1.86× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,312.0 | 707.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,312.0 | 707.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,278.0 | 688.5 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,312.0 | 706.5 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,312.0 | 706.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,312.0 | 706.0 | 1.86× faster |
| frombuffer.writable | 3 elements | 157.5 | 84.7 | 1.86× faster |
| subtract | 1,024 elements | 399.5 | 214.5 | 1.86× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 778.8 | 417.6 | 1.86× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 687.5 | 368.6 | 1.87× faster |
| frombuffer.writable | 1,024 elements | 159.0 | 85.2 | 1.87× faster |
| Output reuse: negative | 8 × 3, float64 | 279.0 | 149.5 | 1.87× faster |
| Output reuse: trunc | 8 × 3, float64 | 279.0 | 149.5 | 1.87× faster |
| Output reuse: isfinite | 8 × 3, float64 | 279.0 | 149.5 | 1.87× faster |
| Output reuse: invert | 8 × 3, int64 | 279.0 | 149.5 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,826.5 | 1,514.0 | 1.87× faster |
| unique: return counts | 512 elements | 6,035.9 | 3,229.4 | 1.87× faster |
| concatenate | 3 elements | 334.9 | 178.9 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 763.6 | 407.5 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,028.0 | 1,615.5 | 1.87× faster |
| where(condition): 1d | 8 elements | 294.9 | 157.3 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,949.0 | 1,572.5 | 1.88× faster |
| logical or | 1,024 elements | 660.7 | 350.8 | 1.88× faster |
| logical xor | 3 elements | 212.6 | 112.8 | 1.88× faster |
| Output reuse: fmin | 512 × 3, float64 | 752.3 | 398.6 | 1.89× faster |
| log10 | 3 elements | 216.3 | 114.6 | 1.89× faster |
| log | 3 elements | 202.4 | 107.2 | 1.89× faster |
| Output reuse: sign | 512 × 3, float64 | 846.9 | 448.4 | 1.89× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,337.0 | 707.8 | 1.89× faster |
| Output reuse: exp | 8 × 3, float64 | 338.7 | 179.3 | 1.89× faster |
| copysign | 3 elements | 221.3 | 117.1 | 1.89× faster |
| trunc | 1,024 elements | 359.9 | 190.4 | 1.89× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 697.4 | 368.6 | 1.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,605.0 | 1,376.0 | 1.89× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 366.6 | 193.6 | 1.89× faster |
| Output reuse: cos | 8 × 3, float64 | 358.6 | 189.3 | 1.89× faster |
| Output reuse: tan | 8 × 3, float64 | 358.7 | 189.3 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 358.7 | 189.3 | 1.89× faster |
| Output reuse: signbit | 8 × 3, float64 | 274.0 | 144.4 | 1.90× faster |
| Output reuse: isnan | 8 × 3, float64 | 283.9 | 149.5 | 1.90× faster |
| Output reuse: fmax | 512 × 3, float64 | 757.2 | 398.6 | 1.90× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 197.0 | 103.7 | 1.90× faster |
| Output reuse: isinf | 8 × 3, float64 | 283.9 | 149.4 | 1.90× faster |
| Output reuse: log10 | 8 × 3, float64 | 378.6 | 199.2 | 1.90× faster |
| arctan | 3 elements | 205.8 | 108.2 | 1.90× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 311.5 | 163.5 | 1.91× faster |
| Output reuse: tan | 512 × 3, float64 | 5,270.8 | 2,765.0 | 1.91× faster |
| expm1 | 3 elements | 211.3 | 110.7 | 1.91× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,120.0 | 1,110.0 | 1.91× faster |
| maximum | 1,024 elements | 395.3 | 206.6 | 1.91× faster |
| Array method: astype | 3 elements | 194.8 | 101.8 | 1.91× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,130.5 | 590.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,261.0 | 1,180.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,261.0 | 1,179.5 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,261.0 | 1,179.0 | 1.92× faster |
| exp | 3 elements | 204.8 | 106.7 | 1.92× faster |
| where(condition): 1d | 512 elements | 983.0 | 511.2 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,523.0 | 1,312.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,524.0 | 1,312.5 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,524.0 | 1,312.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,524.0 | 1,312.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,524.0 | 1,312.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,524.0 | 1,312.0 | 1.92× faster |
| square | 1,024 elements | 333.9 | 173.4 | 1.93× faster |
| integer true divide | 1,024 elements, int64 | 1,035.6 | 537.8 | 1.93× faster |
| Output reuse: invert | 512 × 3, int64 | 518.1 | 269.0 | 1.93× faster |
| arctan2 | 3 elements | 222.9 | 115.7 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,725.0 | 1,413.0 | 1.93× faster |
| minimum | 1,024 elements | 397.0 | 205.6 | 1.93× faster |
| Output reuse: abs | 8 × 3, float64 | 288.9 | 149.5 | 1.93× faster |
| Output reuse: positive | 8 × 3, float64 | 288.9 | 149.5 | 1.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 288.9 | 149.5 | 1.93× faster |
| Output reuse: not equal | 512 × 3, float64 | 577.9 | 298.9 | 1.93× faster |
| logical or | 3 elements | 215.8 | 111.6 | 1.93× faster |
| tan | 3 elements | 192.0 | 99.0 | 1.94× faster |
| ceil | 1,024 elements | 328.4 | 169.3 | 1.94× faster |
| logical and | 1,024 elements | 678.3 | 349.1 | 1.94× faster |
| isinf | 3 elements | 240.2 | 123.6 | 1.94× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 697.4 | 358.7 | 1.94× faster |
| isnan | 3 elements | 244.2 | 125.6 | 1.94× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 11,002.5 | 5,653.0 | 1.95× faster |
| Arguments: transpose axes | 8 × 3, float64 | 397.1 | 203.8 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 397.1 | 203.8 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 202.4 | 103.7 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,526.0 | 6,915.0 | 1.96× faster |
| sin | 3 elements | 196.0 | 100.2 | 1.96× faster |
| integer divide | 1,024 elements, int64 | 1,053.5 | 538.2 | 1.96× faster |
| floor divide | 3 elements | 221.2 | 113.0 | 1.96× faster |
| copy | 1,024 elements | 411.7 | 210.3 | 1.96× faster |
| column stack | 1,024 elements | 1,420.5 | 722.7 | 1.97× faster |
| Array method: max | 1,024 elements | 402.0 | 204.4 | 1.97× faster |
| log1p | 1,024 elements | 4,237.0 | 2,153.1 | 1.97× faster |
| abs | 1,024 elements | 324.0 | 164.5 | 1.97× faster |
| fmax | 3 elements | 264.2 | 134.1 | 1.97× faster |
| integer operator.greater equal | 1,024 elements, int64 | 426.9 | 216.5 | 1.97× faster |
| greater | 3 elements | 215.7 | 109.2 | 1.98× faster |
| isfinite | 3 elements | 249.2 | 126.1 | 1.98× faster |
| Output reuse: floor divide | 8 × 3, float64 | 473.3 | 239.2 | 1.98× faster |
| Output reuse: exp | 512 × 3, float64 | 4,279.5 | 2,162.1 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,094.0 | 5,098.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,993.5 | 5,047.0 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,257.2 | 3,158.5 | 1.98× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,333.8 | 672.3 | 1.98× faster |
| Array method: min | 1,024 elements | 406.2 | 203.9 | 1.99× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,179.0 | 590.1 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,179.0 | 590.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,179.0 | 590.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.0 | 606.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,413.0 | 707.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,413.0 | 707.0 | 2.00× faster |
| Arguments: astype dtype | 512 × 3, float64 | 529.5 | 264.9 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,179.5 | 590.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,725.0 | 1,363.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,769.5 | 885.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 358.7 | 179.4 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 398.5 | 199.3 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,180.0 | 590.1 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,180.0 | 590.1 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,221.0 | 1,110.5 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,220.0 | 1,110.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,120.0 | 1,060.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,624.0 | 1,312.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,624.0 | 1,312.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,624.0 | 1,312.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,624.0 | 1,312.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,726.0 | 1,363.0 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 432.6 | 216.3 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,752.0 | 1,376.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,376.0 | 688.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,376.0 | 688.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,180.0 | 590.0 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 458.4 | 229.2 | 2.00× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,042.1 | 521.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,376.5 | 688.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,625.0 | 1,312.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,625.0 | 1,312.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,221.0 | 1,110.0 | 2.00× faster |
| expm1 | 1,024 elements | 3,263.1 | 1,630.3 | 2.00× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,091.7 | 545.3 | 2.00× faster |
| operator.divmod | 3 elements | 512.3 | 255.7 | 2.00× faster |
| integer pow | 3 elements, int64 | 210.8 | 105.2 | 2.00× faster |
| logical not | 1,024 elements | 591.4 | 294.4 | 2.01× faster |
| integer operator.add | 1,024 elements, int64 | 442.1 | 220.0 | 2.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,069.0 | 8,984.0 | 2.01× faster |
| integer power | 3 elements, int64 | 211.4 | 105.1 | 2.01× faster |
| right shift | 3 elements | 210.0 | 104.4 | 2.01× faster |
| right shift | 1,024 elements | 485.2 | 240.3 | 2.02× faster |
| integer negative | 1,024 elements, int64 | 344.9 | 170.8 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,892.0 | 4,896.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,791.5 | 4,846.0 | 2.02× faster |
| negative | 1,024 elements | 334.4 | 165.5 | 2.02× faster |
| integer subtract | 3 elements, int64 | 236.4 | 116.8 | 2.02× faster |
| absolute | 1,024 elements | 333.2 | 164.5 | 2.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,539.0 | 4,694.0 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,158.0 | 3,028.5 | 2.03× faster |
| empty like | 1,024 elements | 202.9 | 99.7 | 2.04× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,015.9 | 988.1 | 2.04× faster |
| random.uniform | 1,024 elements | 4,415.2 | 2,163.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,271.0 | 1,110.5 | 2.05× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 814.6 | 397.3 | 2.05× faster |
| log2 | 3 elements | 219.8 | 107.2 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 3,173.7 | 1,546.9 | 2.05× faster |
| integer floor divide | 3 elements, int64 | 209.9 | 102.3 | 2.05× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,012.0 | 5,854.0 | 2.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,539.0 | 4,644.0 | 2.05× faster |
| integer operator.negative | 1,024 elements, int64 | 347.2 | 169.0 | 2.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 368.6 | 179.4 | 2.05× faster |
| exp | 1,024 elements | 2,948.1 | 1,433.9 | 2.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,801.0 | 5,249.0 | 2.06× faster |
| left shift | 3 elements | 212.5 | 103.2 | 2.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,432.0 | 1,665.5 | 2.06× faster |
| integer absolute | 1,024 elements, int64 | 384.5 | 186.4 | 2.06× faster |
| 3D vector component-wise division | pre-existing rows | 229.5 | 111.1 | 2.07× faster |
| hypot | 3 elements | 216.1 | 104.6 | 2.07× faster |
| copy | 3 elements | 272.1 | 131.6 | 2.07× faster |
| Array method: astype | 1,024 elements | 396.0 | 191.4 | 2.07× faster |
| integer operator.add | 3 elements, int64 | 230.5 | 111.3 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,927.0 | 1,413.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,851.0 | 1,376.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,725.0 | 1,313.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,725.5 | 1,313.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,726.0 | 1,313.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,725.5 | 1,312.5 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,725.0 | 1,312.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,725.0 | 1,312.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,725.0 | 1,312.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,725.0 | 1,312.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,725.0 | 1,312.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,725.0 | 1,312.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,725.0 | 1,312.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,725.5 | 1,312.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,725.5 | 1,312.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,725.5 | 1,312.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,726.0 | 1,312.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,726.0 | 1,312.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,726.0 | 1,312.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,726.0 | 1,312.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,726.0 | 1,312.0 | 2.08× faster |
| cos | 3 elements | 189.6 | 91.2 | 2.08× faster |
| Output reuse: power | 512 × 3, float64 | 8,618.6 | 4,144.9 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,625.0 | 1,262.0 | 2.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,981.9 | 2,391.3 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,524.0 | 1,211.0 | 2.08× faster |
| nonzero | 3 elements | 352.4 | 169.0 | 2.09× faster |
| integer minimum | 3 elements, int64 | 212.0 | 101.6 | 2.09× faster |
| bitwise xor | 3 elements | 203.1 | 97.3 | 2.09× faster |
| 2D vector component-wise division | pre-existing rows | 228.9 | 109.6 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,261.0 | 1,082.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,286.5 | 4,441.5 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,321.0 | 1,110.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,321.5 | 1,110.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,261.0 | 1,081.0 | 2.09× faster |
| maximum | 3 elements | 215.8 | 103.1 | 2.09× faster |
| integer maximum | 3 elements, int64 | 216.3 | 103.3 | 2.09× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,220.0 | 1,060.0 | 2.09× faster |
| bitwise or | 3 elements | 202.9 | 96.8 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,119.0 | 1,010.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,120.0 | 1,010.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,120.0 | 1,010.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,120.0 | 1,010.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,120.0 | 1,009.0 | 2.10× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 407.2 | 193.6 | 2.10× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 407.3 | 193.6 | 2.10× faster |
| Output reuse: fmax | 8 × 3, float64 | 398.5 | 189.3 | 2.11× faster |
| Output reuse: fmin | 8 × 3, float64 | 398.6 | 189.3 | 2.11× faster |
| minimum | 3 elements | 215.9 | 102.5 | 2.11× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,344.0 | 636.7 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,918.0 | 908.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,918.0 | 908.0 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,918.0 | 908.0 | 2.11× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,776.0 | 1,312.0 | 2.12× faster |
| logical and | 3 elements | 217.1 | 102.6 | 2.12× faster |
| floor | 1,024 elements | 332.5 | 157.0 | 2.12× faster |
| sign | 1,024 elements | 610.8 | 287.9 | 2.12× faster |
| arccos | 3 elements | 194.0 | 91.4 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,671.0 | 787.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,432.0 | 1,615.0 | 2.13× faster |
| left shift | 1,024 elements | 451.5 | 211.7 | 2.13× faster |
| logical not | 3 elements | 191.8 | 89.8 | 2.14× faster |
| integer operator.multiply | 3 elements, int64 | 236.5 | 110.7 | 2.14× faster |
| square | 3 elements | 206.8 | 96.7 | 2.14× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,939.5 | 906.6 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,287.0 | 4,340.0 | 2.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,170.0 | 1,010.0 | 2.15× faster |
| integer mod | 3 elements, int64 | 212.1 | 98.7 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,826.0 | 1,313.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,826.0 | 1,312.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,826.0 | 1,312.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,826.0 | 1,312.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,826.5 | 1,312.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,827.0 | 1,312.0 | 2.15× faster |
| integer operator.subtract | 3 elements, int64 | 237.9 | 110.4 | 2.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 933.9 | 432.5 | 2.16× faster |
| integer equal | 3 elements, int64 | 210.6 | 97.5 | 2.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,726.0 | 1,262.0 | 2.16× faster |
| Output reuse: copysign | 8 × 3, float64 | 398.5 | 184.3 | 2.16× faster |
| integer remainder | 3 elements, int64 | 213.3 | 98.6 | 2.16× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,700.0 | 4,946.0 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,555.5 | 1,180.0 | 2.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,556.0 | 1,180.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,624.0 | 1,211.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,624.0 | 1,211.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 1,211.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,625.0 | 1,211.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 1,211.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,984.0 | 4,139.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,984.0 | 4,139.0 | 2.17× faster |
| integer positive | 3 elements, int64 | 194.8 | 89.6 | 2.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,158.0 | 2,826.0 | 2.18× faster |
| isscalar | 1,024 elements | 464.0 | 212.8 | 2.18× faster |
| invert | 3 elements | 188.4 | 86.4 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,359.0 | 1,081.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,359.0 | 1,081.0 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,423.0 | 1,110.0 | 2.18× faster |
| size | 1,024 elements | 171.0 | 78.3 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,700.0 | 4,895.5 | 2.19× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,810.0 | 5,400.0 | 2.19× faster |
| greater equal | 3 elements | 213.7 | 97.6 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,397.0 | 4,744.0 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,877.0 | 1,312.5 | 2.19× faster |
| integer negative | 3 elements, int64 | 196.6 | 89.6 | 2.19× faster |
| Output reuse: cos | 512 × 3, float64 | 4,722.8 | 2,152.2 | 2.19× faster |
| equal | 3 elements | 212.7 | 96.9 | 2.20× faster |
| bitwise invert | 3 elements | 188.6 | 85.9 | 2.20× faster |
| integer divmod | 3 elements, int64 | 567.4 | 258.3 | 2.20× faster |
| sign | 3 elements | 193.2 | 87.9 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,220.0 | 1,009.5 | 2.20× faster |
| vstack | 1,024 elements | 1,370.6 | 623.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,220.0 | 1,009.0 | 2.20× faster |
| integer operator.power | 3 elements, int64 | 233.7 | 106.2 | 2.20× faster |
| integer less | 3 elements, int64 | 222.5 | 101.1 | 2.20× faster |
| bitwise not | 3 elements | 189.2 | 85.9 | 2.20× faster |
| copysign | 1,024 elements | 608.6 | 276.1 | 2.20× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,472.0 | 8,378.0 | 2.20× faster |
| integer not equal | 3 elements, int64 | 220.1 | 99.6 | 2.21× faster |
| operator.right shift | 1,024 elements | 498.7 | 225.4 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,498.0 | 4,744.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,129.5 | 1,413.5 | 2.21× faster |
| not equal | 3 elements | 217.9 | 98.4 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,129.5 | 1,413.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,048.0 | 1,376.0 | 2.22× faster |
| integer greater | 3 elements, int64 | 220.1 | 99.3 | 2.22× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,130.1 | 509.3 | 2.22× faster |
| less | 3 elements | 220.6 | 99.3 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,018.0 | 908.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,019.0 | 908.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,019.0 | 908.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,019.0 | 908.0 | 2.22× faster |
| interp.periodic | 1,024 elements | 21,009.1 | 9,435.5 | 2.23× faster |
| positive | 3 elements | 191.8 | 86.1 | 2.23× faster |
| integer less equal | 3 elements, int64 | 222.1 | 99.7 | 2.23× faster |
| less equal | 3 elements | 218.5 | 98.0 | 2.23× faster |
| integer multiply | 3 elements, int64 | 238.8 | 107.0 | 2.23× faster |
| operator.floordiv | 3 elements | 220.3 | 98.6 | 2.23× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,918.0 | 858.0 | 2.24× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,918.0 | 858.0 | 2.24× faster |
| Output reuse: hypot | 8 × 3, float64 | 458.4 | 204.3 | 2.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,817.0 | 808.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,817.0 | 808.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,817.0 | 808.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,817.0 | 808.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,817.0 | 808.0 | 2.25× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,565.7 | 1,140.9 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,726.0 | 1,211.5 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,817.0 | 807.5 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,817.0 | 807.5 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,817.0 | 807.5 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,725.0 | 1,211.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,770.0 | 786.5 | 2.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,817.0 | 807.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,817.0 | 807.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,833.0 | 814.0 | 2.25× faster |
| Output reuse: power | 8 × 3, float64 | 528.1 | 234.1 | 2.26× faster |
| integer abs | 3 elements, int64 | 195.5 | 86.6 | 2.26× faster |
| operator.right shift | 3 elements | 231.4 | 102.5 | 2.26× faster |
| Arguments: tobytes order | 512 × 3, float64 | 713.1 | 315.8 | 2.26× faster |
| integer absolute | 3 elements, int64 | 196.1 | 86.8 | 2.26× faster |
| atleast 1d | 1,024 elements | 175.9 | 77.8 | 2.26× faster |
| integer positive | 1,024 elements, int64 | 382.0 | 168.9 | 2.26× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 933.9 | 412.9 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,523.0 | 1,110.0 | 2.27× faster |
| Arguments: reshape copy | 512 × 3, float64 | 926.5 | 407.5 | 2.27× faster |
| atleast 1d | 3 elements | 176.9 | 77.8 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,331.0 | 1,464.0 | 2.28× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,145.0 | 1,376.0 | 2.29× faster |
| Output reuse: divide | 8 × 3, float64 | 388.6 | 169.4 | 2.29× faster |
| operator.left shift | 1,024 elements | 473.4 | 206.2 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,129.5 | 1,363.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,322.0 | 1,010.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,322.0 | 1,010.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,322.0 | 1,010.0 | 2.30× faster |
| result type | 3 elements | 145.1 | 63.1 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,322.0 | 1,009.5 | 2.30× faster |
| operator.left shift | 3 elements | 232.8 | 101.2 | 2.30× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,958.0 | 7,369.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,322.0 | 1,009.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,028.5 | 1,312.5 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,949.0 | 1,278.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,949.0 | 1,278.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,028.0 | 1,312.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,028.0 | 1,312.0 | 2.31× faster |
| sqrt | 3 elements | 185.1 | 80.2 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,867.0 | 808.0 | 2.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,818.5 | 786.0 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,867.5 | 807.0 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,867.5 | 807.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,882.0 | 3,835.5 | 2.32× faster |
| result type | 1,024 elements | 146.6 | 63.3 | 2.32× faster |
| integer abs | 1,024 elements, int64 | 387.3 | 167.1 | 2.32× faster |
| operator.xor | 3 elements | 230.0 | 99.2 | 2.32× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,506.5 | 1,081.0 | 2.32× faster |
| integer operator.bitwise and | 3 elements, int64 | 237.6 | 102.4 | 2.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,281.0 | 1,413.0 | 2.32× faster |
| negative | 3 elements | 190.2 | 81.9 | 2.32× faster |
| 2D vector absolute value | pre-existing rows | 195.0 | 83.9 | 2.32× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,375.9 | 4,025.4 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,376.0 | 590.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,064.0 | 885.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,064.0 | 885.0 | 2.33× faster |
| sum method: out | 8 × 4 × 3, float64 | 894.6 | 383.4 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,240.0 | 1,817.0 | 2.33× faster |
| integer operator.bitwise or | 3 elements, int64 | 237.1 | 101.6 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,826.5 | 1,211.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,120.0 | 908.0 | 2.33× faster |
| diag | 3 elements | 672.9 | 288.1 | 2.34× faster |
| integer operator.remainder | 3 elements, int64 | 230.8 | 98.7 | 2.34× faster |
| arccos | 1,024 elements | 3,723.0 | 1,591.2 | 2.34× faster |
| unravel index | 3 elements | 431.6 | 183.9 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,530.0 | 3,634.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,725.5 | 1,161.0 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,781.5 | 3,735.0 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,782.0 | 3,735.0 | 2.35× faster |
| Output reuse: add | 8 × 3, float64 | 398.5 | 169.4 | 2.35× faster |
| Output reuse: subtract | 8 × 3, float64 | 398.5 | 169.4 | 2.35× faster |
| Output reuse: minimum | 8 × 3, float64 | 398.5 | 169.4 | 2.35× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,018.5 | 858.0 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,018.5 | 858.0 | 2.35× faster |
| Output reuse: multiply | 8 × 3, float64 | 398.6 | 169.4 | 2.35× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,019.0 | 858.0 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,019.0 | 858.0 | 2.35× faster |
| abs | 3 elements | 188.1 | 79.9 | 2.35× faster |
| 3D vector absolute value | pre-existing rows | 196.6 | 83.5 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,244.0 | 1,376.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,624.0 | 1,111.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,624.0 | 1,110.5 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,624.5 | 1,110.5 | 2.36× faster |
| column stack | 3 elements | 984.9 | 416.7 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,624.0 | 1,110.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,624.0 | 1,110.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,624.0 | 1,110.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,624.0 | 1,110.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,624.5 | 1,110.0 | 2.36× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,490.0 | 2,321.6 | 2.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,625.0 | 1,110.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,625.0 | 1,110.0 | 2.36× faster |
| atleast 2d | 1,024 elements | 331.4 | 140.1 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,791.0 | 4,139.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,867.5 | 787.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,918.0 | 808.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,918.0 | 808.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,918.0 | 808.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,918.0 | 808.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,918.0 | 808.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,918.0 | 808.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,918.0 | 808.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,918.0 | 808.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,918.0 | 808.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,918.0 | 808.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,918.0 | 808.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,918.0 | 808.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,918.0 | 808.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,918.0 | 808.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,918.0 | 808.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,918.0 | 808.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,918.0 | 808.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,918.0 | 808.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,918.0 | 808.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,918.0 | 808.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,918.0 | 808.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,918.0 | 808.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,918.0 | 808.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,918.0 | 808.0 | 2.37× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,918.0 | 808.0 | 2.37× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,918.0 | 808.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,918.0 | 808.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,918.0 | 808.0 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,630.5 | 3,634.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,918.0 | 807.5 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,918.0 | 807.5 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,918.0 | 807.5 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,918.0 | 807.5 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,918.0 | 807.5 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,918.0 | 807.5 | 2.38× faster |
| hypot | 1,024 elements | 3,575.0 | 1,504.8 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,917.5 | 807.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,868.0 | 786.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,868.0 | 786.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,918.0 | 807.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,918.0 | 807.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,918.0 | 807.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,918.0 | 807.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,918.0 | 807.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,918.0 | 807.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,918.0 | 807.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,918.0 | 807.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,918.0 | 807.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,918.0 | 807.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,918.0 | 807.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,918.0 | 807.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,918.0 | 807.0 | 2.38× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,301.7 | 966.5 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,458.0 | 1,032.0 | 2.38× faster |
| reshape | 1,024 elements | 441.6 | 185.4 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,129.0 | 1,313.0 | 2.38× faster |
| atleast 2d | 3 elements | 332.9 | 139.6 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,129.0 | 1,312.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,129.0 | 1,312.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,129.0 | 1,312.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,129.0 | 1,312.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,129.0 | 1,312.0 | 2.38× faster |
| absolute | 3 elements | 191.9 | 80.4 | 2.39× faster |
| bitwise invert | 1,024 elements | 380.1 | 159.1 | 2.39× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,381.5 | 1,413.0 | 2.39× faster |
| integer operator.greater equal | 3 elements, int64 | 235.3 | 98.2 | 2.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,706.0 | 6,965.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,423.0 | 1,010.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,423.0 | 1,010.0 | 2.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,769.5 | 737.5 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,359.0 | 983.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,480.0 | 3,533.0 | 2.40× faster |
| integer operator.less | 3 elements, int64 | 238.6 | 99.4 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,842.0 | 4,088.0 | 2.41× faster |
| integer operator.equal | 3 elements, int64 | 238.4 | 99.0 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,675.0 | 1,110.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,488.5 | 3,936.0 | 2.41× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.5 | 169.4 | 2.41× faster |
| Arguments: reshape copy | 8 × 3, float64 | 712.7 | 295.4 | 2.41× faster |
| integer operator.positive | 1,024 elements, int64 | 385.7 | 159.7 | 2.42× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,387.0 | 3,886.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,782.0 | 3,634.0 | 2.42× faster |
| bitwise not | 1,024 elements | 380.9 | 157.6 | 2.42× faster |
| Output reuse: copysign | 512 × 3, float64 | 916.7 | 378.6 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,539.0 | 3,937.0 | 2.42× faster |
| pow | 3 elements | 229.7 | 94.8 | 2.42× faster |
| diagonal | 32 × 32 | 457.0 | 188.4 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,671.0 | 688.5 | 2.43× faster |
| searchsorted | 1,024 elements | 7,953.2 | 3,276.1 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,342.0 | 1,376.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,432.0 | 1,413.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,432.0 | 1,413.0 | 2.43× faster |
| integer operator.less equal | 3 elements, int64 | 241.2 | 99.3 | 2.43× faster |
| frombuffer | 3 elements | 187.9 | 77.3 | 2.43× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,085.0 | 3,735.0 | 2.43× faster |
| invert | 1,024 elements | 384.6 | 158.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,968.0 | 808.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,968.0 | 808.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,968.0 | 808.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,968.0 | 808.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,968.0 | 808.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,968.0 | 808.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,968.0 | 808.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,968.5 | 808.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,968.5 | 808.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,968.5 | 808.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,968.0 | 807.5 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,968.0 | 807.5 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,968.5 | 807.5 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,968.0 | 807.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,968.0 | 807.0 | 2.44× faster |
| integer operator.not equal | 3 elements, int64 | 241.7 | 99.1 | 2.44× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,331.0 | 1,363.0 | 2.44× faster |
| count nonzero | 3 elements | 193.9 | 79.3 | 2.45× faster |
| power | 3 elements | 229.9 | 94.0 | 2.45× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,387.0 | 3,836.0 | 2.45× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,388.0 | 3,836.0 | 2.45× faster |
| floor | 3 elements | 191.3 | 78.1 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,530.0 | 3,482.0 | 2.45× faster |
| frombuffer | 1,024 elements | 189.4 | 77.3 | 2.45× faster |
| integer operator.negative | 3 elements, int64 | 208.8 | 85.1 | 2.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,725.5 | 1,110.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,725.5 | 1,110.0 | 2.46× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,726.0 | 1,110.0 | 2.46× faster |
| round.decimals | 1,024 elements | 1,814.2 | 738.1 | 2.46× faster |
| pow | 1,024 elements | 6,049.1 | 2,459.3 | 2.46× faster |
| arange | 3 elements | 235.9 | 95.9 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,230.0 | 1,313.0 | 2.46× faster |
| full | 1,024 elements | 597.1 | 242.7 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,230.0 | 1,312.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,230.0 | 1,312.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,230.0 | 1,312.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,230.0 | 1,312.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,230.0 | 1,312.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,230.0 | 1,312.0 | 2.46× faster |
| divmod | 1,024 elements | 4,402.8 | 1,787.4 | 2.46× faster |
| ceil | 3 elements | 191.4 | 77.7 | 2.46× faster |
| add | 3 elements | 207.5 | 84.2 | 2.46× faster |
| Output reuse: right shift | 512 × 3, int64 | 687.5 | 278.9 | 2.47× faster |
| Array method: max | 3 elements | 317.1 | 128.6 | 2.47× faster |
| 2D vector unary plus | pre-existing rows | 210.2 | 85.1 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,239.0 | 1,716.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,239.5 | 1,716.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,240.0 | 1,716.0 | 2.47× faster |
| variable-count repeat | 512 elements, int64, contiguous | 8,984.0 | 3,634.0 | 2.47× faster |
| Array method: min | 3 elements | 314.9 | 127.2 | 2.48× faster |
| 3D vector unary plus | pre-existing rows | 210.4 | 84.9 | 2.48× faster |
| array equiv | 1,024 elements | 1,089.0 | 439.1 | 2.48× faster |
| power | 1,024 elements | 6,080.7 | 2,450.5 | 2.48× faster |
| Output reuse: greater equal | 8 × 3, float64 | 408.5 | 164.4 | 2.48× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,792.0 | 3,936.0 | 2.49× faster |
| diag | 32 elements | 836.3 | 335.9 | 2.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,026.7 | 412.0 | 2.49× faster |
| around.decimals | 3 elements | 1,330.3 | 533.8 | 2.49× faster |
| flip | 3 elements | 307.0 | 123.1 | 2.49× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,018.0 | 808.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,966.0 | 787.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,018.5 | 808.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,018.5 | 808.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,018.5 | 808.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,018.5 | 808.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,019.0 | 808.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,019.0 | 808.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,019.0 | 808.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,019.0 | 808.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,019.0 | 808.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,019.0 | 808.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,019.0 | 808.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,019.0 | 808.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,019.0 | 808.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,019.0 | 808.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,019.0 | 808.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,019.0 | 808.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,019.0 | 808.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,019.0 | 808.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,018.0 | 807.5 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,018.0 | 807.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,018.0 | 807.5 | 2.50× faster |
| Output reuse: left shift | 512 × 3, int64 | 697.4 | 279.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,018.5 | 807.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,019.0 | 807.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,019.0 | 807.5 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,019.0 | 807.5 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,019.0 | 807.5 | 2.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,038.0 | 1,615.0 | 2.50× faster |
| Output reuse: equal | 8 × 3, float64 | 398.6 | 159.4 | 2.50× faster |
| integer operator.absolute | 3 elements, int64 | 207.6 | 83.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,018.5 | 807.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,966.0 | 786.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,966.0 | 786.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,019.0 | 807.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,019.0 | 807.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,019.0 | 807.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,019.0 | 807.0 | 2.50× faster |
| Output reuse: log | 512 × 3, float64 | 4,513.6 | 1,803.4 | 2.50× faster |
| integer operator.invert | 3 elements, int64 | 237.6 | 94.9 | 2.50× faster |
| operator.floordiv | 1,024 elements | 1,016.5 | 406.0 | 2.50× faster |
| integer operator.absolute | 1,024 elements, int64 | 392.8 | 156.8 | 2.51× faster |
| array equal | 1,024 elements | 896.2 | 356.9 | 2.51× faster |
| Array method: prod | 3 elements | 376.8 | 150.0 | 2.51× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,513.6 | 1,793.5 | 2.52× faster |
| vstack | 3 elements | 1,086.5 | 430.6 | 2.52× faster |
| subtract | 3 elements | 205.4 | 81.4 | 2.52× faster |
| around.decimals | 1,024 elements | 1,817.2 | 719.2 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,331.0 | 1,313.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,331.0 | 1,313.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,331.5 | 1,313.0 | 2.54× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 973.2 | 383.4 | 2.54× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,488.0 | 3,735.0 | 2.54× faster |
| squeeze | 1 × 3 | 202.9 | 79.7 | 2.55× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,826.5 | 1,110.0 | 2.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,791.0 | 3,836.0 | 2.55× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,522.0 | 1,770.0 | 2.55× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,522.0 | 1,770.0 | 2.55× faster |
| Arguments: full like shape | 512 × 3, float64 | 967.8 | 378.7 | 2.56× faster |
| integer divmod | 1,024 elements, int64 | 1,638.9 | 640.4 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,069.0 | 808.0 | 2.56× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,069.5 | 808.0 | 2.56× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,435.6 | 560.3 | 2.56× faster |
| Output reuse: not equal | 8 × 3, float64 | 408.5 | 159.4 | 2.56× faster |
| Output reuse: less | 8 × 3, float64 | 408.5 | 159.4 | 2.56× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.5 | 159.4 | 2.56× faster |
| Output reuse: greater | 8 × 3, float64 | 408.5 | 159.4 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,069.0 | 807.0 | 2.56× faster |
| fliplr | 3 elements | 237.7 | 92.7 | 2.56× faster |
| bool | scalar 1,024 | 158.5 | 61.8 | 2.56× faster |
| log2 | 1,024 elements | 3,198.3 | 1,246.0 | 2.57× faster |
| round.decimals | 3 elements | 1,370.1 | 533.3 | 2.57× faster |
| integer operator.invert | 1,024 elements, int64 | 394.1 | 153.4 | 2.57× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,374.5 | 534.8 | 2.57× faster |
| 2D vector negation | pre-existing rows | 206.7 | 80.4 | 2.57× faster |
| operator.divmod | 1,024 elements | 1,688.1 | 656.5 | 2.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,726.0 | 1,060.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,817.0 | 706.5 | 2.57× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 682.1 | 264.9 | 2.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,381.5 | 1,313.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,952.0 | 4,239.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,129.0 | 1,211.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,129.5 | 1,211.0 | 2.58× faster |
| shape | 1,024 elements | 156.0 | 60.3 | 2.59× faster |
| reshape | 3 elements | 433.6 | 167.5 | 2.59× faster |
| Output reuse: sin | 512 × 3, float64 | 5,001.8 | 1,927.9 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,624.0 | 1,010.0 | 2.60× faster |
| multiply | 3 elements | 212.3 | 81.7 | 2.60× faster |
| Arguments: unique equal nan | 512 elements | 6,078.3 | 2,337.8 | 2.60× faster |
| Output reuse: concatenate | 8 × 3, float64 | 777.2 | 298.9 | 2.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,556.0 | 983.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,625.0 | 1,009.5 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,624.0 | 1,009.0 | 2.60× faster |
| log | 1,024 elements | 3,063.3 | 1,177.7 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 1,009.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,625.0 | 1,009.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 1,009.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,625.0 | 1,009.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 1,009.0 | 2.60× faster |
| Output reuse: logical not | 512 × 3, float64 | 817.1 | 313.8 | 2.60× faster |
| bool | scalar 3 | 161.0 | 61.8 | 2.61× faster |
| 3D vector negation | pre-existing rows | 209.3 | 80.2 | 2.61× faster |
| Arguments: ones like shape | 512 × 3, float64 | 988.1 | 378.6 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,432.0 | 1,313.0 | 2.61× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,342.0 | 1,278.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,432.0 | 1,312.0 | 2.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,044.0 | 3,836.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,552.0 | 2,120.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,552.0 | 2,120.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,551.0 | 2,119.0 | 2.62× faster |
| where(condition): 2d | 512 × 2 | 3,529.2 | 1,346.8 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,119.0 | 808.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,120.0 | 808.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,120.0 | 808.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,120.0 | 808.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,599.0 | 4,038.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,599.0 | 4,037.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,120.0 | 807.0 | 2.63× faster |
| transpose | 16 × 64 | 266.1 | 101.2 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,094.0 | 3,836.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,902.0 | 4,139.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,451.0 | 2,069.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,902.0 | 4,138.0 | 2.63× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 998.3 | 378.6 | 2.64× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,025.1 | 766.8 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,398.0 | 3,937.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,735.0 | 1,413.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,735.0 | 1,413.0 | 2.64× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,867.0 | 706.0 | 2.64× faster |
| integer greater equal | 3 elements, int64 | 253.9 | 96.0 | 2.64× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,410.0 | 2,423.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,952.0 | 4,138.0 | 2.65× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 448.4 | 169.4 | 2.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,675.0 | 1,010.0 | 2.65× faster |
| sin out | 512 elements | 1,958.3 | 736.8 | 2.66× faster |
| arctan2 | 1,024 elements | 6,999.3 | 2,632.3 | 2.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,146.0 | 1,180.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,230.0 | 1,211.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,145.0 | 1,179.0 | 2.67× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 291.7 | 109.2 | 2.67× faster |
| eye | 32 × 32 | 858.8 | 321.0 | 2.68× faster |
| broadcast arrays | 3 elements | 791.0 | 295.6 | 2.68× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,710.5 | 639.0 | 2.68× faster |
| sinh | 1,024 elements | 5,470.6 | 2,043.0 | 2.68× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,081.3 | 403.0 | 2.68× faster |
| diagonal | 1 × 3 | 443.1 | 164.5 | 2.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,129.0 | 1,161.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,130.0 | 1,161.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,725.0 | 1,010.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,725.0 | 1,010.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,725.0 | 1,010.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,725.5 | 1,010.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,726.0 | 1,010.0 | 2.70× faster |
| Output reuse: positive | 512 × 3, float64 | 727.3 | 269.0 | 2.70× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 458.3 | 169.4 | 2.71× faster |
| Output reuse: right shift | 8 × 3, int64 | 458.3 | 169.4 | 2.71× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,428.2 | 896.4 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,397.1 | 3,836.0 | 2.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,572.9 | 580.0 | 2.71× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,377.7 | 1,245.5 | 2.71× faster |
| eye | 2 × 2 | 630.0 | 232.3 | 2.71× faster |
| divmod | 3 elements | 483.9 | 178.4 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,918.0 | 707.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,918.0 | 707.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,918.0 | 707.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,918.0 | 707.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,918.0 | 707.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,918.0 | 707.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,918.0 | 707.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,918.0 | 706.0 | 2.72× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,918.0 | 706.0 | 2.72× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,918.0 | 706.0 | 2.72× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,056.1 | 388.6 | 2.72× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,848.1 | 678.3 | 2.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,949.0 | 1,081.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,949.0 | 1,081.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,029.0 | 1,110.0 | 2.73× faster |
| Arguments: take clip | 8 × 3, float64 | 722.8 | 264.8 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,299.8 | 3,038.9 | 2.73× faster |
| transpose | 1 × 3 | 276.6 | 101.2 | 2.73× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,828.5 | 668.4 | 2.74× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,624.0 | 959.0 | 2.74× faster |
| ones | 1,024 elements | 659.4 | 240.9 | 2.74× faster |
| array equiv | 3 elements | 876.7 | 320.0 | 2.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,563.0 | 570.2 | 2.74× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,331.0 | 1,211.0 | 2.75× faster |
| in-place mod | 1,024 elements | 2,240.0 | 814.0 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,259.0 | 2,271.0 | 2.76× faster |
| Output reuse: sum | 512 × 3, float64 | 4,065.2 | 1,474.7 | 2.76× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,926.8 | 698.0 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,855.0 | 2,120.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,599.0 | 3,836.0 | 2.76× faster |
| integer operator.greater | 3 elements, int64 | 265.6 | 96.1 | 2.76× faster |
| 3D vector addition | pre-existing rows | 227.4 | 82.2 | 2.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,536.0 | 5,249.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,079.0 | 1,110.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,649.5 | 3,836.0 | 2.78× faster |
| unravel index | 1,024 elements | 1,671.2 | 600.6 | 2.78× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,968.5 | 706.0 | 2.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,700.0 | 3,835.0 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,293.5 | 1,179.0 | 2.79× faster |
| outer | 1,024 elements | 5,444.2 | 1,944.3 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,752.5 | 983.0 | 2.80× faster |
| Array method: any | 3 elements | 617.0 | 220.3 | 2.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,956.0 | 2,120.0 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,955.0 | 2,119.5 | 2.81× faster |
| Output reuse: left shift | 8 × 3, int64 | 448.4 | 159.4 | 2.81× faster |
| full like | 1,024 elements | 742.1 | 263.7 | 2.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,801.0 | 3,836.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,129.0 | 1,111.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,129.0 | 1,111.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,129.0 | 1,111.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,129.0 | 1,111.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,129.0 | 1,111.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,130.0 | 1,111.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,130.0 | 1,111.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,258.5 | 2,221.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,258.5 | 2,221.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,129.0 | 1,110.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,130.0 | 1,110.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,130.0 | 1,110.0 | 2.82× faster |
| integer operator.positive | 3 elements, int64 | 224.5 | 79.4 | 2.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,432.0 | 1,211.0 | 2.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,574.0 | 908.0 | 2.83× faster |
| sort | 3 elements, non-monotonic | 476.5 | 168.0 | 2.84× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 538.0 | 189.3 | 2.84× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,637.0 | 1,278.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,735.0 | 1,312.0 | 2.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,019.0 | 707.0 | 2.86× faster |
| flip | 1,024 elements | 300.5 | 105.2 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,949.0 | 1,032.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,180.0 | 1,111.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,180.0 | 1,111.0 | 2.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,180.0 | 1,111.0 | 2.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,359.0 | 2,221.0 | 2.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,227.5 | 1,475.0 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,663.0 | 2,321.5 | 2.87× faster |
| trace | 32 × 32 | 627.0 | 218.3 | 2.87× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 458.3 | 159.5 | 2.87× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,624.0 | 908.0 | 2.89× faster |
| Arguments: index range | 512 × 3, float64 | 15,967.4 | 5,521.1 | 2.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,928.0 | 1,010.0 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,851.0 | 983.0 | 2.90× faster |
| random.randint | 1,024 elements | 7,460.7 | 2,570.3 | 2.90× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,230.0 | 1,111.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,230.0 | 1,111.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,230.0 | 1,110.0 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,533.0 | 1,211.0 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,533.0 | 1,211.0 | 2.92× faster |
| Arguments: take wrap | 8 × 3, float64 | 743.2 | 254.7 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,836.0 | 1,312.5 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,426.0 | 4,593.0 | 2.92× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,015.0 | 688.0 | 2.93× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,015.5 | 688.0 | 2.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,325.0 | 1,475.0 | 2.93× faster |
| shape | 3 elements | 176.9 | 60.3 | 2.93× faster |
| nanmin | 1,024 elements, finite/NaN | 1,537.6 | 521.8 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,653.0 | 1,918.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,653.0 | 1,918.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,956.0 | 2,019.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,956.0 | 2,019.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,956.0 | 2,019.0 | 2.95× faster |
| all | 1,024 elements | 1,125.7 | 381.5 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,280.5 | 1,111.0 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,561.0 | 2,221.0 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,561.0 | 2,221.0 | 2.95× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,446.4 | 1,502.5 | 2.96× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 783.9 | 264.8 | 2.96× faster |
| 2D vector component-wise multiplication | pre-existing rows | 229.0 | 77.3 | 2.96× faster |
| int64 | scalar 1,024 | 185.4 | 62.3 | 2.98× faster |
| Output reuse: clip | 8 × 3, float64 | 1,245.4 | 418.4 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,526.5 | 4,543.0 | 2.98× faster |
| trace | 1 × 3 | 635.0 | 212.8 | 2.98× faster |
| intp | scalar 1,024 | 183.4 | 61.3 | 2.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,028.0 | 1,010.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,028.0 | 1,010.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,028.0 | 1,010.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,244.0 | 1,082.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,029.0 | 1,010.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,753.0 | 1,918.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,028.0 | 1,009.5 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,056.0 | 2,019.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,662.0 | 2,221.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,057.0 | 2,019.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,173.0 | 4,391.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,655.0 | 885.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,331.0 | 1,110.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,331.0 | 1,110.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,331.0 | 1,110.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,028.0 | 1,009.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,028.0 | 1,009.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,332.0 | 1,110.0 | 3.00× faster |
| Array method: sum | 1,024 elements | 456.2 | 151.7 | 3.01× faster |
| 3D vector subtraction | pre-existing rows | 232.4 | 77.1 | 3.01× faster |
| intp | scalar 3 | 183.4 | 60.8 | 3.02× faster |
| array equal | 3 elements | 718.2 | 237.7 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,425.5 | 4,442.0 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,426.0 | 4,441.5 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,122.0 | 4,340.5 | 3.02× faster |
| int64 | scalar 3 | 183.9 | 60.8 | 3.02× faster |
| Arguments: interp period | 512 elements | 8,282.6 | 2,730.0 | 3.03× faster |
| broadcast arrays | 1,024 elements | 808.9 | 266.6 | 3.03× faster |
| frombuffer.offset | 3 elements | 353.9 | 116.6 | 3.04× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,076.5 | 353.9 | 3.04× faster |
| 2D vector subtraction | pre-existing rows | 233.4 | 76.7 | 3.04× faster |
| frombuffer.offset | 1,024 elements | 356.4 | 117.1 | 3.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 332.6 | 109.2 | 3.05× faster |
| isneginf | 1,024 elements | 1,098.5 | 359.9 | 3.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,596.4 | 522.8 | 3.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,776.0 | 909.0 | 3.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,703.5 | 885.0 | 3.05× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,946.5 | 634.1 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,021.5 | 4,239.0 | 3.07× faster |
| fliplr | 1,024 elements | 242.2 | 78.8 | 3.07× faster |
| Output reuse: stack | 8 × 3, float64 | 1,474.6 | 478.3 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,853.1 | 601.0 | 3.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,548.3 | 501.4 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,432.0 | 1,110.0 | 3.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,432.0 | 1,110.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,955.0 | 1,918.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,955.0 | 1,918.0 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,173.0 | 4,239.0 | 3.11× faster |
| logical xor | 1,024 elements | 782.4 | 251.6 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,652.0 | 1,817.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,753.0 | 885.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,653.0 | 1,817.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,653.0 | 1,816.5 | 3.11× faster |
| positive | 1,024 elements | 510.1 | 163.9 | 3.11× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,523.0 | 808.0 | 3.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,785.5 | 1,212.0 | 3.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,309.0 | 2,019.0 | 3.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,785.5 | 1,211.0 | 3.13× faster |
| matmul | 3 elements | 386.1 | 123.5 | 3.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,523.0 | 807.0 | 3.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,523.0 | 807.0 | 3.13× faster |
| arange | 1,024 elements | 534.1 | 170.6 | 3.13× faster |
| integer pow | 1,024 elements, int64 | 1,476.0 | 471.0 | 3.13× faster |
| Arguments: searchsorted right | 512 elements | 702.5 | 224.1 | 3.13× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,621.0 | 1,474.0 | 3.14× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,160.9 | 369.5 | 3.14× faster |
| stack | 1,024 elements | 1,576.0 | 501.6 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,220.5 | 706.0 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,359.0 | 2,019.0 | 3.15× faster |
| count nonzero | 1,024 elements | 433.6 | 137.6 | 3.15× faster |
| integer power | 1,024 elements, int64 | 1,255.8 | 397.8 | 3.16× faster |
| ix  | 1,024 elements | 1,483.1 | 469.8 | 3.16× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,868.3 | 590.8 | 3.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,835.5 | 1,212.0 | 3.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,836.0 | 1,212.0 | 3.17× faster |
| broadcast shapes | 1,024 elements | 752.6 | 237.2 | 3.17× faster |
| Arguments: index range | 8 × 3, float64 | 1,293.0 | 407.5 | 3.17× faster |
| Output reuse: std | 512 × 3, float64 | 13,211.9 | 4,154.9 | 3.18× faster |
| random.rand | 3 elements | 360.0 | 113.2 | 3.18× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,046.2 | 328.8 | 3.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,533.0 | 1,110.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,533.0 | 1,110.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,533.0 | 1,110.0 | 3.18× faster |
| Output reuse: round | 512 × 3, float64 | 856.9 | 269.0 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,230.0 | 1,010.0 | 3.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,460.0 | 2,019.0 | 3.20× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,145.5 | 983.0 | 3.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,359.0 | 737.0 | 3.20× faster |
| flatnonzero | 3 elements | 643.5 | 200.9 | 3.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,169.6 | 4,105.2 | 3.21× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,685.7 | 524.9 | 3.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,928.0 | 909.0 | 3.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,583.0 | 1,110.0 | 3.23× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,266.3 | 4,105.2 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,432.0 | 1,060.0 | 3.24× faster |
| integer operator.power | 1,024 elements, int64 | 1,299.0 | 401.0 | 3.24× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,937.0 | 1,212.0 | 3.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,937.0 | 1,211.5 | 3.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,936.0 | 1,211.0 | 3.25× faster |
| Array protocol: iter | 3 int64 elements | 382.9 | 117.7 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,633.5 | 1,111.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,633.5 | 1,111.0 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 14,984.7 | 4,579.1 | 3.27× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,633.5 | 1,110.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,634.0 | 1,110.0 | 3.27× faster |
| Array method: prod | 1,024 elements | 1,405.0 | 428.1 | 3.28× faster |
| Output reuse: argmax | 8 × 3, float64 | 687.5 | 209.2 | 3.29× faster |
| argmax | 1,024 elements | 906.6 | 275.1 | 3.30× faster |
| linspace: dtype=float64 | 512 samples | 2,787.0 | 845.4 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,331.0 | 1,010.0 | 3.30× faster |
| Arguments: searchsorted right | 8 elements | 671.9 | 203.7 | 3.30× faster |
| Array method: sum | 3 elements | 296.6 | 89.9 | 3.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,331.0 | 1,009.0 | 3.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,331.0 | 1,009.0 | 3.30× faster |
| Arguments: index tuple | 8 × 3, float64 | 946.9 | 285.2 | 3.32× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 778.9 | 234.3 | 3.32× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 880.6 | 264.8 | 3.33× faster |
| Array method: any | 1,024 elements | 740.6 | 222.3 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,028.5 | 909.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,037.0 | 1,211.5 | 3.33× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,043.0 | 1,813.4 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,028.0 | 908.5 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,028.0 | 908.0 | 3.33× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 885.8 | 264.9 | 3.34× faster |
| Arguments: full like shape | 8 × 3, float64 | 783.9 | 234.3 | 3.35× faster |
| Arguments: ones like shape | 8 × 3, float64 | 784.0 | 234.3 | 3.35× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,232.5 | 4,239.0 | 3.36× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,621.0 | 1,376.0 | 3.36× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,621.0 | 1,376.0 | 3.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,818.7 | 540.6 | 3.36× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,759.7 | 521.0 | 3.38× faster |
| 2D vector addition | indexed row, tuple as left operand | 454.8 | 134.6 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,441.0 | 1,312.0 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,441.0 | 1,312.0 | 3.38× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,441.0 | 1,312.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,533.5 | 452.2 | 3.39× faster |
| cumprod | 1,024 elements | 3,735.5 | 1,100.3 | 3.39× faster |
| Arguments: index tuple | 512 × 3, float64 | 947.4 | 279.0 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,432.0 | 1,010.0 | 3.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,432.0 | 1,009.0 | 3.40× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 728.0 | 214.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,359.0 | 688.0 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,719.0 | 1,376.0 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,719.0 | 1,376.0 | 3.43× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.0 | 77.4 | 3.44× faster |
| meshgrid | two 32-element vectors | 6,670.8 | 1,939.8 | 3.44× faster |
| identity | 32 × 32 | 1,173.8 | 340.4 | 3.45× faster |
| squared distance | 1,024 elements | 1,060.3 | 307.3 | 3.45× faster |
| moveaxis | 1 × 3 | 1,743.5 | 504.9 | 3.45× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,563.0 | 452.2 | 3.46× faster |
| Output reuse: mean | 512 × 3, float64 | 5,111.4 | 1,474.7 | 3.47× faster |
| Arguments: std correction | 512 × 3, float64 | 13,919.9 | 4,015.4 | 3.47× faster |
| integer mod | 1,024 elements, int64 | 1,394.5 | 402.2 | 3.47× faster |
| Arguments: fromiter count | 512 Python integers | 6,083.3 | 1,752.1 | 3.47× faster |
| integer remainder | 1,024 elements, int64 | 1,383.5 | 396.0 | 3.49× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,533.0 | 1,010.0 | 3.50× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,603.6 | 458.4 | 3.50× faster |
| Output reuse: argmin | 8 × 3, float64 | 697.4 | 199.3 | 3.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,533.0 | 1,009.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,533.0 | 1,009.0 | 3.50× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 440.5 | 125.8 | 3.50× faster |
| integer operator.matmul | 3 elements, int64 | 396.6 | 113.2 | 3.50× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,710.6 | 1,913.1 | 3.51× faster |
| diff | 1,024 elements | 1,437.9 | 407.7 | 3.53× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,422.2 | 402.8 | 3.53× faster |
| normalize | 1,024 elements | 1,856.0 | 524.7 | 3.54× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,869.2 | 528.1 | 3.54× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,740.0 | 491.5 | 3.54× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,010.0 | 3.55× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 441.4 | 124.0 | 3.56× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 460.0 | 129.0 | 3.57× faster |
| mod | 1,024 elements | 4,125.8 | 1,156.5 | 3.57× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,813.4 | 508.2 | 3.57× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,474.6 | 412.9 | 3.57× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,340.5 | 1,211.5 | 3.58× faster |
| vecdot | 3 elements | 343.9 | 95.7 | 3.59× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 459.0 | 127.6 | 3.60× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 458.4 | 127.4 | 3.60× faster |
| ones like | 1,024 elements | 878.7 | 244.2 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,634.0 | 1,009.5 | 3.60× faster |
| ravel multi index | 3 elements | 522.3 | 145.0 | 3.60× faster |
| remainder | 1,024 elements | 4,162.9 | 1,151.3 | 3.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,744.0 | 1,312.0 | 3.62× faster |
| 2D vector addition | indexed row, tuple as right operand | 462.5 | 127.7 | 3.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,851.0 | 787.0 | 3.62× faster |
| moveaxis | 16 × 64 | 1,822.2 | 502.9 | 3.62× faster |
| diff | 3 elements | 1,230.1 | 338.9 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 451.5 | 124.1 | 3.64× faster |
| log10 | 1,024 elements | 4,657.7 | 1,278.9 | 3.64× faster |
| stack | 3 elements | 1,174.3 | 322.1 | 3.65× faster |
| Output reuse: radians | 512 × 3, float64 | 1,454.7 | 398.5 | 3.65× faster |
| fromiter | 1,024 elements | 12,407.0 | 3,387.1 | 3.66× faster |
| 3D vector addition | indexed row, tuple as right operand | 478.9 | 130.3 | 3.68× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 396.4 | 107.7 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 454.8 | 123.5 | 3.68× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 462.2 | 125.5 | 3.68× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 474.7 | 128.6 | 3.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,470.0 | 2,019.0 | 3.70× faster |
| where | 3 elements | 436.7 | 118.0 | 3.70× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 470.6 | 127.0 | 3.71× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,277.9 | 344.1 | 3.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,624.0 | 706.0 | 3.72× faster |
| ix  | 3 elements | 1,480.1 | 397.5 | 3.72× faster |
| identity | 2 × 2 | 938.0 | 251.7 | 3.73× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,938.0 | 1,324.3 | 3.73× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,449.7 | 388.6 | 3.73× faster |
| linalg.norm | 1,024 elements | 1,181.1 | 316.2 | 3.74× faster |
| linspace: dtype=int64 | 512 samples | 3,352.2 | 894.6 | 3.75× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 466.6 | 124.5 | 3.75× faster |
| linspace: dtype=bool | 512 samples | 3,032.7 | 806.1 | 3.76× faster |
| rollaxis | 1 × 3 | 429.6 | 114.1 | 3.77× faster |
| linspace: retstep=True | 512 samples | 2,634.6 | 698.0 | 3.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,432.0 | 909.0 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,432.0 | 909.0 | 3.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,432.0 | 909.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,296.5 | 2,725.0 | 3.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,342.0 | 884.0 | 3.78× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,070.2 | 1,076.1 | 3.78× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.0 | 295.4 | 3.79× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,080.2 | 1,076.1 | 3.79× faster |
| take | 3 elements | 582.1 | 153.5 | 3.79× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,631.0 | 2,271.0 | 3.80× faster |
| broadcast shapes | 3 elements | 771.5 | 202.4 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,397.5 | 2,725.5 | 3.81× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,479.0 | 2,220.0 | 3.82× faster |
| where | 1,024 elements | 964.7 | 252.5 | 3.82× faster |
| matmul | 1,024 elements | 755.7 | 197.0 | 3.84× faster |
| rollaxis | 16 × 64 | 440.1 | 114.6 | 3.84× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,662.1 | 1,982.8 | 3.86× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,548.0 | 2,726.0 | 3.87× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,504.0 | 388.3 | 3.87× faster |
| 2D vector subtraction | existing row, tuple as left operand | 378.2 | 97.6 | 3.88× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,828.5 | 471.8 | 3.88× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,127.2 | 1,578.9 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,533.0 | 909.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,533.0 | 908.5 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,533.0 | 908.0 | 3.89× faster |
| 2D vector addition | existing row, tuple as left operand | 378.6 | 97.3 | 3.89× faster |
| 3D vector addition | indexed row, tuple as left operand | 475.2 | 121.6 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,744.0 | 1,212.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,700.0 | 2,725.0 | 3.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 378.7 | 96.4 | 3.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 381.1 | 96.6 | 3.95× faster |
| zeros like: dtype=int | 8 elements | 698.0 | 176.9 | 3.95× faster |
| hstack | 1,024 elements | 1,197.6 | 303.2 | 3.95× faster |
| 2D vector subtraction | existing row, tuple as right operand | 383.7 | 96.7 | 3.97× faster |
| Array protocol: reversed | 1,024 int64 elements | 18,875.5 | 4,749.8 | 3.97× faster |
| isposinf | 1,024 elements | 1,223.6 | 307.5 | 3.98× faster |
| 3D vector addition | existing row, tuple as left operand | 393.8 | 98.9 | 3.98× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 367.8 | 92.3 | 3.98× faster |
| deg2rad | 1,024 elements | 985.7 | 247.1 | 3.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,634.0 | 909.0 | 4.00× faster |
| radians | 1,024 elements | 993.6 | 248.5 | 4.00× faster |
| zeros like: dtype=bool | 8 elements | 707.8 | 177.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,038.0 | 1,009.5 | 4.00× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,415.9 | 1,100.2 | 4.01× faster |
| 2D vector addition | existing row, tuple as right operand | 384.6 | 95.8 | 4.01× faster |
| integer divide | 3 elements, int64 | 458.4 | 113.9 | 4.02× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 383.8 | 95.3 | 4.03× faster |
| repeat | 1,024 elements | 1,579.0 | 391.8 | 4.03× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 375.2 | 93.0 | 4.03× faster |
| 3D vector subtraction | existing row, tuple as left operand | 397.0 | 98.2 | 4.04× faster |
| integer true divide | 3 elements, int64 | 464.2 | 114.7 | 4.05× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,210.5 | 299.0 | 4.05× faster |
| zeros like: dtype=float | 8 elements | 698.0 | 172.1 | 4.06× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 518.4 | 127.5 | 4.07× faster |
| ptp | 1,024 elements | 1,301.4 | 320.0 | 4.07× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,215.6 | 298.9 | 4.07× faster |
| degrees | 1,024 elements | 985.0 | 241.9 | 4.07× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,877.0 | 706.5 | 4.07× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 395.0 | 96.9 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,210.0 | 1,278.0 | 4.08× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,072.5 | 508.2 | 4.08× faster |
| Array method: all | 3 elements | 537.7 | 131.7 | 4.08× faster |
| rad2deg | 1,024 elements | 995.5 | 242.9 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,138.0 | 1,009.0 | 4.10× faster |
| 3D vector addition | existing row, tuple as right operand | 400.2 | 97.4 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,735.0 | 909.0 | 4.11× faster |
| 3D vector subtraction | existing row, tuple as right operand | 402.9 | 97.7 | 4.12× faster |
| full | 3 elements | 411.2 | 99.7 | 4.12× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,464.8 | 353.9 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,928.0 | 707.0 | 4.14× faster |
| zeros like: dtype=bool | 512 elements | 737.3 | 176.9 | 4.17× faster |
| Array protocol: iter | 1,024 int64 elements | 19,134.2 | 4,588.1 | 4.17× faster |
| interp | 1,024 elements | 2,786.6 | 666.9 | 4.18× faster |
| expand dims | 1,024 elements | 1,031.2 | 246.2 | 4.19× faster |
| Output reuse: amax | 512 × 3, float64 | 7,223.7 | 1,723.7 | 4.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,239.0 | 1,009.0 | 4.20× faster |
| integer operator.true divide | 3 elements, int64 | 479.8 | 114.2 | 4.20× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,479.0 | 2,018.0 | 4.20× faster |
| full like | 3 elements | 523.8 | 124.6 | 4.20× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 395.9 | 94.1 | 4.21× faster |
| Output reuse: var | 512 × 3, float64 | 12,663.9 | 2,999.0 | 4.22× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,842.0 | 2,321.0 | 4.24× faster |
| bincount | 1,024 elements | 1,058.6 | 249.2 | 4.25× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,518.0 | 2,943.9 | 4.25× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,125.9 | 264.1 | 4.26× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,303.2 | 305.6 | 4.26× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,444.7 | 338.7 | 4.27× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,971.0 | 462.0 | 4.27× faster |
| unique: return index | 512 elements | 7,245.1 | 1,690.9 | 4.28× faster |
| expand dims | 3 elements | 1,058.1 | 246.7 | 4.29× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,487.1 | 809.8 | 4.31× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,277.0 | 1,918.0 | 4.32× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,139.0 | 959.0 | 4.32× faster |
| broadcast to | 1,024 elements | 1,417.0 | 328.0 | 4.32× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,522.8 | 814.9 | 4.32× faster |
| Output reuse: round | 8 × 3, float64 | 667.6 | 154.4 | 4.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,624.0 | 606.0 | 4.33× faster |
| around | 1,024 elements | 787.5 | 180.9 | 4.35× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,584.8 | 363.4 | 4.36× faster |
| cumsum | 1,024 elements | 4,423.4 | 1,013.8 | 4.36× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,942.5 | 2,271.0 | 4.38× faster |
| Output reuse: prod | 512 × 3, float64 | 3,676.6 | 837.0 | 4.39× faster |
| broadcast to | 3 elements | 1,455.4 | 330.9 | 4.40× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,423.2 | 550.5 | 4.40× faster |
| distance | 1,024 elements | 1,482.3 | 336.3 | 4.41× faster |
| linspace: endpoint=False | 512 samples | 2,433.1 | 550.5 | 4.42× faster |
| meshgrid | two 3-element vectors | 6,152.4 | 1,385.1 | 4.44× faster |
| interp | 3 elements | 461.0 | 103.7 | 4.45× faster |
| 2D vector cross product | pre-existing rows | 294.0 | 66.1 | 4.45× faster |
| interp.unordered | 3 elements | 464.5 | 103.7 | 4.48× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,052.5 | 2,913.4 | 4.48× faster |
| round | 1,024 elements | 744.9 | 165.9 | 4.49× faster |
| clip | 1,024 elements | 1,432.3 | 317.8 | 4.51× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,574.3 | 348.8 | 4.51× faster |
| Output reuse: take | 512 × 3, float64 | 1,758.6 | 388.6 | 4.53× faster |
| zeros like: dtype=float | 512 elements | 845.4 | 186.8 | 4.53× faster |
| array split | 1,024 elements | 3,915.5 | 863.7 | 4.53× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 26,537.5 | 5,839.3 | 4.54× faster |
| 2D vector addition | pre-existing rows | 372.7 | 82.0 | 4.55× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,700.9 | 373.5 | 4.55× faster |
| Output reuse: stack | 512 × 3, float64 | 4,090.2 | 896.8 | 4.56× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 23,297.5 | 5,107.7 | 4.56× faster |
| vecdot | 1,024 elements | 716.7 | 156.0 | 4.59× faster |
| repeat | 3 elements | 559.2 | 121.6 | 4.60× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 904.4 | 196.6 | 4.60× faster |
| array | 1,024 elements | 16,290.7 | 3,531.3 | 4.61× faster |
| array split | 3 elements | 3,341.9 | 722.2 | 4.63× faster |
| zeros like: dtype=int | 512 elements | 865.1 | 186.8 | 4.63× faster |
| split | 1,024 elements | 4,351.2 | 938.5 | 4.64× faster |
| Arguments: var correction | 512 × 3, float64 | 13,390.2 | 2,884.6 | 4.64× faster |
| operator.matmul | 3 elements | 394.2 | 84.7 | 4.65× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,346.5 | 2,221.0 | 4.66× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,225.3 | 906.6 | 4.66× faster |
| dot | 3 elements | 312.3 | 66.8 | 4.68× faster |
| argwhere | 1,024 elements | 2,944.0 | 626.7 | 4.70× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,700.0 | 2,271.0 | 4.71× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,133.6 | 876.0 | 4.72× faster |
| split | 3 elements | 3,780.5 | 800.4 | 4.72× faster |
| 2D vector dot product | pre-existing rows | 313.2 | 66.0 | 4.75× faster |
| 3D vector dot product | pre-existing rows | 315.8 | 66.2 | 4.77× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 27,004.4 | 5,652.5 | 4.78× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,084.1 | 432.5 | 4.82× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,547.5 | 320.8 | 4.82× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,634.1 | 338.7 | 4.82× faster |
| inner | 3 elements | 382.8 | 78.8 | 4.86× faster |
| prod | 1,024 elements | 1,859.6 | 381.8 | 4.87× faster |
| bitwise and | 3 elements | 468.2 | 96.1 | 4.87× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,966.1 | 403.1 | 4.88× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 23,352.4 | 4,782.6 | 4.88× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,150.5 | 234.3 | 4.91× faster |
| Output reuse: logical xor | 8 × 3, float64 | 856.9 | 174.4 | 4.91× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,552.7 | 315.8 | 4.92× faster |
| inner | 1,024 elements | 750.6 | 152.5 | 4.92× faster |
| Output reuse: logical and | 8 × 3, float64 | 886.8 | 179.3 | 4.95× faster |
| mean method: out | 8 × 4 × 3, float64 | 1,995.6 | 403.1 | 4.95× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,055.2 | 817.0 | 4.96× faster |
| Array method: mean | 1,024 elements | 1,371.1 | 276.1 | 4.97× faster |
| dot | 1,024 elements | 673.5 | 134.7 | 5.00× faster |
| operator.matmul | 1,024 elements | 742.1 | 147.5 | 5.03× faster |
| Output reuse: isneginf | 8 × 3, float64 | 757.2 | 149.5 | 5.06× faster |
| linalg.det | 32 × 32 | 5,220.1 | 1,026.6 | 5.08× faster |
| squared length | 1,024 elements | 696.7 | 136.6 | 5.10× faster |
| nonzero | 1,024 elements | 1,940.3 | 379.8 | 5.11× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,217.2 | 825.2 | 5.11× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,265.9 | 442.3 | 5.12× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,355.1 | 264.0 | 5.13× faster |
| determinant | 32 × 32 | 5,235.9 | 1,014.8 | 5.16× faster |
| flatnonzero | 1,024 elements | 2,251.3 | 435.6 | 5.17× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,195.0 | 1,968.5 | 5.18× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,667.1 | 1,474.6 | 5.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,309.0 | 1,211.0 | 5.21× faster |
| vector norm: ord=1, axis=0 | 8 elements | 924.1 | 177.0 | 5.22× faster |
| Output reuse: sum | 8 × 3, float64 | 1,145.8 | 219.2 | 5.23× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,611.6 | 499.2 | 5.23× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,777.1 | 530.8 | 5.23× faster |
| Output reuse: logical or | 8 × 3, float64 | 886.8 | 169.4 | 5.23× faster |
| Output reuse: amax | 8 × 3, float64 | 1,200.6 | 229.1 | 5.24× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,094.0 | 1,918.0 | 5.26× faster |
| Output reuse: prod | 8 × 3, float64 | 1,105.9 | 209.3 | 5.28× faster |
| amax | 1,024 elements | 911.8 | 171.6 | 5.31× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,461.0 | 1,211.0 | 5.34× faster |
| amin | 1,024 elements | 906.6 | 169.2 | 5.36× faster |
| Array method: mean | 3 elements | 1,173.3 | 218.3 | 5.37× faster |
| Output reuse: take | 8 × 3, float64 | 966.5 | 179.4 | 5.39× faster |
| Output reuse: all | 8 × 3, float64 | 1,130.9 | 209.2 | 5.41× faster |
| Arguments: index memoryview | 8 × 3, float64 | 936.7 | 173.2 | 5.41× faster |
| squared length | 3 elements | 341.3 | 63.1 | 5.41× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,842.0 | 1,817.0 | 5.42× faster |
| Output reuse: nansum | 512 × 3, float64 | 5,968.3 | 1,096.0 | 5.45× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,280.7 | 417.6 | 5.46× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,498.0 | 1,918.0 | 5.47× faster |
| 3D vector squared length | pre-existing rows | 346.6 | 63.2 | 5.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,303.9 | 601.0 | 5.50× faster |
| Output reuse: amin | 8 × 3, float64 | 1,205.6 | 219.2 | 5.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,662.0 | 1,211.0 | 5.50× faster |
| 2D vector squared length | pre-existing rows | 346.0 | 62.7 | 5.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,158.0 | 1,110.5 | 5.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,208.0 | 1,111.0 | 5.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,258.0 | 1,111.0 | 5.63× faster |
| Output reuse: any | 8 × 3, float64 | 1,180.7 | 209.2 | 5.64× faster |
| argmin | 1,024 elements | 911.1 | 161.0 | 5.66× faster |
| searchsorted | 3 elements | 550.8 | 96.7 | 5.70× faster |
| diagflat | 32 elements | 2,220.9 | 388.8 | 5.71× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,695.1 | 295.4 | 5.74× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,101.0 | 191.7 | 5.74× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,527.2 | 264.9 | 5.77× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,608.6 | 2,870.5 | 5.79× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,599.0 | 1,817.0 | 5.83× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,905.0 | 1,009.5 | 5.85× faster |
| argmax | 3 elements | 655.9 | 112.1 | 5.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,511.0 | 1,111.0 | 5.86× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,428.1 | 412.9 | 5.88× faster |
| Output reuse: amin | 512 × 3, float64 | 7,223.7 | 1,225.5 | 5.89× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,956.0 | 1,010.0 | 5.90× faster |
| Array protocol: contains | 1,024 int64 elements | 996.9 | 168.9 | 5.90× faster |
| Arguments: unique options | 512 elements | 14,391.4 | 2,434.5 | 5.91× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,120.9 | 189.3 | 5.92× faster |
| ones | 3 elements | 483.8 | 81.6 | 5.93× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,655.7 | 1,459.9 | 5.93× faster |
| hstack | 3 elements | 778.5 | 131.3 | 5.93× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,464.1 | 1,425.4 | 5.94× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,452.7 | 412.9 | 5.94× faster |
| around | 3 elements | 620.0 | 104.2 | 5.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,006.0 | 1,009.0 | 5.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,662.0 | 1,111.0 | 6.00× faster |
| isclose | 1,024 elements | 9,046.7 | 1,507.7 | 6.00× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,535.8 | 753.8 | 6.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,397.0 | 1,716.0 | 6.06× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,488.7 | 1,396.0 | 6.08× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,290.5 | 373.6 | 6.13× faster |
| Output reuse: isposinf | 8 × 3, float64 | 916.7 | 149.5 | 6.13× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,096.1 | 177.0 | 6.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,258.5 | 1,009.0 | 6.20× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,320.0 | 373.6 | 6.21× faster |
| argmin | 3 elements | 669.9 | 107.2 | 6.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,359.0 | 1,009.5 | 6.30× faster |
| random.uniform | 3 elements | 956.8 | 151.6 | 6.31× faster |
| unique: return index | 8 elements | 2,359.4 | 373.6 | 6.32× faster |
| ravel multi index | 1,024 elements | 3,458.0 | 547.3 | 6.32× faster |
| zeros like | 1,024 elements | 782.2 | 123.6 | 6.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,754.0 | 908.0 | 6.34× faster |
| ones like | 3 elements | 662.4 | 104.2 | 6.36× faster |
| sum | 1,024 elements | 989.8 | 155.5 | 6.37× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,002.5 | 1,716.0 | 6.41× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,383.8 | 988.1 | 6.46× faster |
| outer | 3 elements | 950.0 | 146.5 | 6.48× faster |
| linspace: dtype=int64 | 8 samples | 2,772.2 | 422.7 | 6.56× faster |
| diagflat | 3 elements | 1,973.2 | 299.5 | 6.59× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 22,261.2 | 3,376.8 | 6.59× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,649.0 | 1,615.0 | 6.59× faster |
| isneginf | 3 elements | 839.8 | 126.1 | 6.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,056.0 | 909.0 | 6.66× faster |
| linspace: dtype=float64 | 8 samples | 2,433.0 | 363.7 | 6.69× faster |
| tile | 1,024 elements | 1,900.4 | 283.1 | 6.71× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,539.4 | 229.2 | 6.72× faster |
| linspace | 1,024 elements | 2,672.6 | 396.9 | 6.73× faster |
| argsort | 3 elements, non-monotonic | 768.1 | 113.6 | 6.76× faster |
| linspace: retstep=True | 8 samples | 2,261.0 | 334.2 | 6.77× faster |
| ptp | 3 elements | 1,169.8 | 170.5 | 6.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,552.0 | 808.0 | 6.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,552.0 | 808.0 | 6.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,258.5 | 909.0 | 6.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,258.5 | 909.0 | 6.89× faster |
| round | 3 elements | 588.2 | 84.7 | 6.94× faster |
| allclose | 1,024 elements | 9,964.8 | 1,434.4 | 6.95× faster |
| linspace: endpoint=False | 8 samples | 2,064.5 | 294.9 | 7.00× faster |
| any | 3 elements | 1,014.3 | 144.5 | 7.02× faster |
| linspace: dtype=bool | 8 samples | 2,629.6 | 373.6 | 7.04× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,544.4 | 219.2 | 7.05× faster |
| zeros like | 3 elements | 579.7 | 82.2 | 7.05× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,753.5 | 807.0 | 7.13× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,804.5 | 808.0 | 7.18× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,612.6 | 2,032.6 | 7.19× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,247.2 | 173.2 | 7.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,855.0 | 808.0 | 7.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,855.1 | 808.0 | 7.25× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,801.7 | 383.4 | 7.31× faster |
| cumsum | 3 elements | 1,024.2 | 139.1 | 7.36× faster |
| prod | 3 elements | 811.4 | 109.7 | 7.40× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,608.7 | 213.9 | 7.52× faster |
| Arguments: interp period | 8 elements | 4,948.1 | 657.1 | 7.53× faster |
| nansum | 1,024 elements, finite/NaN | 3,687.8 | 480.0 | 7.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 22,207.2 | 2,890.2 | 7.68× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,258.5 | 807.0 | 7.76× faster |
| cumprod | 3 elements | 841.2 | 107.8 | 7.80× faster |
| indices | 2 × 2 | 1,420.5 | 181.9 | 7.81× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,634.0 | 209.2 | 7.81× faster |
| roll | 1,024 elements | 3,855.2 | 492.4 | 7.83× faster |
| interp.unordered | 1,024 elements | 35,948.1 | 4,553.5 | 7.89× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,410.5 | 807.0 | 7.94× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,490.0 | 2,909.9 | 8.07× faster |
| var | 1,024 elements | 4,693.1 | 579.7 | 8.10× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,514.6 | 2,900.0 | 8.11× faster |
| any | 1,024 elements | 1,164.3 | 143.5 | 8.11× faster |
| squared distance | 3 elements | 538.1 | 66.3 | 8.12× faster |
| 3D vector squared distance | pre-existing rows | 539.8 | 66.2 | 8.15× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 23,932.4 | 2,929.5 | 8.17× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,094.7 | 2,939.3 | 8.20× faster |
| 2D vector squared distance | pre-existing rows | 542.4 | 66.1 | 8.21× faster |
| mean | 1,024 elements | 1,550.6 | 188.4 | 8.23× faster |
| vector norm: ord=3, axis=0 | 8 elements | 1,946.4 | 236.0 | 8.25× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 1,946.4 | 235.9 | 8.25× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,266.6 | 2,909.9 | 8.34× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,579.3 | 189.3 | 8.34× faster |
| interp.periodic | 3 elements | 4,828.6 | 577.2 | 8.37× faster |
| amax | 3 elements | 796.8 | 95.1 | 8.38× faster |
| amin | 3 elements | 800.7 | 95.3 | 8.40× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 24,478.0 | 2,909.8 | 8.41× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,405.8 | 167.1 | 8.41× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,197.0 | 1,317.3 | 8.50× faster |
| sum | 3 elements | 849.4 | 97.1 | 8.75× faster |
| std | 1,024 elements | 5,147.1 | 588.1 | 8.75× faster |
| clip | 3 elements | 1,155.7 | 132.0 | 8.76× faster |
| Output reuse: mean | 8 × 3, float64 | 2,012.7 | 229.1 | 8.79× faster |
| fabs | 1,024 elements | 1,811.2 | 201.9 | 8.97× faster |
| linalg.norm | 3 elements | 641.9 | 70.9 | 9.05× faster |
| Output reuse: any | 512 × 3, float64 | 4,164.9 | 458.3 | 9.09× faster |
| 2D vector length (norm) | pre-existing rows | 671.5 | 73.0 | 9.20× faster |
| 3D vector length (norm) | pre-existing rows | 673.6 | 73.1 | 9.21× faster |
| cross | 1,024 × 3 | 14,227.3 | 1,524.8 | 9.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 5,754.0 | 606.0 | 9.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,681.1 | 177.0 | 9.50× faster |
| isposinf | 3 elements | 1,030.7 | 107.2 | 9.61× faster |
| 3D vector distance | pre-existing rows | 916.1 | 94.6 | 9.68× faster |
| distance | 3 elements | 919.2 | 94.9 | 9.69× faster |
| 2D vector distance | pre-existing rows | 927.1 | 94.7 | 9.79× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,640.4 | 269.0 | 9.82× faster |
| all | 3 elements | 998.5 | 100.0 | 9.99× faster |
| Output reuse: all | 512 × 3, float64 | 4,294.4 | 428.4 | 10.02× faster |
| sin | 1,024 elements | 3,471.8 | 345.5 | 10.05× faster |
| nansum | 3 elements, finite/NaN | 1,967.2 | 192.4 | 10.22× faster |
| tan | 1,024 elements | 3,715.9 | 353.4 | 10.51× faster |
| mean | 3 elements | 1,420.5 | 134.6 | 10.55× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,665.0 | 1,574.5 | 10.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,127.1 | 668.5 | 10.66× faster |
| cos | 1,024 elements | 3,827.2 | 353.3 | 10.83× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,926.3 | 1,398.5 | 11.39× faster |
| Output reuse: std | 8 × 3, float64 | 4,712.8 | 413.5 | 11.40× faster |
| Output reuse: var | 8 × 3, float64 | 4,463.7 | 388.6 | 11.49× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,351.6 | 894.6 | 11.57× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,605.5 | 219.2 | 11.89× faster |
| random.randint | 3 elements | 2,337.0 | 195.0 | 11.98× faster |
| normalize | 3 elements | 1,003.7 | 83.2 | 12.06× faster |
| determinant | 3 × 3 | 1,227.8 | 101.7 | 12.07× faster |
| 3D vector normalization | pre-existing rows | 1,049.4 | 84.7 | 12.39× faster |
| linalg.det | 3 × 3 | 1,278.9 | 102.5 | 12.48× faster |
| 2D vector normalization | pre-existing rows | 1,046.7 | 83.6 | 12.52× faster |
| unique: return counts | 8 elements | 4,271.4 | 334.3 | 12.78× faster |
| Arguments: unique equal nan | 8 elements | 4,362.7 | 336.1 | 12.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 21,703.0 | 1,665.5 | 13.03× faster |
| linspace | 3 elements | 2,072.9 | 157.0 | 13.20× faster |
| mean method: out | 512 × 4 × 3, float64 | 23,519.5 | 1,779.4 | 13.22× faster |
| roll | 3 elements | 3,583.6 | 270.6 | 13.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 21,703.0 | 1,615.0 | 13.44× faster |
| nanmin | 3 elements, finite/NaN | 1,481.3 | 110.2 | 13.44× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,693.6 | 346.4 | 13.55× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 24,605.9 | 1,779.3 | 13.83× faster |
| mean function: out | 512 × 4 × 3, float64 | 24,079.8 | 1,740.0 | 13.84× faster |
| argwhere | 3 elements | 1,359.9 | 97.5 | 13.95× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 25,500.3 | 1,818.6 | 14.02× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,719.7 | 478.7 | 14.04× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 24,620.5 | 1,749.9 | 14.07× faster |
| tile | 3 elements | 1,711.1 | 121.1 | 14.13× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,948.2 | 346.4 | 14.28× faster |
| Arguments: var correction | 8 × 3, float64 | 4,663.1 | 326.0 | 14.30× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 25,997.6 | 1,808.8 | 14.37× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,665.1 | 462.0 | 14.43× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,616.5 | 589.8 | 14.61× faster |
| Array protocol: contains | 3 int64 elements | 840.8 | 56.5 | 14.88× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,892.1 | 326.0 | 15.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 27,550.0 | 1,828.5 | 15.07× faster |
| Arguments: std correction | 8 × 3, float64 | 4,963.4 | 326.0 | 15.23× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 27,776.1 | 1,808.8 | 15.36× faster |
| nanmax | 3 elements, finite/NaN | 1,469.8 | 94.2 | 15.60× faster |
| Arguments: unique options | 8 elements | 7,854.9 | 499.2 | 15.73× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,652.8 | 295.4 | 15.75× faster |
| sum method: out | 512 × 4 × 3, float64 | 22,162.9 | 1,356.7 | 16.34× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 22,903.7 | 1,372.8 | 16.68× faster |
| sum function: out | 512 × 4 × 3, float64 | 22,266.1 | 1,332.1 | 16.72× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 22,851.0 | 1,356.6 | 16.84× faster |
| Output reuse: concatenate | 512 × 3, float64 | 21,133.1 | 1,215.6 | 17.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 21,400.0 | 1,211.0 | 17.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 21,601.0 | 1,211.0 | 17.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 22,005.0 | 1,211.0 | 18.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 22,006.0 | 1,211.0 | 18.17× faster |
| unique | 1,024 elements | 6,987.4 | 376.6 | 18.55× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,799.8 | 717.4 | 19.24× faster |
| unique | 3 elements | 4,302.0 | 178.4 | 24.11× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 21,635.4 | 743.6 | 29.10× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,906.2 | 570.5 | 29.63× faster |
| unique: axis=0, return index | 8 × 2 | 15,763.2 | 501.3 | 31.44× faster |
| isclose | 3 elements | 7,274.4 | 229.3 | 31.72× faster |
| unique: axis=0, return counts | 512 × 2 | 117,351.8 | 3,656.9 | 32.09× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,348.6 | 570.2 | 32.18× faster |
| std | 3 elements | 4,407.0 | 135.6 | 32.50× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 130,957.3 | 3,878.1 | 33.77× faster |
| unique: axis=0, return counts | 8 × 2 | 15,173.4 | 432.5 | 35.08× faster |
| unique: axis=0, return index | 512 × 2 | 118,944.4 | 3,273.5 | 36.34× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 175,878.2 | 4,349.7 | 40.43× faster |
| var | 3 elements | 4,201.6 | 101.2 | 41.52× faster |
| allclose | 3 elements | 8,137.1 | 129.6 | 62.79× faster |
| cross | 3 elements | 9,673.6 | 85.8 | 112.75× faster |
| 3D vector cross product | pre-existing rows | 9,590.4 | 84.9 | 112.96× faster |
| Array protocol: repr | 3 int64 elements | 10,841.1 | 89.3 | 121.40× faster |
| coplanar | 4 points | 11,596.2 | 45.9 | 252.64× faster |
| coplanar | 1,024 points | 593,160.4 | 832.2 | 712.76× faster |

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
