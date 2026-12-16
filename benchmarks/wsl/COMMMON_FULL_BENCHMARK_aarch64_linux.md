# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 20:36 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1950/1997**
Median nvarray vs NumPy: **2.08× faster** · Average nvarray vs NumPy: **3.49× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: sinh **NumPy wins** | 8 × 3, float64 | 476.1 | 1,762.6 | 3.70× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 395.1 | 1,367.6 | 3.46× slower |
| Output reuse: trunc **NumPy wins** | 8 × 3, float64 | 329.3 | 997.8 | 3.03× slower |
| Arguments: diff boundaries **NumPy wins** | 512 × 3, float64 | 15,615.7 | 44,269.0 | 2.83× slower |
| Output reuse: floor **NumPy wins** | 8 × 3, float64 | 334.3 | 932.0 | 2.79× slower |
| Arguments: clip aliases **NumPy wins** | 512 × 3, float64 | 2,091.9 | 4,649.8 | 2.22× slower |
| result type **NumPy wins** | 3 elements | 165.9 | 333.5 | 2.01× slower |
| Array method: max **NumPy wins** | 1,024 elements | 460.5 | 744.0 | 1.62× slower |
| Output reuse: radians **NumPy wins** | 8 × 3, float64 | 344.5 | 506.5 | 1.47× slower |
| Output reuse: degrees **NumPy wins** | 8 × 3, float64 | 349.4 | 496.4 | 1.42× slower |
| Output reuse: square **NumPy wins** | 8 × 3, float64 | 334.3 | 435.6 | 1.30× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,807.5 | 2,287.0 | 1.27× slower |
| Output reuse: signbit **NumPy wins** | 8 × 3, float64 | 324.1 | 405.2 | 1.25× slower |
| Output reuse: sign **NumPy wins** | 8 × 3, float64 | 334.3 | 415.3 | 1.24× slower |
| Output reuse: rint **NumPy wins** | 8 × 3, float64 | 324.2 | 395.1 | 1.22× slower |
| divide **NumPy wins** | 1,024 elements | 462.3 | 562.3 | 1.22× slower |
| Output reuse: isnan **NumPy wins** | 8 × 3, float64 | 334.3 | 405.2 | 1.21× slower |
| Output reuse: isfinite **NumPy wins** | 8 × 3, float64 | 334.3 | 405.2 | 1.21× slower |
| Arguments: empty like shape **NumPy wins** | 512 × 3, float64 | 405.2 | 481.2 | 1.19× slower |
| true divide **NumPy wins** | 1,024 elements | 458.5 | 544.4 | 1.19× slower |
| Output reuse: isinf **NumPy wins** | 8 × 3, float64 | 344.5 | 405.2 | 1.18× slower |
| Output reuse: ceil **NumPy wins** | 8 × 3, float64 | 344.4 | 395.1 | 1.15× slower |
| fmin **NumPy wins** | 1,024 elements | 491.6 | 561.4 | 1.14× slower |
| fmax **NumPy wins** | 1,024 elements | 495.7 | 563.5 | 1.14× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 5,151.2 | 5,774.2 | 1.12× slower |
| integer minimum **NumPy wins** | 1,024 elements, int64 | 443.2 | 492.5 | 1.11× slower |
| fmin.different **NumPy wins** | 1,024 elements | 456.0 | 499.2 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,260.0 | 8,965.0 | 1.09× slower |
| cos **NumPy wins** | 1,024 elements | 5,370.8 | 5,788.6 | 1.08× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 51.7 | 55.5 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 57.3 | 61.3 | 1.07× slower |
| Arguments: asarray copy **NumPy wins** | 8 × 3, float64 | 151.9 | 162.1 | 1.07× slower |
| minimum **NumPy wins** | 1,024 elements | 432.3 | 457.7 | 1.06× slower |
| maximum **NumPy wins** | 1,024 elements | 429.7 | 453.8 | 1.06× slower |
| 2D mod with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,361.5 | 8,764.0 | 1.05× slower |
| Output reuse: square **NumPy wins** | 512 × 3, float64 | 435.6 | 455.8 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 58.3 | 60.8 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 57.8 | 59.8 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.8 | 60.8 | 1.03× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 7,065.8 | 7,248.1 | 1.03× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 714.2 | 729.4 | 1.02× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 9,208.4 | 9,390.7 | 1.02× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,139.9 | 1,161.4 | 1.02× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 10,073.5 | 10,174.0 | 1.01× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 12,290.0 | 12,390.0 | 1.01× slower |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,821.0 | 2,821.0 | same speed |
| Arguments: array copy | 8 × 3, float64 | 172.2 | 172.2 | same speed |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,801.0 | 13,750.5 | 1.00× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,111.0 | 15,010.0 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,592.0 | 12,491.5 | 1.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,887.0 | 11,786.0 | 1.01× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,983.3 | 9,892.2 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,154.0 | 20,953.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,442.0 | 19,241.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,521.0 | 16,319.0 | 1.01× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,491.0 | 12,290.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,484.0 | 11,282.0 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,316.1 | 6,194.6 | 1.02× faster |
| Output reuse: trunc | 512 × 3, float64 | 516.7 | 506.5 | 1.02× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,503.6 | 6,371.9 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,872.0 | 9,671.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,693.9 | 7,536.9 | 1.02× faster |
| Output reuse: abs | 512 × 3, float64 | 445.7 | 435.6 | 1.02× faster |
| Output reuse: ceil | 512 × 3, float64 | 445.8 | 435.6 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,641.8 | 10,388.5 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,873.0 | 16,470.0 | 1.02× faster |
| sinh | 1,024 elements | 6,231.6 | 6,077.0 | 1.03× faster |
| Output reuse: sin | 512 × 3, float64 | 5,819.8 | 5,672.9 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,845.0 | 19,341.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,816.0 | 15,412.0 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,608.0 | 21,053.5 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,671.0 | 9,419.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,901.5 | 13,498.5 | 1.03× faster |
| arctan2 | 1,024 elements | 8,733.5 | 8,479.0 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,607.0 | 5,439.9 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,794.0 | 12,390.0 | 1.03× faster |
| Array method: transpose | 3 elements | 177.3 | 171.7 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,469.0 | 9,167.0 | 1.03× faster |
| arccos | 1,024 elements | 4,513.9 | 4,368.3 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,189.0 | 11,786.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,065.1 | 4,892.9 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,786.0 | 11,383.0 | 1.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,720.0 | 2,619.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,914.0 | 81,673.3 | 1.04× faster |
| log1p | 1,024 elements | 4,815.0 | 4,629.7 | 1.04× faster |
| log10 | 1,024 elements | 5,235.3 | 5,027.9 | 1.04× faster |
| Array method: tolist | 3 elements | 128.6 | 123.5 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,074.0 | 9,671.0 | 1.04× faster |
| arcsinh | 1,024 elements | 6,543.0 | 6,280.4 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,088.0 | 11,584.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,786.0 | 11,282.0 | 1.04× faster |
| Array method: min | 1,024 elements | 457.0 | 437.1 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 209.1 | 199.7 | 1.05× faster |
| expm1 | 1,024 elements | 3,741.3 | 3,564.5 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 5,906.0 | 5,622.2 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,491.0 | 11,886.5 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,798.7 | 68,936.8 | 1.06× faster |
| arcsin | 1,024 elements | 4,069.2 | 3,843.2 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,372.4 | 15,456.2 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 172.2 | 162.1 | 1.06× faster |
| arctan | 1,024 elements | 3,375.2 | 3,176.3 | 1.06× faster |
| sin | 1,024 elements | 4,162.1 | 3,916.3 | 1.06× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,138.5 | 11,383.0 | 1.07× faster |
| tan | 1,024 elements | 4,578.2 | 4,285.0 | 1.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 901.6 | 840.8 | 1.07× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,410.0 | 1,310.0 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,189.0 | 11,282.5 | 1.08× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,310.0 | 1,209.0 | 1.08× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,209.0 | 1,108.5 | 1.09× faster |
| sin out | 512 elements | 2,424.6 | 2,222.5 | 1.09× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,209.0 | 1,108.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 95.8 | 87.6 | 1.09× faster |
| Arguments: asarray copy | 512 × 3, float64 | 177.3 | 162.1 | 1.09× faster |
| Array protocol: len | 3 int64 elements | 61.7 | 56.1 | 1.10× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,002.9 | 911.8 | 1.10× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 1,007.0 | 1.10× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.0 | 1,007.0 | 1.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 1,007.0 | 1.10× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,108.0 | 1,007.0 | 1.10× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,108.5 | 1,007.0 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,670.5 | 8,764.0 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,671.0 | 8,764.0 | 1.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,123.0 | 2,820.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,811.0 | 63,869.3 | 1.11× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,008.0 | 906.7 | 1.11× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,007.5 | 906.0 | 1.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,771.0 | 8,764.0 | 1.11× faster |
| power | 3 elements | 256.3 | 228.1 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 957.0 | 851.0 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 957.0 | 851.0 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 957.0 | 851.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 957.0 | 851.0 | 1.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,872.0 | 2,552.0 | 1.13× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 957.0 | 850.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 189.3 | 167.2 | 1.13× faster |
| sqrt out | 512 elements | 542.3 | 478.5 | 1.13× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,259.0 | 1,108.0 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 850.0 | 745.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,700.4 | 50,546.7 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,224.0 | 2,821.0 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,224.0 | 2,820.5 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,355.1 | 1,184.3 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,923.0 | 8,663.0 | 1.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,770.5 | 2,417.0 | 1.15× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,158.5 | 1,008.0 | 1.15× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,158.5 | 1,007.0 | 1.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,022.0 | 2,619.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 279.4 | 241.7 | 1.16× faster |
| Arguments: bincount weights | 512 elements | 972.5 | 840.8 | 1.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,023.0 | 8,663.0 | 1.16× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,108.0 | 957.0 | 1.16× faster |
| pow | 1,024 elements | 6,776.6 | 5,848.8 | 1.16× faster |
| Output reuse: rint | 512 × 3, float64 | 506.5 | 435.6 | 1.16× faster |
| bincount | 1,024 elements | 1,217.3 | 1,046.1 | 1.16× faster |
| interp | 1,024 elements | 3,222.0 | 2,767.1 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,410.0 | 1,209.0 | 1.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,410.5 | 1,208.5 | 1.17× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,858.9 | 1,590.5 | 1.17× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,390.1 | 6,311.1 | 1.17× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,720.0 | 2,317.0 | 1.17× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,880.0 | 9,267.5 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,073.0 | 8,563.0 | 1.18× faster |
| zeros | 1,024 elements | 202.7 | 171.5 | 1.18× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,310.0 | 1,108.0 | 1.18× faster |
| Output reuse: power | 512 × 3, float64 | 10,246.7 | 8,656.2 | 1.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,224.0 | 2,720.0 | 1.19× faster |
| Arguments: astype copy | 512 × 3, float64 | 192.5 | 162.1 | 1.19× faster |
| logical and | 1,024 elements | 757.9 | 637.9 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.6 | 120.0 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,188.0 | 4,331.0 | 1.20× faster |
| bitwise xor | 1,024 elements | 515.2 | 430.0 | 1.20× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,208.0 | 1,007.5 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 957.0 | 797.5 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 957.0 | 797.5 | 1.20× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,744.6 | 11,453.0 | 1.20× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,209.0 | 1,007.0 | 1.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,209.0 | 1,007.0 | 1.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,209.0 | 1,007.0 | 1.20× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,209.0 | 1,007.0 | 1.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.0 | 1,007.0 | 1.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,209.0 | 1,007.0 | 1.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,922.5 | 8,261.0 | 1.20× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,988.0 | 9,973.0 | 1.20× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,374.1 | 4,467.4 | 1.20× faster |
| Array method: transpose | 1,024 elements | 197.4 | 163.7 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,181.0 | 9,267.0 | 1.21× faster |
| log2 | 1,024 elements | 3,594.2 | 2,964.4 | 1.21× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,880.0 | 8,965.0 | 1.21× faster |
| Output reuse: negative | 512 × 3, float64 | 455.8 | 374.8 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,243.5 | 2,659.0 | 1.22× faster |
| in-place power | 1,024 elements | 1,114.0 | 912.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.0 | 907.0 | 1.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 907.0 | 1.22× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 907.0 | 1.22× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,108.0 | 907.0 | 1.22× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,108.0 | 907.0 | 1.22× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,324.0 | 2,720.0 | 1.22× faster |
| operator.divmod | 1,024 elements | 1,810.1 | 1,473.8 | 1.23× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,611.5 | 1,309.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,427.2 | 1,159.0 | 1.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,475.5 | 2,820.0 | 1.23× faster |
| sqrt | 1,024 elements | 579.5 | 470.1 | 1.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,233.0 | 1,808.0 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,233.0 | 1,808.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,081.0 | 8,965.0 | 1.24× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,309.5 | 1,058.0 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,238.0 | 4,231.0 | 1.24× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,310.0 | 1,058.0 | 1.24× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 972.4 | 785.0 | 1.24× faster |
| power | 1,024 elements | 6,819.0 | 5,481.4 | 1.24× faster |
| Output reuse: log | 512 × 3, float64 | 5,369.0 | 4,315.5 | 1.24× faster |
| fromiter | 1,024 elements | 13,358.7 | 10,736.8 | 1.24× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,259.0 | 1,007.5 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,511.0 | 1,209.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,511.0 | 1,209.0 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,526.0 | 2,821.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,007.5 | 806.0 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,526.0 | 2,820.5 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 1,064.0 | 851.0 | 1.25× faster |
| log | 1,024 elements | 3,607.2 | 2,876.5 | 1.25× faster |
| operator.xor | 1,024 elements | 482.3 | 383.6 | 1.26× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,084.0 | 2,446.0 | 1.26× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 901.6 | 714.2 | 1.26× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,671.0 | 7,656.0 | 1.26× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,209.0 | 957.0 | 1.26× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,209.0 | 957.0 | 1.26× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,020.0 | 1,595.0 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,576.0 | 2,821.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,662.0 | 1,309.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,072.5 | 2,418.0 | 1.27× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,410.0 | 1,108.5 | 1.27× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,410.0 | 1,108.0 | 1.27× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,410.0 | 1,108.0 | 1.27× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,410.0 | 1,108.0 | 1.27× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,410.0 | 1,108.0 | 1.27× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,410.0 | 1,108.0 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,410.0 | 1,108.0 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,410.0 | 1,108.0 | 1.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,489.0 | 1,170.0 | 1.27× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,411.0 | 1,108.0 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,411.0 | 1,108.0 | 1.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,489.0 | 1,169.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,403.0 | 2,658.0 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 957.0 | 745.0 | 1.28× faster |
| in-place power | 3 elements | 911.0 | 709.0 | 1.28× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 957.0 | 744.5 | 1.29× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 957.5 | 744.5 | 1.29× faster |
| isnan | 1,024 elements | 352.0 | 273.2 | 1.29× faster |
| concatenate | 3 elements | 385.7 | 299.3 | 1.29× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,872.0 | 7,656.0 | 1.29× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,094.0 | 845.8 | 1.29× faster |
| in-place mod | 1,024 elements | 2,228.0 | 1,722.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,526.0 | 2,720.0 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,309.0 | 1,007.5 | 1.30× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,310.0 | 1,008.0 | 1.30× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,310.0 | 1,008.0 | 1.30× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,310.0 | 1,008.0 | 1.30× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,309.5 | 1,007.5 | 1.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,309.0 | 1,007.0 | 1.30× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,309.0 | 1,007.0 | 1.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,309.0 | 1,007.0 | 1.30× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,310.0 | 1,007.5 | 1.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,309.5 | 1,007.0 | 1.30× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,310.0 | 1,007.1 | 1.30× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,310.0 | 1,007.1 | 1.30× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,310.0 | 1,007.1 | 1.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,310.0 | 1,007.0 | 1.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,310.0 | 1,007.0 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.0 | 1,007.0 | 1.30× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,310.0 | 1,007.0 | 1.30× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,310.0 | 1,007.0 | 1.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,310.0 | 1,007.0 | 1.30× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,310.0 | 1,007.0 | 1.30× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,383.0 | 1,063.0 | 1.30× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,425.0 | 2,619.0 | 1.31× faster |
| right shift | 1,024 elements | 549.9 | 419.5 | 1.31× faster |
| Output reuse: subtract | 512 × 3, float64 | 597.7 | 455.9 | 1.31× faster |
| squeeze | 1 × 3 | 232.5 | 177.3 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,173.0 | 2,418.0 | 1.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,377.8 | 10,192.8 | 1.31× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 1,116.5 | 850.0 | 1.31× faster |
| Array method: reshape | 1,024 elements | 166.6 | 126.8 | 1.31× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,185.2 | 901.6 | 1.31× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,259.0 | 957.0 | 1.32× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 506.5 | 385.0 | 1.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,519.0 | 1,914.0 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,542.0 | 1,169.5 | 1.32× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,461.0 | 1,108.0 | 1.32× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,461.0 | 1,108.0 | 1.32× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,461.0 | 1,108.0 | 1.32× faster |
| exp | 1,024 elements | 3,203.5 | 2,422.5 | 1.32× faster |
| Array method: ravel | 1,024 elements | 112.6 | 84.8 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,063.0 | 798.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,208.5 | 907.0 | 1.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,208.5 | 907.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,208.5 | 907.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,410.0 | 1,058.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,209.0 | 907.0 | 1.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,209.0 | 907.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,276.5 | 957.5 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,626.5 | 2,720.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,276.0 | 957.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,276.0 | 957.0 | 1.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,276.0 | 957.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,627.0 | 2,720.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,223.0 | 2,417.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,223.0 | 2,417.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,209.0 | 906.5 | 1.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,418.0 | 1,813.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 1,064.0 | 797.5 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,277.0 | 957.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,209.0 | 906.0 | 1.33× faster |
| Array method: ravel | 3 elements | 113.2 | 84.7 | 1.34× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.9 | 344.4 | 1.34× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,154.8 | 861.1 | 1.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,122.5 | 2,317.0 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,123.0 | 2,317.0 | 1.35× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,360.0 | 1,007.5 | 1.35× faster |
| Output reuse: expm1 | 8 × 3, float64 | 410.3 | 303.9 | 1.35× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,360.0 | 1,007.0 | 1.35× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,360.0 | 1,007.0 | 1.35× faster |
| Output reuse: exp | 512 × 3, float64 | 4,680.1 | 3,464.5 | 1.35× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,158.0 | 856.0 | 1.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,446.0 | 1,808.0 | 1.35× faster |
| Output reuse: log1p | 8 × 3, float64 | 425.5 | 314.1 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 192.4 | 141.8 | 1.36× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 223.3 | 164.4 | 1.36× faster |
| floor | 1,024 elements | 376.2 | 276.8 | 1.36× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,615.5 | 2,659.0 | 1.36× faster |
| random.rand | 1,024 elements | 3,816.1 | 2,806.2 | 1.36× faster |
| negative | 1,024 elements | 395.9 | 290.9 | 1.36× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,511.0 | 1,108.0 | 1.36× faster |
| Output reuse: round | 512 × 3, float64 | 992.7 | 724.3 | 1.37× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,935.0 | 2,871.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,281.5 | 3,122.5 | 1.37× faster |
| Output reuse: invert | 512 × 3, int64 | 597.7 | 435.6 | 1.37× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,169.0 | 851.0 | 1.37× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 1,169.0 | 851.0 | 1.37× faster |
| integer mod | 1,024 elements, int64 | 1,604.5 | 1,167.8 | 1.37× faster |
| concatenate | 1,024 elements | 676.4 | 492.1 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,108.0 | 806.0 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,108.0 | 806.0 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,108.0 | 806.0 | 1.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,108.0 | 806.0 | 1.37× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,108.0 | 806.0 | 1.37× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,170.0 | 851.0 | 1.37× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,170.0 | 851.0 | 1.37× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,323.9 | 2,417.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,432.5 | 3,223.0 | 1.38× faster |
| in-place floor divide | 3 elements | 1,114.0 | 810.0 | 1.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,108.5 | 806.0 | 1.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,108.5 | 806.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 1,170.0 | 850.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,123.0 | 2,266.5 | 1.38× faster |
| Output reuse: floor | 512 × 3, float64 | 516.6 | 374.8 | 1.38× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,248.9 | 1,630.9 | 1.38× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,542.0 | 1,117.0 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,084.0 | 2,233.5 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,735.0 | 3,425.0 | 1.38× faster |
| trunc | 1,024 elements | 422.8 | 305.8 | 1.38× faster |
| float64 | scalar 3 | 114.0 | 82.4 | 1.38× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,914.0 | 1,382.0 | 1.38× faster |
| atleast 1d | 3 elements | 208.4 | 150.2 | 1.39× faster |
| atleast 1d | 1,024 elements | 205.9 | 148.1 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,223.0 | 2,317.0 | 1.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,223.0 | 2,317.0 | 1.39× faster |
| arange | 1,024 elements | 553.9 | 396.3 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,410.0 | 1,008.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,410.0 | 1,008.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,410.0 | 1,008.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,410.0 | 1,008.0 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,410.0 | 1,008.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,410.0 | 1,008.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,410.0 | 1,008.0 | 1.40× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,410.5 | 1,008.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,489.0 | 1,064.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,410.0 | 1,007.5 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,410.0 | 1,007.5 | 1.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,410.0 | 1,007.5 | 1.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,410.0 | 1,007.5 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,488.0 | 1,063.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,641.0 | 4,029.5 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,489.0 | 1,063.5 | 1.40× faster |
| Output reuse: arcsin | 8 × 3, float64 | 425.5 | 303.9 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,410.0 | 1,007.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,410.0 | 1,007.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,410.0 | 1,007.0 | 1.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,410.0 | 1,007.0 | 1.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,410.0 | 1,007.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,410.0 | 1,007.0 | 1.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,410.0 | 1,007.0 | 1.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,410.0 | 1,007.0 | 1.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,410.0 | 1,007.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,489.0 | 1,063.0 | 1.40× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,489.0 | 1,063.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,489.0 | 1,063.0 | 1.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,411.0 | 1,007.0 | 1.40× faster |
| multiply | 1,024 elements | 427.7 | 305.0 | 1.40× faster |
| ptp | 1,024 elements | 1,489.0 | 1,061.1 | 1.40× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,222.1 | 870.8 | 1.40× faster |
| Arguments: fromiter count | 512 Python integers | 7,081.1 | 5,019.5 | 1.41× faster |
| ceil | 1,024 elements | 398.4 | 281.7 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,712.0 | 1,209.0 | 1.42× faster |
| add | 1,024 elements | 452.6 | 319.0 | 1.42× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,043.4 | 734.4 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,736.0 | 8,260.0 | 1.42× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,934.0 | 2,765.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,727.0 | 2,619.0 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,607.8 | 5,338.6 | 1.43× faster |
| fromiter | 3 elements | 387.2 | 271.7 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,063.0 | 745.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,063.0 | 745.0 | 1.43× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,063.5 | 745.0 | 1.43× faster |
| flip | 3 elements | 348.5 | 244.1 | 1.43× faster |
| flip | 1,024 elements | 348.5 | 244.1 | 1.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,022.0 | 2,116.0 | 1.43× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,063.0 | 744.0 | 1.43× faster |
| in-place left shift | 3 elements | 1,013.0 | 709.0 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,383.0 | 7,958.0 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,383.0 | 7,958.0 | 1.43× faster |
| subtract | 1,024 elements | 433.0 | 302.7 | 1.43× faster |
| var | 3 elements | 4,563.9 | 3,188.4 | 1.43× faster |
| isinf | 1,024 elements | 377.6 | 263.6 | 1.43× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 334.3 | 233.0 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,446.0 | 1,702.0 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,158.5 | 806.0 | 1.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 978.3 | 680.5 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,446.0 | 1,701.0 | 1.44× faster |
| hypot | 1,024 elements | 4,695.2 | 3,261.8 | 1.44× faster |
| unique | 1,024 elements | 8,138.5 | 5,652.7 | 1.44× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 364.7 | 253.3 | 1.44× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,309.0 | 907.0 | 1.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,309.0 | 907.0 | 1.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,309.0 | 907.0 | 1.44× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,309.5 | 907.0 | 1.44× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,310.0 | 907.0 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,310.0 | 907.0 | 1.44× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,310.0 | 907.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,310.0 | 907.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,310.0 | 907.0 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,310.0 | 907.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,382.5 | 957.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,382.5 | 957.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,929.0 | 2,719.5 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,309.0 | 906.0 | 1.44× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,309.0 | 906.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,383.0 | 957.0 | 1.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,088.5 | 8,361.0 | 1.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,310.0 | 906.0 | 1.45× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,310.0 | 906.0 | 1.45× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,310.0 | 906.0 | 1.45× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,310.0 | 906.0 | 1.45× faster |
| random.seed | seed value | 1,181.6 | 815.6 | 1.45× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,461.0 | 1,008.0 | 1.45× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,084.0 | 2,127.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,223.0 | 2,216.0 | 1.45× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,701.0 | 1,169.5 | 1.45× faster |
| Output reuse: isnan | 512 × 3, float64 | 486.3 | 334.3 | 1.45× faster |
| Arguments: take clip | 8 × 3, float64 | 709.1 | 486.2 | 1.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,526.0 | 2,417.0 | 1.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,526.0 | 2,417.0 | 1.46× faster |
| var | 1,024 elements | 5,279.5 | 3,617.3 | 1.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,828.0 | 2,619.0 | 1.46× faster |
| integer negative | 1,024 elements, int64 | 370.1 | 253.2 | 1.46× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 638.2 | 435.6 | 1.47× faster |
| Output reuse: divide | 512 × 3, float64 | 638.2 | 435.6 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,340.0 | 1,595.0 | 1.47× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,170.0 | 797.5 | 1.47× faster |
| Output reuse: isinf | 512 × 3, float64 | 476.2 | 324.1 | 1.47× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,627.0 | 2,468.0 | 1.47× faster |
| empty | 1,024 elements | 149.3 | 101.5 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,929.0 | 2,670.0 | 1.47× faster |
| Output reuse: multiply | 512 × 3, float64 | 678.8 | 460.9 | 1.47× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,973.5 | 18,311.9 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,978.0 | 2,020.0 | 1.47× faster |
| Output reuse: fmin | 512 × 3, float64 | 881.4 | 597.7 | 1.47× faster |
| divmod | 1,024 elements | 5,100.9 | 3,458.5 | 1.47× faster |
| Arguments: astype dtype | 512 × 3, float64 | 597.7 | 405.2 | 1.48× faster |
| abs | 1,024 elements | 377.2 | 255.6 | 1.48× faster |
| absolute | 1,024 elements | 394.7 | 266.5 | 1.48× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 466.0 | 314.1 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,175.5 | 791.9 | 1.48× faster |
| Output reuse: less equal | 512 × 3, float64 | 542.0 | 364.7 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,692.4 | 2,481.9 | 1.49× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,292.5 | 18,322.6 | 1.49× faster |
| Output reuse: minimum | 512 × 3, float64 | 769.9 | 516.6 | 1.49× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,595.0 | 1,064.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,208.5 | 806.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,208.5 | 806.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,276.0 | 851.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,360.0 | 907.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,022.0 | 2,015.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,209.0 | 806.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,871.0 | 1,914.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,233.5 | 1,489.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 957.0 | 638.0 | 1.50× faster |
| in-place bitwise and | 3 elements | 912.0 | 608.0 | 1.50× faster |
| Output reuse: right shift | 512 × 3, int64 | 820.5 | 547.0 | 1.50× faster |
| Output reuse: fmax | 512 × 3, float64 | 759.8 | 506.5 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,022.0 | 2,014.5 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,777.5 | 2,518.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,511.0 | 1,007.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 1,116.5 | 744.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,360.0 | 906.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,360.0 | 906.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,276.0 | 850.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,276.0 | 850.0 | 1.50× faster |
| in-place bitwise or | 3 elements | 912.0 | 607.5 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,276.5 | 850.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,995.2 | 1,985.6 | 1.51× faster |
| Array method: reshape | 3 elements | 166.5 | 110.1 | 1.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,955.0 | 3,935.0 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,252.8 | 4,126.0 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 445.7 | 293.8 | 1.52× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.7 | 547.0 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,041.0 | 2,658.0 | 1.52× faster |
| Output reuse: divmod | 8 × 3, float64 | 739.5 | 486.3 | 1.52× faster |
| nvarray | 1,024 elements | 202.1 | 132.9 | 1.52× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,973.2 | 1,955.1 | 1.52× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 739.5 | 486.2 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,677.0 | 2,417.0 | 1.52× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,525.0 | 2,317.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,526.0 | 2,317.0 | 1.52× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,526.0 | 2,317.0 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,526.0 | 2,317.0 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,231.6 | 4,094.1 | 1.52× faster |
| float64 | scalar 1,024 | 125.6 | 82.4 | 1.52× faster |
| ndim | 3 elements | 138.6 | 90.9 | 1.52× faster |
| empty | 3 elements | 124.3 | 81.4 | 1.53× faster |
| round.decimals | 1,024 elements | 1,846.0 | 1,208.8 | 1.53× faster |
| zeros | 3 elements | 130.2 | 85.2 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,263.3 | 4,751.1 | 1.53× faster |
| integer remainder | 1,024 elements, int64 | 1,607.4 | 1,051.4 | 1.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,619.0 | 1,713.0 | 1.53× faster |
| operator.right shift | 1,024 elements | 556.5 | 363.9 | 1.53× faster |
| Output reuse: logical not | 512 × 3, float64 | 977.6 | 638.2 | 1.53× faster |
| vecdot | 1,024 elements | 788.4 | 514.2 | 1.53× faster |
| Arguments: transpose axes | 512 × 3, float64 | 466.0 | 303.9 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,446.0 | 1,595.0 | 1.53× faster |
| Output reuse: add | 512 × 3, float64 | 699.0 | 455.8 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,955.0 | 3,881.0 | 1.53× faster |
| square | 1,024 elements | 425.4 | 276.7 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,015.0 | 1,310.0 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,015.0 | 1,309.5 | 1.54× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,180.5 | 18,306.7 | 1.54× faster |
| argmax | 1,024 elements | 1,025.5 | 665.9 | 1.54× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,973.9 | 3,221.4 | 1.54× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,228.3 | 18,274.7 | 1.54× faster |
| sign | 1,024 elements | 741.3 | 479.9 | 1.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,616.0 | 2,340.0 | 1.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,423.0 | 3,509.0 | 1.55× faster |
| where(condition): 1d | 8 elements | 361.6 | 233.9 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,979.0 | 2,568.5 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,122.0 | 2,015.0 | 1.55× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 926.9 | 597.7 | 1.55× faster |
| Output reuse: right shift | 8 × 3, int64 | 455.9 | 293.8 | 1.55× faster |
| operator.floordiv | 1,024 elements | 1,211.0 | 779.3 | 1.55× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,410.0 | 907.0 | 1.55× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,489.0 | 957.5 | 1.56× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,410.0 | 906.5 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,410.0 | 906.5 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,489.0 | 957.1 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,489.0 | 957.0 | 1.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,489.0 | 957.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,489.0 | 957.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,489.0 | 957.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,489.0 | 957.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,489.0 | 957.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,489.0 | 957.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,489.0 | 957.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,489.0 | 957.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,489.0 | 957.0 | 1.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,489.0 | 957.0 | 1.56× faster |
| in-place bitwise and | 1,024 elements | 1,418.0 | 911.0 | 1.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,411.0 | 906.5 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,275.0 | 6,598.0 | 1.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,745.3 | 1,762.7 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,642.0 | 8,109.0 | 1.56× faster |
| logical xor | 1,024 elements | 858.4 | 550.6 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,477.0 | 3,509.5 | 1.56× faster |
| Arguments: astype dtype | 8 × 3, float64 | 253.2 | 162.1 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,777.5 | 2,417.0 | 1.56× faster |
| greater | 1,024 elements | 402.0 | 256.6 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,735.0 | 3,022.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,540.0 | 3,526.0 | 1.57× faster |
| in-place right shift | 3 elements | 1,114.0 | 709.0 | 1.57× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 1,169.0 | 744.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,189.0 | 7,756.5 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,972.5 | 6,346.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,170.0 | 744.5 | 1.57× faster |
| Output reuse: logical not | 8 × 3, float64 | 334.3 | 212.7 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,170.0 | 744.0 | 1.57× faster |
| frombuffer.writable | 1,024 elements | 184.8 | 117.5 | 1.57× faster |
| Output reuse: take | 8 × 3, float64 | 972.5 | 618.0 | 1.57× faster |
| Arguments: take clip | 512 × 3, float64 | 1,945.0 | 1,235.9 | 1.57× faster |
| rint | 1,024 elements | 413.3 | 262.6 | 1.57× faster |
| integer divmod | 1,024 elements, int64 | 1,886.0 | 1,197.3 | 1.58× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,908.9 | 18,343.9 | 1.58× faster |
| around.decimals | 1,024 elements | 2,112.7 | 1,340.3 | 1.58× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,172.2 | 4,548.4 | 1.58× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,246.0 | 790.1 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,022.0 | 1,914.0 | 1.58× faster |
| iterable | 1,024 elements | 113.5 | 71.8 | 1.58× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,967.4 | 18,322.6 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,591.9 | 7,958.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,828.0 | 2,418.0 | 1.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,041.0 | 2,552.0 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,375.0 | 6,548.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,677.0 | 2,317.0 | 1.59× faster |
| iterable | 3 elements | 114.0 | 71.8 | 1.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,720.0 | 1,713.0 | 1.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,720.0 | 1,713.0 | 1.59× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,720.0 | 1,713.0 | 1.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,719.0 | 1,712.0 | 1.59× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,720.0 | 1,712.5 | 1.59× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,289.0 | 3,324.0 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 393.8 | 247.4 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,189.0 | 7,656.0 | 1.59× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,206.6 | 18,322.6 | 1.59× faster |
| Output reuse: left shift | 512 × 3, int64 | 840.8 | 526.8 | 1.60× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,611.0 | 1,008.0 | 1.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,276.0 | 797.5 | 1.60× faster |
| integer equal | 1,024 elements, int64 | 396.1 | 247.5 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,403.0 | 2,126.0 | 1.60× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,344.9 | 18,290.7 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,023.0 | 6,245.0 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 374.9 | 233.0 | 1.61× faster |
| less equal | 1,024 elements | 401.7 | 249.5 | 1.61× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,361.2 | 845.4 | 1.61× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,542.0 | 957.5 | 1.61× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,542.0 | 957.0 | 1.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,542.0 | 957.0 | 1.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,542.0 | 957.0 | 1.61× faster |
| integer greater | 1,024 elements, int64 | 393.8 | 244.4 | 1.61× faster |
| integer less | 1,024 elements, int64 | 396.6 | 246.1 | 1.61× faster |
| frombuffer | 3 elements | 191.8 | 119.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,036.5 | 3,122.0 | 1.61× faster |
| integer greater equal | 1,024 elements, int64 | 395.6 | 245.2 | 1.61× faster |
| Output reuse: sign | 512 × 3, float64 | 997.8 | 618.0 | 1.61× faster |
| floor divide | 1,024 elements | 4,709.3 | 2,914.1 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,885.5 | 3,022.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,484.0 | 7,102.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,827.5 | 2,367.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,081.0 | 6,850.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,924.5 | 1,807.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,585.0 | 7,152.0 | 1.62× faster |
| Output reuse: clip | 512 × 3, float64 | 1,823.4 | 1,124.5 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,147.0 | 2,552.5 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,928.5 | 2,418.0 | 1.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,147.0 | 2,552.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,383.0 | 851.0 | 1.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,382.0 | 850.0 | 1.63× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,383.0 | 850.0 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,181.0 | 6,850.0 | 1.63× faster |
| left shift | 1,024 elements | 543.9 | 332.7 | 1.63× faster |
| less | 1,024 elements | 405.6 | 248.0 | 1.64× faster |
| sin out | 8 elements | 313.7 | 191.5 | 1.64× faster |
| count nonzero | 1,024 elements | 509.2 | 310.3 | 1.64× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,100.6 | 670.0 | 1.64× faster |
| take | 1,024 elements | 1,309.2 | 796.5 | 1.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,977.0 | 1,808.0 | 1.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,821.0 | 1,713.0 | 1.65× faster |
| Output reuse: invert | 8 × 3, int64 | 283.6 | 172.2 | 1.65× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,489.0 | 904.0 | 1.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,489.0 | 904.0 | 1.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,489.0 | 904.0 | 1.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,489.0 | 904.0 | 1.65× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,820.0 | 1,712.0 | 1.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,821.0 | 1,712.5 | 1.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,152.0 | 4,332.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,828.0 | 2,317.0 | 1.65× faster |
| random.uniform | 1,024 elements | 4,784.3 | 2,893.1 | 1.65× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,332.0 | 2,619.0 | 1.65× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,409.0 | 850.7 | 1.66× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,921.0 | 1,762.5 | 1.66× faster |
| array | 3 elements | 216.0 | 130.2 | 1.66× faster |
| remainder | 1,024 elements | 4,905.8 | 2,946.2 | 1.67× faster |
| Array method: astype | 1,024 elements | 461.3 | 277.0 | 1.67× faster |
| in-place bitwise xor | 3 elements | 1,013.0 | 608.0 | 1.67× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.6 | 212.8 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,777.5 | 2,266.5 | 1.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,511.0 | 906.5 | 1.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 4,254.0 | 2,552.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,063.5 | 638.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,526.0 | 2,115.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,526.0 | 2,115.0 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,050.6 | 4,224.3 | 1.67× faster |
| equal | 1,024 elements | 409.4 | 245.1 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 412.0 | 246.4 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 410.4 | 245.4 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,772.0 | 5,843.0 | 1.67× faster |
| rad2deg | 3 elements | 225.8 | 135.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,934.0 | 2,340.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,934.5 | 2,339.0 | 1.68× faster |
| integer operator.equal | 1,024 elements, int64 | 409.0 | 242.9 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,871.0 | 1,702.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,080.0 | 2,418.0 | 1.69× faster |
| degrees | 3 elements | 228.0 | 135.1 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,871.0 | 1,701.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,871.0 | 1,701.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,605.0 | 1,542.0 | 1.69× faster |
| Arguments: fromiter count | 8 Python integers | 582.5 | 344.4 | 1.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 891.4 | 526.8 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,432.0 | 2,619.0 | 1.69× faster |
| atleast 2d | 1,024 elements | 374.1 | 221.0 | 1.69× faster |
| radians | 3 elements | 226.1 | 133.5 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,929.0 | 2,317.0 | 1.70× faster |
| add | 3 elements | 253.2 | 149.3 | 1.70× faster |
| invert | 1,024 elements | 456.1 | 268.2 | 1.70× faster |
| integer operator.multiply | 1,024 elements, int64 | 586.9 | 344.9 | 1.70× faster |
| Array method: flatten | 1,024 elements | 325.6 | 191.3 | 1.70× faster |
| Output reuse: less | 512 × 3, float64 | 638.2 | 374.8 | 1.70× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 466.0 | 273.5 | 1.70× faster |
| integer add | 1,024 elements, int64 | 464.0 | 272.3 | 1.70× faster |
| bincount | 3 elements | 245.6 | 144.1 | 1.70× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,921.0 | 1,712.5 | 1.71× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,921.0 | 1,712.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,722.0 | 2,180.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,130.0 | 2,418.0 | 1.71× faster |
| isfinite | 1,024 elements | 393.2 | 230.0 | 1.71× faster |
| subtract | 3 elements | 241.6 | 141.3 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,370.0 | 3,137.0 | 1.71× faster |
| Array method: copy | 1,024 elements | 325.1 | 189.9 | 1.71× faster |
| bitwise and | 1,024 elements | 499.9 | 292.0 | 1.71× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,276.0 | 745.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,276.0 | 745.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,276.0 | 745.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,208.0 | 705.0 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,208.0 | 705.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,552.0 | 1,489.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,277.0 | 745.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,627.0 | 2,115.0 | 1.71× faster |
| multiply | 3 elements | 241.8 | 141.0 | 1.71× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,276.0 | 744.0 | 1.72× faster |
| integer operator.greater equal | 1,024 elements, int64 | 419.3 | 244.4 | 1.72× faster |
| mod | 1,024 elements | 5,038.1 | 2,933.4 | 1.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,924.0 | 1,702.0 | 1.72× faster |
| bitwise invert | 1,024 elements | 464.9 | 270.5 | 1.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,924.5 | 1,701.0 | 1.72× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,572.0 | 2,658.5 | 1.72× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 435.6 | 253.2 | 1.72× faster |
| integer operator.greater | 1,024 elements, int64 | 415.3 | 241.4 | 1.72× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 820.6 | 476.1 | 1.72× faster |
| pow | 3 elements | 261.5 | 151.6 | 1.72× faster |
| integer subtract | 1,024 elements, int64 | 464.9 | 269.1 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 475.7 | 275.2 | 1.73× faster |
| logical not | 1,024 elements | 705.8 | 407.7 | 1.73× faster |
| Array method: copy | 3 elements | 171.4 | 99.0 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 526.7 | 303.9 | 1.73× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,619.0 | 1,511.0 | 1.73× faster |
| operator.left shift | 1,024 elements | 527.7 | 304.3 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 4,254.0 | 2,446.0 | 1.74× faster |
| bitwise or | 1,024 elements | 513.3 | 295.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,382.0 | 2,518.0 | 1.74× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,742.0 | 3,297.0 | 1.74× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 547.1 | 314.1 | 1.74× faster |
| Array method: all | 1,024 elements | 778.9 | 447.0 | 1.74× faster |
| remainder | 3 elements | 243.0 | 139.4 | 1.74× faster |
| prod | 1,024 elements | 1,940.0 | 1,110.3 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,488.0 | 851.0 | 1.75× faster |
| not equal | 1,024 elements | 428.6 | 245.1 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 476.0 | 272.1 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,410.0 | 806.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,410.0 | 806.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,410.0 | 806.0 | 1.75× faster |
| in-place bitwise or | 1,024 elements | 1,418.0 | 810.5 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,489.0 | 851.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,489.0 | 851.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,489.0 | 851.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,489.0 | 851.0 | 1.75× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,489.0 | 851.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,410.5 | 806.0 | 1.75× faster |
| integer not equal | 1,024 elements, int64 | 429.5 | 245.4 | 1.75× faster |
| integer operator.add | 1,024 elements, int64 | 473.8 | 270.7 | 1.75× faster |
| in-place floor divide | 1,024 elements | 2,127.0 | 1,215.0 | 1.75× faster |
| in-place left shift | 1,024 elements | 1,418.0 | 810.0 | 1.75× faster |
| in-place right shift | 1,024 elements | 1,418.0 | 810.0 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,411.0 | 806.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,489.0 | 850.5 | 1.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,489.0 | 850.5 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,489.0 | 850.5 | 1.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,489.0 | 850.5 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,489.0 | 850.0 | 1.75× faster |
| greater equal | 1,024 elements | 456.3 | 260.4 | 1.75× faster |
| deg2rad | 3 elements | 234.6 | 133.6 | 1.76× faster |
| integer multiply | 1,024 elements, int64 | 610.7 | 347.7 | 1.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,432.0 | 2,519.0 | 1.76× faster |
| Arguments: bincount weights | 8 elements | 410.3 | 233.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,124.0 | 5,742.0 | 1.76× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,022.0 | 1,713.0 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,190.0 | 1,808.0 | 1.76× faster |
| Array method: flatten | 3 elements | 174.5 | 98.9 | 1.76× faster |
| integer absolute | 1,024 elements, int64 | 436.6 | 247.3 | 1.77× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,636.0 | 3,191.0 | 1.77× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 466.0 | 263.4 | 1.77× faster |
| Output reuse: exp | 8 × 3, float64 | 395.1 | 222.9 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,929.0 | 2,216.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,576.0 | 2,015.0 | 1.77× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,576.0 | 2,015.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,775.0 | 2,126.5 | 1.78× faster |
| integer abs | 1,024 elements, int64 | 437.1 | 246.1 | 1.78× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,701.0 | 957.5 | 1.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,611.5 | 907.0 | 1.78× faster |
| mod | 3 elements | 249.1 | 140.2 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,701.0 | 957.0 | 1.78× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,701.0 | 957.0 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,701.5 | 957.0 | 1.78× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,702.0 | 957.1 | 1.78× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,100.2 | 1,180.4 | 1.78× faster |
| bitwise not | 1,024 elements | 481.9 | 270.8 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,129.9 | 2,317.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,130.0 | 2,317.0 | 1.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,130.0 | 2,317.0 | 1.78× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.7 | 466.0 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,658.0 | 1,489.0 | 1.79× faster |
| Output reuse: vecdot | 8 × 3, float64 | 506.5 | 283.7 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,519.0 | 1,410.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,231.0 | 2,367.0 | 1.79× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 942.1 | 526.8 | 1.79× faster |
| ndim | 1,024 elements | 161.7 | 90.4 | 1.79× faster |
| diagonal | 32 × 32 | 508.2 | 283.7 | 1.79× faster |
| frombuffer.writable | 3 elements | 185.3 | 103.4 | 1.79× faster |
| diagonal | 1 × 3 | 503.7 | 280.7 | 1.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,720.0 | 1,511.0 | 1.80× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,914.5 | 1,063.0 | 1.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,894.0 | 7,152.5 | 1.80× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,955.0 | 3,297.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,977.5 | 1,648.0 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,445.4 | 2,458.4 | 1.81× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,828.0 | 2,116.0 | 1.81× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,013.0 | 4,426.9 | 1.81× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,542.0 | 851.0 | 1.81× faster |
| nvarray | 3 elements | 156.2 | 86.2 | 1.81× faster |
| Output reuse: not equal | 512 × 3, float64 | 587.6 | 324.1 | 1.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,929.0 | 2,166.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,605.5 | 1,436.0 | 1.81× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 356.6 | 196.4 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,995.0 | 7,152.0 | 1.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,022.0 | 1,662.0 | 1.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,569.0 | 1,410.0 | 1.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,123.0 | 1,713.0 | 1.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,123.0 | 1,713.0 | 1.82× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,123.0 | 1,712.5 | 1.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,123.0 | 1,712.5 | 1.82× faster |
| 2D vector subtraction | pre-existing rows | 261.4 | 143.2 | 1.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,224.0 | 1,763.0 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 447.0 | 244.4 | 1.83× faster |
| arange | 3 elements | 235.8 | 128.9 | 1.83× faster |
| in-place mod | 3 elements | 1,114.0 | 608.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,216.5 | 1,209.0 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,081.1 | 6,044.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,924.5 | 1,595.0 | 1.83× faster |
| indices | 32 × 32 | 2,301.0 | 1,254.0 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,390.0 | 6,749.5 | 1.84× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,972.3 | 16,307.4 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,061.0 | 3,297.0 | 1.84× faster |
| Arguments: transpose axes | 8 × 3, float64 | 466.0 | 253.3 | 1.84× faster |
| integer pow | 1,024 elements, int64 | 1,309.5 | 711.0 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,577.0 | 5,742.0 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,577.0 | 5,742.0 | 1.84× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,526.0 | 1,914.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,490.0 | 2,972.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,727.0 | 2,015.0 | 1.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,727.5 | 2,015.0 | 1.85× faster |
| integer operator.subtract | 1,024 elements, int64 | 494.8 | 267.4 | 1.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,592.0 | 6,800.0 | 1.85× faster |
| Output reuse: equal | 512 × 3, float64 | 638.2 | 344.4 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,173.0 | 1,712.0 | 1.85× faster |
| integer operator.invert | 1,024 elements, int64 | 457.2 | 246.4 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,619.0 | 1,411.0 | 1.86× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,619.0 | 1,411.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,383.0 | 745.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,928.5 | 2,115.5 | 1.86× faster |
| frombuffer | 1,024 elements | 221.0 | 119.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,383.0 | 744.5 | 1.86× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 415.3 | 222.8 | 1.86× faster |
| empty like | 1,024 elements | 202.9 | 108.5 | 1.87× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,511.0 | 806.0 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,191.0 | 1,702.0 | 1.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,224.0 | 1,712.5 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,224.0 | 1,712.5 | 1.88× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,224.0 | 1,712.0 | 1.88× faster |
| integer maximum | 1,024 elements, int64 | 440.3 | 233.6 | 1.88× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,807.5 | 957.0 | 1.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,808.0 | 957.0 | 1.89× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,107.1 | 1,114.3 | 1.89× faster |
| integer operator.absolute | 1,024 elements, int64 | 459.4 | 242.8 | 1.89× faster |
| interp.periodic | 1,024 elements | 22,525.6 | 11,869.7 | 1.90× faster |
| integer power | 1,024 elements, int64 | 1,382.1 | 727.4 | 1.90× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 385.0 | 202.6 | 1.90× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,914.0 | 1,007.0 | 1.90× faster |
| 3D vector subtraction | pre-existing rows | 265.2 | 139.0 | 1.91× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 658.5 | 344.4 | 1.91× faster |
| Output reuse: left shift | 8 × 3, int64 | 466.0 | 243.1 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,446.0 | 1,276.0 | 1.92× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,741.7 | 908.1 | 1.92× faster |
| 2D vector addition | pre-existing rows | 266.1 | 138.7 | 1.92× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,998.4 | 16,142.6 | 1.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,518.5 | 1,309.0 | 1.92× faster |
| 2D vector component-wise multiplication | pre-existing rows | 268.5 | 139.4 | 1.93× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,669.5 | 866.7 | 1.93× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,435.5 | 745.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,871.0 | 1,489.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,720.0 | 1,410.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,720.0 | 1,410.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,123.0 | 1,612.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 314.1 | 162.1 | 1.94× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,297.0 | 1,701.0 | 1.94× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,324.5 | 1,713.0 | 1.94× faster |
| sqrt out | 8 elements | 350.9 | 180.8 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,937.5 | 6,145.0 | 1.94× faster |
| floor divide | 3 elements | 247.7 | 127.5 | 1.94× faster |
| trunc | 3 elements | 279.2 | 143.6 | 1.94× faster |
| 3D vector component-wise multiplication | pre-existing rows | 271.7 | 139.7 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,934.0 | 2,021.0 | 1.95× faster |
| copy | 1,024 elements | 467.5 | 240.0 | 1.95× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,928.5 | 2,015.0 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,786.0 | 6,044.0 | 1.95× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,130.0 | 2,115.0 | 1.95× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 633.1 | 324.1 | 1.95× faster |
| true divide | 3 elements | 235.8 | 120.6 | 1.96× faster |
| fabs | 3 elements | 271.2 | 138.6 | 1.96× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,884.2 | 962.3 | 1.96× faster |
| 3D vector addition | pre-existing rows | 274.0 | 139.7 | 1.96× faster |
| copysign | 3 elements | 297.8 | 151.7 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,887.0 | 6,044.0 | 1.97× faster |
| operator.divmod | 3 elements | 536.7 | 272.7 | 1.97× faster |
| integer operator.power | 1,024 elements, int64 | 1,294.8 | 656.8 | 1.97× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,881.0 | 1,967.5 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,930.5 | 5,541.0 | 1.97× faster |
| logical or | 1,024 elements | 749.7 | 379.5 | 1.98× faster |
| square | 3 elements | 276.7 | 139.6 | 1.98× faster |
| signbit | 1,024 elements | 370.6 | 186.8 | 1.98× faster |
| log2 | 3 elements | 248.6 | 125.0 | 1.99× faster |
| linalg.norm | 1,024 elements | 1,151.0 | 578.6 | 1.99× faster |
| argmin | 1,024 elements | 1,047.1 | 526.3 | 1.99× faster |
| logical xor | 3 elements | 242.2 | 121.5 | 1.99× faster |
| divide | 3 elements | 249.7 | 125.2 | 1.99× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,489.0 | 745.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,489.0 | 745.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,701.0 | 851.0 | 2.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,619.0 | 1,310.0 | 2.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 364.7 | 182.4 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,615.5 | 1,808.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,014.0 | 1,007.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,231.0 | 2,115.5 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,418.0 | 1,209.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,022.0 | 1,511.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,244.2 | 622.1 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,489.0 | 744.5 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,616.0 | 1,808.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,489.0 | 744.5 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,489.0 | 744.5 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,276.0 | 638.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,418.0 | 709.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,433.0 | 2,216.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,488.5 | 744.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,015.0 | 1,007.0 | 2.00× faster |
| arctan2 | 3 elements | 271.8 | 135.5 | 2.01× faster |
| fmin | 3 elements | 308.8 | 153.7 | 2.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,503.2 | 16,153.3 | 2.01× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,990.6 | 987.7 | 2.02× faster |
| atleast 2d | 3 elements | 391.7 | 193.8 | 2.02× faster |
| isinf | 3 elements | 246.6 | 122.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,281.0 | 2,115.0 | 2.02× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,441.4 | 1,205.5 | 2.03× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.3 | 395.0 | 2.03× faster |
| sinh | 3 elements | 280.2 | 138.1 | 2.03× faster |
| Output reuse: greater | 512 × 3, float64 | 638.2 | 314.1 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,593.0 | 3,243.5 | 2.03× faster |
| Output reuse: power | 8 × 3, float64 | 618.0 | 303.9 | 2.03× faster |
| signbit | 3 elements | 246.1 | 121.0 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 3,873.9 | 1,902.0 | 2.04× faster |
| isscalar | 1,024 elements | 507.7 | 249.1 | 2.04× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,127.2 | 552.9 | 2.04× faster |
| integer divmod | 3 elements, int64 | 537.8 | 263.7 | 2.04× faster |
| where(condition): 2d | 8 × 2 | 542.4 | 265.8 | 2.04× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,939.2 | 16,132.0 | 2.04× faster |
| copy | 3 elements | 310.9 | 152.2 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,735.0 | 2,317.0 | 2.04× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,111.3 | 542.3 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,929.0 | 1,914.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,722.0 | 1,807.5 | 2.06× faster |
| Array method: astype | 3 elements | 223.2 | 108.3 | 2.06× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,484.0 | 719.2 | 2.06× faster |
| cos | 3 elements | 229.5 | 111.2 | 2.06× faster |
| Output reuse: greater equal | 512 × 3, float64 | 638.2 | 308.9 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,123.0 | 1,511.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,123.0 | 1,511.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,123.0 | 1,511.0 | 2.07× faster |
| column stack | 1,024 elements | 1,697.9 | 821.1 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,022.0 | 1,461.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,720.0 | 1,309.5 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,720.0 | 1,309.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,720.0 | 1,309.0 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,872.0 | 1,382.0 | 2.08× faster |
| logical or | 3 elements | 250.1 | 120.1 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,518.0 | 1,209.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,518.0 | 1,209.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,518.0 | 1,209.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,518.0 | 1,209.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,518.0 | 1,209.0 | 2.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,555.0 | 3,627.0 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,518.5 | 1,209.0 | 2.08× faster |
| empty like | 3 elements | 199.9 | 95.9 | 2.08× faster |
| integer divide | 1,024 elements, int64 | 1,231.5 | 590.7 | 2.08× faster |
| integer true divide | 1,024 elements, int64 | 1,225.5 | 587.8 | 2.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,353.5 | 3,525.0 | 2.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,417.5 | 1,158.0 | 2.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,669.0 | 1,754.5 | 2.09× faster |
| isscalar | 3 elements | 520.3 | 248.1 | 2.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,173.0 | 1,511.0 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,233.0 | 1,063.0 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,234.0 | 1,063.0 | 2.10× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 617.9 | 293.8 | 2.10× faster |
| log10 | 3 elements | 279.2 | 132.6 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,715.0 | 7,455.0 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,914.0 | 907.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,914.0 | 907.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,914.0 | 907.0 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,914.0 | 907.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,914.0 | 907.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,914.0 | 907.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,914.0 | 907.0 | 2.11× faster |
| greater equal | 3 elements | 260.4 | 122.9 | 2.12× faster |
| not equal | 3 elements | 240.6 | 113.4 | 2.12× faster |
| Output reuse: fabs | 8 × 3, float64 | 344.4 | 162.1 | 2.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,413.0 | 7,253.0 | 2.13× faster |
| unique: return counts | 512 elements | 7,539.6 | 3,541.2 | 2.13× faster |
| where | 1,024 elements | 1,059.3 | 497.2 | 2.13× faster |
| arcsinh | 3 elements | 302.8 | 142.1 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,223.0 | 1,511.0 | 2.13× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,224.0 | 1,511.0 | 2.13× faster |
| bitwise or | 3 elements | 253.3 | 118.7 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,734.0 | 2,216.0 | 2.14× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,022.0 | 1,411.0 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,022.0 | 1,410.5 | 2.14× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,066.5 | 4,231.0 | 2.14× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,022.0 | 1,410.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,022.0 | 1,410.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,022.0 | 1,410.0 | 2.14× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,595.0 | 744.0 | 2.14× faster |
| maximum | 3 elements | 245.7 | 114.6 | 2.14× faster |
| 2D vector component-wise division | pre-existing rows | 260.5 | 121.4 | 2.15× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,165.5 | 1,007.0 | 2.15× faster |
| bitwise and | 3 elements | 255.3 | 118.3 | 2.16× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,233.8 | 571.6 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,319.0 | 7,555.0 | 2.16× faster |
| minimum | 3 elements | 244.4 | 113.1 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 239.0 | 110.5 | 2.16× faster |
| size | 3 elements | 199.9 | 92.4 | 2.16× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,964.0 | 907.0 | 2.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,964.5 | 907.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,619.0 | 1,209.0 | 2.17× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,929.0 | 1,813.0 | 2.17× faster |
| bitwise xor | 3 elements | 252.8 | 116.6 | 2.17× faster |
| less equal | 3 elements | 248.6 | 114.5 | 2.17× faster |
| log1p | 3 elements | 278.2 | 128.1 | 2.17× faster |
| squeeze | 1 × 16 × 64 | 239.0 | 110.0 | 2.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,519.0 | 1,158.5 | 2.17× faster |
| integer power | 3 elements, int64 | 238.8 | 109.8 | 2.17× faster |
| rint | 3 elements | 268.7 | 123.5 | 2.18× faster |
| right shift | 3 elements | 241.8 | 111.0 | 2.18× faster |
| integer equal | 3 elements, int64 | 240.5 | 110.4 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,072.5 | 1,410.0 | 2.18× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,835.0 | 2,217.0 | 2.18× faster |
| Output reuse: positive | 512 × 3, float64 | 729.4 | 334.3 | 2.18× faster |
| normalize | 1,024 elements | 2,023.1 | 925.6 | 2.19× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 476.2 | 217.8 | 2.19× faster |
| integer less equal | 3 elements, int64 | 241.4 | 110.3 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,793.0 | 5,843.0 | 2.19× faster |
| integer not equal | 3 elements, int64 | 241.8 | 110.3 | 2.19× faster |
| integer less | 3 elements, int64 | 242.9 | 110.6 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,714.0 | 7,153.0 | 2.20× faster |
| greater | 3 elements | 246.6 | 112.2 | 2.20× faster |
| Output reuse: floor divide | 8 × 3, float64 | 557.1 | 253.3 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,189.0 | 5,541.0 | 2.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,216.0 | 1,007.0 | 2.20× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,216.0 | 1,007.0 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,216.0 | 1,007.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,216.0 | 1,007.0 | 2.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,216.5 | 1,007.0 | 2.20× faster |
| integer greater | 3 elements, int64 | 242.4 | 110.1 | 2.20× faster |
| hypot | 3 elements | 275.4 | 125.0 | 2.20× faster |
| integer pow | 3 elements, int64 | 242.4 | 110.0 | 2.20× faster |
| ceil | 3 elements | 232.4 | 105.4 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,223.9 | 1,460.5 | 2.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,116.0 | 957.0 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,123.0 | 1,410.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,123.0 | 1,410.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,123.0 | 1,410.0 | 2.21× faster |
| 3D vector component-wise division | pre-existing rows | 256.0 | 115.4 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,014.0 | 907.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,015.0 | 907.0 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,015.0 | 907.0 | 2.22× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,127.0 | 957.0 | 2.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,030.0 | 1,813.0 | 2.22× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,014.5 | 906.0 | 2.22× faster |
| size | 1,024 elements | 204.4 | 91.9 | 2.22× faster |
| integer mod | 3 elements, int64 | 239.4 | 107.6 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,468.0 | 1,108.5 | 2.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,936.0 | 2,216.0 | 2.23× faster |
| logical and | 3 elements | 252.6 | 113.4 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,084.0 | 1,383.0 | 2.23× faster |
| arcsin | 3 elements | 285.7 | 128.1 | 2.23× faster |
| integer greater equal | 3 elements, int64 | 244.9 | 109.6 | 2.23× faster |
| integer operator.power | 3 elements, int64 | 238.1 | 106.5 | 2.24× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,914.0 | 856.0 | 2.24× faster |
| fmax | 3 elements | 306.8 | 137.1 | 2.24× faster |
| positive | 3 elements | 220.7 | 98.6 | 2.24× faster |
| bitwise invert | 3 elements | 225.3 | 100.5 | 2.24× faster |
| integer negative | 3 elements, int64 | 213.3 | 95.1 | 2.24× faster |
| Arguments: tobytes order | 512 × 3, float64 | 840.8 | 374.8 | 2.24× faster |
| arctan | 3 elements | 282.7 | 126.0 | 2.24× faster |
| arccos | 3 elements | 231.4 | 103.1 | 2.24× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,720.0 | 1,209.0 | 2.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,266.5 | 1,007.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,492.0 | 5,540.5 | 2.25× faster |
| integer remainder | 3 elements, int64 | 238.8 | 105.7 | 2.26× faster |
| integer positive | 3 elements, int64 | 213.5 | 94.4 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,331.0 | 1,914.0 | 2.26× faster |
| tan | 3 elements | 236.7 | 104.6 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,332.0 | 1,914.0 | 2.26× faster |
| integer add | 3 elements, int64 | 241.5 | 106.7 | 2.26× faster |
| integer subtract | 3 elements, int64 | 239.0 | 105.5 | 2.27× faster |
| Output reuse: stack | 512 × 3, float64 | 4,842.3 | 2,137.4 | 2.27× faster |
| less | 3 elements | 278.0 | 122.7 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,518.0 | 1,108.0 | 2.27× faster |
| integer multiply | 3 elements, int64 | 239.7 | 105.4 | 2.27× faster |
| Output reuse: take | 512 × 3, float64 | 2,086.8 | 916.8 | 2.28× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,042.1 | 457.3 | 2.28× faster |
| Array protocol: unpickle | 3 int64 elements | 3,760.5 | 1,648.7 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,224.0 | 1,411.0 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,403.0 | 1,489.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,223.0 | 1,410.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,224.0 | 1,410.0 | 2.29× faster |
| Output reuse: remainder | 8 × 3, float64 | 557.1 | 243.2 | 2.29× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,770.0 | 1,209.0 | 2.29× faster |
| bitwise not | 3 elements | 229.7 | 100.0 | 2.30× faster |
| isfinite | 3 elements | 279.2 | 121.5 | 2.30× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,317.0 | 1,007.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,317.0 | 1,007.0 | 2.30× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,317.0 | 1,007.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,317.0 | 1,007.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,317.0 | 1,007.0 | 2.30× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,317.0 | 1,007.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,317.0 | 1,007.0 | 2.30× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,317.0 | 1,007.0 | 2.30× faster |
| exp | 3 elements | 285.7 | 124.0 | 2.30× faster |
| expm1 | 3 elements | 291.8 | 126.5 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,727.0 | 1,612.0 | 2.31× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,216.0 | 957.0 | 2.32× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,216.0 | 957.0 | 2.32× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,216.5 | 957.0 | 2.32× faster |
| fmin.different | 3 elements | 275.7 | 119.0 | 2.32× faster |
| logical not | 3 elements | 230.6 | 99.5 | 2.32× faster |
| invert | 3 elements | 234.6 | 101.1 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,274.0 | 1,410.0 | 2.32× faster |
| sqrt | 3 elements | 219.4 | 94.4 | 2.32× faster |
| sin | 3 elements | 231.6 | 99.6 | 2.33× faster |
| sign | 3 elements | 231.7 | 99.6 | 2.33× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,325.0 | 4,432.0 | 2.33× faster |
| equal | 3 elements | 264.9 | 113.6 | 2.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,115.5 | 907.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,820.0 | 1,209.0 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,116.0 | 907.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,821.0 | 1,209.0 | 2.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,233.0 | 957.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,233.0 | 957.0 | 2.33× faster |
| log | 3 elements | 284.7 | 122.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,231.0 | 1,813.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,489.0 | 638.0 | 2.33× faster |
| isnan | 3 elements | 241.6 | 103.5 | 2.33× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,142.7 | 914.5 | 2.34× faster |
| integer minimum | 3 elements, int64 | 239.3 | 102.1 | 2.34× faster |
| column stack | 3 elements | 1,137.5 | 484.6 | 2.35× faster |
| integer operator.less | 3 elements, int64 | 262.3 | 111.5 | 2.35× faster |
| integer positive | 1,024 elements, int64 | 428.7 | 182.2 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,325.0 | 4,382.0 | 2.36× faster |
| copysign | 1,024 elements | 742.2 | 314.9 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,324.0 | 1,410.0 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,324.0 | 1,410.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,324.0 | 1,410.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,324.0 | 1,410.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,324.5 | 1,410.0 | 2.36× faster |
| integer operator.bitwise and | 3 elements, int64 | 254.0 | 107.6 | 2.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,619.0 | 1,108.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,476.5 | 4,432.0 | 2.36× faster |
| unravel index | 3 elements | 506.2 | 213.4 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,870.5 | 1,209.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,914.0 | 806.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,914.0 | 806.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,914.0 | 806.0 | 2.37× faster |
| vstack | 1,024 elements | 1,645.2 | 691.5 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,519.0 | 1,058.0 | 2.38× faster |
| integer operator.bitwise or | 3 elements, int64 | 263.5 | 110.6 | 2.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,123.0 | 1,310.0 | 2.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,123.0 | 1,310.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,123.0 | 1,310.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,122.5 | 1,309.0 | 2.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,123.0 | 1,309.0 | 2.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,123.0 | 1,309.0 | 2.39× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,562.8 | 1,074.1 | 2.39× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,166.0 | 907.0 | 2.39× faster |
| Output reuse: round | 8 × 3, float64 | 678.7 | 283.6 | 2.39× faster |
| operator.xor | 3 elements | 264.5 | 110.4 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,626.0 | 1,511.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,626.0 | 1,511.0 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,231.0 | 1,763.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,231.0 | 1,763.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,627.0 | 1,511.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,552.0 | 1,063.0 | 2.40× faster |
| integer operator.greater | 3 elements, int64 | 262.2 | 109.2 | 2.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,418.0 | 1,007.0 | 2.40× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,418.0 | 1,007.0 | 2.40× faster |
| integer operator.equal | 3 elements, int64 | 264.1 | 109.9 | 2.40× faster |
| array equiv | 1,024 elements | 1,211.8 | 504.2 | 2.40× faster |
| operator.floordiv | 3 elements | 262.0 | 109.0 | 2.40× faster |
| diag | 32 elements | 906.5 | 377.1 | 2.40× faster |
| left shift | 3 elements | 270.5 | 112.4 | 2.41× faster |
| integer maximum | 3 elements, int64 | 241.5 | 100.1 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,973.0 | 4,130.5 | 2.41× faster |
| integer operator.not equal | 3 elements, int64 | 262.9 | 108.7 | 2.42× faster |
| negative | 3 elements | 230.6 | 95.3 | 2.42× faster |
| Output reuse: minimum | 8 × 3, float64 | 466.0 | 192.5 | 2.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,317.0 | 957.0 | 2.42× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,317.0 | 957.0 | 2.42× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,317.0 | 957.0 | 2.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,317.0 | 957.0 | 2.42× faster |
| Output reuse: add | 8 × 3, float64 | 466.0 | 192.4 | 2.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,173.0 | 1,309.0 | 2.42× faster |
| integer abs | 3 elements, int64 | 221.5 | 91.3 | 2.43× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,094.1 | 450.8 | 2.43× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,569.0 | 1,058.0 | 2.43× faster |
| integer operator.less equal | 3 elements, int64 | 263.8 | 108.6 | 2.43× faster |
| operator.right shift | 3 elements | 265.6 | 109.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,964.0 | 806.0 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,964.0 | 806.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,964.0 | 806.0 | 2.44× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,928.0 | 1,612.0 | 2.44× faster |
| transpose | 16 × 64 | 279.2 | 114.5 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,073.5 | 4,131.0 | 2.44× faster |
| integer absolute | 3 elements, int64 | 222.9 | 91.4 | 2.44× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,584.5 | 648.7 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,216.0 | 907.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,216.0 | 907.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,216.0 | 907.0 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,216.0 | 907.0 | 2.44× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,216.0 | 907.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,216.0 | 907.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,216.0 | 907.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,216.0 | 907.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,216.5 | 907.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,216.5 | 907.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,217.0 | 907.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,217.0 | 907.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,217.0 | 907.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,217.0 | 906.5 | 2.45× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,216.0 | 906.0 | 2.45× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,216.0 | 906.0 | 2.45× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,216.5 | 906.0 | 2.45× faster |
| integer operator.greater equal | 3 elements, int64 | 265.3 | 108.4 | 2.45× faster |
| integer operator.remainder | 3 elements, int64 | 261.2 | 106.6 | 2.45× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,605.5 | 1,063.0 | 2.45× faster |
| Array method: min | 3 elements | 345.1 | 140.7 | 2.45× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,720.0 | 1,108.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,972.0 | 1,209.0 | 2.46× faster |
| Array method: prod | 3 elements | 431.4 | 175.3 | 2.46× faster |
| operator.left shift | 3 elements | 267.6 | 108.6 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,727.0 | 1,511.5 | 2.47× faster |
| result type | 1,024 elements | 170.9 | 69.2 | 2.47× faster |
| vstack | 3 elements | 1,277.6 | 517.3 | 2.47× faster |
| Output reuse: maximum | 8 × 3, float64 | 476.1 | 192.5 | 2.47× faster |
| Output reuse: subtract | 8 × 3, float64 | 476.1 | 192.4 | 2.47× faster |
| Output reuse: divide | 8 × 3, float64 | 476.1 | 192.4 | 2.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 476.1 | 192.4 | 2.47× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,980.5 | 4,432.5 | 2.48× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,871.0 | 1,158.5 | 2.48× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,123.0 | 1,259.0 | 2.48× faster |
| absolute | 3 elements | 232.2 | 93.5 | 2.48× faster |
| integer operator.positive | 1,024 elements, int64 | 439.2 | 176.6 | 2.49× faster |
| integer operator.subtract | 3 elements, int64 | 255.2 | 102.6 | 2.49× faster |
| 2D vector absolute value | pre-existing rows | 219.1 | 87.7 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,266.5 | 907.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,266.5 | 907.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,266.5 | 907.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,266.5 | 907.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,266.5 | 907.0 | 2.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,296.0 | 2,519.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,267.0 | 907.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,022.0 | 1,209.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,022.0 | 1,209.0 | 2.50× faster |
| repeat | 1,024 elements | 1,844.0 | 737.7 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,770.0 | 1,108.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,015.0 | 806.0 | 2.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,044.0 | 2,417.5 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,037.0 | 2,014.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,518.0 | 1,007.0 | 2.50× faster |
| array equal | 1,024 elements | 1,041.5 | 416.3 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,636.7 | 1,448.6 | 2.51× faster |
| count nonzero | 3 elements | 197.9 | 78.8 | 2.51× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,858.9 | 739.5 | 2.51× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,580.3 | 628.0 | 2.52× faster |
| 3D vector absolute value | pre-existing rows | 222.3 | 88.2 | 2.52× faster |
| Array method: max | 3 elements | 359.7 | 142.5 | 2.52× faster |
| floor | 3 elements | 231.6 | 91.7 | 2.53× faster |
| unravel index | 1,024 elements | 1,774.2 | 702.1 | 2.53× faster |
| diag | 3 elements | 740.7 | 292.3 | 2.53× faster |
| nonzero | 3 elements | 426.4 | 168.2 | 2.54× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,657.0 | 1,438.5 | 2.54× faster |
| integer operator.invert | 3 elements, int64 | 230.9 | 90.7 | 2.55× faster |
| amax | 1,024 elements | 1,014.5 | 398.4 | 2.55× faster |
| round.decimals | 3 elements | 1,597.5 | 627.2 | 2.55× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,317.0 | 907.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,317.0 | 907.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,317.0 | 907.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,317.0 | 907.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,317.0 | 907.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,317.0 | 907.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,317.0 | 907.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,317.0 | 907.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,317.0 | 907.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,317.0 | 907.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,317.0 | 907.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,317.0 | 907.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,317.0 | 907.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,317.0 | 907.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,317.0 | 907.0 | 2.55× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,317.0 | 907.0 | 2.55× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,317.0 | 907.0 | 2.55× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,317.0 | 907.0 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,317.0 | 907.0 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,317.0 | 907.0 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,317.0 | 907.0 | 2.55× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,446.0 | 957.0 | 2.56× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,446.0 | 957.0 | 2.56× faster |
| Output reuse: copysign | 8 × 3, float64 | 466.0 | 182.3 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,317.0 | 906.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,317.0 | 906.0 | 2.56× faster |
| 2D vector unary plus | pre-existing rows | 233.4 | 91.2 | 2.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,223.0 | 1,259.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,065.0 | 806.0 | 2.56× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,073.7 | 808.2 | 2.57× faster |
| integer operator.negative | 3 elements, int64 | 233.1 | 90.7 | 2.57× faster |
| Output reuse: hypot | 8 × 3, float64 | 547.0 | 212.8 | 2.57× faster |
| abs | 3 elements | 240.4 | 93.5 | 2.57× faster |
| 3D vector unary plus | pre-existing rows | 234.7 | 91.2 | 2.57× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 678.8 | 263.4 | 2.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,122.0 | 1,209.0 | 2.58× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 439.9 | 170.3 | 2.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,123.0 | 1,209.0 | 2.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,123.0 | 1,209.0 | 2.58× faster |
| shape | 1,024 elements | 184.3 | 71.3 | 2.58× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,216.0 | 856.5 | 2.59× faster |
| where(condition): 2d | 512 × 2 | 4,402.5 | 1,701.4 | 2.59× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,830.6 | 3,018.8 | 2.59× faster |
| shape | 3 elements | 185.3 | 71.3 | 2.60× faster |
| bool | scalar 3 | 189.3 | 72.8 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,844.0 | 4,936.0 | 2.60× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,367.0 | 907.0 | 2.61× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,367.0 | 907.0 | 2.61× faster |
| Output reuse: multiply | 8 × 3, float64 | 476.1 | 182.4 | 2.61× faster |
| Output reuse: fmin | 8 × 3, float64 | 476.1 | 182.4 | 2.61× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,367.5 | 907.0 | 2.61× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,233.0 | 851.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,115.5 | 806.0 | 2.62× faster |
| eye | 32 × 32 | 967.2 | 368.1 | 2.63× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,013.1 | 385.0 | 2.63× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,727.0 | 1,411.0 | 2.64× faster |
| around.decimals | 3 elements | 1,554.8 | 588.6 | 2.64× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,727.0 | 1,410.0 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,727.0 | 1,410.0 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,727.5 | 1,410.0 | 2.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,728.0 | 1,410.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,095.5 | 4,936.0 | 2.65× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,089.6 | 786.9 | 2.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,417.0 | 907.0 | 2.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,417.0 | 907.0 | 2.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,417.0 | 907.0 | 2.66× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,417.0 | 907.0 | 2.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,417.5 | 907.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,418.0 | 907.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,418.0 | 907.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,418.0 | 907.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,447.0 | 2,418.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,417.0 | 906.5 | 2.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 906.5 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,267.0 | 6,427.6 | 2.69× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,166.0 | 806.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,491.5 | 4,634.0 | 2.70× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,935.4 | 717.8 | 2.70× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,871.0 | 1,063.0 | 2.70× faster |
| reshape | 1,024 elements | 502.2 | 185.8 | 2.70× faster |
| Array method: any | 3 elements | 722.7 | 267.2 | 2.70× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,317.0 | 856.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,317.0 | 856.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,548.0 | 2,418.0 | 2.71× faster |
| squared distance | 1,024 elements | 1,231.6 | 453.1 | 2.72× faster |
| transpose | 1 × 3 | 311.4 | 114.5 | 2.72× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,468.0 | 907.0 | 2.72× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,999.2 | 733.7 | 2.72× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,022.0 | 1,108.0 | 2.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,022.0 | 1,108.0 | 2.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,022.5 | 1,108.0 | 2.73× faster |
| full | 1,024 elements | 657.9 | 240.6 | 2.73× faster |
| array equiv | 3 elements | 1,009.9 | 369.1 | 2.74× faster |
| integer operator.positive | 3 elements, int64 | 234.4 | 85.6 | 2.74× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,344.8 | 856.0 | 2.74× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,727.0 | 1,360.0 | 2.74× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 293.3 | 107.0 | 2.74× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,083.9 | 395.1 | 2.74× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,339.0 | 851.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,216.0 | 806.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,216.0 | 806.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,216.0 | 806.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,216.0 | 806.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,216.0 | 806.0 | 2.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,216.0 | 806.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,216.0 | 806.0 | 2.75× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,324.0 | 1,209.0 | 2.75× faster |
| Arguments: reshape copy | 8 × 3, float64 | 724.3 | 263.4 | 2.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,433.0 | 1,612.0 | 2.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,432.0 | 1,611.5 | 2.75× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,217.0 | 806.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,217.0 | 806.0 | 2.75× faster |
| integer operator.add | 3 elements, int64 | 275.9 | 100.3 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,491.0 | 4,533.0 | 2.76× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,393.1 | 505.1 | 2.76× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,009.8 | 728.4 | 2.76× faster |
| bool | scalar 1,024 | 191.3 | 69.3 | 2.76× faster |
| Output reuse: not equal | 8 × 3, float64 | 476.1 | 172.3 | 2.76× faster |
| Output reuse: greater equal | 8 × 3, float64 | 476.2 | 172.3 | 2.76× faster |
| Output reuse: equal | 8 × 3, float64 | 476.1 | 172.2 | 2.76× faster |
| Output reuse: less equal | 8 × 3, float64 | 476.1 | 172.2 | 2.76× faster |
| Output reuse: greater | 8 × 3, float64 | 476.2 | 172.2 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,627.0 | 1,310.0 | 2.77× faster |
| integer operator.absolute | 3 elements, int64 | 242.0 | 87.4 | 2.77× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,626.0 | 1,309.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,627.0 | 1,309.0 | 2.77× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,445.8 | 882.6 | 2.77× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,518.0 | 907.0 | 2.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,447.0 | 2,317.0 | 2.78× faster |
| Output reuse: less | 8 × 3, float64 | 481.2 | 172.2 | 2.79× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,052.0 | 2,518.5 | 2.80× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,677.0 | 1,310.0 | 2.81× faster |
| Arguments: interp period | 512 elements | 9,248.9 | 3,292.4 | 2.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,266.5 | 806.0 | 2.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,533.0 | 1,612.0 | 2.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,533.0 | 1,612.0 | 2.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,267.0 | 806.0 | 2.81× faster |
| 2D vector negation | pre-existing rows | 240.3 | 85.4 | 2.81× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,122.5 | 1,108.0 | 2.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,123.0 | 1,108.0 | 2.82× faster |
| 3D vector negation | pre-existing rows | 243.2 | 86.2 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,506.0 | 5,138.0 | 2.82× faster |
| diff | 1,024 elements | 1,566.8 | 554.4 | 2.83× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,548.0 | 2,316.0 | 2.83× faster |
| random.randint | 1,024 elements | 8,436.8 | 2,982.0 | 2.83× faster |
| eye | 2 × 2 | 747.8 | 264.2 | 2.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,425.0 | 1,209.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,417.5 | 2.83× faster |
| amin | 1,024 elements | 1,006.4 | 355.0 | 2.83× faster |
| searchsorted | 1,024 elements | 8,993.7 | 3,169.8 | 2.84× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 547.0 | 192.5 | 2.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,727.0 | 1,310.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,727.0 | 1,310.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,727.0 | 1,309.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,727.0 | 1,309.0 | 2.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,727.0 | 1,309.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,727.5 | 1,309.0 | 2.85× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,346.5 | 2,216.0 | 2.86× faster |
| sort | 3 elements, non-monotonic | 548.4 | 191.3 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,316.0 | 806.0 | 2.87× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,446.0 | 851.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,317.0 | 806.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,317.0 | 806.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,317.0 | 806.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,317.0 | 806.0 | 2.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,317.0 | 806.0 | 2.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,317.0 | 806.0 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,317.0 | 806.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,317.0 | 806.0 | 2.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,475.0 | 1,208.0 | 2.88× faster |
| clip | 1,024 elements | 1,631.3 | 565.7 | 2.88× faster |
| ones | 1,024 elements | 784.5 | 271.8 | 2.89× faster |
| integer operator.multiply | 3 elements, int64 | 271.5 | 94.0 | 2.89× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,921.0 | 1,007.0 | 2.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,606.0 | 2,619.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,224.0 | 1,109.0 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,447.0 | 2,216.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,224.0 | 1,108.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,525.5 | 1,209.0 | 2.92× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,577.0 | 3,626.0 | 2.92× faster |
| Output reuse: stack | 8 × 3, float64 | 1,479.0 | 506.5 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,367.0 | 806.0 | 2.94× faster |
| Output reuse: cos | 8 × 3, float64 | 840.8 | 283.6 | 2.96× faster |
| Arguments: unique equal nan | 512 elements | 7,121.6 | 2,400.9 | 2.97× faster |
| Output reuse: arccos | 8 × 3, float64 | 901.6 | 303.9 | 2.97× faster |
| trace | 32 × 32 | 762.3 | 256.1 | 2.98× faster |
| reshape | 3 elements | 526.3 | 176.8 | 2.98× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,105.6 | 707.2 | 2.98× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,598.0 | 2,216.0 | 2.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,051.0 | 2,367.5 | 2.98× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,661.3 | 557.1 | 2.98× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,928.5 | 1,310.0 | 3.00× faster |
| integer operator.negative | 1,024 elements, int64 | 780.3 | 260.1 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,648.5 | 2,216.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,649.0 | 2,216.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,929.0 | 1,309.0 | 3.00× faster |
| array equal | 3 elements | 825.1 | 274.7 | 3.00× faster |
| intp | scalar 3 | 215.9 | 71.8 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,067.0 | 5,339.0 | 3.01× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,585.3 | 526.7 | 3.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,908.0 | 2,619.0 | 3.02× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,841.1 | 7,556.6 | 3.02× faster |
| Output reuse: clip | 8 × 3, float64 | 1,256.1 | 415.4 | 3.02× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,734.0 | 1,561.0 | 3.03× faster |
| int64 | scalar 1,024 | 219.5 | 72.3 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,958.5 | 2,619.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,655.5 | 2,518.0 | 3.04× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,749.0 | 2,216.0 | 3.05× faster |
| int64 | scalar 3 | 215.9 | 70.8 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,362.0 | 5,037.0 | 3.05× faster |
| Output reuse: log2 | 8 × 3, float64 | 835.8 | 273.5 | 3.06× faster |
| matmul | 1,024 elements | 920.2 | 301.1 | 3.06× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,956.6 | 638.0 | 3.07× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,041.9 | 1,316.9 | 3.07× faster |
| Output reuse: sin | 8 × 3, float64 | 871.2 | 283.6 | 3.07× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 705.0 | 3.07× faster |
| stack | 1,024 elements | 1,771.6 | 576.6 | 3.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,029.0 | 1,309.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,757.0 | 2,519.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,727.0 | 1,209.0 | 3.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,455.0 | 2,417.0 | 3.08× faster |
| frombuffer.offset | 3 elements | 409.3 | 132.6 | 3.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,425.0 | 1,108.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,425.0 | 1,108.0 | 3.09× faster |
| Array protocol: iter | 1,024 int64 elements | 22,970.8 | 7,427.5 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,122.5 | 1,008.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,245.5 | 2,015.0 | 3.10× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,033.2 | 4,847.3 | 3.10× faster |
| Output reuse: tan | 8 × 3, float64 | 881.3 | 283.7 | 3.11× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,951.3 | 627.4 | 3.11× faster |
| Output reuse: log | 8 × 3, float64 | 851.0 | 273.6 | 3.11× faster |
| Arguments: std correction | 512 × 3, float64 | 15,048.4 | 4,837.2 | 3.11× faster |
| fliplr | 1,024 elements | 275.2 | 88.4 | 3.11× faster |
| Array method: sum | 1,024 elements | 525.2 | 168.6 | 3.12× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,627.1 | 521.1 | 3.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,555.0 | 2,417.0 | 3.13× faster |
| fliplr | 3 elements | 280.2 | 89.4 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,951.0 | 2,216.0 | 3.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,432.0 | 1,410.0 | 3.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,339.5 | 744.0 | 3.14× faster |
| Array protocol: iter | 3 int64 elements | 460.4 | 146.3 | 3.15× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,167.9 | 688.8 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,130.0 | 1,310.0 | 3.15× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,185.2 | 4,811.8 | 3.16× faster |
| trace | 1 × 3 | 766.3 | 242.6 | 3.16× faster |
| full like | 1,024 elements | 816.6 | 258.1 | 3.16× faster |
| divmod | 3 elements | 541.7 | 170.8 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,418.0 | 755.0 | 3.20× faster |
| nanmin | 1,024 elements, finite/NaN | 1,752.1 | 546.9 | 3.20× faster |
| isneginf | 1,024 elements | 1,086.7 | 339.0 | 3.21× faster |
| frombuffer.offset | 1,024 elements | 421.3 | 131.1 | 3.21× faster |
| Output reuse: sum | 512 × 3, float64 | 4,811.8 | 1,494.2 | 3.22× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,218.5 | 688.8 | 3.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,922.0 | 907.0 | 3.22× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,303.0 | 2,266.5 | 3.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,231.0 | 1,310.0 | 3.23× faster |
| all | 1,024 elements | 1,334.0 | 413.0 | 3.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,231.0 | 1,309.5 | 3.23× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,231.0 | 1,309.0 | 3.23× faster |
| Arguments: index range | 8 × 3, float64 | 1,474.0 | 455.9 | 3.23× faster |
| positive | 1,024 elements | 632.2 | 195.4 | 3.24× faster |
| round | 1,024 elements | 902.3 | 278.6 | 3.24× faster |
| broadcast arrays | 3 elements | 916.0 | 282.7 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,928.5 | 1,209.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,548.0 | 2,015.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,929.0 | 1,209.0 | 3.25× faster |
| Output reuse: log10 | 8 × 3, float64 | 921.9 | 283.6 | 3.25× faster |
| flatnonzero | 3 elements | 744.7 | 229.0 | 3.25× faster |
| Array protocol: repr | 1,024 int64 elements | 18,472.6 | 5,639.7 | 3.28× faster |
| Output reuse: std | 512 × 3, float64 | 14,860.9 | 4,533.3 | 3.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,130.0 | 1,259.0 | 3.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,317.0 | 705.0 | 3.29× faster |
| Array method: any | 1,024 elements | 869.8 | 263.7 | 3.30× faster |
| diff | 3 elements | 1,346.4 | 407.8 | 3.30× faster |
| nanmax | 1,024 elements, finite/NaN | 1,733.0 | 524.3 | 3.31× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 471.4 | 142.1 | 3.32× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,610.7 | 786.9 | 3.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,262.0 | 4,583.5 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,029.0 | 1,209.0 | 3.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,030.0 | 1,209.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.0 | 2,065.5 | 3.34× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,404.0 | 2,216.0 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,382.0 | 1,309.5 | 3.35× faster |
| moveaxis | 1 × 3 | 2,000.7 | 595.6 | 3.36× faster |
| broadcast arrays | 1,024 elements | 899.4 | 267.7 | 3.36× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 851.0 | 253.2 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,727.0 | 1,108.5 | 3.36× faster |
| cumprod | 1,024 elements | 3,779.2 | 1,123.5 | 3.36× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,094.1 | 324.2 | 3.37× faster |
| moveaxis | 16 × 64 | 1,971.1 | 584.0 | 3.38× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 461.6 | 136.7 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,929.0 | 1,158.0 | 3.39× faster |
| intp | scalar 1,024 | 218.5 | 64.3 | 3.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,425.0 | 1,007.0 | 3.40× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,063.0 | 606.1 | 3.40× faster |
| Array method: sum | 3 elements | 357.2 | 104.8 | 3.41× faster |
| random.rand | 3 elements | 433.9 | 127.1 | 3.41× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,924.7 | 563.6 | 3.42× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,130.0 | 1,209.0 | 3.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,130.0 | 1,209.0 | 3.42× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,130.0 | 1,209.0 | 3.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,130.0 | 1,208.0 | 3.42× faster |
| Arguments: full like shape | 8 × 3, float64 | 780.0 | 227.9 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,950.5 | 2,015.0 | 3.45× faster |
| around | 1,024 elements | 880.8 | 254.6 | 3.46× faster |
| Arguments: ones like shape | 8 × 3, float64 | 911.7 | 263.4 | 3.46× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,139.7 | 329.2 | 3.46× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,956.7 | 563.6 | 3.47× faster |
| Arguments: searchsorted right | 512 elements | 810.4 | 233.0 | 3.48× faster |
| matmul | 3 elements | 518.0 | 148.9 | 3.48× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,892.8 | 542.4 | 3.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,937.0 | 1,410.0 | 3.50× faster |
| Output reuse: negative | 8 × 3, float64 | 699.0 | 197.6 | 3.54× faster |
| distance | 1,024 elements | 1,705.6 | 481.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,929.0 | 1,108.0 | 3.55× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,929.0 | 1,108.0 | 3.55× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,929.0 | 1,108.0 | 3.55× faster |
| linspace: dtype=float64 | 512 samples | 3,519.9 | 989.0 | 3.56× faster |
| meshgrid | two 32-element vectors | 7,597.6 | 2,129.8 | 3.57× faster |
| outer | 1,024 elements | 7,435.9 | 2,075.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,699.0 | 1,864.0 | 3.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,921.0 | 806.0 | 3.62× faster |
| dot | 1,024 elements | 738.6 | 203.8 | 3.62× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,850.3 | 510.4 | 3.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,922.0 | 806.0 | 3.63× faster |
| Output reuse: argmax | 8 × 3, float64 | 810.4 | 222.9 | 3.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,029.0 | 1,108.0 | 3.64× faster |
| stack | 3 elements | 1,309.9 | 359.2 | 3.65× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,445.9 | 670.0 | 3.65× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,708.3 | 1,560.0 | 3.66× faster |
| vecdot | 3 elements | 408.8 | 111.5 | 3.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,648.0 | 1,813.0 | 3.67× faster |
| ravel multi index | 3 elements | 619.2 | 168.7 | 3.67× faster |
| ix  | 1,024 elements | 1,662.1 | 451.3 | 3.68× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,023.0 | 2,719.5 | 3.69× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,417.5 | 655.0 | 3.69× faster |
| Output reuse: positive | 8 × 3, float64 | 714.1 | 192.5 | 3.71× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,018.0 | 273.6 | 3.72× faster |
| take | 3 elements | 647.3 | 173.8 | 3.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,130.0 | 1,108.0 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,130.0 | 1,108.0 | 3.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 516.9 | 138.5 | 3.73× faster |
| identity | 32 × 32 | 1,390.6 | 372.6 | 3.73× faster |
| broadcast shapes | 1,024 elements | 883.4 | 236.5 | 3.74× faster |
| rollaxis | 16 × 64 | 503.2 | 134.6 | 3.74× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,120.8 | 1,367.5 | 3.74× faster |
| Output reuse: isneginf | 8 × 3, float64 | 759.8 | 202.6 | 3.75× faster |
| linspace: retstep=True | 512 samples | 3,291.3 | 877.3 | 3.75× faster |
| rollaxis | 1 × 3 | 502.2 | 133.6 | 3.76× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 507.9 | 135.1 | 3.76× faster |
| 2D vector addition | existing row, tuple as right operand | 423.5 | 112.6 | 3.76× faster |
| squared length | 1,024 elements | 764.7 | 203.2 | 3.76× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,961.9 | 521.1 | 3.76× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,945.0 | 516.6 | 3.77× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,126.4 | 829.5 | 3.77× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,489.2 | 395.0 | 3.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,180.5 | 1,108.0 | 3.77× faster |
| Output reuse: mean | 512 × 3, float64 | 6,042.7 | 1,600.6 | 3.78× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,136.0 | 1,357.4 | 3.78× faster |
| 2D vector addition | indexed row, tuple as left operand | 513.0 | 135.3 | 3.79× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,822.0 | 1,271.3 | 3.79× faster |
| broadcast shapes | 3 elements | 900.4 | 237.0 | 3.80× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 502.4 | 132.0 | 3.81× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,227.8 | 584.9 | 3.81× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 505.9 | 132.7 | 3.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 524.7 | 137.5 | 3.82× faster |
| nonzero | 1,024 elements | 2,160.4 | 564.5 | 3.83× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,956.6 | 510.4 | 3.83× faster |
| integer operator.matmul | 3 elements, int64 | 452.3 | 117.9 | 3.84× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,074.0 | 2,619.0 | 3.85× faster |
| 2D vector addition | indexed row, tuple as right operand | 512.2 | 133.0 | 3.85× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 498.0 | 129.1 | 3.86× faster |
| hstack | 1,024 elements | 1,294.2 | 335.1 | 3.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,307.6 | 595.5 | 3.88× faster |
| 3D vector addition | indexed row, tuple as left operand | 528.2 | 136.3 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 520.9 | 134.4 | 3.88× faster |
| ix  | 3 elements | 1,615.3 | 415.8 | 3.88× faster |
| identity | 2 × 2 | 1,107.8 | 283.7 | 3.90× faster |
| zeros like: dtype=bool | 8 elements | 872.0 | 223.3 | 3.91× faster |
| Output reuse: argmin | 8 × 3, float64 | 830.7 | 212.7 | 3.91× faster |
| flatnonzero | 1,024 elements | 2,542.1 | 650.8 | 3.91× faster |
| full like | 3 elements | 553.9 | 141.6 | 3.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 521.8 | 133.3 | 3.91× faster |
| where | 3 elements | 488.4 | 124.6 | 3.92× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,215.6 | 309.0 | 3.93× faster |
| ones like | 1,024 elements | 955.2 | 242.6 | 3.94× faster |
| Output reuse: sqrt | 8 × 3, float64 | 678.8 | 172.3 | 3.94× faster |
| radians | 1,024 elements | 1,202.1 | 304.8 | 3.94× faster |
| linspace: dtype=int64 | 512 samples | 4,274.9 | 1,079.4 | 3.96× faster |
| 2D vector addition | existing row, tuple as left operand | 425.1 | 107.2 | 3.97× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,205.5 | 303.9 | 3.97× faster |
| expand dims | 3 elements | 1,155.5 | 290.8 | 3.97× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 424.8 | 106.8 | 3.98× faster |
| operator.matmul | 1,024 elements | 796.5 | 199.9 | 3.98× faster |
| full | 3 elements | 450.5 | 113.0 | 3.99× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,337.2 | 334.3 | 4.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,020.1 | 755.0 | 4.00× faster |
| expand dims | 1,024 elements | 1,159.6 | 288.8 | 4.02× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 534.5 | 132.9 | 4.02× faster |
| Output reuse: radians | 512 × 3, float64 | 1,676.5 | 415.4 | 4.04× faster |
| Output reuse: var | 512 × 3, float64 | 14,319.1 | 3,545.6 | 4.04× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 419.5 | 103.7 | 4.05× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 192.4 | 4.05× faster |
| broadcast to | 1,024 elements | 1,579.9 | 387.7 | 4.08× faster |
| zeros like: dtype=int | 8 elements | 872.0 | 212.6 | 4.10× faster |
| unique: return index | 512 elements | 8,650.8 | 2,105.6 | 4.11× faster |
| inner | 1,024 elements | 823.6 | 199.9 | 4.12× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 423.6 | 102.8 | 4.12× faster |
| Output reuse: abs | 8 × 3, float64 | 688.8 | 167.1 | 4.12× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 921.8 | 222.9 | 4.14× faster |
| integer divide | 3 elements, int64 | 515.0 | 124.3 | 4.14× faster |
| deg2rad | 1,024 elements | 1,259.4 | 303.7 | 4.15× faster |
| 2D vector subtraction | existing row, tuple as right operand | 428.4 | 103.2 | 4.15× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,052.1 | 972.5 | 4.17× faster |
| Arguments: var correction | 512 × 3, float64 | 14,521.7 | 3,484.8 | 4.17× faster |
| 2D vector subtraction | existing row, tuple as left operand | 436.0 | 104.5 | 4.17× faster |
| broadcast to | 3 elements | 1,600.0 | 382.7 | 4.18× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,486.1 | 3,464.5 | 4.18× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,031.8 | 962.3 | 4.19× faster |
| integer true divide | 3 elements, int64 | 521.1 | 124.2 | 4.20× faster |
| linspace: dtype=bool | 512 samples | 3,615.6 | 861.3 | 4.20× faster |
| zeros like: dtype=float | 8 elements | 893.3 | 212.6 | 4.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 444.9 | 105.6 | 4.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,253.7 | 7,406.6 | 4.22× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 422.2 | 99.9 | 4.23× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,623.0 | 3,459.5 | 4.23× faster |
| Array method: all | 3 elements | 606.8 | 143.0 | 4.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,425.0 | 806.0 | 4.25× faster |
| integer operator.true divide | 3 elements, int64 | 502.9 | 118.2 | 4.25× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,487.7 | 1,053.5 | 4.26× faster |
| isposinf | 1,024 elements | 1,361.4 | 319.4 | 4.26× faster |
| 3D vector subtraction | existing row, tuple as left operand | 446.9 | 104.6 | 4.27× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,738.0 | 7,194.1 | 4.27× faster |
| 3D vector addition | existing row, tuple as right operand | 444.2 | 103.6 | 4.29× faster |
| dot | 3 elements | 347.5 | 80.7 | 4.31× faster |
| 3D vector addition | indexed row, tuple as right operand | 542.5 | 125.9 | 4.31× faster |
| array split | 1,024 elements | 4,268.6 | 988.3 | 4.32× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.6 | 103.0 | 4.33× faster |
| zeros like: dtype=bool | 512 elements | 946.4 | 218.0 | 4.34× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,551.8 | 813.5 | 4.37× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,821.9 | 1,099.1 | 4.39× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,101.3 | 1,615.8 | 4.39× faster |
| cumsum | 1,024 elements | 3,801.1 | 863.8 | 4.40× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 443.5 | 100.0 | 4.44× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,605.3 | 584.9 | 4.45× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,534.7 | 344.4 | 4.46× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 464.1 | 103.6 | 4.48× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,041.2 | 2,015.9 | 4.48× faster |
| Output reuse: amax | 512 × 3, float64 | 8,478.9 | 1,884.2 | 4.50× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,488.4 | 552.9 | 4.50× faster |
| 3D vector addition | existing row, tuple as left operand | 448.8 | 99.3 | 4.52× faster |
| 2D vector cross product | pre-existing rows | 331.2 | 73.0 | 4.54× faster |
| array split | 3 elements | 3,735.8 | 820.6 | 4.55× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,955.1 | 3,495.0 | 4.57× faster |
| interp | 3 elements | 543.4 | 119.0 | 4.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,823.8 | 6,311.4 | 4.57× faster |
| operator.matmul | 3 elements | 395.2 | 86.4 | 4.57× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,791.6 | 1,043.5 | 4.59× faster |
| repeat | 3 elements | 631.3 | 137.1 | 4.60× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,978.4 | 6,066.8 | 4.61× faster |
| meshgrid | two 3-element vectors | 6,915.6 | 1,498.0 | 4.62× faster |
| split | 1,024 elements | 4,779.8 | 1,033.0 | 4.63× faster |
| zeros like: dtype=int | 512 elements | 1,084.7 | 234.0 | 4.64× faster |
| split | 3 elements | 4,225.9 | 910.0 | 4.64× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 485.4 | 104.3 | 4.65× faster |
| std | 1,024 elements | 5,690.8 | 1,220.3 | 4.66× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 629.9 | 134.5 | 4.68× faster |
| Array method: mean | 1,024 elements | 1,525.1 | 322.4 | 4.73× faster |
| inner | 3 elements | 440.4 | 92.4 | 4.77× faster |
| 3D vector dot product | pre-existing rows | 353.7 | 73.9 | 4.79× faster |
| interp.unordered | 3 elements | 507.7 | 106.0 | 4.79× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,651.3 | 344.4 | 4.79× faster |
| degrees | 1,024 elements | 1,188.0 | 246.1 | 4.83× faster |
| rad2deg | 1,024 elements | 1,191.0 | 246.6 | 4.83× faster |
| 2D vector dot product | pre-existing rows | 353.8 | 73.0 | 4.85× faster |
| Arguments: index memoryview | 8 × 3, float64 | 942.2 | 192.5 | 4.89× faster |
| argwhere | 1,024 elements | 3,412.8 | 687.7 | 4.96× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,661.4 | 334.3 | 4.97× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,451.3 | 5,901.9 | 4.99× faster |
| linspace: endpoint=False | 512 samples | 3,062.6 | 611.4 | 5.01× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,461.8 | 489.1 | 5.03× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,206.6 | 5,779.7 | 5.05× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,706.4 | 5,864.7 | 5.07× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,541.7 | 5,827.5 | 5.07× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,281.8 | 5,338.3 | 5.11× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,772.8 | 344.5 | 5.15× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,159.1 | 223.3 | 5.19× faster |
| array | 1,024 elements | 18,539.4 | 3,568.5 | 5.20× faster |
| Output reuse: prod | 512 × 3, float64 | 4,396.5 | 845.9 | 5.20× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,316.9 | 253.3 | 5.20× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,894.3 | 1,691.7 | 5.26× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,627.5 | 2,014.0 | 5.28× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,223.0 | 5,327.7 | 5.30× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,881.8 | 542.3 | 5.31× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,292.1 | 5,322.4 | 5.32× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,053.5 | 197.6 | 5.33× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,137.9 | 212.7 | 5.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,943.5 | 1,108.0 | 5.36× faster |
| zeros like: dtype=float | 512 elements | 1,084.7 | 202.0 | 5.37× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,829.0 | 2,015.0 | 5.37× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,372.3 | 5,088.4 | 5.38× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,977.6 | 553.0 | 5.38× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,038.3 | 192.5 | 5.39× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,308.2 | 982.6 | 5.40× faster |
| Output reuse: isposinf | 8 × 3, float64 | 932.0 | 172.2 | 5.41× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,881.9 | 531.7 | 5.42× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,030.4 | 1,296.6 | 5.42× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,235.9 | 227.9 | 5.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,203.0 | 1,309.0 | 5.50× faster |
| squared length | 3 elements | 382.2 | 69.3 | 5.52× faster |
| diagflat | 32 elements | 2,439.1 | 441.9 | 5.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,253.0 | 1,309.5 | 5.54× faster |
| 3D vector squared length | pre-existing rows | 386.0 | 69.4 | 5.56× faster |
| Arguments: unique options | 512 elements | 16,279.3 | 2,892.1 | 5.63× faster |
| determinant | 32 × 32 | 6,032.2 | 1,070.2 | 5.64× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,600.5 | 283.6 | 5.64× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,806.8 | 851.0 | 5.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,404.0 | 1,309.0 | 5.66× faster |
| linalg.det | 32 × 32 | 6,044.3 | 1,063.7 | 5.68× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,811.8 | 840.8 | 5.72× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,053.5 | 182.4 | 5.78× faster |
| 2D vector squared length | pre-existing rows | 397.4 | 68.7 | 5.78× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,705.9 | 3,041.4 | 5.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,656.0 | 1,309.0 | 5.85× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,894.6 | 1,861.0 | 5.85× faster |
| ravel multi index | 1,024 elements | 3,679.0 | 624.2 | 5.89× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,034.0 | 511.5 | 5.93× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,803.2 | 303.9 | 5.93× faster |
| cross | 1,024 × 3 | 19,518.8 | 3,269.8 | 5.97× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,426.2 | 405.2 | 5.99× faster |
| Array method: mean | 3 elements | 1,384.5 | 231.0 | 5.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,857.0 | 1,310.0 | 6.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,857.0 | 1,310.0 | 6.00× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,403.7 | 234.0 | 6.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,674.4 | 445.7 | 6.00× faster |
| Array protocol: contains | 1,024 int64 elements | 1,233.8 | 205.6 | 6.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,271.0 | 2,376.7 | 6.00× faster |
| ones like | 3 elements | 709.1 | 117.5 | 6.03× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,005.8 | 329.2 | 6.09× faster |
| Output reuse: sum | 8 × 3, float64 | 1,367.5 | 222.9 | 6.14× faster |
| around | 3 elements | 716.1 | 116.0 | 6.17× faster |
| argmax | 3 elements | 765.8 | 124.0 | 6.18× faster |
| argmin | 3 elements | 763.8 | 123.0 | 6.21× faster |
| Output reuse: amin | 512 × 3, float64 | 8,570.1 | 1,377.8 | 6.22× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,393.0 | 223.4 | 6.24× faster |
| Output reuse: prod | 8 × 3, float64 | 1,327.0 | 212.8 | 6.24× faster |
| outer | 3 elements | 1,097.3 | 174.3 | 6.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,001.0 | 1,108.0 | 6.32× faster |
| diagflat | 3 elements | 2,254.8 | 356.1 | 6.33× faster |
| unique: return index | 8 elements | 2,541.6 | 398.7 | 6.37× faster |
| searchsorted | 3 elements | 625.2 | 97.4 | 6.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,152.0 | 1,108.0 | 6.45× faster |
| Output reuse: amax | 8 × 3, float64 | 1,443.6 | 222.9 | 6.48× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,706.9 | 263.4 | 6.48× faster |
| argsort | 3 elements, non-monotonic | 859.7 | 131.6 | 6.53× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 68,303.1 | 10,421.5 | 6.55× faster |
| sum | 1,024 elements | 1,117.6 | 170.1 | 6.57× faster |
| isclose | 1,024 elements | 9,950.3 | 1,510.6 | 6.59× faster |
| Output reuse: amin | 8 × 3, float64 | 1,468.8 | 222.8 | 6.59× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,315.0 | 1,563.2 | 6.60× faster |
| Output reuse: all | 8 × 3, float64 | 1,342.3 | 202.6 | 6.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,354.0 | 1,108.0 | 6.64× faster |
| linspace: dtype=int64 | 8 samples | 3,541.1 | 531.7 | 6.66× faster |
| zeros like | 1,024 elements | 926.9 | 138.0 | 6.72× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,454.0 | 1,108.0 | 6.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,505.0 | 1,108.0 | 6.77× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,666.1 | 1,573.9 | 6.78× faster |
| nansum | 1,024 elements, finite/NaN | 4,212.9 | 618.7 | 6.81× faster |
| linspace: retstep=True | 8 samples | 2,754.2 | 404.1 | 6.82× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,555.0 | 1,108.0 | 6.82× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,196.0 | 907.0 | 6.83× faster |
| tile | 1,024 elements | 2,206.1 | 322.9 | 6.83× faster |
| random.uniform | 3 elements | 1,044.5 | 151.7 | 6.89× faster |
| ptp | 3 elements | 1,239.9 | 179.8 | 6.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,950.0 | 1,007.0 | 6.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,951.0 | 1,007.0 | 6.90× faster |
| Output reuse: any | 8 × 3, float64 | 1,408.1 | 202.6 | 6.95× faster |
| hstack | 3 elements | 915.2 | 131.1 | 6.98× faster |
| isneginf | 3 elements | 828.1 | 118.5 | 6.99× faster |
| ones | 3 elements | 600.9 | 85.9 | 7.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,346.0 | 907.0 | 7.00× faster |
| linspace | 1,024 elements | 3,239.3 | 461.4 | 7.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,857.5 | 1,109.0 | 7.09× faster |
| linspace: endpoint=False | 8 samples | 2,281.0 | 319.0 | 7.15× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,458.7 | 202.6 | 7.20× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,048.0 | 1,807.8 | 7.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,699.5 | 907.0 | 7.39× faster |
| round | 3 elements | 717.7 | 96.0 | 7.48× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,850.0 | 907.0 | 7.55× faster |
| interp.unordered | 1,024 elements | 39,042.1 | 5,167.0 | 7.56× faster |
| fabs | 1,024 elements | 1,987.7 | 259.1 | 7.67× faster |
| Arguments: interp period | 8 elements | 5,753.9 | 749.6 | 7.68× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,874.1 | 243.2 | 7.71× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,803.1 | 233.0 | 7.74× faster |
| zeros like | 3 elements | 674.2 | 86.4 | 7.80× faster |
| indices | 2 × 2 | 1,635.1 | 207.9 | 7.86× faster |
| linspace: dtype=float64 | 8 samples | 3,099.9 | 393.5 | 7.88× faster |
| allclose | 1,024 elements | 11,185.7 | 1,410.1 | 7.93× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,447.0 | 806.0 | 8.00× faster |
| amin | 3 elements | 911.5 | 113.1 | 8.06× faster |
| interp.periodic | 3 elements | 5,401.5 | 669.9 | 8.06× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,353.0 | 907.0 | 8.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,548.0 | 806.0 | 8.12× faster |
| linspace: dtype=bool | 8 samples | 3,317.8 | 404.1 | 8.21× faster |
| squared distance | 3 elements | 595.2 | 72.4 | 8.22× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,833.5 | 222.9 | 8.23× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,754.6 | 212.7 | 8.25× faster |
| 2D vector squared distance | pre-existing rows | 604.2 | 72.4 | 8.35× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,499.0 | 297.8 | 8.39× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,509.6 | 297.8 | 8.43× faster |
| isposinf | 3 elements | 1,003.4 | 118.5 | 8.47× faster |
| any | 3 elements | 1,194.2 | 140.6 | 8.49× faster |
| 3D vector squared distance | pre-existing rows | 615.3 | 72.0 | 8.55× faster |
| amax | 3 elements | 902.4 | 105.5 | 8.55× faster |
| cumsum | 3 elements | 1,022.5 | 119.5 | 8.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,951.0 | 806.0 | 8.62× faster |
| roll | 1,024 elements | 4,316.3 | 489.6 | 8.82× faster |
| prod | 3 elements | 941.6 | 106.0 | 8.88× faster |
| cumprod | 3 elements | 949.6 | 106.5 | 8.92× faster |
| sum | 3 elements | 950.4 | 106.5 | 8.92× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 17,019.6 | 1,880.2 | 9.05× faster |
| Output reuse: any | 512 × 3, float64 | 4,978.9 | 547.0 | 9.10× faster |
| linalg.norm | 3 elements | 733.8 | 79.0 | 9.29× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,884.3 | 202.7 | 9.30× faster |
| clip | 3 elements | 1,273.6 | 136.4 | 9.34× faster |
| 2D vector length (norm) | pre-existing rows | 740.0 | 79.0 | 9.37× faster |
| 3D vector length (norm) | pre-existing rows | 734.8 | 78.4 | 9.37× faster |
| any | 1,024 elements | 1,334.8 | 142.1 | 9.39× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,137.4 | 223.3 | 9.57× faster |
| mean | 1,024 elements | 1,852.6 | 191.3 | 9.68× faster |
| all | 3 elements | 1,124.7 | 116.0 | 9.70× faster |
| 3D vector distance | pre-existing rows | 1,018.2 | 102.8 | 9.90× faster |
| 2D vector distance | pre-existing rows | 1,024.7 | 103.1 | 9.94× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,098.1 | 1,579.4 | 10.19× faster |
| nansum | 3 elements, finite/NaN | 2,211.1 | 216.9 | 10.19× faster |
| distance | 3 elements | 1,047.7 | 102.5 | 10.22× faster |
| mean | 3 elements | 1,664.8 | 161.7 | 10.30× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 9,049.6 | 861.4 | 10.51× faster |
| Output reuse: mean | 8 × 3, float64 | 2,390.8 | 222.9 | 10.73× faster |
| Output reuse: all | 512 × 3, float64 | 5,125.9 | 425.5 | 12.05× faster |
| random.randint | 3 elements | 2,505.4 | 202.4 | 12.38× faster |
| unique: axis=0, return counts | 512 × 2 | 144,395.6 | 11,612.4 | 12.43× faster |
| linalg.det | 3 × 3 | 1,451.4 | 114.5 | 12.68× faster |
| roll | 3 elements | 4,032.6 | 317.4 | 12.71× faster |
| determinant | 3 × 3 | 1,483.5 | 114.9 | 12.91× faster |
| 3D vector normalization | pre-existing rows | 1,168.5 | 89.9 | 13.00× faster |
| Arguments: unique equal nan | 8 elements | 5,029.7 | 385.0 | 13.06× faster |
| unique: return counts | 8 elements | 5,423.4 | 414.8 | 13.07× faster |
| 2D vector normalization | pre-existing rows | 1,156.1 | 87.6 | 13.20× faster |
| normalize | 3 elements | 1,303.6 | 98.0 | 13.30× faster |
| tile | 3 elements | 1,895.3 | 142.1 | 13.34× faster |
| linspace | 3 elements | 2,518.7 | 188.5 | 13.36× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,861.8 | 212.8 | 13.45× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,337.2 | 606.1 | 13.76× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,475.4 | 385.0 | 14.22× faster |
| Output reuse: var | 8 × 3, float64 | 5,358.9 | 374.8 | 14.30× faster |
| Output reuse: std | 8 × 3, float64 | 5,683.0 | 395.1 | 14.38× faster |
| unique: axis=0, return index | 512 × 2 | 148,925.7 | 10,325.8 | 14.42× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,703.3 | 385.0 | 14.81× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,219.8 | 616.8 | 14.95× faster |
| nanmax | 3 elements, finite/NaN | 1,646.7 | 109.0 | 15.11× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 155,082.9 | 10,166.2 | 15.25× faster |
| Arguments: std correction | 8 × 3, float64 | 5,617.1 | 364.7 | 15.40× faster |
| nanmin | 3 elements, finite/NaN | 1,638.6 | 106.0 | 15.46× faster |
| Array protocol: contains | 3 int64 elements | 1,055.0 | 68.0 | 15.51× faster |
| argwhere | 3 elements | 1,712.9 | 106.0 | 16.16× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,434.9 | 334.3 | 16.26× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,544.9 | 11,107.8 | 17.33× faster |
| Arguments: unique options | 8 elements | 8,843.7 | 496.3 | 17.82× faster |
| Arguments: var correction | 8 × 3, float64 | 5,429.8 | 303.9 | 17.87× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,642.5 | 314.0 | 17.97× faster |
| std | 3 elements | 4,976.7 | 219.0 | 22.72× faster |
| unique | 3 elements | 5,217.0 | 195.4 | 26.70× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,166.3 | 643.2 | 29.80× faster |
| isclose | 3 elements | 8,204.7 | 261.1 | 31.42× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,623.8 | 701.8 | 33.66× faster |
| unique: axis=0, return index | 8 × 2 | 16,849.8 | 457.2 | 36.85× faster |
| unique: axis=0, return counts | 8 × 2 | 18,748.1 | 457.3 | 41.00× faster |
| allclose | 3 elements | 9,291.0 | 127.6 | 72.81× faster |
| 3D vector cross product | pre-existing rows | 10,920.8 | 90.3 | 120.94× faster |
| cross | 3 elements | 11,041.7 | 91.1 | 121.20× faster |
| Array protocol: repr | 3 int64 elements | 13,700.0 | 107.1 | 127.92× faster |
| coplanar | 4 points | 12,975.0 | 51.7 | 250.97× faster |
| coplanar | 1,024 points | 657,611.6 | 972.7 | 676.07× faster |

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
