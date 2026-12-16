# nvarray full benchmark (aarch64, linux)

**2026-12-16 08:27 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1985/1997**
Median nvarray vs NumPy: **2.38× faster** · Average nvarray vs NumPy: **4.09× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D function addition with reversed rows **NumPy wins** | 8 × 12 source, int64, reversed | 1,464.0 | 4,392.0 | 3.00× slower |
| zeros **NumPy wins** | 3 elements | 116.4 | 266.4 | 2.29× slower |
| 2D var reduction **NumPy wins** | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,741.5 | 24,072.0 | 1.89× slower |
| Array method: copy **NumPy wins** | 3 elements | 161.1 | 248.2 | 1.54× slower |
| integer true divide **NumPy wins** | 1,024 elements, int64 | 1,141.1 | 1,338.6 | 1.17× slower |
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 149.5 | 169.5 | 1.13× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 56.8 | 59.8 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 57.3 | 59.3 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 56.8 | 58.3 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 57.8 | 58.8 | 1.02× slower |
| integer add **NumPy wins** | 1,024 elements, int64 | 447.0 | 451.4 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 50.6 | 50.8 | 1.00× slower |
| Array protocol: len | 3 int64 elements | 50.2 | 50.1 | 1.00× faster |
| Array method: tobytes | 3 elements | 82.5 | 81.6 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 64,487.5 | 63,275.9 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 79,851.1 | 76,999.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 197.5 | 189.7 | 1.04× faster |
| Array method: tolist | 1,024 elements | 15,336.4 | 14,539.9 | 1.05× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 924.0 | 875.0 | 1.06× faster |
| Arguments: astype copy | 512 × 3, float64 | 169.4 | 159.5 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 149.5 | 139.6 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 149.5 | 139.6 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 149.5 | 139.5 | 1.07× faster |
| integer operator.add | 1,024 elements, int64 | 480.5 | 444.5 | 1.08× faster |
| absolute | 3 elements | 211.8 | 194.6 | 1.09× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,171.0 | 1,074.0 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 250.5 | 228.2 | 1.10× faster |
| Arguments: astype copy | 8 × 3, float64 | 159.5 | 144.5 | 1.10× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 973.0 | 875.0 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,141.5 | 1,023.6 | 1.12× faster |
| Array method: reshape | 1,024 elements | 155.6 | 138.7 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,445.5 | 60,055.8 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,010.9 | 892.1 | 1.13× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 781.0 | 683.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,793.0 | 47,586.1 | 1.15× faster |
| Array method: tolist | 3 elements | 126.9 | 109.8 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 194.0 | 167.6 | 1.16× faster |
| integer operator.bitwise and | 3 elements, int64 | 247.5 | 213.6 | 1.16× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 683.0 | 586.0 | 1.17× faster |
| in-place power | 3 elements | 698.0 | 598.0 | 1.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 973.0 | 827.0 | 1.18× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 973.0 | 827.0 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 125.7 | 106.7 | 1.18× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,269.0 | 1,074.0 | 1.18× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,171.0 | 976.0 | 1.20× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,172.0 | 976.0 | 1.20× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,070.0 | 875.5 | 1.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,070.0 | 875.0 | 1.22× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,070.0 | 875.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,070.0 | 875.0 | 1.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,074.0 | 878.0 | 1.22× faster |
| Array method: ravel | 1,024 elements | 106.1 | 86.7 | 1.22× faster |
| arctan2 | 3 elements | 238.1 | 192.6 | 1.24× faster |
| Array method: ravel | 3 elements | 106.1 | 85.8 | 1.24× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 976.0 | 781.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 732.0 | 585.5 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 973.0 | 778.0 | 1.25× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,256.4 | 3,355.6 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,367.0 | 1,074.0 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,367.0 | 1,073.0 | 1.27× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,118.5 | 876.0 | 1.28× faster |
| Array method: transpose | 1,024 elements | 181.1 | 141.7 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 875.0 | 681.0 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 878.5 | 683.5 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 879.0 | 683.5 | 1.29× faster |
| Array method: reshape | 3 elements | 155.5 | 120.5 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.0 | 827.0 | 1.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,269.0 | 976.0 | 1.30× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,264.0 | 972.0 | 1.30× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,115.4 | 4,662.0 | 1.31× faster |
| nvarray | 3 elements | 119.0 | 90.5 | 1.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,171.0 | 879.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 781.0 | 586.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,167.0 | 875.5 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,367.0 | 1,025.5 | 1.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,733.0 | 2,049.5 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,171.0 | 878.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,171.0 | 878.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,167.0 | 875.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,167.0 | 875.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,167.0 | 875.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,167.0 | 875.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,167.0 | 875.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 781.0 | 585.5 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,172.0 | 878.5 | 1.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,167.5 | 875.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 781.0 | 585.0 | 1.34× faster |
| Output reuse: subtract | 512 × 3, float64 | 573.2 | 428.8 | 1.34× faster |
| iterable | 1,024 elements | 96.2 | 71.8 | 1.34× faster |
| Output reuse: square | 512 × 3, float64 | 428.7 | 319.1 | 1.34× faster |
| Array method: transpose | 3 elements | 192.0 | 142.2 | 1.35× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 924.0 | 681.0 | 1.36× faster |
| Arguments: bincount weights | 512 elements | 827.4 | 608.1 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,464.0 | 1,073.0 | 1.36× faster |
| iterable | 3 elements | 97.7 | 71.3 | 1.37× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,073.0 | 781.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,279.0 | 3,112.0 | 1.38× faster |
| in-place power | 1,024 elements | 1,096.0 | 797.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.0 | 778.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,070.0 | 778.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.0 | 778.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,070.0 | 778.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,070.0 | 778.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.0 | 778.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,070.0 | 778.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,070.0 | 778.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,070.0 | 778.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,070.0 | 778.0 | 1.38× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,074.0 | 780.5 | 1.38× faster |
| Output reuse: trunc | 512 × 3, float64 | 428.6 | 309.2 | 1.39× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,220.0 | 878.5 | 1.39× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,220.0 | 878.0 | 1.39× faster |
| Output reuse: isfinite | 512 × 3, float64 | 388.7 | 279.2 | 1.39× faster |
| Output reuse: minimum | 512 × 3, float64 | 737.7 | 528.5 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,362.0 | 972.5 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,367.0 | 976.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,367.0 | 976.0 | 1.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,367.0 | 976.0 | 1.40× faster |
| empty | 1,024 elements | 142.5 | 101.6 | 1.40× faster |
| empty | 3 elements | 117.2 | 83.5 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,167.0 | 827.0 | 1.41× faster |
| Output reuse: maximum | 512 × 3, float64 | 747.6 | 528.5 | 1.41× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 829.5 | 586.0 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,653.0 | 1,167.0 | 1.42× faster |
| zeros | 1,024 elements | 199.2 | 140.2 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 972.0 | 681.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 972.0 | 681.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 972.0 | 681.0 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 972.5 | 681.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 972.0 | 680.5 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 973.0 | 681.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 973.0 | 681.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 973.0 | 681.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 976.0 | 683.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,918.0 | 2,042.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,118.5 | 778.0 | 1.44× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,118.5 | 778.0 | 1.44× faster |
| trunc | 3 elements | 208.9 | 145.1 | 1.44× faster |
| Arguments: bincount weights | 8 elements | 358.8 | 249.2 | 1.44× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 358.8 | 249.2 | 1.44× faster |
| random.seed | seed value | 1,189.8 | 823.8 | 1.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,269.0 | 878.5 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,264.5 | 875.0 | 1.45× faster |
| sqrt out | 512 elements | 410.0 | 283.0 | 1.45× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,415.5 | 976.0 | 1.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,415.5 | 976.0 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,562.0 | 1,073.5 | 1.46× faster |
| sqrt | 1,024 elements | 489.3 | 336.2 | 1.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,070.0 | 729.5 | 1.47× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,070.0 | 729.5 | 1.47× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.0 | 729.5 | 1.47× faster |
| multiply | 1,024 elements | 413.4 | 281.7 | 1.47× faster |
| nvarray | 1,024 elements | 181.7 | 123.2 | 1.47× faster |
| Arguments: empty like shape | 8 × 3, float64 | 309.1 | 209.3 | 1.48× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,664.2 | 1,122.4 | 1.48× faster |
| Output reuse: add | 512 × 3, float64 | 578.1 | 388.9 | 1.49× faster |
| signbit | 1,024 elements | 282.7 | 190.0 | 1.49× faster |
| array | 3 elements | 202.0 | 135.5 | 1.49× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 878.0 | 586.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 878.0 | 586.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 878.0 | 586.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 878.0 | 586.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 878.0 | 586.0 | 1.50× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 431.8 | 288.1 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,167.0 | 778.5 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,167.0 | 778.5 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,171.0 | 781.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,171.0 | 781.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,171.0 | 781.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,171.0 | 781.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,171.0 | 781.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,171.0 | 781.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,171.0 | 781.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,171.0 | 781.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,589.4 | 1,726.9 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 878.0 | 585.5 | 1.50× faster |
| Output reuse: multiply | 512 × 3, float64 | 568.2 | 378.9 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 328.9 | 219.3 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,167.0 | 778.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,501.0 | 2,334.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,167.0 | 778.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,167.0 | 778.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,167.0 | 778.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,167.0 | 778.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,167.0 | 778.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,167.0 | 778.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,167.0 | 778.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,167.0 | 778.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,167.0 | 778.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,167.0 | 778.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,167.0 | 778.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,464.0 | 976.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,171.5 | 781.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 879.0 | 586.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 879.0 | 586.0 | 1.50× faster |
| in-place right shift | 3 elements | 897.0 | 598.0 | 1.50× faster |
| Output reuse: radians | 8 × 3, float64 | 299.1 | 199.4 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,167.0 | 777.9 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,167.0 | 777.9 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,167.0 | 777.9 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,167.0 | 777.9 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,313.0 | 875.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,172.0 | 781.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,167.5 | 778.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,167.5 | 778.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 897.5 | 598.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,171.0 | 780.0 | 1.50× faster |
| mod | 3 elements | 230.3 | 152.7 | 1.51× faster |
| Output reuse: sqrt | 512 × 3, float64 | 817.4 | 538.5 | 1.52× faster |
| Output reuse: isnan | 512 × 3, float64 | 408.7 | 269.2 | 1.52× faster |
| float64 | scalar 3 | 106.2 | 69.8 | 1.52× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 348.9 | 229.2 | 1.52× faster |
| integer subtract | 1,024 elements, int64 | 428.4 | 281.4 | 1.52× faster |
| Output reuse: degrees | 8 × 3, float64 | 289.1 | 189.5 | 1.53× faster |
| fmin | 1,024 elements | 415.5 | 272.3 | 1.53× faster |
| sin out | 8 elements | 283.1 | 185.4 | 1.53× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,118.5 | 729.5 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,245.0 | 1,464.0 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,245.0 | 1,464.0 | 1.53× faster |
| in-place bitwise and | 1,024 elements | 1,146.5 | 747.5 | 1.53× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 976.0 | 634.5 | 1.54× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,907.5 | 7,739.9 | 1.54× faster |
| deg2rad | 3 elements | 204.0 | 132.4 | 1.54× faster |
| remainder | 3 elements | 232.4 | 150.8 | 1.54× faster |
| Output reuse: signbit | 512 × 3, float64 | 368.8 | 239.3 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,654.0 | 1,070.0 | 1.55× faster |
| radians | 3 elements | 203.4 | 131.5 | 1.55× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,961.3 | 7,720.4 | 1.55× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,293.1 | 3,410.5 | 1.55× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,491.5 | 9,337.0 | 1.55× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,367.0 | 879.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,361.0 | 875.0 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,361.0 | 875.0 | 1.56× faster |
| less equal | 1,024 elements | 366.0 | 235.3 | 1.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,362.0 | 875.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,367.0 | 878.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 6,370.5 | 4,085.0 | 1.56× faster |
| Arguments: empty like shape | 512 × 3, float64 | 388.8 | 249.2 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,220.0 | 781.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,215.5 | 778.0 | 1.56× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,220.5 | 781.0 | 1.56× faster |
| integer multiply | 1,024 elements, int64 | 559.8 | 357.6 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,236.4 | 2,702.5 | 1.57× faster |
| floor divide | 1,024 elements | 4,296.5 | 2,740.2 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 7,246.0 | 4,620.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,070.0 | 681.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.0 | 681.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,070.0 | 681.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,070.0 | 681.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.0 | 681.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,070.0 | 681.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.0 | 681.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,070.0 | 681.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.0 | 681.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,070.0 | 681.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.0 | 681.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.0 | 681.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,070.0 | 681.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.0 | 681.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,070.0 | 681.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,070.0 | 681.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,070.0 | 681.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,070.0 | 681.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.0 | 680.5 | 1.57× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,074.0 | 683.0 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,074.0 | 683.0 | 1.57× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 12,498.1 | 7,944.9 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 369.7 | 234.8 | 1.57× faster |
| random.rand | 1,024 elements | 3,680.6 | 2,336.5 | 1.58× faster |
| Output reuse: isinf | 512 × 3, float64 | 408.7 | 259.3 | 1.58× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 927.5 | 586.0 | 1.58× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 927.5 | 586.0 | 1.58× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 927.5 | 586.0 | 1.58× faster |
| bincount | 3 elements | 218.0 | 137.7 | 1.58× faster |
| in-place bitwise or | 3 elements | 947.0 | 598.0 | 1.58× faster |
| ndim | 3 elements | 137.6 | 86.8 | 1.59× faster |
| isinf | 1,024 elements | 308.6 | 194.5 | 1.59× faster |
| Output reuse: divide | 512 × 3, float64 | 618.0 | 388.9 | 1.59× faster |
| Arguments: transpose axes | 512 × 3, float64 | 388.8 | 244.2 | 1.59× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 508.3 | 319.0 | 1.59× faster |
| greater | 1,024 elements | 370.6 | 232.4 | 1.59× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,167.0 | 729.5 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,167.0 | 729.5 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,167.0 | 729.5 | 1.60× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,167.0 | 729.5 | 1.60× faster |
| in-place bitwise or | 1,024 elements | 1,196.0 | 747.5 | 1.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,415.5 | 879.0 | 1.61× faster |
| integer operator.greater equal | 1,024 elements, int64 | 367.6 | 228.2 | 1.61× faster |
| sinh | 3 elements | 224.9 | 139.6 | 1.61× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,410.0 | 875.0 | 1.61× faster |
| Output reuse: exp | 512 × 3, float64 | 3,947.3 | 2,448.2 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,049.0 | 1,269.0 | 1.61× faster |
| Output reuse: floor | 512 × 3, float64 | 418.7 | 259.3 | 1.61× faster |
| Output reuse: ceil | 512 × 3, float64 | 418.7 | 259.3 | 1.61× faster |
| Output reuse: rint | 512 × 3, float64 | 418.7 | 259.3 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,050.0 | 1,269.0 | 1.62× faster |
| Array method: flatten | 1,024 elements | 301.1 | 185.6 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,268.0 | 781.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,268.5 | 781.0 | 1.62× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,264.0 | 778.0 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,264.0 | 778.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,264.0 | 778.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,264.0 | 778.0 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,264.0 | 778.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,264.0 | 778.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,264.0 | 778.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,264.0 | 778.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,269.0 | 781.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,269.0 | 781.0 | 1.62× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,269.0 | 781.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,264.5 | 778.0 | 1.63× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,264.5 | 778.0 | 1.63× faster |
| integer greater | 1,024 elements, int64 | 380.9 | 234.3 | 1.63× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,265.0 | 778.0 | 1.63× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,265.0 | 778.0 | 1.63× faster |
| isnan | 1,024 elements | 313.1 | 192.5 | 1.63× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,269.0 | 780.0 | 1.63× faster |
| integer operator.greater | 1,024 elements, int64 | 372.6 | 229.0 | 1.63× faster |
| integer operator.equal | 1,024 elements, int64 | 363.7 | 222.8 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 2,338.5 | 1,431.8 | 1.63× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 767.5 | 468.5 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,975.0 | 4,863.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,975.0 | 4,863.0 | 1.64× faster |
| arcsin | 1,024 elements | 3,825.8 | 2,332.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,245.0 | 1,366.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,245.0 | 1,366.0 | 1.64× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,361.0 | 826.5 | 1.65× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,366.0 | 829.5 | 1.65× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,723.0 | 1,653.5 | 1.65× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,514.5 | 3,333.2 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,072.0 | 4,863.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,073.0 | 4,863.0 | 1.66× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,683.0 | 4,620.0 | 1.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,464.0 | 879.0 | 1.67× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 976.0 | 586.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 976.0 | 586.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 976.0 | 586.0 | 1.67× faster |
| in-place mod | 3 elements | 996.0 | 598.0 | 1.67× faster |
| in-place bitwise and | 3 elements | 996.0 | 598.0 | 1.67× faster |
| in-place floor divide | 3 elements | 996.5 | 598.0 | 1.67× faster |
| Arguments: astype dtype | 8 × 3, float64 | 249.2 | 149.5 | 1.67× faster |
| in-place left shift | 3 elements | 997.0 | 598.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,464.0 | 878.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,459.0 | 875.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 976.5 | 585.5 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 384.8 | 230.1 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 385.5 | 230.4 | 1.67× faster |
| fmax | 1,024 elements | 448.9 | 267.4 | 1.68× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,285.5 | 1,361.0 | 1.68× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 418.7 | 249.3 | 1.68× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,562.0 | 927.5 | 1.68× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,582.9 | 3,308.8 | 1.69× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,626.0 | 1,556.0 | 1.69× faster |
| arctan | 1,024 elements | 3,202.1 | 1,896.2 | 1.69× faster |
| integer subtract | 3 elements, int64 | 211.0 | 124.8 | 1.69× faster |
| log2 | 3 elements | 210.9 | 124.7 | 1.69× faster |
| Array method: all | 1,024 elements | 709.5 | 419.4 | 1.69× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,074.0 | 634.5 | 1.69× faster |
| Output reuse: logical not | 8 × 3, float64 | 279.1 | 164.5 | 1.70× faster |
| degrees | 3 elements | 207.0 | 122.0 | 1.70× faster |
| sqrt out | 8 elements | 273.3 | 161.0 | 1.70× faster |
| Output reuse: arctan | 8 × 3, float64 | 338.9 | 199.5 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,654.0 | 973.0 | 1.70× faster |
| Array method: copy | 1,024 elements | 301.3 | 177.2 | 1.70× faster |
| not equal | 1,024 elements | 405.8 | 238.3 | 1.70× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,086.5 | 638.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,245.0 | 1,317.5 | 1.70× faster |
| add | 1,024 elements | 356.0 | 208.7 | 1.71× faster |
| operator.xor | 1,024 elements | 449.2 | 263.3 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,831.0 | 1,659.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,415.5 | 829.5 | 1.71× faster |
| floor divide | 3 elements | 232.2 | 136.0 | 1.71× faster |
| isfinite | 1,024 elements | 298.2 | 174.5 | 1.71× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 528.3 | 309.1 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,196.0 | 698.0 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 358.8 | 209.4 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,166.9 | 681.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,167.0 | 681.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,167.0 | 681.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,167.0 | 681.0 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,167.0 | 681.0 | 1.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,167.0 | 681.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,167.0 | 681.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,167.0 | 681.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,167.0 | 681.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,167.0 | 681.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,167.0 | 681.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,167.0 | 681.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,167.0 | 681.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,167.0 | 681.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,167.0 | 681.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,167.0 | 681.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,167.0 | 681.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,167.0 | 681.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,167.0 | 681.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,167.0 | 681.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,167.0 | 681.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,167.0 | 681.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,167.0 | 681.0 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,167.0 | 681.0 | 1.71× faster |
| indices | 32 × 32 | 2,136.3 | 1,246.5 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,171.0 | 683.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,167.0 | 680.5 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,171.5 | 683.0 | 1.72× faster |
| integer operator.multiply | 1,024 elements, int64 | 629.9 | 367.1 | 1.72× faster |
| in-place left shift | 1,024 elements | 1,196.0 | 697.0 | 1.72× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,172.0 | 683.0 | 1.72× faster |
| divide | 3 elements | 223.8 | 130.3 | 1.72× faster |
| float64 | scalar 1,024 | 124.2 | 72.3 | 1.72× faster |
| integer not equal | 1,024 elements, int64 | 400.7 | 233.2 | 1.72× faster |
| integer add | 3 elements, int64 | 226.6 | 131.8 | 1.72× faster |
| fabs | 3 elements | 205.9 | 119.7 | 1.72× faster |
| fmin.different | 1,024 elements | 420.0 | 243.9 | 1.72× faster |
| true divide | 3 elements | 223.5 | 129.7 | 1.72× faster |
| integer operator.subtract | 1,024 elements, int64 | 437.4 | 252.7 | 1.73× faster |
| bitwise or | 1,024 elements | 460.3 | 265.7 | 1.73× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,264.5 | 729.5 | 1.73× faster |
| bitwise xor | 1,024 elements | 462.2 | 266.0 | 1.74× faster |
| equal | 1,024 elements | 387.9 | 223.0 | 1.74× faster |
| Arguments: tobytes order | 8 × 3, float64 | 269.1 | 154.4 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 7,975.5 | 4,571.5 | 1.74× faster |
| Output reuse: isfinite | 8 × 3, float64 | 279.1 | 159.6 | 1.75× faster |
| Output reuse: square | 8 × 3, float64 | 279.1 | 159.6 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,366.0 | 781.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,366.0 | 781.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,361.0 | 778.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,366.5 | 781.0 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,366.0 | 780.5 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,366.0 | 780.5 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,367.0 | 781.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,367.0 | 781.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,367.0 | 781.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,404.5 | 1,945.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,171.0 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,362.0 | 778.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,362.0 | 778.0 | 1.75× faster |
| concatenate | 1,024 elements | 597.8 | 341.1 | 1.75× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 458.7 | 261.4 | 1.75× faster |
| integer minimum | 1,024 elements, int64 | 401.8 | 228.8 | 1.76× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 209.1 | 119.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 8,961.4 | 5,095.8 | 1.76× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,140.0 | 1,216.0 | 1.76× faster |
| arctan | 3 elements | 202.9 | 115.2 | 1.76× faster |
| bitwise and | 1,024 elements | 452.2 | 256.4 | 1.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,918.0 | 1,653.0 | 1.77× faster |
| Output reuse: greater | 512 × 3, float64 | 528.3 | 299.1 | 1.77× faster |
| Output reuse: greater equal | 512 × 3, float64 | 528.3 | 299.1 | 1.77× faster |
| Output reuse: power | 512 × 3, float64 | 8,622.4 | 4,876.4 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,237.0 | 1,265.0 | 1.77× faster |
| arcsinh | 1,024 elements | 6,097.5 | 3,439.4 | 1.77× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 548.2 | 309.0 | 1.77× faster |
| operator.divmod | 3 elements | 509.8 | 286.8 | 1.78× faster |
| Output reuse: negative | 8 × 3, float64 | 284.0 | 159.5 | 1.78× faster |
| integer multiply | 3 elements, int64 | 227.8 | 127.8 | 1.78× faster |
| less | 1,024 elements | 399.2 | 223.7 | 1.78× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 14,151.5 | 7,926.5 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,863.0 | 2,723.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,431.5 | 1,361.5 | 1.79× faster |
| signbit | 3 elements | 204.9 | 114.7 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,170.0 | 4,571.0 | 1.79× faster |
| logical xor | 3 elements | 229.9 | 128.6 | 1.79× faster |
| integer less | 1,024 elements, int64 | 401.7 | 224.7 | 1.79× faster |
| arcsinh | 3 elements | 256.8 | 143.6 | 1.79× faster |
| Arguments: take clip | 512 × 3, float64 | 1,604.9 | 897.1 | 1.79× faster |
| Output reuse: exp | 8 × 3, float64 | 338.9 | 189.4 | 1.79× faster |
| ndim | 1,024 elements | 154.6 | 86.3 | 1.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,091.0 | 1,167.0 | 1.79× faster |
| fmax | 3 elements | 237.9 | 132.7 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,951.2 | 2,202.7 | 1.79× faster |
| Output reuse: rint | 8 × 3, float64 | 269.2 | 149.6 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,502.0 | 1,946.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,626.0 | 1,459.0 | 1.80× faster |
| integer less equal | 1,024 elements, int64 | 400.4 | 222.4 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 4,974.1 | 2,762.3 | 1.80× faster |
| divide | 1,024 elements | 438.6 | 243.4 | 1.80× faster |
| integer operator.not equal | 1,024 elements, int64 | 415.5 | 230.4 | 1.80× faster |
| Output reuse: sqrt | 8 × 3, float64 | 279.1 | 154.6 | 1.81× faster |
| true divide | 1,024 elements | 435.7 | 241.1 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,571.0 | 2,529.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,572.0 | 2,528.5 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,267.5 | 4,571.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,267.5 | 4,571.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,677.5 | 5,350.0 | 1.81× faster |
| Output reuse: sign | 8 × 3, float64 | 289.1 | 159.6 | 1.81× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,337.0 | 5,154.0 | 1.81× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,410.0 | 778.0 | 1.81× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,415.5 | 781.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,831.0 | 1,561.5 | 1.81× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 777.6 | 428.6 | 1.81× faster |
| integer maximum | 1,024 elements, int64 | 415.7 | 229.1 | 1.81× faster |
| subtract | 1,024 elements | 418.2 | 229.8 | 1.82× faster |
| square | 3 elements | 205.4 | 112.7 | 1.82× faster |
| trunc | 1,024 elements | 389.9 | 213.9 | 1.82× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,073.0 | 586.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,070.0 | 584.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,070.0 | 584.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,610.5 | 879.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,074.0 | 586.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,074.0 | 586.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,074.0 | 586.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,074.0 | 586.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,139.0 | 1,167.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,674.5 | 1,459.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,674.5 | 1,459.0 | 1.83× faster |
| Array method: astype | 3 elements | 207.7 | 113.3 | 1.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,073.0 | 585.0 | 1.83× faster |
| integer operator.multiply | 3 elements, int64 | 238.9 | 130.2 | 1.83× faster |
| arcsin | 3 elements | 240.8 | 131.1 | 1.84× faster |
| Output reuse: clip | 512 × 3, float64 | 1,575.6 | 857.6 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,245.0 | 1,220.5 | 1.84× faster |
| Output reuse: tan | 8 × 3, float64 | 348.9 | 189.5 | 1.84× faster |
| Output reuse: arcsin | 8 × 3, float64 | 348.9 | 189.5 | 1.84× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,171.0 | 634.5 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,342.0 | 1,269.0 | 1.85× faster |
| in-place right shift | 1,024 elements | 1,196.0 | 648.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,342.5 | 1,269.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,334.0 | 1,264.0 | 1.85× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 608.1 | 329.0 | 1.85× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 368.8 | 199.3 | 1.85× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 747.6 | 403.8 | 1.85× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 508.4 | 274.2 | 1.85× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,269.0 | 684.0 | 1.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,264.0 | 681.0 | 1.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,264.5 | 681.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,264.0 | 680.5 | 1.86× faster |
| Arguments: transpose axes | 8 × 3, float64 | 388.8 | 209.3 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,269.0 | 683.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,269.0 | 683.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,269.0 | 683.0 | 1.86× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,269.0 | 683.0 | 1.86× faster |
| logical or | 3 elements | 233.6 | 125.7 | 1.86× faster |
| rad2deg | 3 elements | 215.7 | 116.0 | 1.86× faster |
| size | 1,024 elements | 169.0 | 90.7 | 1.86× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 688.1 | 368.9 | 1.87× faster |
| random.uniform | 1,024 elements | 4,660.3 | 2,498.4 | 1.87× faster |
| Output reuse: sign | 512 × 3, float64 | 837.3 | 448.8 | 1.87× faster |
| Output reuse: abs | 8 × 3, float64 | 279.1 | 149.6 | 1.87× faster |
| Output reuse: trunc | 8 × 3, float64 | 279.1 | 149.6 | 1.87× faster |
| Output reuse: ceil | 8 × 3, float64 | 279.1 | 149.6 | 1.87× faster |
| Output reuse: isinf | 8 × 3, float64 | 279.1 | 149.6 | 1.87× faster |
| Output reuse: signbit | 8 × 3, float64 | 279.1 | 149.6 | 1.87× faster |
| empty like | 3 elements | 179.5 | 96.2 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,723.0 | 1,459.0 | 1.87× faster |
| Output reuse: abs | 512 × 3, float64 | 503.4 | 269.2 | 1.87× faster |
| integer negative | 1,024 elements, int64 | 369.6 | 197.6 | 1.87× faster |
| integer divmod | 3 elements, int64 | 505.1 | 269.7 | 1.87× faster |
| exp | 3 elements | 234.3 | 125.1 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,918.0 | 1,557.0 | 1.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,464.0 | 781.0 | 1.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,464.0 | 781.0 | 1.87× faster |
| Arguments: reshape copy | 512 × 3, float64 | 897.1 | 478.5 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,928.0 | 1,561.5 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,918.0 | 1,556.0 | 1.88× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,918.0 | 1,556.0 | 1.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,464.0 | 780.5 | 1.88× faster |
| Output reuse: remainder | 8 × 3, float64 | 468.5 | 249.3 | 1.88× faster |
| Output reuse: log | 8 × 3, float64 | 338.9 | 179.5 | 1.89× faster |
| Output reuse: log2 | 8 × 3, float64 | 338.9 | 179.5 | 1.89× faster |
| integer floor divide | 3 elements, int64 | 214.8 | 113.7 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,659.0 | 878.0 | 1.89× faster |
| integer pow | 3 elements, int64 | 207.8 | 109.9 | 1.89× faster |
| right shift | 3 elements | 223.2 | 118.0 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 358.9 | 189.5 | 1.89× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,757.0 | 927.5 | 1.89× faster |
| Output reuse: cos | 8 × 3, float64 | 358.9 | 189.4 | 1.89× faster |
| frombuffer.writable | 3 elements | 159.1 | 83.8 | 1.90× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,848.0 | 973.0 | 1.90× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,848.0 | 973.0 | 1.90× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,848.0 | 972.0 | 1.90× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,848.0 | 972.0 | 1.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,848.0 | 972.0 | 1.90× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,848.0 | 972.0 | 1.90× faster |
| Array protocol: repr | 1,024 int64 elements | 16,197.3 | 8,514.4 | 1.90× faster |
| where(condition): 1d | 512 elements | 966.3 | 507.6 | 1.90× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,139.0 | 1,118.5 | 1.91× faster |
| greater | 3 elements | 232.3 | 121.3 | 1.92× faster |
| integer power | 3 elements, int64 | 227.6 | 118.8 | 1.92× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 688.1 | 359.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,245.0 | 1,171.0 | 1.92× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,122.5 | 585.0 | 1.92× faster |
| Output reuse: floor divide | 8 × 3, float64 | 478.4 | 249.3 | 1.92× faster |
| minimum | 1,024 elements | 413.5 | 215.4 | 1.92× faster |
| atleast 1d | 3 elements | 178.0 | 92.7 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,334.0 | 1,215.5 | 1.92× faster |
| Output reuse: expm1 | 8 × 3, float64 | 363.9 | 189.5 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,431.0 | 1,265.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,431.0 | 1,265.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,432.0 | 1,265.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,432.0 | 1,265.0 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,431.0 | 1,264.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,440.0 | 1,268.5 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,432.0 | 1,264.0 | 1.92× faster |
| Output reuse: negative | 512 × 3, float64 | 518.3 | 269.2 | 1.93× faster |
| Array method: max | 1,024 elements | 432.9 | 224.8 | 1.93× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,626.0 | 1,362.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,626.0 | 1,361.5 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,636.0 | 1,366.5 | 1.93× faster |
| log | 3 elements | 204.9 | 106.2 | 1.93× faster |
| Output reuse: divmod | 8 × 3, float64 | 847.3 | 438.8 | 1.93× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,963.7 | 1,016.8 | 1.93× faster |
| Output reuse: positive | 8 × 3, float64 | 289.0 | 149.6 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 289.0 | 149.6 | 1.93× faster |
| Output reuse: isnan | 8 × 3, float64 | 289.1 | 149.6 | 1.93× faster |
| exp | 1,024 elements | 3,096.4 | 1,601.0 | 1.93× faster |
| negative | 1,024 elements | 349.5 | 180.7 | 1.93× faster |
| Output reuse: concatenate | 8 × 3, float64 | 598.1 | 309.2 | 1.93× faster |
| Array method: min | 1,024 elements | 435.7 | 225.1 | 1.94× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,512.5 | 781.0 | 1.94× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,059.0 | 546.6 | 1.94× faster |
| frombuffer.writable | 1,024 elements | 161.6 | 83.3 | 1.94× faster |
| 3D vector component-wise division | pre-existing rows | 253.2 | 130.4 | 1.94× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 698.0 | 359.0 | 1.94× faster |
| empty like | 1,024 elements | 190.0 | 97.7 | 1.94× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,602.0 | 5,447.0 | 1.95× faster |
| abs | 1,024 elements | 355.7 | 182.6 | 1.95× faster |
| logical and | 1,024 elements | 721.2 | 370.1 | 1.95× faster |
| square | 1,024 elements | 361.5 | 185.5 | 1.95× faster |
| fromiter | 3 elements | 446.2 | 228.9 | 1.95× faster |
| unique: return counts | 512 elements | 6,300.3 | 3,230.6 | 1.95× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 314.2 | 161.1 | 1.95× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,896.5 | 972.0 | 1.95× faster |
| Output reuse: sinh | 8 × 3, float64 | 408.6 | 209.4 | 1.95× faster |
| 2D vector component-wise division | pre-existing rows | 252.5 | 129.4 | 1.95× faster |
| maximum | 1,024 elements | 433.3 | 221.6 | 1.96× faster |
| expm1 | 1,024 elements | 3,475.3 | 1,777.0 | 1.96× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,285.5 | 1,167.0 | 1.96× faster |
| concatenate | 3 elements | 355.5 | 181.5 | 1.96× faster |
| Arguments: astype dtype | 512 × 3, float64 | 508.4 | 259.2 | 1.96× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,675.0 | 1,362.0 | 1.96× faster |
| integer positive | 3 elements, int64 | 193.1 | 98.2 | 1.97× faster |
| Arguments: fromiter count | 8 Python integers | 608.1 | 309.0 | 1.97× faster |
| expm1 | 3 elements | 216.9 | 110.2 | 1.97× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 717.7 | 363.9 | 1.97× faster |
| left shift | 3 elements | 206.3 | 104.6 | 1.97× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,395.7 | 707.6 | 1.97× faster |
| rint | 1,024 elements | 369.1 | 187.0 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 201.9 | 102.2 | 1.98× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,595.0 | 6,370.5 | 1.98× faster |
| bitwise or | 3 elements | 220.4 | 111.4 | 1.98× faster |
| sin | 3 elements | 206.9 | 104.5 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,260.0 | 3,161.2 | 1.98× faster |
| Output reuse: invert | 512 × 3, int64 | 513.6 | 259.3 | 1.98× faster |
| less | 3 elements | 226.6 | 114.2 | 1.98× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,404.9 | 4,736.8 | 1.99× faster |
| logical or | 1,024 elements | 709.8 | 357.0 | 1.99× faster |
| hypot | 3 elements | 208.4 | 104.8 | 1.99× faster |
| integer operator.add | 3 elements, int64 | 248.4 | 124.7 | 1.99× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,264.0 | 634.5 | 1.99× faster |
| logical and | 3 elements | 231.0 | 115.7 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,334.0 | 1,168.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 299.0 | 149.6 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,528.5 | 1,265.0 | 2.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,757.0 | 879.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 358.8 | 179.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,945.0 | 973.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,945.0 | 973.0 | 2.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,945.0 | 973.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,529.0 | 1,265.0 | 2.00× faster |
| where(condition): 1d | 8 elements | 331.9 | 166.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,945.5 | 973.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,537.5 | 1,269.0 | 2.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,945.0 | 972.5 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,237.0 | 1,118.5 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,945.0 | 972.5 | 2.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,945.0 | 972.5 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,362.0 | 681.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,626.0 | 1,313.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,626.0 | 1,313.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,562.0 | 781.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,112.5 | 1,556.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,528.5 | 1,264.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 418.7 | 209.3 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,085.0 | 2,042.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,529.0 | 1,264.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,529.0 | 1,264.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,529.0 | 1,264.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,050.0 | 1,024.5 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,946.0 | 972.5 | 2.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,945.0 | 972.0 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,945.0 | 972.0 | 2.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,945.0 | 972.0 | 2.00× faster |
| isscalar | 3 elements | 500.3 | 249.9 | 2.00× faster |
| bitwise and | 3 elements | 241.5 | 120.6 | 2.00× faster |
| fmin | 3 elements | 263.9 | 131.7 | 2.00× faster |
| bitwise xor | 3 elements | 225.9 | 112.7 | 2.00× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,507.0 | 8,656.0 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 3,608.3 | 1,782.4 | 2.02× faster |
| integer divide | 1,024 elements, int64 | 1,136.3 | 560.3 | 2.03× faster |
| integer maximum | 3 elements, int64 | 224.7 | 110.7 | 2.03× faster |
| integer minimum | 3 elements, int64 | 226.1 | 111.2 | 2.03× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,107.5 | 544.3 | 2.03× faster |
| log1p | 3 elements | 226.4 | 111.2 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,698.5 | 5,252.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,577.5 | 1,264.0 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,577.5 | 1,264.0 | 2.04× faster |
| tan | 3 elements | 208.3 | 102.1 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,391.5 | 1,171.0 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,143.0 | 4,474.0 | 2.04× faster |
| not equal | 3 elements | 231.5 | 113.1 | 2.05× faster |
| Output reuse: divide | 8 × 3, float64 | 388.7 | 189.5 | 2.05× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,994.5 | 972.0 | 2.05× faster |
| floor | 1,024 elements | 361.4 | 176.0 | 2.05× faster |
| cos | 3 elements | 210.8 | 102.6 | 2.05× faster |
| positive | 3 elements | 206.1 | 100.3 | 2.05× faster |
| integer equal | 3 elements, int64 | 228.7 | 111.2 | 2.06× faster |
| integer not equal | 3 elements, int64 | 223.4 | 108.6 | 2.06× faster |
| equal | 3 elements | 233.1 | 113.3 | 2.06× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,407.0 | 5,058.0 | 2.06× faster |
| ceil | 1,024 elements | 355.2 | 172.6 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,404.0 | 1,653.0 | 2.06× faster |
| bitwise not | 3 elements | 196.8 | 95.5 | 2.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,218.5 | 3,987.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,210.0 | 1,556.0 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,112.0 | 1,507.5 | 2.06× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,112.5 | 1,507.5 | 2.06× faster |
| less equal | 3 elements | 229.5 | 111.1 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,015.0 | 1,459.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,015.0 | 1,459.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,015.0 | 1,459.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,015.0 | 1,458.0 | 2.07× faster |
| integer remainder | 3 elements, int64 | 229.2 | 110.7 | 2.07× faster |
| greater equal | 3 elements | 233.4 | 112.7 | 2.07× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,410.5 | 681.0 | 2.07× faster |
| integer less equal | 3 elements, int64 | 229.1 | 110.5 | 2.07× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,984.1 | 2,403.3 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,723.0 | 1,313.0 | 2.07× faster |
| Array method: astype | 1,024 elements | 431.6 | 208.1 | 2.07× faster |
| integer mod | 3 elements, int64 | 229.4 | 110.6 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,626.0 | 1,265.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,626.0 | 1,265.0 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,626.0 | 1,265.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,626.0 | 1,265.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,626.0 | 1,265.0 | 2.08× faster |
| integer operator.negative | 1,024 elements, int64 | 365.5 | 176.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,626.0 | 1,264.5 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,626.0 | 1,264.5 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,626.0 | 1,264.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,626.0 | 1,264.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,626.0 | 1,264.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,626.0 | 1,264.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,626.0 | 1,264.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,626.0 | 1,264.0 | 2.08× faster |
| isnan | 3 elements | 205.4 | 98.7 | 2.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,432.0 | 1,168.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,431.0 | 1,167.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,440.0 | 1,171.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,432.0 | 1,167.0 | 2.08× faster |
| copy | 1,024 elements | 436.9 | 209.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,237.0 | 1,070.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,237.0 | 1,070.0 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,948.0 | 4,279.5 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 8,948.0 | 4,279.0 | 2.09× faster |
| bitwise invert | 3 elements | 203.1 | 96.9 | 2.10× faster |
| integer greater | 3 elements, int64 | 228.3 | 108.8 | 2.10× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,903.9 | 907.1 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,049.0 | 976.0 | 2.10× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,043.0 | 973.0 | 2.10× faster |
| Output reuse: fmin | 8 × 3, float64 | 398.7 | 189.5 | 2.10× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,945.5 | 924.5 | 2.10× faster |
| Output reuse: fmax | 8 × 3, float64 | 398.8 | 189.5 | 2.10× faster |
| operator.left shift | 1,024 elements | 452.8 | 215.1 | 2.11× faster |
| maximum | 3 elements | 235.1 | 111.6 | 2.11× faster |
| integer operator.power | 3 elements, int64 | 241.1 | 114.4 | 2.11× faster |
| log10 | 3 elements | 238.8 | 113.2 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,848.0 | 876.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,848.0 | 876.0 | 2.11× faster |
| integer greater equal | 3 elements, int64 | 229.9 | 108.9 | 2.11× faster |
| column stack | 1,024 elements | 1,590.6 | 753.4 | 2.11× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,854.0 | 878.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,848.0 | 875.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,848.0 | 875.0 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,848.0 | 875.0 | 2.11× faster |
| operator.floordiv | 3 elements | 240.6 | 113.9 | 2.11× faster |
| integer operator.equal | 3 elements, int64 | 248.7 | 117.7 | 2.11× faster |
| absolute | 1,024 elements | 372.1 | 176.0 | 2.11× faster |
| left shift | 1,024 elements | 453.3 | 214.4 | 2.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,674.5 | 1,264.0 | 2.12× faster |
| integer negative | 3 elements, int64 | 202.5 | 95.7 | 2.12× faster |
| size | 3 elements | 193.0 | 91.2 | 2.12× faster |
| isinf | 3 elements | 207.9 | 98.2 | 2.12× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 932.1 | 439.2 | 2.12× faster |
| right shift | 1,024 elements | 522.0 | 245.8 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,318.0 | 1,562.0 | 2.12× faster |
| Output reuse: vecdot | 8 × 3, float64 | 593.2 | 279.2 | 2.12× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,133.5 | 1,945.0 | 2.13× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,307.0 | 1,556.0 | 2.13× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,515.5 | 2,119.0 | 2.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,051.5 | 3,307.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,123.0 | 1,464.0 | 2.13× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,112.5 | 1,459.0 | 2.13× faster |
| integer operator.less equal | 3 elements, int64 | 227.8 | 106.6 | 2.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,285.5 | 1,069.5 | 2.14× faster |
| Output reuse: log10 | 8 × 3, float64 | 383.8 | 179.5 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,309.0 | 4,814.5 | 2.14× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,918.0 | 1,362.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,464.0 | 683.0 | 2.14× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,458.0 | 680.0 | 2.14× faster |
| log1p | 1,024 elements | 4,558.8 | 2,122.1 | 2.15× faster |
| operator.xor | 3 elements | 244.3 | 113.6 | 2.15× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,090.5 | 972.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,723.0 | 1,265.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,723.0 | 1,265.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,723.0 | 1,264.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,723.0 | 1,264.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,626.0 | 1,216.0 | 2.16× faster |
| bool | scalar 1,024 | 160.6 | 74.3 | 2.16× faster |
| logical not | 1,024 elements | 640.1 | 296.1 | 2.16× faster |
| copy | 3 elements | 291.3 | 134.7 | 2.16× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,264.0 | 584.0 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,537.0 | 1,172.0 | 2.16× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,269.0 | 586.0 | 2.17× faster |
| Output reuse: multiply | 8 × 3, float64 | 388.8 | 179.5 | 2.17× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,380.0 | 5,252.0 | 2.17× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,529.0 | 1,167.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,529.0 | 1,167.0 | 2.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,538.0 | 1,171.0 | 2.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,896.5 | 875.0 | 2.17× faster |
| sum method: out | 8 × 4 × 3, float64 | 868.7 | 400.2 | 2.17× faster |
| isfinite | 3 elements | 213.4 | 98.2 | 2.17× faster |
| integer positive | 1,024 elements, int64 | 401.8 | 184.4 | 2.18× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,334.0 | 1,070.0 | 2.18× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,334.0 | 1,070.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,334.0 | 1,070.0 | 2.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,334.0 | 1,070.0 | 2.18× faster |
| integer abs | 3 elements, int64 | 201.2 | 92.2 | 2.18× faster |
| operator.right shift | 1,024 elements | 531.4 | 243.3 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,335.0 | 1,069.0 | 2.18× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,404.0 | 1,557.0 | 2.19× faster |
| logical not | 3 elements | 208.8 | 95.4 | 2.19× faster |
| Arguments: ones like shape | 512 × 3, float64 | 981.9 | 448.6 | 2.19× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,237.0 | 1,021.5 | 2.19× faster |
| bool | scalar 3 | 159.6 | 72.8 | 2.19× faster |
| Output reuse: add | 8 × 3, float64 | 393.8 | 179.5 | 2.19× faster |
| integer absolute | 3 elements, int64 | 204.4 | 93.0 | 2.20× faster |
| Output reuse: invert | 8 × 3, int64 | 328.9 | 149.6 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,140.0 | 973.0 | 2.20× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,419.0 | 2,918.0 | 2.20× faster |
| rint | 3 elements | 235.9 | 107.2 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,139.0 | 972.0 | 2.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,139.5 | 972.0 | 2.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,140.0 | 972.0 | 2.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,140.0 | 972.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,140.0 | 972.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,140.0 | 972.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,140.0 | 972.0 | 2.20× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 17,798.0 | 8,072.0 | 2.20× faster |
| Output reuse: power | 8 × 3, float64 | 528.3 | 239.4 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,155.0 | 2,334.5 | 2.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 980.9 | 444.1 | 2.21× faster |
| nonzero | 3 elements | 370.6 | 167.6 | 2.21× faster |
| where(condition): 2d | 8 × 2 | 507.5 | 229.3 | 2.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,015.5 | 1,362.0 | 2.21× faster |
| integer operator.remainder | 3 elements, int64 | 237.1 | 107.0 | 2.22× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,525.2 | 687.8 | 2.22× faster |
| sign | 1,024 elements | 649.3 | 292.6 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,796.0 | 4,863.0 | 2.22× faster |
| negative | 3 elements | 209.8 | 94.5 | 2.22× faster |
| Output reuse: subtract | 8 × 3, float64 | 398.7 | 179.5 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,945.0 | 875.5 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,945.0 | 875.5 | 2.22× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,952.0 | 878.5 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,945.0 | 875.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,945.0 | 875.0 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,945.0 | 875.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,945.5 | 875.0 | 2.22× faster |
| shape | 1,024 elements | 157.6 | 70.8 | 2.23× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,820.5 | 1,265.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,821.0 | 1,264.5 | 2.23× faster |
| atleast 1d | 1,024 elements | 187.0 | 83.8 | 2.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,696.0 | 1,653.0 | 2.24× faster |
| interp.periodic | 1,024 elements | 21,030.8 | 9,397.1 | 2.24× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,723.0 | 1,216.0 | 2.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,733.0 | 1,220.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,510.0 | 3,793.0 | 2.24× faster |
| copysign | 1,024 elements | 678.4 | 301.8 | 2.25× faster |
| Output reuse: hypot | 8 × 3, float64 | 448.6 | 199.5 | 2.25× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,066.0 | 4,474.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,626.0 | 1,167.0 | 2.25× faster |
| invert | 3 elements | 212.1 | 94.2 | 2.25× faster |
| integer operator.not equal | 3 elements, int64 | 245.4 | 108.9 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,872.0 | 4,377.0 | 2.26× faster |
| shape | 3 elements | 159.1 | 70.3 | 2.26× faster |
| integer operator.greater | 3 elements, int64 | 245.6 | 108.5 | 2.26× faster |
| integer absolute | 1,024 elements, int64 | 410.4 | 181.1 | 2.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,307.0 | 1,459.0 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,307.0 | 1,459.0 | 2.27× faster |
| integer operator.less | 3 elements, int64 | 245.2 | 108.1 | 2.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,869.0 | 1,264.0 | 2.27× faster |
| integer operator.greater equal | 3 elements, int64 | 246.5 | 108.6 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,431.0 | 1,070.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,432.0 | 1,070.0 | 2.27× faster |
| arange | 3 elements | 249.0 | 109.5 | 2.27× faster |
| integer abs | 1,024 elements, int64 | 411.6 | 181.0 | 2.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,432.0 | 1,069.0 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,432.0 | 1,069.0 | 2.28× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,854.4 | 815.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,413.0 | 3,696.0 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,969.0 | 4,376.0 | 2.28× faster |
| integer less | 3 elements, int64 | 244.7 | 107.4 | 2.28× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,001.0 | 878.0 | 2.28× faster |
| arccos | 3 elements | 217.0 | 95.2 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,668.0 | 2,042.0 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,561.5 | 683.0 | 2.29× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,562.0 | 683.0 | 2.29× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,242.5 | 7,100.0 | 2.29× faster |
| Arguments: tobytes order | 512 × 3, float64 | 707.7 | 309.0 | 2.29× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,382.4 | 1,036.7 | 2.30× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,237.0 | 973.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,237.0 | 973.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,237.0 | 973.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,237.0 | 973.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,237.0 | 973.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,237.0 | 973.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,237.0 | 973.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,237.0 | 973.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,237.0 | 973.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,237.0 | 972.5 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,237.0 | 972.5 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,407.0 | 4,522.5 | 2.30× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,237.0 | 972.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,237.0 | 972.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,237.0 | 972.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,237.0 | 972.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,237.0 | 972.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,237.0 | 972.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,237.0 | 972.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,237.0 | 972.0 | 2.30× faster |
| reshape | 1,024 elements | 482.3 | 209.5 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,928.0 | 1,269.0 | 2.31× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,610.4 | 697.8 | 2.31× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,918.0 | 1,264.0 | 2.31× faster |
| minimum | 3 elements | 248.2 | 107.5 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,434.0 | 4,085.0 | 2.31× faster |
| abs | 3 elements | 207.7 | 89.9 | 2.31× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,335.8 | 578.1 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,611.0 | 1,562.0 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,799.0 | 778.0 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,611.5 | 1,561.0 | 2.31× faster |
| in-place floor divide | 1,024 elements | 1,844.5 | 797.0 | 2.31× faster |
| atleast 2d | 3 elements | 355.5 | 153.6 | 2.31× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 438.6 | 189.5 | 2.31× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,140.0 | 924.0 | 2.32× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,140.0 | 924.0 | 2.32× faster |
| Array method: max | 3 elements | 326.9 | 141.1 | 2.32× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 946.9 | 408.7 | 2.32× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,480.0 | 1,070.0 | 2.32× faster |
| Array method: flatten | 3 elements | 216.1 | 93.2 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,820.0 | 1,215.5 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,501.0 | 1,507.5 | 2.32× faster |
| 2D vector absolute value | pre-existing rows | 214.4 | 92.3 | 2.32× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,390.5 | 598.1 | 2.32× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,406.5 | 4,474.0 | 2.33× faster |
| integer operator.absolute | 1,024 elements, int64 | 392.8 | 168.8 | 2.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,042.0 | 876.0 | 2.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,043.0 | 876.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 879.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,049.0 | 878.5 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,042.5 | 875.5 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,085.0 | 1,751.0 | 2.33× faster |
| floor | 3 elements | 207.2 | 88.8 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,043.0 | 875.5 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 878.0 | 2.33× faster |
| power | 3 elements | 241.3 | 103.3 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,136.0 | 4,766.0 | 2.34× faster |
| result type | 3 elements | 154.7 | 66.2 | 2.34× faster |
| pow | 3 elements | 242.6 | 103.8 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,774.5 | 4,182.0 | 2.34× faster |
| arccos | 1,024 elements | 3,977.2 | 1,700.2 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,018.0 | 4,279.0 | 2.34× faster |
| result type | 1,024 elements | 154.3 | 65.9 | 2.34× faster |
| 3D vector absolute value | pre-existing rows | 217.6 | 92.8 | 2.34× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,581.0 | 4,085.0 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,966.5 | 1,264.0 | 2.35× faster |
| fmin.different | 3 elements | 240.4 | 102.3 | 2.35× faster |
| ceil | 3 elements | 207.3 | 88.2 | 2.35× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,945.0 | 827.0 | 2.35× faster |
| Output reuse: maximum | 8 × 3, float64 | 398.7 | 169.5 | 2.35× faster |
| Output reuse: minimum | 8 × 3, float64 | 398.7 | 169.5 | 2.35× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,945.0 | 826.5 | 2.35× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,945.0 | 826.5 | 2.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,945.0 | 826.5 | 2.35× faster |
| integer operator.positive | 3 elements, int64 | 203.6 | 86.3 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,267.5 | 3,501.0 | 2.36× faster |
| integer operator.invert | 3 elements, int64 | 218.1 | 92.3 | 2.36× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,529.0 | 1,070.0 | 2.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,529.0 | 1,070.0 | 2.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,793.5 | 1,605.0 | 2.36× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,492.5 | 2,323.5 | 2.36× faster |
| sign | 3 elements | 219.2 | 92.7 | 2.36× faster |
| Output reuse: log | 512 × 3, float64 | 4,515.6 | 1,909.6 | 2.36× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 946.7 | 400.2 | 2.37× faster |
| 2D vector unary plus | pre-existing rows | 236.6 | 100.0 | 2.37× faster |
| bitwise not | 1,024 elements | 410.0 | 173.2 | 2.37× faster |
| pow | 1,024 elements | 6,155.6 | 2,597.6 | 2.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,337.0 | 3,939.5 | 2.37× faster |
| isscalar | 1,024 elements | 519.2 | 219.0 | 2.37× faster |
| around.decimals | 3 elements | 1,451.0 | 611.5 | 2.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,709.0 | 1,562.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,848.0 | 778.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,772.0 | 1,167.0 | 2.38× faster |
| hypot | 1,024 elements | 3,585.8 | 1,507.7 | 2.38× faster |
| invert | 1,024 elements | 410.1 | 172.2 | 2.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,015.0 | 1,265.0 | 2.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,015.0 | 1,265.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,015.0 | 1,265.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,015.0 | 1,264.5 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,026.0 | 1,269.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,015.0 | 1,264.0 | 2.39× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,015.0 | 1,264.0 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,015.0 | 1,264.0 | 2.39× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,015.0 | 1,264.0 | 2.39× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,091.0 | 876.0 | 2.39× faster |
| integer operator.negative | 3 elements, int64 | 222.1 | 93.0 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,744.0 | 8,267.0 | 2.39× faster |
| diag | 3 elements | 683.8 | 286.3 | 2.39× faster |
| integer operator.positive | 1,024 elements, int64 | 388.4 | 162.6 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 22,419.0 | 9,385.5 | 2.39× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,293.6 | 957.4 | 2.40× faster |
| integer floor divide | 1,024 elements, int64 | 1,094.7 | 456.7 | 2.40× faster |
| array equal | 1,024 elements | 940.9 | 392.4 | 2.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,334.0 | 973.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,334.0 | 973.0 | 2.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,334.5 | 973.0 | 2.40× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,335.0 | 973.0 | 2.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,335.0 | 973.0 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,501.5 | 1,459.0 | 2.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,334.0 | 972.5 | 2.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,334.0 | 972.5 | 2.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,836.0 | 2,431.5 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,343.0 | 976.0 | 2.40× faster |
| integer operator.subtract | 3 elements, int64 | 266.5 | 110.9 | 2.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 90,744.0 | 37,737.0 | 2.40× faster |
| Array method: min | 3 elements | 337.2 | 140.2 | 2.41× faster |
| divmod | 1,024 elements | 4,682.3 | 1,943.9 | 2.41× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,994.0 | 826.5 | 2.41× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,398.0 | 2,237.0 | 2.41× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,404.5 | 1,410.5 | 2.41× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,821.0 | 1,167.5 | 2.42× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,831.0 | 1,171.5 | 2.42× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.2 | 110.5 | 2.42× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,237.0 | 924.0 | 2.42× faster |
| integer divmod | 1,024 elements, int64 | 1,768.1 | 728.2 | 2.43× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,659.0 | 683.0 | 2.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,307.0 | 1,361.0 | 2.43× faster |
| operator.divmod | 1,024 elements | 1,786.2 | 733.2 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,896.5 | 778.0 | 2.44× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,966.5 | 1,216.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,036.0 | 1,653.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,139.0 | 876.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,140.0 | 876.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,209.0 | 1,313.0 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,139.5 | 875.0 | 2.45× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,140.0 | 875.0 | 2.45× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,140.0 | 875.0 | 2.45× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,140.0 | 875.0 | 2.45× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,140.0 | 875.0 | 2.45× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,140.0 | 875.0 | 2.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,185.0 | 4,571.0 | 2.45× faster |
| Arguments: reshape copy | 8 × 3, float64 | 707.7 | 289.1 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,695.0 | 1,507.5 | 2.45× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,383.0 | 972.0 | 2.45× faster |
| power | 1,024 elements | 6,388.0 | 2,605.3 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,626.0 | 1,070.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,626.0 | 1,070.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,112.0 | 1,265.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,112.0 | 1,265.0 | 2.46× faster |
| 3D vector unary plus | pre-existing rows | 245.1 | 99.6 | 2.46× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,113.0 | 1,265.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,113.0 | 1,265.0 | 2.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,112.0 | 1,264.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,112.0 | 1,264.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,599.0 | 1,459.0 | 2.47× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,525.1 | 618.0 | 2.47× faster |
| bitwise invert | 1,024 elements | 443.0 | 179.5 | 2.47× faster |
| flip | 1,024 elements | 293.2 | 118.7 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 468.5 | 189.4 | 2.47× faster |
| vstack | 1,024 elements | 1,488.4 | 601.3 | 2.48× faster |
| frombuffer | 3 elements | 188.0 | 75.8 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,032.5 | 5,252.0 | 2.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,269.5 | 1,317.5 | 2.48× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,467.0 | 9,045.0 | 2.48× faster |
| integer operator.invert | 1,024 elements, int64 | 416.8 | 167.7 | 2.49× faster |
| Output reuse: divmod | 512 × 3, float64 | 6,347.3 | 2,552.9 | 2.49× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,051.4 | 1,226.6 | 2.49× faster |
| frombuffer | 1,024 elements | 188.0 | 75.3 | 2.50× faster |
| log | 1,024 elements | 3,386.0 | 1,355.7 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,188.5 | 876.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,188.5 | 876.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,945.0 | 778.5 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,945.0 | 778.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,945.0 | 778.5 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,945.0 | 778.5 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,160.5 | 1,265.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,952.0 | 781.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,952.0 | 781.0 | 2.50× faster |
| operator.floordiv | 1,024 elements | 1,106.8 | 442.8 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,945.0 | 778.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,945.0 | 778.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,945.0 | 778.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,945.0 | 778.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,945.0 | 778.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,945.0 | 778.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,945.0 | 778.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,945.0 | 778.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,945.0 | 778.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,917.5 | 1,167.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,945.0 | 778.0 | 2.50× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,073.6 | 429.4 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 8,753.5 | 3,501.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,918.0 | 1,167.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,918.0 | 1,167.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,918.0 | 1,167.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,018.0 | 3,988.0 | 2.51× faster |
| log2 | 1,024 elements | 3,407.5 | 1,355.7 | 2.51× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 478.5 | 189.4 | 2.53× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,335.0 | 924.0 | 2.53× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,185.0 | 4,425.5 | 2.53× faster |
| multiply | 3 elements | 227.4 | 89.9 | 2.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,939.0 | 1,556.5 | 2.53× faster |
| atleast 2d | 1,024 elements | 353.5 | 139.6 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,601.0 | 4,182.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,210.0 | 1,265.0 | 2.54× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,142.5 | 3,598.0 | 2.54× faster |
| subtract | 3 elements | 227.5 | 89.5 | 2.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,933.0 | 2,334.0 | 2.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,380.0 | 4,474.0 | 2.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,733.0 | 1,074.0 | 2.54× faster |
| Arguments: full like shape | 512 × 3, float64 | 976.8 | 383.8 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,723.9 | 1,070.0 | 2.55× faster |
| arctan2 | 1,024 elements | 7,148.2 | 2,803.5 | 2.55× faster |
| full | 1,024 elements | 611.8 | 239.8 | 2.55× faster |
| integer operator.absolute | 3 elements, int64 | 240.9 | 94.4 | 2.55× faster |
| int64 | scalar 1,024 | 184.6 | 72.3 | 2.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,237.0 | 876.0 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,237.0 | 876.0 | 2.55× faster |
| Output reuse: left shift | 512 × 3, int64 | 688.1 | 269.2 | 2.56× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,237.0 | 875.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,237.0 | 875.0 | 2.56× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,237.0 | 875.0 | 2.56× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,237.0 | 875.0 | 2.56× faster |
| operator.right shift | 3 elements | 273.2 | 106.8 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,225.0 | 2,431.0 | 2.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,993.5 | 778.0 | 2.56× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,726.0 | 3,793.0 | 2.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,495.5 | 2,140.0 | 2.57× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,240.0 | 3,598.0 | 2.57× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,844.1 | 717.7 | 2.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,501.5 | 1,362.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,504.0 | 4,085.0 | 2.57× faster |
| Output reuse: cos | 512 × 3, float64 | 5,532.3 | 2,144.0 | 2.58× faster |
| trace | 32 × 32 | 655.4 | 253.9 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,015.0 | 1,168.0 | 2.58× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,015.0 | 1,167.5 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,015.0 | 1,167.5 | 2.58× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,538.5 | 1,757.0 | 2.58× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,538.5 | 1,757.0 | 2.58× faster |
| Arguments: unique equal nan | 512 elements | 5,960.9 | 2,307.6 | 2.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,015.0 | 1,167.0 | 2.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,015.0 | 1,167.0 | 2.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,030.0 | 2,334.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,015.0 | 1,166.9 | 2.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,016.0 | 1,167.0 | 2.58× faster |
| Array method: prod | 3 elements | 411.5 | 159.1 | 2.59× faster |
| int64 | scalar 3 | 187.0 | 72.3 | 2.59× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,139.5 | 827.0 | 2.59× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,140.0 | 827.0 | 2.59× faster |
| column stack | 3 elements | 1,078.0 | 416.3 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,352.0 | 4,766.0 | 2.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 698.0 | 269.3 | 2.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,580.0 | 3,696.0 | 2.59× faster |
| squeeze | 1 × 3 | 200.4 | 77.3 | 2.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,404.0 | 1,313.0 | 2.59× faster |
| intp | scalar 1,024 | 185.1 | 71.3 | 2.60× faster |
| intp | scalar 3 | 186.5 | 71.8 | 2.60× faster |
| 3D vector negation | pre-existing rows | 239.3 | 92.1 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,529.0 | 973.0 | 2.60× faster |
| transpose | 16 × 64 | 285.7 | 109.7 | 2.60× faster |
| 2D vector negation | pre-existing rows | 238.4 | 91.5 | 2.61× faster |
| round.decimals | 1,024 elements | 1,910.9 | 732.2 | 2.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,592.5 | 2,140.0 | 2.61× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,318.0 | 1,269.0 | 2.61× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,966.7 | 751.6 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,002.0 | 2,675.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,349.0 | 2,042.0 | 2.62× faster |
| sqrt | 3 elements | 211.5 | 80.7 | 2.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,063.5 | 1,167.0 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,255.0 | 4,668.0 | 2.63× faster |
| copysign | 3 elements | 257.4 | 97.8 | 2.63× faster |
| array equiv | 1,024 elements | 1,204.6 | 457.2 | 2.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,830.0 | 1,074.0 | 2.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,820.5 | 1,070.0 | 2.64× faster |
| around.decimals | 1,024 elements | 1,932.8 | 732.2 | 2.64× faster |
| Arguments: take clip | 8 × 3, float64 | 697.8 | 264.2 | 2.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,598.5 | 1,362.0 | 2.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,612.0 | 1,366.0 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,310.0 | 3,890.0 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,865.5 | 4,474.0 | 2.65× faster |
| Output reuse: logical not | 512 × 3, float64 | 822.4 | 309.1 | 2.66× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,071.5 | 9,045.0 | 2.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,334.0 | 876.0 | 2.66× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,112.0 | 1,167.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,112.0 | 1,167.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,112.0 | 1,167.0 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,003.0 | 2,626.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,115.5 | 3,793.0 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,342.0 | 878.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,334.0 | 875.0 | 2.67× faster |
| round.decimals | 3 elements | 1,474.9 | 552.7 | 2.67× faster |
| sin out | 512 elements | 1,903.2 | 712.5 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,704.0 | 9,240.0 | 2.67× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,039.9 | 761.3 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,739.0 | 2,140.0 | 2.68× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,400.5 | 1,266.5 | 2.68× faster |
| diag | 32 elements | 900.3 | 335.2 | 2.69× faster |
| searchsorted | 1,024 elements | 8,465.4 | 3,151.8 | 2.69× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,404.0 | 1,264.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,626.0 | 973.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,626.0 | 973.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,626.0 | 973.0 | 2.70× faster |
| vstack | 3 elements | 1,194.2 | 442.3 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,626.0 | 972.0 | 2.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,626.0 | 972.0 | 2.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,237.0 | 827.0 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,261.0 | 3,793.0 | 2.71× faster |
| unravel index | 3 elements | 491.3 | 181.6 | 2.71× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,860.9 | 1,056.7 | 2.71× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,161.0 | 1,167.0 | 2.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,695.5 | 1,362.0 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,696.0 | 1,362.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,848.0 | 681.0 | 2.71× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,325.7 | 488.4 | 2.71× faster |
| eye | 32 × 32 | 854.6 | 314.6 | 2.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 18,056.0 | 6,637.0 | 2.72× faster |
| Arguments: index range | 512 × 3, float64 | 15,978.9 | 5,871.2 | 2.72× faster |
| Output reuse: sum | 512 × 3, float64 | 4,017.2 | 1,475.9 | 2.72× faster |
| count nonzero | 1,024 elements | 435.9 | 160.1 | 2.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,917.5 | 1,070.0 | 2.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,918.0 | 1,070.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,928.0 | 1,073.0 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,303.4 | 3,041.5 | 2.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,811.0 | 5,057.0 | 2.73× faster |
| Arguments: interp period | 512 elements | 7,939.7 | 2,905.7 | 2.73× faster |
| normalize | 1,024 elements | 1,566.8 | 573.3 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,963.0 | 4,376.5 | 2.73× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,127.0 | 2,237.0 | 2.74× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,662.0 | 2,432.0 | 2.74× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,599.0 | 1,313.5 | 2.74× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,598.0 | 1,313.0 | 2.74× faster |
| unravel index | 1,024 elements | 1,764.2 | 642.9 | 2.74× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,139.0 | 778.5 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,147.0 | 781.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,147.0 | 781.0 | 2.75× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,147.0 | 781.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,139.5 | 778.0 | 2.75× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,209.5 | 1,167.0 | 2.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,419.0 | 2,334.0 | 2.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,419.0 | 2,334.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,140.0 | 778.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,140.0 | 778.0 | 2.75× faster |
| integer equal | 1,024 elements, int64 | 618.2 | 224.7 | 2.75× faster |
| in-place mod | 1,024 elements | 2,193.0 | 797.0 | 2.75× faster |
| 3D vector addition | pre-existing rows | 260.1 | 94.4 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,711.0 | 2,432.0 | 2.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,641.0 | 2,043.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,213.0 | 3,696.0 | 2.76× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,501.5 | 1,265.0 | 2.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,537.5 | 2,723.0 | 2.77× faster |
| Arguments: take wrap | 8 × 3, float64 | 717.7 | 259.2 | 2.77× faster |
| 2D vector subtraction | pre-existing rows | 249.8 | 90.2 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,501.0 | 1,264.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,501.5 | 1,264.0 | 2.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,502.0 | 1,264.0 | 2.77× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,936.0 | 4,669.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,977.0 | 1,074.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,966.5 | 1,070.0 | 2.77× faster |
| 2D vector addition | pre-existing rows | 257.5 | 92.8 | 2.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,908.0 | 5,009.0 | 2.78× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,880.0 | 1,757.0 | 2.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,112.0 | 1,118.5 | 2.78× faster |
| divmod | 3 elements | 522.2 | 187.6 | 2.78× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,793.0 | 1,362.0 | 2.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,793.0 | 1,362.0 | 2.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,793.0 | 1,362.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,806.0 | 1,366.0 | 2.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,806.0 | 1,366.0 | 2.79× faster |
| eye | 2 × 2 | 643.7 | 230.9 | 2.79× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 528.3 | 189.5 | 2.79× faster |
| 3D vector subtraction | pre-existing rows | 255.9 | 91.5 | 2.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,397.0 | 5,857.0 | 2.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,733.0 | 976.0 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,733.0 | 976.0 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,447.0 | 1,945.0 | 2.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 30,782.0 | 10,990.5 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,669.0 | 595.3 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,550.0 | 1,264.0 | 2.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,869.0 | 1,021.5 | 2.81× faster |
| frombuffer.offset | 1,024 elements | 371.6 | 132.2 | 2.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,392.0 | 2,626.0 | 2.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,015.0 | 1,070.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,015.0 | 1,070.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,015.0 | 1,070.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,015.0 | 1,070.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,015.0 | 1,070.0 | 2.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,015.0 | 1,070.0 | 2.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,015.0 | 1,070.0 | 2.82× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,842.0 | 1,362.0 | 2.82× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 787.5 | 279.1 | 2.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,855.5 | 1,366.0 | 2.82× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,334.0 | 826.5 | 2.82× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,454.4 | 2,283.6 | 2.83× faster |
| diagonal | 1 × 3 | 472.4 | 167.1 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,893.0 | 3,842.0 | 2.84× faster |
| Output reuse: clip | 8 × 3, float64 | 1,246.0 | 438.8 | 2.84× faster |
| transpose | 1 × 3 | 311.6 | 109.7 | 2.84× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,611.0 | 1,269.0 | 2.85× faster |
| arange | 1,024 elements | 532.8 | 187.1 | 2.85× faster |
| 3D vector component-wise multiplication | pre-existing rows | 258.9 | 90.7 | 2.85× faster |
| positive | 1,024 elements | 557.6 | 195.3 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,945.0 | 681.0 | 2.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,890.5 | 1,362.0 | 2.86× faster |
| full like | 1,024 elements | 738.4 | 258.3 | 2.86× faster |
| 2D vector component-wise multiplication | pre-existing rows | 257.7 | 89.9 | 2.87× faster |
| sinh | 1,024 elements | 5,847.2 | 2,037.3 | 2.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,237.0 | 778.5 | 2.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,237.0 | 778.5 | 2.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,237.0 | 778.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,237.0 | 778.0 | 2.88× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,237.0 | 778.0 | 2.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,540.5 | 5,057.0 | 2.88× faster |
| add | 3 elements | 242.7 | 84.0 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,529.0 | 875.0 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,641.0 | 1,946.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,641.0 | 1,945.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,112.5 | 1,070.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,224.5 | 2,139.0 | 2.91× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,112.5 | 1,069.5 | 2.91× faster |
| random.randint | 1,024 elements | 8,006.9 | 2,750.2 | 2.91× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,829.1 | 628.0 | 2.91× faster |
| reshape | 3 elements | 485.3 | 166.6 | 2.91× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,404.0 | 1,167.5 | 2.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,404.0 | 1,167.0 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,404.0 | 1,167.0 | 2.92× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,404.0 | 1,167.0 | 2.92× faster |
| flip | 3 elements | 295.2 | 101.2 | 2.92× faster |
| ones | 1,024 elements | 702.5 | 240.0 | 2.93× faster |
| all | 1,024 elements | 1,104.0 | 376.9 | 2.93× faster |
| integer operator.power | 1,024 elements, int64 | 1,279.0 | 436.3 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,130.0 | 4,474.0 | 2.93× faster |
| logical xor | 1,024 elements | 808.9 | 275.5 | 2.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,881.0 | 5,058.0 | 2.94× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,146.3 | 388.7 | 2.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,172.0 | 1,074.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,322.1 | 2,140.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,936.0 | 4,377.0 | 2.96× faster |
| Array protocol: iter | 3 int64 elements | 409.3 | 138.4 | 2.96× faster |
| stack | 1,024 elements | 1,641.8 | 554.9 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,599.0 | 1,216.0 | 2.96× faster |
| sort | 3 elements, non-monotonic | 481.8 | 162.6 | 2.96× faster |
| where(condition): 2d | 512 × 2 | 4,021.3 | 1,356.7 | 2.96× faster |
| matmul | 3 elements | 399.1 | 134.6 | 2.97× faster |
| Arguments: index tuple | 512 × 3, float64 | 917.1 | 309.0 | 2.97× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,044.3 | 351.3 | 2.97× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,235.1 | 751.6 | 2.97× faster |
| Arguments: fromiter count | 512 Python integers | 5,931.0 | 1,993.6 | 2.98× faster |
| Array method: any | 3 elements | 667.4 | 224.0 | 2.98× faster |
| Array method: any | 1,024 elements | 776.1 | 260.4 | 2.98× faster |
| argmax | 1,024 elements | 941.7 | 315.2 | 2.99× faster |
| array equiv | 3 elements | 986.2 | 329.6 | 2.99× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,917.0 | 973.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,501.0 | 1,167.5 | 3.00× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,256.0 | 418.8 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,085.0 | 1,362.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,128.0 | 2,043.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,209.5 | 1,070.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,793.0 | 1,264.5 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,172.0 | 5,057.5 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,334.0 | 778.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,334.0 | 778.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,334.0 | 778.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,210.0 | 1,070.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,210.0 | 1,070.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,501.0 | 1,167.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,049.0 | 683.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,963.0 | 3,987.5 | 3.00× faster |
| broadcast arrays | 1,024 elements | 823.0 | 274.3 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,928.5 | 976.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,793.0 | 1,264.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,050.0 | 683.0 | 3.00× faster |
| outer | 1,024 elements | 6,100.5 | 2,029.8 | 3.01× faster |
| Output reuse: std | 512 × 3, float64 | 12,540.0 | 4,168.4 | 3.01× faster |
| take | 1,024 elements | 1,274.9 | 423.5 | 3.01× faster |
| Arguments: index range | 8 × 3, float64 | 1,261.0 | 418.7 | 3.01× faster |
| diagonal | 32 × 32 | 483.8 | 160.6 | 3.01× faster |
| Arguments: index tuple | 8 × 3, float64 | 932.1 | 309.0 | 3.02× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,620.2 | 536.8 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,644.0 | 4,182.0 | 3.02× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 276.6 | 91.4 | 3.03× faster |
| integer pow | 1,024 elements, int64 | 1,280.1 | 422.6 | 3.03× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,696.0 | 1,215.5 | 3.04× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,258.0 | 1,070.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,224.0 | 2,042.0 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,854.1 | 608.1 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,978.0 | 4,911.5 | 3.05× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,754.8 | 1,555.0 | 3.06× faster |
| stack | 3 elements | 1,105.9 | 361.3 | 3.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,383.0 | 778.0 | 3.06× faster |
| Output reuse: sin | 512 × 3, float64 | 5,871.2 | 1,914.7 | 3.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,182.0 | 1,362.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,091.0 | 681.0 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,182.5 | 1,362.0 | 3.07× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 857.3 | 279.1 | 3.07× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,742.2 | 566.1 | 3.08× faster |
| array equal | 3 elements | 726.0 | 235.8 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,599.0 | 1,167.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,599.0 | 1,167.0 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,307.0 | 1,070.0 | 3.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,307.0 | 1,070.0 | 3.09× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,136.4 | 367.6 | 3.09× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,961.8 | 634.4 | 3.09× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,831.5 | 1,562.0 | 3.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,015.0 | 973.0 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,015.0 | 973.0 | 3.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,015.0 | 972.5 | 3.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,733.0 | 879.0 | 3.11× faster |
| Arguments: std dtype | 512 × 3, float64 | 12,564.8 | 4,037.1 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,733.0 | 878.0 | 3.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,939.0 | 1,264.0 | 3.12× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,835.0 | 585.6 | 3.13× faster |
| Array method: sum | 1,024 elements | 500.8 | 159.6 | 3.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,367.5 | 1,073.0 | 3.14× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,139.0 | 681.0 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,140.0 | 681.0 | 3.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,139.5 | 680.5 | 3.14× faster |
| Output reuse: round | 512 × 3, float64 | 847.7 | 269.2 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,988.0 | 1,265.0 | 3.15× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,636.0 | 1,464.5 | 3.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,695.5 | 1,167.0 | 3.17× faster |
| Arguments: full like shape | 8 × 3, float64 | 757.6 | 239.2 | 3.17× faster |
| nanmax | 1,024 elements, finite/NaN | 1,653.0 | 520.7 | 3.17× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,269.5 | 1,024.5 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,112.0 | 973.0 | 3.20× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,123.0 | 976.0 | 3.20× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 767.5 | 239.2 | 3.21× faster |
| nanmin | 1,024 elements, finite/NaN | 1,668.9 | 519.7 | 3.21× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,188.5 | 681.0 | 3.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,599.0 | 1,118.5 | 3.22× faster |
| count nonzero | 3 elements | 221.5 | 68.8 | 3.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,821.0 | 875.0 | 3.22× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 477.3 | 147.9 | 3.23× faster |
| diff | 3 elements | 1,287.4 | 398.5 | 3.23× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,587.0 | 1,415.5 | 3.24× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,588.0 | 1,415.5 | 3.24× faster |
| Output reuse: positive | 512 × 3, float64 | 857.3 | 264.3 | 3.24× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,727.6 | 532.0 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,793.0 | 1,167.5 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,793.0 | 1,167.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,793.0 | 1,167.0 | 3.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,793.0 | 1,167.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 20,327.5 | 6,225.0 | 3.27× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,076.6 | 329.0 | 3.27× faster |
| 2D vector addition | indexed row, tuple as right operand | 483.4 | 147.6 | 3.28× faster |
| Output reuse: argmax | 8 × 3, float64 | 687.8 | 209.4 | 3.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,237.0 | 681.0 | 3.28× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,237.0 | 681.0 | 3.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,237.0 | 681.0 | 3.28× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 368.2 | 111.9 | 3.29× faster |
| diff | 1,024 elements | 1,502.8 | 455.9 | 3.30× faster |
| Output reuse: stack | 8 × 3, float64 | 1,709.6 | 518.5 | 3.30× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,050.6 | 1,834.8 | 3.30× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 490.5 | 148.7 | 3.30× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 488.5 | 147.7 | 3.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,182.0 | 1,264.0 | 3.31× faster |
| ix  | 1,024 elements | 1,554.4 | 468.8 | 3.32× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,550.5 | 1,070.0 | 3.32× faster |
| frombuffer.offset | 3 elements | 373.6 | 112.2 | 3.33× faster |
| Output reuse: argmin | 8 × 3, float64 | 697.8 | 209.4 | 3.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,432.0 | 729.5 | 3.33× faster |
| Arguments: searchsorted right | 8 elements | 648.0 | 194.3 | 3.34× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 533.3 | 159.6 | 3.34× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 493.9 | 147.8 | 3.34× faster |
| Array method: sum | 3 elements | 332.6 | 99.5 | 3.34× faster |
| isneginf | 1,024 elements | 1,003.7 | 300.2 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,231.0 | 1,264.0 | 3.35× faster |
| integer mod | 1,024 elements, int64 | 1,505.0 | 449.5 | 3.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,599.0 | 1,070.0 | 3.36× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 374.1 | 111.2 | 3.36× faster |
| cumprod | 1,024 elements | 3,727.4 | 1,106.6 | 3.37× faster |
| integer remainder | 1,024 elements, int64 | 1,503.6 | 446.3 | 3.37× faster |
| random.rand | 3 elements | 388.3 | 115.2 | 3.37× faster |
| Output reuse: right shift | 8 × 3, int64 | 538.2 | 159.6 | 3.37× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,205.8 | 654.0 | 3.37× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 538.3 | 159.6 | 3.37× faster |
| Output reuse: left shift | 8 × 3, int64 | 538.3 | 159.6 | 3.37× faster |
| broadcast arrays | 3 elements | 863.4 | 255.9 | 3.37× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 497.3 | 147.1 | 3.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,279.0 | 1,264.0 | 3.39× faster |
| Arguments: ones like shape | 8 × 3, float64 | 777.5 | 229.3 | 3.39× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,466.0 | 1,610.5 | 3.39× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 502.9 | 148.1 | 3.40× faster |
| 2D vector addition | indexed row, tuple as left operand | 503.2 | 148.1 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,307.0 | 972.5 | 3.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,306.5 | 972.0 | 3.40× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 500.2 | 147.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 22,175.0 | 6,516.5 | 3.40× faster |
| 3D vector addition | indexed row, tuple as right operand | 506.4 | 148.8 | 3.40× faster |
| Output reuse: mean | 512 × 3, float64 | 5,023.9 | 1,475.9 | 3.40× faster |
| fliplr | 1,024 elements | 280.2 | 82.3 | 3.40× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 486.5 | 142.7 | 3.41× faster |
| Arguments: std correction | 512 × 3, float64 | 13,780.9 | 4,042.1 | 3.41× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,464.0 | 429.4 | 3.41× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,850.6 | 4,062.0 | 3.41× faster |
| ix  | 3 elements | 1,526.4 | 447.0 | 3.41× faster |
| Array method: prod | 1,024 elements | 1,452.0 | 425.0 | 3.42× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,951.0 | 4,668.5 | 3.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,987.5 | 1,167.0 | 3.42× faster |
| where | 3 elements | 457.3 | 133.7 | 3.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,805.7 | 527.0 | 3.43× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 548.2 | 159.6 | 3.43× faster |
| 3D vector addition | indexed row, tuple as left operand | 514.1 | 149.6 | 3.44× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,493.3 | 434.5 | 3.44× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 510.7 | 148.4 | 3.44× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 515.1 | 149.2 | 3.45× faster |
| zeros like: dtype=bool | 512 elements | 741.8 | 214.7 | 3.46× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,620.2 | 468.5 | 3.46× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 522.6 | 151.0 | 3.46× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,555.1 | 448.6 | 3.47× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,414.1 | 981.8 | 3.48× faster |
| trace | 1 × 3 | 724.2 | 207.5 | 3.49× faster |
| matmul | 1,024 elements | 746.7 | 213.8 | 3.49× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 504.2 | 144.3 | 3.49× faster |
| integer operator.matmul | 3 elements, int64 | 420.4 | 120.3 | 3.49× faster |
| log10 | 1,024 elements | 4,934.2 | 1,410.6 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,404.0 | 973.0 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,466.0 | 1,562.0 | 3.50× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 976.8 | 279.1 | 3.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,723.0 | 778.0 | 3.50× faster |
| flatnonzero | 3 elements | 737.2 | 210.5 | 3.50× faster |
| meshgrid | two 32-element vectors | 7,168.0 | 2,039.0 | 3.52× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 392.9 | 111.7 | 3.52× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,824.1 | 518.5 | 3.52× faster |
| linalg.norm | 1,024 elements | 1,017.5 | 287.4 | 3.54× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,793.0 | 1,070.0 | 3.54× faster |
| mod | 1,024 elements | 4,260.0 | 1,198.7 | 3.55× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 18,674.0 | 5,252.0 | 3.56× faster |
| ones like | 1,024 elements | 858.6 | 241.3 | 3.56× faster |
| linspace: dtype=float64 | 512 samples | 3,113.5 | 873.6 | 3.56× faster |
| fromiter | 1,024 elements | 13,193.6 | 3,698.4 | 3.57× faster |
| moveaxis | 16 × 64 | 1,852.3 | 519.1 | 3.57× faster |
| vecdot | 3 elements | 347.2 | 97.3 | 3.57× faster |
| identity | 32 × 32 | 1,202.1 | 336.6 | 3.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,432.0 | 680.5 | 3.57× faster |
| integer divide | 3 elements, int64 | 493.6 | 137.4 | 3.59× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,434.0 | 2,626.0 | 3.59× faster |
| 3D vector subtraction | existing row, tuple as left operand | 409.7 | 113.7 | 3.60× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,186.2 | 329.1 | 3.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,161.0 | 876.0 | 3.61× faster |
| fliplr | 3 elements | 279.2 | 77.3 | 3.61× faster |
| ravel multi index | 3 elements | 591.6 | 163.6 | 3.62× faster |
| moveaxis | 1 × 3 | 1,883.7 | 520.5 | 3.62× faster |
| Output reuse: radians | 512 × 3, float64 | 1,445.4 | 398.9 | 3.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,830.0 | 781.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,821.0 | 778.0 | 3.63× faster |
| remainder | 1,024 elements | 4,238.3 | 1,167.1 | 3.63× faster |
| integer true divide | 3 elements, int64 | 498.0 | 137.1 | 3.63× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,196.1 | 329.1 | 3.63× faster |
| squared distance | 1,024 elements | 1,046.9 | 287.9 | 3.64× faster |
| 2D vector subtraction | existing row, tuple as right operand | 411.1 | 113.0 | 3.64× faster |
| radians | 1,024 elements | 1,022.1 | 280.9 | 3.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,960.5 | 1,361.5 | 3.64× faster |
| linspace: retstep=True | 512 samples | 2,596.3 | 712.5 | 3.64× faster |
| deg2rad | 1,024 elements | 1,028.9 | 282.3 | 3.64× faster |
| broadcast shapes | 1,024 elements | 863.4 | 236.4 | 3.65× faster |
| 2D vector addition | existing row, tuple as left operand | 413.8 | 113.0 | 3.66× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,209.0 | 875.0 | 3.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,280.0 | 1,167.0 | 3.67× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 414.7 | 113.0 | 3.67× faster |
| 2D vector addition | existing row, tuple as right operand | 408.5 | 111.2 | 3.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,939.0 | 1,070.0 | 3.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,668.0 | 1,265.0 | 3.69× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,068.6 | 1,096.9 | 3.71× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,068.7 | 1,096.9 | 3.71× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 420.3 | 113.2 | 3.71× faster |
| linspace: dtype=bool | 512 samples | 3,084.3 | 829.7 | 3.72× faster |
| rad2deg | 1,024 elements | 1,001.0 | 268.7 | 3.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,987.5 | 1,070.0 | 3.73× faster |
| rollaxis | 1 × 3 | 480.2 | 128.6 | 3.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 406.0 | 108.6 | 3.74× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,364.0 | 2,237.0 | 3.74× faster |
| around | 1,024 elements | 774.6 | 207.0 | 3.74× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,455.4 | 388.9 | 3.74× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,213.0 | 2,723.5 | 3.75× faster |
| degrees | 1,024 elements | 1,021.9 | 272.4 | 3.75× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,503.1 | 400.2 | 3.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,761.8 | 468.5 | 3.76× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,307.0 | 876.0 | 3.78× faster |
| 2D vector subtraction | existing row, tuple as left operand | 424.6 | 112.4 | 3.78× faster |
| 3D vector addition | existing row, tuple as right operand | 424.0 | 112.2 | 3.78× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,307.0 | 875.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 56,508.0 | 14,929.5 | 3.78× faster |
| 3D vector addition | existing row, tuple as left operand | 437.4 | 115.0 | 3.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,085.0 | 1,070.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,085.0 | 1,070.0 | 3.82× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,354.3 | 877.2 | 3.82× faster |
| greater equal | 1,024 elements | 819.6 | 213.9 | 3.83× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,655.5 | 1,994.4 | 3.84× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 424.2 | 110.5 | 3.84× faster |
| linspace: dtype=int64 | 512 samples | 3,523.5 | 917.5 | 3.84× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,115.0 | 2,626.0 | 3.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,744.5 | 972.0 | 3.85× faster |
| Arguments: searchsorted right | 512 elements | 807.4 | 209.3 | 3.86× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,439.7 | 370.9 | 3.88× faster |
| integer operator.true divide | 3 elements, int64 | 483.3 | 124.4 | 3.89× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 405.9 | 104.4 | 3.89× faster |
| zeros like: dtype=float | 8 elements | 683.2 | 175.7 | 3.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,404.0 | 875.0 | 3.89× faster |
| 3D vector subtraction | existing row, tuple as right operand | 422.5 | 108.2 | 3.90× faster |
| broadcast shapes | 3 elements | 849.4 | 217.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,960.0 | 1,265.0 | 3.92× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,310.0 | 2,626.0 | 3.93× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,346.1 | 1,106.5 | 3.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,005.7 | 507.6 | 3.95× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,850.5 | 2,237.0 | 3.96× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,073.4 | 518.5 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,891.0 | 973.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,891.0 | 973.0 | 4.00× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,170.0 | 2,043.0 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 420.3 | 105.1 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,891.0 | 972.5 | 4.00× faster |
| Output reuse: var | 512 × 3, float64 | 12,081.3 | 3,016.6 | 4.00× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,314.9 | 1,574.9 | 4.01× faster |
| hstack | 1,024 elements | 1,344.7 | 334.3 | 4.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,106.5 | 1,264.0 | 4.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,717.0 | 1,167.0 | 4.04× faster |
| identity | 2 × 2 | 1,020.2 | 251.8 | 4.05× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,420.5 | 595.4 | 4.07× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,786.2 | 439.2 | 4.07× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,077.0 | 264.3 | 4.07× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,988.0 | 972.0 | 4.10× faster |
| cumsum | 1,024 elements | 3,719.1 | 903.5 | 4.12× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,932.6 | 468.5 | 4.13× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,295.9 | 313.9 | 4.13× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,051.0 | 1,464.0 | 4.13× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,473.9 | 837.3 | 4.15× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 27,519.2 | 6,617.5 | 4.16× faster |
| take | 3 elements | 641.9 | 154.1 | 4.17× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,337.0 | 2,237.0 | 4.17× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,046.5 | 2,885.7 | 4.17× faster |
| Output reuse: amax | 512 × 3, float64 | 7,246.8 | 1,735.1 | 4.18× faster |
| Output reuse: round | 8 × 3, float64 | 667.9 | 159.5 | 4.19× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,037.1 | 961.9 | 4.20× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,085.0 | 973.0 | 4.20× faster |
| interp | 1,024 elements | 2,914.9 | 688.8 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,658.6 | 4,872.4 | 4.24× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 25,308.5 | 5,963.6 | 4.24× faster |
| rollaxis | 16 × 64 | 472.2 | 111.2 | 4.25× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 847.3 | 199.4 | 4.25× faster |
| full like | 3 elements | 525.0 | 123.2 | 4.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,918.0 | 681.0 | 4.28× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,455.9 | 339.1 | 4.29× faster |
| bincount | 1,024 elements | 1,064.9 | 247.9 | 4.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,182.0 | 973.0 | 4.30× faster |
| Output reuse: prod | 512 × 3, float64 | 3,668.3 | 847.6 | 4.33× faster |
| array split | 3 elements | 3,494.0 | 807.0 | 4.33× faster |
| Output reuse: stack | 512 × 3, float64 | 4,068.6 | 937.4 | 4.34× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,024.0 | 1,848.0 | 4.34× faster |
| round | 1,024 elements | 814.2 | 187.1 | 4.35× faster |
| linspace: endpoint=False | 512 samples | 2,430.3 | 556.4 | 4.37× faster |
| full | 3 elements | 425.8 | 97.2 | 4.38× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,854.5 | 1,106.5 | 4.39× faster |
| unique: return index | 512 elements | 7,413.0 | 1,688.5 | 4.39× faster |
| isposinf | 1,024 elements | 1,314.3 | 299.2 | 4.39× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,279.5 | 973.0 | 4.40× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,464.1 | 331.9 | 4.41× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,495.2 | 338.9 | 4.41× faster |
| operator.matmul | 3 elements | 375.1 | 84.8 | 4.42× faster |
| expand dims | 1,024 elements | 1,089.5 | 245.8 | 4.43× faster |
| Output reuse: take | 512 × 3, float64 | 1,750.2 | 393.9 | 4.44× faster |
| clip | 1,024 elements | 1,509.0 | 339.2 | 4.45× faster |
| array split | 1,024 elements | 4,098.0 | 920.8 | 4.45× faster |
| broadcast to | 3 elements | 1,472.4 | 330.7 | 4.45× faster |
| Array protocol: iter | 1,024 int64 elements | 21,025.7 | 4,713.1 | 4.46× faster |
| interp.unordered | 3 elements | 467.4 | 104.7 | 4.46× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,109.8 | 6,290.5 | 4.47× faster |
| ptp | 1,024 elements | 1,426.0 | 319.1 | 4.47× faster |
| repeat | 1,024 elements | 1,736.8 | 388.6 | 4.47× faster |
| Arguments: var correction | 512 × 3, float64 | 13,083.2 | 2,910.7 | 4.49× faster |
| distance | 1,024 elements | 1,589.3 | 353.3 | 4.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,501.0 | 778.0 | 4.50× faster |
| 2D vector cross product | pre-existing rows | 324.7 | 72.0 | 4.51× faster |
| split | 1,024 elements | 4,486.1 | 992.1 | 4.52× faster |
| dot | 3 elements | 321.7 | 71.1 | 4.52× faster |
| operator.left shift | 3 elements | 547.0 | 120.8 | 4.53× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,726.0 | 2,140.0 | 4.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,988.0 | 876.0 | 4.55× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 7,975.0 | 1,751.0 | 4.55× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,988.0 | 875.0 | 4.56× faster |
| broadcast to | 1,024 elements | 1,501.8 | 329.2 | 4.56× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,161.9 | 473.4 | 4.57× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,594.9 | 349.0 | 4.57× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,447.0 | 2,935.6 | 4.58× faster |
| dot | 1,024 elements | 659.3 | 143.9 | 4.58× faster |
| all | 3 elements | 1,052.5 | 229.2 | 4.59× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 897.9 | 195.2 | 4.60× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,515.2 | 328.9 | 4.61× faster |
| expand dims | 3 elements | 1,129.8 | 244.8 | 4.62× faster |
| 3D vector dot product | pre-existing rows | 336.8 | 72.9 | 4.62× faster |
| vecdot | 1,024 elements | 722.7 | 156.1 | 4.63× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,921.0 | 2,140.0 | 4.64× faster |
| zeros like: dtype=bool | 8 elements | 815.0 | 175.7 | 4.64× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,347.5 | 5,460.9 | 4.64× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,027.2 | 867.2 | 4.64× faster |
| meshgrid | two 3-element vectors | 6,575.0 | 1,414.6 | 4.65× faster |
| zeros like: dtype=int | 8 elements | 819.8 | 175.7 | 4.67× faster |
| operator.matmul | 1,024 elements | 750.2 | 159.1 | 4.72× faster |
| 2D vector dot product | pre-existing rows | 339.2 | 71.4 | 4.75× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,505.5 | 947.0 | 4.76× faster |
| zeros like: dtype=int | 512 elements | 976.0 | 205.0 | 4.76× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,060.5 | 2,529.0 | 4.77× faster |
| array | 1,024 elements | 17,310.1 | 3,622.4 | 4.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,668.0 | 973.0 | 4.80× faster |
| Output reuse: logical xor | 8 × 3, float64 | 862.2 | 179.5 | 4.80× faster |
| split | 3 elements | 4,026.2 | 838.0 | 4.80× faster |
| interp | 3 elements | 492.8 | 101.7 | 4.85× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,645.4 | 339.0 | 4.85× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,116.4 | 229.3 | 4.87× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,762.2 | 566.1 | 4.88× faster |
| prod | 1,024 elements | 1,863.3 | 381.4 | 4.89× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,463.9 | 707.7 | 4.89× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,546.9 | 518.4 | 4.91× faster |
| repeat | 3 elements | 588.6 | 119.7 | 4.92× faster |
| inner | 1,024 elements | 755.7 | 153.6 | 4.92× faster |
| Array method: mean | 3 elements | 1,286.4 | 260.4 | 4.94× faster |
| inner | 3 elements | 424.0 | 85.8 | 4.94× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,218.0 | 448.6 | 4.94× faster |
| Output reuse: prod | 8 × 3, float64 | 1,086.6 | 219.4 | 4.95× faster |
| argwhere | 1,024 elements | 3,093.4 | 622.1 | 4.97× faster |
| Output reuse: sum | 8 × 3, float64 | 1,141.4 | 229.4 | 4.98× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,088.7 | 419.7 | 4.98× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,078.6 | 817.7 | 4.99× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,267.0 | 1,654.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,863.0 | 972.5 | 5.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,076.5 | 214.3 | 5.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,933.0 | 1,167.0 | 5.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,981.5 | 1,167.0 | 5.13× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,308.3 | 449.0 | 5.14× faster |
| squared length | 1,024 elements | 685.1 | 133.1 | 5.15× faster |
| flatnonzero | 1,024 elements | 2,350.3 | 456.4 | 5.15× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,665.5 | 1,485.8 | 5.16× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,030.0 | 1,166.9 | 5.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,309.5 | 1,994.5 | 5.17× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,435.8 | 857.3 | 5.17× faster |
| nonzero | 1,024 elements | 1,945.3 | 375.1 | 5.19× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,351.3 | 259.3 | 5.21× faster |
| amin | 1,024 elements | 953.4 | 182.7 | 5.22× faster |
| amax | 1,024 elements | 955.0 | 182.1 | 5.24× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,148.5 | 1,362.0 | 5.25× faster |
| Output reuse: amax | 8 × 3, float64 | 1,206.2 | 229.4 | 5.26× faster |
| zeros like: dtype=float | 512 elements | 976.0 | 185.5 | 5.26× faster |
| Array method: mean | 1,024 elements | 1,445.0 | 273.8 | 5.28× faster |
| Output reuse: nansum | 512 × 3, float64 | 5,871.2 | 1,106.9 | 5.30× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,279.0 | 429.4 | 5.31× faster |
| Output reuse: all | 8 × 3, float64 | 1,126.4 | 209.4 | 5.38× faster |
| squared length | 3 elements | 331.5 | 61.4 | 5.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,322.0 | 1,167.0 | 5.42× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,322.1 | 1,167.0 | 5.42× faster |
| diagflat | 32 elements | 2,308.9 | 426.0 | 5.42× faster |
| linalg.det | 32 × 32 | 5,552.3 | 1,017.4 | 5.46× faster |
| 2D vector squared length | pre-existing rows | 369.8 | 67.5 | 5.48× faster |
| determinant | 32 × 32 | 5,578.1 | 1,018.1 | 5.48× faster |
| Output reuse: amin | 8 × 3, float64 | 1,206.2 | 219.4 | 5.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,419.0 | 1,167.0 | 5.50× faster |
| Output reuse: any | 8 × 3, float64 | 1,156.3 | 209.4 | 5.52× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,371.7 | 429.4 | 5.52× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,537.5 | 1,362.0 | 5.53× faster |
| hstack | 3 elements | 854.8 | 153.7 | 5.56× faster |
| integer power | 1,024 elements, int64 | 2,346.0 | 420.8 | 5.58× faster |
| Array protocol: contains | 1,024 int64 elements | 1,057.9 | 188.6 | 5.61× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,249.7 | 400.2 | 5.62× faster |
| argmax | 3 elements | 702.3 | 124.7 | 5.63× faster |
| 3D vector squared length | pre-existing rows | 372.4 | 65.8 | 5.66× faster |
| argmin | 1,024 elements | 901.3 | 159.1 | 5.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,614.0 | 1,167.0 | 5.67× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,475.3 | 259.2 | 5.69× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,459.6 | 429.5 | 5.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,711.0 | 1,167.0 | 5.75× faster |
| Arguments: unique options | 512 elements | 14,089.9 | 2,447.2 | 5.76× faster |
| ones | 3 elements | 503.6 | 87.4 | 5.76× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,041.7 | 179.5 | 5.80× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,606.0 | 449.0 | 5.80× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,078.5 | 185.4 | 5.82× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,331.0 | 1,945.5 | 5.82× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,337.7 | 400.2 | 5.84× faster |
| linspace: dtype=bool | 8 samples | 2,742.6 | 468.5 | 5.85× faster |
| unique: return index | 8 elements | 2,357.2 | 400.2 | 5.89× faster |
| Output reuse: take | 8 × 3, float64 | 1,116.4 | 189.5 | 5.89× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,450.2 | 2,449.9 | 5.90× faster |
| Output reuse: amin | 512 × 3, float64 | 7,236.8 | 1,226.6 | 5.90× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,156.7 | 195.2 | 5.93× faster |
| diagflat | 3 elements | 2,020.1 | 338.2 | 5.97× faster |
| Output reuse: isneginf | 8 × 3, float64 | 897.1 | 149.6 | 6.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,419.0 | 1,070.0 | 6.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,835.5 | 972.5 | 6.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,051.5 | 1,167.0 | 6.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 5,916.1 | 976.9 | 6.06× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,086.6 | 179.4 | 6.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,641.0 | 924.0 | 6.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,565.5 | 1,070.0 | 6.14× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,379.0 | 1,848.0 | 6.16× faster |
| linspace: dtype=float64 | 8 samples | 2,410.8 | 390.4 | 6.18× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,212.0 | 1,653.5 | 6.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,030.0 | 972.0 | 6.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,246.0 | 1,167.0 | 6.21× faster |
| isclose | 1,024 elements | 9,374.7 | 1,500.3 | 6.25× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,455.5 | 1,654.0 | 6.32× faster |
| around | 3 elements | 649.9 | 102.7 | 6.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,544.0 | 876.0 | 6.33× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,087.0 | 1,751.0 | 6.33× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,335.8 | 1,473.9 | 6.33× faster |
| ones like | 3 elements | 647.7 | 102.2 | 6.34× faster |
| linspace: dtype=int64 | 8 samples | 2,801.2 | 439.3 | 6.38× faster |
| sum | 1,024 elements | 1,038.1 | 162.8 | 6.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,291.9 | 1,444.5 | 6.43× faster |
| ravel multi index | 1,024 elements | 3,532.4 | 548.2 | 6.44× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 9,287.0 | 1,434.8 | 6.47× faster |
| zeros like | 1,024 elements | 820.1 | 126.7 | 6.47× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,399.5 | 986.8 | 6.49× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,322.0 | 973.0 | 6.50× faster |
| random.uniform | 3 elements | 998.5 | 153.3 | 6.51× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,003.0 | 1,069.0 | 6.55× faster |
| linspace: endpoint=False | 8 samples | 2,059.5 | 312.3 | 6.59× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,520.2 | 229.4 | 6.63× faster |
| argmin | 3 elements | 695.3 | 104.7 | 6.64× faster |
| round | 3 elements | 631.4 | 95.0 | 6.65× faster |
| linspace | 1,024 elements | 3,078.8 | 463.2 | 6.65× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,525.1 | 229.3 | 6.65× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,671.0 | 1,751.0 | 6.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,544.0 | 827.0 | 6.70× faster |
| linspace: retstep=True | 8 samples | 2,264.4 | 331.9 | 6.82× faster |
| argsort | 3 elements, non-monotonic | 765.6 | 112.2 | 6.82× faster |
| ptp | 3 elements | 1,159.3 | 169.5 | 6.84× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,758.4 | 986.8 | 6.85× faster |
| cumsum | 3 elements | 936.4 | 136.6 | 6.86× faster |
| zeros like | 3 elements | 611.2 | 88.8 | 6.88× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,446.0 | 778.0 | 7.00× faster |
| searchsorted | 3 elements | 594.0 | 84.8 | 7.00× faster |
| outer | 3 elements | 1,022.6 | 143.6 | 7.12× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,448.8 | 2,028.6 | 7.12× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,355.6 | 189.5 | 7.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 7,002.5 | 973.0 | 7.20× faster |
| any | 1,024 elements | 1,195.2 | 166.0 | 7.20× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,268.8 | 175.7 | 7.22× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,086.5 | 149.6 | 7.26× faster |
| tile | 1,024 elements | 2,049.0 | 279.3 | 7.34× faster |
| allclose | 1,024 elements | 10,554.3 | 1,399.6 | 7.54× faster |
| any | 3 elements | 1,080.0 | 141.1 | 7.65× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,137.9 | 409.9 | 7.66× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 6,833.0 | 878.0 | 7.78× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,639.8 | 209.4 | 7.83× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,405.5 | 179.4 | 7.83× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,856.5 | 875.0 | 7.84× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,644.8 | 209.3 | 7.86× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,127.0 | 778.0 | 7.88× faster |
| prod | 3 elements | 883.0 | 111.2 | 7.94× faster |
| cumprod | 3 elements | 870.9 | 109.1 | 7.98× faster |
| nansum | 1,024 elements, finite/NaN | 3,847.8 | 480.7 | 8.00× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 23,234.5 | 2,869.5 | 8.10× faster |
| amax | 3 elements | 816.6 | 100.5 | 8.13× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,585.0 | 194.5 | 8.15× faster |
| 2D vector squared distance | pre-existing rows | 583.0 | 71.5 | 8.15× faster |
| isneginf | 3 elements | 801.3 | 98.2 | 8.16× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,522.4 | 1,522.6 | 8.22× faster |
| 3D vector squared distance | pre-existing rows | 587.4 | 71.4 | 8.23× faster |
| isposinf | 3 elements | 942.9 | 113.7 | 8.29× faster |
| amin | 3 elements | 842.2 | 100.6 | 8.37× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,513.1 | 2,908.6 | 8.43× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,410.6 | 2,889.0 | 8.45× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,537.5 | 2,898.8 | 8.46× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,869.0 | 219.3 | 8.52× faster |
| interp.periodic | 3 elements | 4,900.1 | 565.6 | 8.66× faster |
| indices | 2 × 2 | 1,565.2 | 180.1 | 8.69× faster |
| clip | 3 elements | 1,214.7 | 139.5 | 8.71× faster |
| Output reuse: mean | 8 × 3, float64 | 2,008.6 | 229.4 | 8.76× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,816.0 | 2,928.1 | 8.82× faster |
| mean | 1,024 elements | 1,728.2 | 195.5 | 8.84× faster |
| Output reuse: fmax | 512 × 3, float64 | 4,201.6 | 473.7 | 8.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 4,161.7 | 468.7 | 8.88× faster |
| Output reuse: any | 512 × 3, float64 | 4,166.6 | 468.7 | 8.89× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,021.1 | 2,918.3 | 8.92× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,226.0 | 2,908.6 | 9.02× faster |
| interp.unordered | 1,024 elements | 41,378.2 | 4,558.9 | 9.08× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,445.5 | 2,889.0 | 9.15× faster |
| linalg.norm | 3 elements | 682.6 | 74.5 | 9.16× faster |
| var | 1,024 elements | 5,018.3 | 547.7 | 9.16× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 7,586.0 | 827.0 | 9.17× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,264.4 | 244.0 | 9.28× faster |
| 3D vector length (norm) | pre-existing rows | 724.3 | 77.7 | 9.32× faster |
| squared distance | 3 elements | 602.2 | 64.6 | 9.32× faster |
| std | 1,024 elements | 5,398.9 | 577.6 | 9.35× faster |
| 2D vector length (norm) | pre-existing rows | 722.2 | 77.2 | 9.35× faster |
| Array method: all | 3 elements | 1,256.1 | 134.0 | 9.37× faster |
| cross | 1,024 × 3 | 14,359.0 | 1,531.5 | 9.38× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,576.2 | 166.0 | 9.50× faster |
| sin | 1,024 elements | 3,838.1 | 403.4 | 9.51× faster |
| nansum | 3 elements, finite/NaN | 2,088.7 | 218.9 | 9.54× faster |
| distance | 3 elements | 962.2 | 100.0 | 9.62× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,303.4 | 239.1 | 9.63× faster |
| roll | 1,024 elements | 4,133.0 | 425.3 | 9.72× faster |
| tan | 1,024 elements | 4,211.9 | 431.8 | 9.75× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,631.6 | 269.2 | 9.78× faster |
| Output reuse: all | 512 × 3, float64 | 4,286.3 | 433.8 | 9.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,330.0 | 732.0 | 10.01× faster |
| Output reuse: less | 512 × 3, float64 | 3,010.4 | 299.2 | 10.06× faster |
| fabs | 1,024 elements | 1,972.5 | 196.0 | 10.06× faster |
| Output reuse: equal | 512 × 3, float64 | 3,010.3 | 299.1 | 10.06× faster |
| Output reuse: less equal | 512 × 3, float64 | 3,025.3 | 299.1 | 10.11× faster |
| 3D vector distance | pre-existing rows | 998.7 | 97.0 | 10.30× faster |
| cos | 1,024 elements | 4,095.0 | 392.8 | 10.43× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,792.1 | 1,590.1 | 10.56× faster |
| Output reuse: std | 8 × 3, float64 | 4,685.0 | 438.7 | 10.68× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,370.8 | 1,063.9 | 10.69× faster |
| 2D vector distance | pre-existing rows | 1,002.1 | 93.5 | 10.72× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,352.5 | 219.4 | 10.72× faster |
| Output reuse: var | 8 × 3, float64 | 4,430.9 | 408.9 | 10.84× faster |
| Output reuse: not equal | 512 × 3, float64 | 3,329.3 | 299.2 | 11.13× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,981.1 | 1,431.5 | 11.16× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,971.6 | 175.7 | 11.22× faster |
| mean | 3 elements | 1,565.6 | 136.6 | 11.46× faster |
| linalg.det | 3 × 3 | 1,381.0 | 118.8 | 11.62× faster |
| determinant | 3 × 3 | 1,376.5 | 118.3 | 11.64× faster |
| random.randint | 3 elements | 2,400.4 | 198.0 | 12.12× faster |
| unique: return counts | 8 elements | 4,406.8 | 361.1 | 12.20× faster |
| 3D vector normalization | pre-existing rows | 1,133.2 | 91.9 | 12.33× faster |
| 2D vector normalization | pre-existing rows | 1,141.2 | 91.4 | 12.49× faster |
| Output reuse: copysign | 8 × 3, float64 | 2,242.8 | 179.5 | 12.49× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,148.3 | 2,137.5 | 12.70× faster |
| Arguments: var correction | 8 × 3, float64 | 4,515.6 | 348.8 | 12.95× faster |
| roll | 3 elements | 3,810.4 | 293.7 | 12.97× faster |
| argwhere | 3 elements | 1,430.6 | 109.6 | 13.05× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,559.0 | 498.4 | 13.16× faster |
| Output reuse: not equal | 8 × 3, float64 | 2,242.8 | 169.5 | 13.23× faster |
| normalize | 3 elements | 1,053.3 | 79.4 | 13.27× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,764.7 | 358.8 | 13.28× faster |
| Output reuse: greater equal | 8 × 3, float64 | 2,262.8 | 169.5 | 13.35× faster |
| Output reuse: copysign | 512 × 3, float64 | 5,148.6 | 383.9 | 13.41× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 24,273.9 | 1,800.8 | 13.48× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,442.3 | 546.6 | 13.62× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 29,437.1 | 2,137.5 | 13.77× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,856.6 | 497.8 | 13.77× faster |
| Arguments: unique equal nan | 8 elements | 4,964.2 | 358.9 | 13.83× faster |
| nanmin | 3 elements, finite/NaN | 1,517.3 | 108.2 | 14.02× faster |
| Output reuse: equal | 8 × 3, float64 | 2,242.8 | 159.6 | 14.05× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 29,812.8 | 2,108.2 | 14.14× faster |
| Output reuse: greater | 8 × 3, float64 | 2,257.8 | 159.6 | 14.15× faster |
| Output reuse: less | 8 × 3, float64 | 2,267.7 | 159.6 | 14.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,088.0 | 778.0 | 14.25× faster |
| linspace | 3 elements | 2,418.4 | 168.5 | 14.35× faster |
| Output reuse: less equal | 8 × 3, float64 | 2,292.7 | 159.6 | 14.37× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,744.8 | 329.0 | 14.42× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,188.4 | 358.9 | 14.46× faster |
| Arguments: std correction | 8 × 3, float64 | 4,774.7 | 328.9 | 14.52× faster |
| tile | 3 elements | 1,806.1 | 123.7 | 14.60× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,962.5 | 1,776.3 | 14.62× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,182.1 | 1,776.3 | 14.74× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,515.6 | 299.0 | 15.10× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,616.4 | 1,756.8 | 15.15× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,592.0 | 1,747.1 | 15.22× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,786.7 | 1,571.4 | 16.41× faster |
| nanmax | 3 elements, finite/NaN | 1,544.7 | 92.3 | 16.74× faster |
| Array protocol: contains | 3 int64 elements | 980.6 | 58.2 | 16.85× faster |
| unique | 1,024 elements | 7,328.9 | 425.2 | 17.24× faster |
| sum function: out | 512 × 4 × 3, float64 | 23,571.2 | 1,346.9 | 17.50× faster |
| sum | 3 elements | 1,754.2 | 99.5 | 17.63× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,420.3 | 1,366.5 | 17.87× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,630.1 | 1,366.5 | 18.02× faster |
| Output reuse: ptp | 512 × 3, float64 | 13,785.9 | 718.0 | 19.20× faster |
| unique | 3 elements | 4,214.5 | 205.0 | 20.56× faster |
| where | 1,024 elements | 5,273.8 | 250.3 | 21.07× faster |
| Output reuse: logical and | 8 × 3, float64 | 5,138.5 | 179.5 | 28.63× faster |
| isclose | 3 elements | 7,702.7 | 264.9 | 29.08× faster |
| unique: axis=0, return index | 8 × 2 | 13,776.7 | 458.7 | 30.03× faster |
| std | 3 elements | 4,606.3 | 147.6 | 31.21× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,271.7 | 605.2 | 31.84× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,417.9 | 603.0 | 32.20× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 158,881.7 | 4,744.8 | 33.49× faster |
| unique: axis=0, return counts | 8 × 2 | 15,899.6 | 468.5 | 33.94× faster |
| unique: axis=0, return counts | 512 × 2 | 126,762.1 | 3,630.8 | 34.91× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 140,324.1 | 3,884.6 | 36.12× faster |
| Arguments: interp period | 8 elements | 27,422.2 | 717.7 | 38.21× faster |
| unique: axis=0, return index | 512 × 2 | 132,574.4 | 3,260.0 | 40.67× faster |
| var | 3 elements | 4,208.8 | 98.8 | 42.60× faster |
| allclose | 3 elements | 8,672.9 | 128.7 | 67.39× faster |
| Arguments: unique options | 8 elements | 44,667.1 | 518.3 | 86.18× faster |
| cross | 3 elements | 10,213.3 | 94.2 | 108.42× faster |
| 3D vector cross product | pre-existing rows | 10,543.4 | 93.2 | 113.13× faster |
| Array protocol: repr | 3 int64 elements | 11,871.5 | 99.5 | 119.31× faster |
| coplanar | 4 points | 12,308.8 | 54.3 | 226.68× faster |
| coplanar | 1,024 points | 643,835.8 | 871.8 | 738.51× faster |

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
