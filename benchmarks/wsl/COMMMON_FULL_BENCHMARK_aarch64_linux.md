# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 18:01 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1932/1997**
Median nvarray vs NumPy: **2.00× faster** · Average nvarray vs NumPy: **3.43× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: sinh **NumPy wins** | 8 × 3, float64 | 472.8 | 1,800.0 | 3.81× slower |
| Output reuse: ceil **NumPy wins** | 8 × 3, float64 | 284.8 | 971.2 | 3.41× slower |
| Output reuse: trunc **NumPy wins** | 8 × 3, float64 | 325.5 | 1,047.5 | 3.22× slower |
| Output reuse: floor **NumPy wins** | 8 × 3, float64 | 335.6 | 976.2 | 2.91× slower |
| Arguments: clip aliases **NumPy wins** | 512 × 3, float64 | 2,145.7 | 4,698.3 | 2.19× slower |
| Arguments: zeros like shape **NumPy wins** | 512 × 3, float64 | 1,006.8 | 2,201.6 | 2.19× slower |
| Output reuse: logical not **NumPy wins** | 8 × 3, float64 | 294.9 | 600.0 | 2.03× slower |
| Output reuse: radians **NumPy wins** | 8 × 3, float64 | 305.1 | 589.9 | 1.93× slower |
| Output reuse: square **NumPy wins** | 8 × 3, float64 | 284.7 | 539.0 | 1.89× slower |
| Arguments: ones like shape **NumPy wins** | 512 × 3, float64 | 1,169.5 | 2,196.6 | 1.88× slower |
| Output reuse: clip **NumPy wins** | 512 × 3, float64 | 1,739.0 | 3,193.2 | 1.84× slower |
| Output reuse: degrees **NumPy wins** | 8 × 3, float64 | 345.8 | 630.5 | 1.82× slower |
| Output reuse: round **NumPy wins** | 512 × 3, float64 | 966.1 | 1,759.3 | 1.82× slower |
| Array method: min **NumPy wins** | 1,024 elements | 454.8 | 803.5 | 1.77× slower |
| Array method: max **NumPy wins** | 1,024 elements | 464.5 | 820.5 | 1.77× slower |
| Output reuse: signbit **NumPy wins** | 8 × 3, float64 | 274.6 | 477.9 | 1.74× slower |
| Output reuse: isnan **NumPy wins** | 8 × 3, float64 | 289.8 | 478.0 | 1.65× slower |
| Output reuse: fabs **NumPy wins** | 8 × 3, float64 | 300.0 | 478.0 | 1.59× slower |
| Output reuse: std **NumPy wins** | 512 × 3, float64 | 15,045.7 | 23,959.2 | 1.59× slower |
| Output reuse: vecdot **NumPy wins** | 512 × 3, float64 | 2,766.1 | 4,235.6 | 1.53× slower |
| Output reuse: sign **NumPy wins** | 8 × 3, float64 | 345.8 | 498.3 | 1.44× slower |
| Output reuse: rint **NumPy wins** | 8 × 3, float64 | 325.5 | 467.8 | 1.44× slower |
| Output reuse: isfinite **NumPy wins** | 8 × 3, float64 | 335.6 | 478.0 | 1.42× slower |
| divide **NumPy wins** | 1,024 elements | 457.0 | 633.8 | 1.39× slower |
| Output reuse: isinf **NumPy wins** | 8 × 3, float64 | 345.7 | 478.0 | 1.38× slower |
| true divide **NumPy wins** | 1,024 elements | 466.7 | 642.5 | 1.38× slower |
| Output reuse: multiply **NumPy wins** | 8 × 3, float64 | 406.8 | 539.0 | 1.32× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,310.0 | 1,636.2 | 1.25× slower |
| ptp **NumPy wins** | 1,024 elements | 1,565.6 | 1,923.5 | 1.23× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,056.1 | 1,288.4 | 1.22× slower |
| Output reuse: divide **NumPy wins** | 8 × 3, float64 | 457.6 | 549.1 | 1.20× slower |
| fmin.different **NumPy wins** | 1,024 elements | 436.8 | 521.2 | 1.19× slower |
| Output reuse: var **NumPy wins** | 512 × 3, float64 | 14,567.8 | 17,247.3 | 1.18× slower |
| fmin **NumPy wins** | 1,024 elements | 470.3 | 556.8 | 1.18× slower |
| Output reuse: subtract **NumPy wins** | 8 × 3, float64 | 478.0 | 539.0 | 1.13× slower |
| Output reuse: add **NumPy wins** | 8 × 3, float64 | 488.1 | 549.1 | 1.12× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,108.0 | 12,420.0 | 1.12× slower |
| fmax **NumPy wins** | 1,024 elements | 469.8 | 523.7 | 1.11× slower |
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 152.6 | 167.9 | 1.10× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,009.5 | 1,110.5 | 1.10× slower |
| 2D arccos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,010.0 | 1,111.0 | 1.10× slower |
| 2D log10 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,111.0 | 1,212.0 | 1.09× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 9,589.8 | 10,454.2 | 1.09× slower |
| 2D arcsinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,212.0 | 1,313.0 | 1.08× slower |
| 2D sinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,212.0 | 1,312.0 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 8,330.5 | 8,987.0 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 62.5 | 1.07× slower |
| minimum **NumPy wins** | 1,024 elements | 439.0 | 468.3 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.0 | 62.5 | 1.06× slower |
| 2D tan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 1,010.0 | 1,060.0 | 1.05× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,641.5 | 15,247.0 | 1.04× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 18,730.5 | 19,387.0 | 1.04× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,258.5 | 11,612.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 59.0 | 60.5 | 1.03× slower |
| maximum **NumPy wins** | 1,024 elements | 461.2 | 468.4 | 1.02× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 422.0 | 427.1 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 60.5 | 61.0 | 1.01× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 12,319.0 | 12,420.0 | 1.01× slower |
| 2D remainder with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 8,633.5 | 8,684.0 | 1.01× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,599.0 | 20,700.0 | 1.00× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 10,805.0 | 10,854.5 | 1.00× slower |
| log10 **NumPy wins** | 1,024 elements | 5,281.0 | 5,290.7 | 1.00× slower |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,827.0 | 2,827.0 | same speed |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,010.0 | 1,010.0 | same speed |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 707.0 | 707.0 | same speed |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,833.0 | 13,732.5 | 1.01× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 125.6 | 124.6 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 53.4 | 52.9 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,096.0 | 14,944.5 | 1.01× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,391.0 | 9,290.0 | 1.01× faster |
| Output reuse: rint | 512 × 3, float64 | 442.4 | 437.3 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,488.0 | 19,236.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 53.6 | 52.9 | 1.01× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,511.0 | 11,309.0 | 1.02× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,675.5 | 2,625.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,733.9 | 7,586.4 | 1.02× faster |
| Array method: tolist | 3 elements | 128.0 | 125.5 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,896.0 | 9,694.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,711.0 | 16,358.0 | 1.02× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,889.0 | 71,338.2 | 1.02× faster |
| sinh | 1,024 elements | 6,294.4 | 6,154.0 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,751.1 | 85,605.9 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,345.7 | 6,188.1 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,923.7 | 5,766.1 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,579.6 | 6,401.6 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,794.5 | 9,491.5 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,823.0 | 12,420.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,084.8 | 4,922.0 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,644.0 | 5,461.0 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,964.0 | 16,408.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,814.0 | 11,410.0 | 1.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,828.0 | 2,726.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,218.0 | 11,763.5 | 1.04× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,464.4 | 10,072.9 | 1.04× faster |
| arcsinh | 1,024 elements | 6,683.4 | 6,431.2 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,996.5 | 9,592.5 | 1.04× faster |
| expm1 | 1,024 elements | 3,733.2 | 3,580.7 | 1.04× faster |
| arctan | 1,024 elements | 3,464.7 | 3,322.9 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,814.0 | 11,309.0 | 1.04× faster |
| arctan2 | 1,024 elements | 8,082.4 | 7,735.2 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 208.1 | 198.6 | 1.05× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,438.9 | 7,098.3 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 5,944.0 | 5,644.1 | 1.05× faster |
| arccos | 1,024 elements | 4,358.0 | 4,137.8 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 6,000.0 | 5,694.9 | 1.05× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,866.1 | 1,764.5 | 1.06× faster |
| arcsin | 1,024 elements | 4,083.5 | 3,860.8 | 1.06× faster |
| cos | 1,024 elements | 4,221.3 | 3,989.9 | 1.06× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,910.1 | 9,366.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,521.0 | 11,814.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 172.9 | 162.8 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 172.9 | 162.7 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,464.2 | 15,490.2 | 1.06× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,746.0 | 4,443.0 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 266.0 | 248.5 | 1.07× faster |
| tan | 1,024 elements | 4,362.9 | 4,074.2 | 1.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,029.0 | 2,828.0 | 1.07× faster |
| Arguments: bincount weights | 512 elements | 915.3 | 854.3 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,117.0 | 11,309.0 | 1.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,030.0 | 2,827.0 | 1.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 905.0 | 844.1 | 1.07× faster |
| sin | 1,024 elements | 3,944.1 | 3,673.4 | 1.07× faster |
| Array method: transpose | 1,024 elements | 170.3 | 158.6 | 1.07× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,542.0 | 8,886.0 | 1.07× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 427.1 | 396.6 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,218.0 | 11,309.0 | 1.08× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,338.0 | 53,838.6 | 1.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 915.2 | 844.1 | 1.08× faster |
| sin out | 512 elements | 2,292.1 | 2,110.4 | 1.09× faster |
| Array method: tobytes | 3 elements | 95.1 | 87.4 | 1.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,693.0 | 8,886.0 | 1.09× faster |
| Output reuse: sqrt | 512 × 3, float64 | 833.9 | 762.7 | 1.09× faster |
| Array method: transpose | 3 elements | 172.9 | 158.1 | 1.09× faster |
| sqrt | 1,024 elements | 525.5 | 479.0 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,431.5 | 7,674.0 | 1.10× faster |
| in-place mod | 1,024 elements | 2,237.0 | 2,034.0 | 1.10× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.0 | 1,010.0 | 1.10× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.0 | 1,010.0 | 1.10× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,111.0 | 1,010.0 | 1.10× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,111.0 | 1,010.0 | 1.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,111.0 | 1,010.0 | 1.10× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,111.0 | 1,009.0 | 1.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,111.0 | 1,009.0 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,794.0 | 8,885.0 | 1.10× faster |
| log1p | 1,024 elements | 5,203.2 | 4,708.4 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,432.6 | 66,366.3 | 1.11× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,130.0 | 2,827.0 | 1.11× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,009.5 | 909.0 | 1.11× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,009.5 | 909.0 | 1.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,030.0 | 2,726.0 | 1.11× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,003.0 | 18,883.0 | 1.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,010.0 | 908.0 | 1.11× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,208.5 | 9,997.0 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 183.0 | 162.7 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,181.5 | 2,828.0 | 1.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 909.0 | 808.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 909.0 | 808.0 | 1.12× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 909.0 | 808.0 | 1.12× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,726.0 | 2,423.0 | 1.13× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 909.0 | 807.5 | 1.13× faster |
| Output reuse: arctan | 8 × 3, float64 | 335.6 | 294.9 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 807.0 | 707.0 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,231.0 | 2,827.5 | 1.14× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,088.1 | 3,569.5 | 1.15× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,161.0 | 1,010.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 194.2 | 168.3 | 1.15× faster |
| Output reuse: isfinite | 512 × 3, float64 | 411.9 | 355.9 | 1.16× faster |
| bincount | 1,024 elements | 1,248.8 | 1,078.0 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,098.0 | 8,683.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,231.0 | 2,777.0 | 1.16× faster |
| power | 1,024 elements | 6,936.0 | 5,951.3 | 1.17× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 640.7 | 549.2 | 1.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,414.0 | 1,212.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 707.0 | 606.0 | 1.17× faster |
| in-place power | 3 elements | 712.1 | 610.0 | 1.17× faster |
| pow | 1,024 elements | 6,950.0 | 5,935.5 | 1.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,727.0 | 2,323.0 | 1.17× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,906.0 | 9,290.0 | 1.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,099.0 | 4,342.0 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,332.0 | 2,828.0 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,332.0 | 2,827.5 | 1.18× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,627.3 | 9,860.2 | 1.18× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,934.5 | 11,814.5 | 1.18× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,915.0 | 10,097.5 | 1.18× faster |
| Output reuse: sign | 512 × 3, float64 | 864.4 | 732.2 | 1.18× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,313.0 | 1,111.0 | 1.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,626.0 | 2,221.5 | 1.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,231.5 | 2,726.0 | 1.19× faster |
| Output reuse: ceil | 512 × 3, float64 | 518.7 | 437.3 | 1.19× faster |
| Arguments: astype copy | 512 × 3, float64 | 193.2 | 162.7 | 1.19× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,776.5 | 2,323.0 | 1.20× faster |
| Output reuse: negative | 512 × 3, float64 | 523.7 | 437.3 | 1.20× faster |
| interp | 1,024 elements | 3,316.3 | 2,768.1 | 1.20× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,211.0 | 1,010.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,211.5 | 1,010.0 | 1.20× faster |
| negative | 1,024 elements | 372.6 | 310.6 | 1.20× faster |
| Output reuse: isnan | 512 × 3, float64 | 427.1 | 356.0 | 1.20× faster |
| Output reuse: arccos | 8 × 3, float64 | 366.1 | 305.1 | 1.20× faster |
| Output reuse: log1p | 8 × 3, float64 | 366.1 | 305.1 | 1.20× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,212.0 | 1,010.0 | 1.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,212.0 | 1,010.0 | 1.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,212.0 | 1,010.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,212.0 | 1,010.0 | 1.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,212.0 | 1,010.0 | 1.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,212.0 | 1,010.0 | 1.20× faster |
| in-place power | 1,024 elements | 1,220.5 | 1,017.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,212.0 | 1,009.5 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,212.0 | 1,009.5 | 1.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,212.0 | 1,009.0 | 1.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,212.0 | 1,009.0 | 1.20× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,400.0 | 4,494.9 | 1.20× faster |
| Output reuse: log10 | 8 × 3, float64 | 386.4 | 320.3 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,208.0 | 9,290.0 | 1.21× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,905.0 | 8,987.0 | 1.21× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 345.8 | 284.7 | 1.21× faster |
| Output reuse: log | 8 × 3, float64 | 345.8 | 284.7 | 1.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,896.0 | 8,128.5 | 1.22× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,098.0 | 8,280.0 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.0 | 909.0 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.0 | 909.0 | 1.22× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,111.0 | 909.0 | 1.22× faster |
| sqrt out | 512 elements | 444.3 | 363.5 | 1.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,111.0 | 908.5 | 1.22× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,111.0 | 908.5 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,111.0 | 908.0 | 1.22× faster |
| log2 | 1,024 elements | 3,608.6 | 2,945.6 | 1.23× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 884.8 | 722.0 | 1.23× faster |
| Arguments: fromiter count | 512 Python integers | 7,108.5 | 5,786.4 | 1.23× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,615.0 | 1,312.5 | 1.23× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,616.0 | 1,313.0 | 1.23× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,231.5 | 2,625.0 | 1.23× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,027.1 | 833.9 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,250.5 | 4,241.0 | 1.24× faster |
| Output reuse: log | 512 × 3, float64 | 5,410.1 | 4,342.3 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,208.0 | 8,986.5 | 1.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,430.1 | 9,966.3 | 1.25× faster |
| log | 1,024 elements | 3,580.7 | 2,868.3 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,534.5 | 2,828.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,010.0 | 807.5 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 1,010.0 | 807.5 | 1.25× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,510.1 | 5,989.8 | 1.25× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,327.1 | 1,057.7 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,463.9 | 1,165.4 | 1.26× faster |
| Output reuse: log2 | 8 × 3, float64 | 345.8 | 274.5 | 1.26× faster |
| Array method: reshape | 1,024 elements | 166.5 | 131.9 | 1.26× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,212.0 | 959.0 | 1.26× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,212.0 | 959.0 | 1.26× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,212.0 | 959.0 | 1.26× faster |
| Arguments: astype copy | 8 × 3, float64 | 193.2 | 152.5 | 1.27× faster |
| Output reuse: signbit | 512 × 3, float64 | 386.4 | 305.0 | 1.27× faster |
| Array method: ravel | 3 elements | 111.6 | 88.0 | 1.27× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,657.3 | 9,976.4 | 1.27× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,413.0 | 1,110.5 | 1.27× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,414.0 | 1,111.0 | 1.27× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,414.0 | 1,111.0 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,414.0 | 1,111.0 | 1.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,414.0 | 1,111.0 | 1.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,414.0 | 1,111.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,414.0 | 1,111.0 | 1.27× faster |
| Output reuse: right shift | 512 × 3, int64 | 711.9 | 559.3 | 1.27× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,352.6 | 3,416.9 | 1.27× faster |
| Array method: ravel | 1,024 elements | 112.7 | 88.3 | 1.28× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,103.4 | 864.4 | 1.28× faster |
| random.rand | 1,024 elements | 3,732.2 | 2,918.1 | 1.28× faster |
| operator.right shift | 1,024 elements | 565.4 | 440.4 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 908.0 | 707.0 | 1.28× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 217.1 | 168.9 | 1.29× faster |
| Output reuse: sin | 8 × 3, float64 | 366.1 | 284.8 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 909.0 | 707.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 909.0 | 707.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 909.0 | 706.5 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 909.0 | 706.0 | 1.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,382.5 | 2,625.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,565.0 | 1,212.0 | 1.29× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,130.0 | 2,423.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,534.0 | 2,726.5 | 1.30× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,694.0 | 7,472.0 | 1.30× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,312.0 | 1,010.0 | 1.30× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,312.0 | 1,010.0 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,312.0 | 1,010.0 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,312.0 | 1,010.0 | 1.30× faster |
| integer operator.negative | 1,024 elements, int64 | 397.6 | 306.0 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,312.5 | 1,010.0 | 1.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,312.0 | 1,009.5 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,282.0 | 2,525.0 | 1.30× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,313.0 | 1,010.0 | 1.30× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,313.0 | 1,010.0 | 1.30× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,313.0 | 1,010.0 | 1.30× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,313.0 | 1,010.0 | 1.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,313.0 | 1,010.0 | 1.30× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,313.0 | 1,010.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,313.0 | 1,010.0 | 1.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,313.0 | 1,010.0 | 1.30× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,313.0 | 1,010.0 | 1.30× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,313.0 | 1,010.0 | 1.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,312.0 | 1,009.0 | 1.30× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,313.0 | 1,009.5 | 1.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,312.5 | 1,009.0 | 1.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,312.5 | 1,009.0 | 1.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,312.5 | 1,009.0 | 1.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,313.0 | 1,009.0 | 1.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,342.0 | 3,332.0 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,029.0 | 2,323.0 | 1.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,029.0 | 2,322.0 | 1.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,704.0 | 8,179.0 | 1.31× faster |
| zeros | 1,024 elements | 196.1 | 149.1 | 1.32× faster |
| right shift | 1,024 elements | 563.7 | 428.4 | 1.32× faster |
| Output reuse: divmod | 8 × 3, float64 | 803.4 | 610.2 | 1.32× faster |
| Output reuse: logical not | 512 × 3, float64 | 844.1 | 640.7 | 1.32× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,929.0 | 2,221.5 | 1.32× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,130.5 | 2,373.0 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,332.5 | 2,524.0 | 1.32× faster |
| Output reuse: square | 512 × 3, float64 | 523.7 | 396.6 | 1.32× faster |
| amax | 1,024 elements | 1,047.3 | 791.1 | 1.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,080.0 | 2,323.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,080.0 | 2,322.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,211.5 | 909.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,211.5 | 909.0 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,231.0 | 2,424.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,231.0 | 2,423.5 | 1.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,886.0 | 6,664.5 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,212.0 | 909.0 | 1.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,212.0 | 909.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,212.0 | 909.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 808.0 | 606.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,212.0 | 908.5 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,212.0 | 908.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,212.0 | 908.0 | 1.33× faster |
| multiply | 1,024 elements | 433.5 | 324.3 | 1.34× faster |
| nvarray | 3 elements | 130.7 | 97.7 | 1.34× faster |
| Arguments: transpose axes | 8 × 3, float64 | 422.1 | 315.2 | 1.34× faster |
| Output reuse: expm1 | 8 × 3, float64 | 355.9 | 264.4 | 1.35× faster |
| logical and | 1,024 elements | 768.6 | 570.3 | 1.35× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,363.0 | 1,010.0 | 1.35× faster |
| Output reuse: trunc | 512 × 3, float64 | 528.8 | 391.6 | 1.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,727.0 | 2,019.0 | 1.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,098.0 | 7,472.0 | 1.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,322.0 | 1,717.0 | 1.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,323.0 | 1,717.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,282.0 | 2,423.5 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,241.0 | 3,130.0 | 1.35× faster |
| Output reuse: exp | 512 × 3, float64 | 4,718.7 | 3,478.0 | 1.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,309.0 | 8,330.5 | 1.36× faster |
| trunc | 1,024 elements | 400.2 | 293.9 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,514.5 | 1,111.0 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,514.0 | 1,110.5 | 1.36× faster |
| add | 1,024 elements | 430.5 | 315.6 | 1.36× faster |
| Output reuse: abs | 512 × 3, float64 | 513.5 | 376.3 | 1.36× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 923.9 | 676.5 | 1.37× faster |
| subtract | 1,024 elements | 444.2 | 325.1 | 1.37× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,946.0 | 7,270.5 | 1.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,312.0 | 959.0 | 1.37× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,312.5 | 959.0 | 1.37× faster |
| rint | 1,024 elements | 390.5 | 285.3 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,313.0 | 959.0 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,313.0 | 959.0 | 1.37× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,534.0 | 2,575.0 | 1.37× faster |
| floor | 1,024 elements | 367.6 | 267.6 | 1.37× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,110.0 | 808.0 | 1.37× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,111.0 | 808.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,111.0 | 808.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,111.0 | 808.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,111.0 | 808.0 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,332.5 | 2,423.0 | 1.38× faster |
| count nonzero | 1,024 elements | 478.0 | 347.3 | 1.38× faster |
| empty | 1,024 elements | 153.2 | 111.3 | 1.38× faster |
| ceil | 1,024 elements | 370.3 | 268.8 | 1.38× faster |
| Output reuse: divide | 512 × 3, float64 | 645.7 | 467.8 | 1.38× faster |
| where(condition): 1d | 8 elements | 292.8 | 212.1 | 1.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,047.0 | 7,270.0 | 1.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,373.0 | 1,716.5 | 1.38× faster |
| square | 1,024 elements | 398.1 | 287.8 | 1.38× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,818.0 | 1,313.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 909.0 | 656.5 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 909.0 | 656.5 | 1.38× faster |
| random.seed | seed value | 1,146.6 | 827.8 | 1.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,342.0 | 3,130.5 | 1.39× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,615.0 | 1,161.0 | 1.39× faster |
| hypot | 1,024 elements | 4,221.2 | 3,026.0 | 1.39× faster |
| Output reuse: invert | 512 × 3, int64 | 610.2 | 437.3 | 1.40× faster |
| integer operator.add | 3 elements, int64 | 257.7 | 184.3 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,157.5 | 7,977.0 | 1.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,413.0 | 1,010.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,413.0 | 1,010.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,413.0 | 1,010.0 | 1.40× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,413.0 | 1,010.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,413.0 | 1,010.0 | 1.40× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,413.5 | 1,010.0 | 1.40× faster |
| Output reuse: sqrt | 8 × 3, float64 | 284.7 | 203.4 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,120.0 | 1,514.5 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.0 | 1,010.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,414.0 | 1,010.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,414.0 | 1,010.0 | 1.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,414.0 | 1,010.0 | 1.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,414.0 | 1,010.0 | 1.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.0 | 1,010.0 | 1.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,414.0 | 1,010.0 | 1.40× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,414.0 | 1,010.0 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,414.0 | 1,010.0 | 1.40× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,131.0 | 807.8 | 1.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,474.0 | 1,767.0 | 1.40× faster |
| Output reuse: abs | 8 × 3, float64 | 284.8 | 203.4 | 1.40× faster |
| Output reuse: invert | 8 × 3, int64 | 284.8 | 203.4 | 1.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.0 | 1,009.5 | 1.40× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,414.0 | 1,009.0 | 1.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.0 | 1,009.0 | 1.40× faster |
| exp | 1,024 elements | 3,203.4 | 2,284.6 | 1.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,795.0 | 6,967.0 | 1.41× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,130.0 | 2,222.0 | 1.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 3,130.0 | 2,222.0 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,606.7 | 5,400.0 | 1.41× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,236.8 | 878.0 | 1.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,211.0 | 858.0 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,424.0 | 1,717.0 | 1.41× faster |
| integer negative | 1,024 elements, int64 | 366.5 | 259.6 | 1.41× faster |
| concatenate | 3 elements | 386.4 | 273.6 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,212.0 | 858.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,713.0 | 8,280.0 | 1.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,717.0 | 1,212.0 | 1.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,222.0 | 1,565.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,736.0 | 2,625.0 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,009.0 | 707.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 1,009.0 | 707.0 | 1.43× faster |
| in-place mod | 3 elements | 1,017.0 | 712.0 | 1.43× faster |
| in-place bitwise and | 3 elements | 1,017.0 | 712.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,010.0 | 707.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 1,010.0 | 707.0 | 1.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,020.0 | 1,414.0 | 1.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,020.0 | 1,414.0 | 1.43× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 1,010.0 | 706.5 | 1.43× faster |
| empty | 3 elements | 126.9 | 88.7 | 1.43× faster |
| isfinite | 1,024 elements | 364.1 | 254.2 | 1.43× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 539.0 | 376.2 | 1.43× faster |
| integer mod | 1,024 elements, int64 | 1,570.4 | 1,095.8 | 1.43× faster |
| fromiter | 1,024 elements | 13,608.8 | 9,487.6 | 1.43× faster |
| Output reuse: exp | 8 × 3, float64 | 335.6 | 233.9 | 1.43× faster |
| isinf | 1,024 elements | 367.1 | 255.3 | 1.44× faster |
| Arguments: astype dtype | 512 × 3, float64 | 600.0 | 416.9 | 1.44× faster |
| atleast 1d | 1,024 elements | 206.4 | 143.4 | 1.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,130.0 | 2,170.5 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,312.0 | 909.0 | 1.44× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,312.0 | 909.0 | 1.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,312.0 | 909.0 | 1.44× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,312.0 | 909.0 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,312.0 | 909.0 | 1.44× faster |
| zeros | 3 elements | 129.2 | 89.5 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,312.5 | 909.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,313.0 | 909.0 | 1.44× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,313.0 | 909.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,313.0 | 909.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,313.0 | 909.0 | 1.44× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,313.0 | 909.0 | 1.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,313.0 | 909.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,313.0 | 909.0 | 1.44× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,313.0 | 908.5 | 1.45× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,313.0 | 908.5 | 1.45× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,313.0 | 908.0 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,313.0 | 908.0 | 1.45× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,313.0 | 908.0 | 1.45× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,333.9 | 1,611.8 | 1.45× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,464.0 | 1,010.0 | 1.45× faster |
| absolute | 1,024 elements | 375.9 | 259.3 | 1.45× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,671.2 | 2,532.2 | 1.45× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,464.0 | 1,009.0 | 1.45× faster |
| unique | 1,024 elements | 8,147.2 | 5,611.5 | 1.45× faster |
| arange | 1,024 elements | 587.8 | 404.7 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,080.0 | 2,120.0 | 1.45× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 954.2 | 656.3 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,805.8 | 1,929.3 | 1.45× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,847.0 | 3,332.0 | 1.45× faster |
| Array method: reshape | 3 elements | 165.8 | 113.8 | 1.46× faster |
| abs | 1,024 elements | 372.3 | 255.5 | 1.46× faster |
| Output reuse: tan | 8 × 3, float64 | 356.0 | 244.1 | 1.46× faster |
| Output reuse: cos | 8 × 3, float64 | 355.9 | 244.0 | 1.46× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 742.4 | 508.5 | 1.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,837.0 | 2,625.5 | 1.46× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,466.0 | 17,418.3 | 1.46× faster |
| nvarray | 1,024 elements | 201.1 | 137.5 | 1.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,029.0 | 2,070.0 | 1.46× faster |
| amin | 1,024 elements | 1,035.6 | 707.5 | 1.46× faster |
| divmod | 1,024 elements | 5,175.7 | 3,534.0 | 1.46× faster |
| squeeze | 1 × 3 | 236.4 | 161.2 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,332.5 | 2,272.0 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,148.7 | 783.1 | 1.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,525.0 | 1,717.0 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,827.0 | 1,919.0 | 1.47× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,413.5 | 959.0 | 1.47× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,414.0 | 959.0 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,414.0 | 959.0 | 1.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,414.0 | 959.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,130.5 | 2,120.0 | 1.48× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,713.4 | 17,408.2 | 1.48× faster |
| atleast 1d | 3 elements | 205.9 | 139.3 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,433.0 | 2,322.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,433.5 | 2,322.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,584.5 | 2,424.0 | 1.48× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,553.0 | 3,736.0 | 1.49× faster |
| Output reuse: minimum | 512 × 3, float64 | 772.9 | 518.7 | 1.49× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 833.8 | 559.3 | 1.49× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 833.9 | 559.3 | 1.49× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 833.9 | 559.3 | 1.49× faster |
| float64 | scalar 1,024 | 126.6 | 84.9 | 1.49× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,218.0 | 8,179.0 | 1.49× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 828.8 | 554.3 | 1.50× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,000.0 | 2,003.4 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,514.0 | 1,010.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,514.0 | 1,010.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,211.5 | 808.0 | 1.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,423.0 | 1,616.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,211.5 | 808.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,211.5 | 808.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,635.0 | 2,423.5 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,635.0 | 2,423.5 | 1.50× faster |
| Output reuse: fmax | 512 × 3, float64 | 762.7 | 508.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,212.0 | 808.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,212.0 | 808.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,212.0 | 808.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,515.0 | 1,010.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,212.0 | 808.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,212.0 | 808.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,212.0 | 808.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,212.0 | 808.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,212.0 | 808.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,212.0 | 808.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,212.0 | 808.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,212.0 | 808.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 909.0 | 606.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,363.0 | 908.5 | 1.50× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 518.7 | 345.7 | 1.50× faster |
| in-place right shift | 1,024 elements | 1,220.0 | 813.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,363.0 | 908.0 | 1.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,521.0 | 8,330.5 | 1.50× faster |
| Arguments: fromiter count | 8 Python integers | 620.4 | 411.9 | 1.51× faster |
| operator.divmod | 1,024 elements | 1,950.4 | 1,294.1 | 1.51× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,263.7 | 17,408.2 | 1.51× faster |
| integer remainder | 1,024 elements, int64 | 1,574.2 | 1,041.8 | 1.51× faster |
| Arguments: transpose axes | 512 × 3, float64 | 477.9 | 315.3 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,271.1 | 4,789.8 | 1.52× faster |
| float64 | scalar 3 | 127.6 | 83.9 | 1.52× faster |
| var | 3 elements | 4,756.8 | 3,124.6 | 1.52× faster |
| radians | 3 elements | 214.6 | 140.8 | 1.52× faster |
| Arguments: take clip | 512 × 3, float64 | 1,932.2 | 1,266.1 | 1.53× faster |
| array | 3 elements | 223.4 | 146.3 | 1.53× faster |
| where(condition): 2d | 8 × 2 | 424.1 | 277.7 | 1.53× faster |
| Output reuse: left shift | 512 × 3, int64 | 823.7 | 539.0 | 1.53× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,312.0 | 858.5 | 1.53× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,313.0 | 858.0 | 1.53× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,597.0 | 17,377.9 | 1.53× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,439.9 | 939.9 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,332.0 | 2,171.0 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,342.0 | 2,828.0 | 1.54× faster |
| deg2rad | 3 elements | 213.8 | 139.2 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,039.0 | 2,626.0 | 1.54× faster |
| Output reuse: add | 512 × 3, float64 | 610.2 | 396.7 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,029.0 | 1,969.0 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,795.0 | 6,361.0 | 1.54× faster |
| var | 1,024 elements | 5,464.0 | 3,548.1 | 1.54× faster |
| vecdot | 1,024 elements | 771.9 | 500.8 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,736.0 | 2,423.0 | 1.54× faster |
| integer equal | 1,024 elements, int64 | 391.8 | 254.1 | 1.54× faster |
| Output reuse: greater equal | 512 × 3, float64 | 564.5 | 366.1 | 1.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,894.8 | 17,438.5 | 1.54× faster |
| Output reuse: fmin | 512 × 3, float64 | 910.1 | 589.8 | 1.54× faster |
| rad2deg | 3 elements | 214.8 | 139.1 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,433.0 | 2,222.0 | 1.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,433.0 | 2,221.5 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,717.0 | 1,111.0 | 1.55× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,150.0 | 3,332.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,130.0 | 2,020.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,130.0 | 2,019.0 | 1.55× faster |
| take | 1,024 elements | 1,356.1 | 873.6 | 1.55× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,830.5 | 3,111.8 | 1.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,957.0 | 3,837.0 | 1.55× faster |
| operator.floordiv | 1,024 elements | 1,195.9 | 770.2 | 1.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,413.0 | 909.0 | 1.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,413.5 | 909.0 | 1.56× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,413.5 | 909.0 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 711.8 | 457.7 | 1.56× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,414.0 | 909.0 | 1.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,414.0 | 909.0 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,414.0 | 909.0 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,414.0 | 909.0 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.0 | 909.0 | 1.56× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.0 | 909.0 | 1.56× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,414.0 | 909.0 | 1.56× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,414.0 | 909.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,414.0 | 909.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,414.0 | 909.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,414.0 | 909.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,414.0 | 909.0 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,827.0 | 1,817.0 | 1.56× faster |
| integer less equal | 1,024 elements, int64 | 392.9 | 252.5 | 1.56× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 427.2 | 274.5 | 1.56× faster |
| Output reuse: arcsin | 8 × 3, float64 | 411.8 | 264.4 | 1.56× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,938.0 | 2,524.0 | 1.56× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,212.8 | 17,428.3 | 1.56× faster |
| mod | 3 elements | 254.1 | 162.7 | 1.56× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,262.0 | 808.0 | 1.56× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,262.0 | 808.0 | 1.56× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,845.7 | 3,101.7 | 1.56× faster |
| integer less | 1,024 elements, int64 | 393.7 | 252.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,525.0 | 1,616.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,635.0 | 2,323.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,635.0 | 2,322.0 | 1.57× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,273.4 | 17,418.2 | 1.57× faster |
| remainder | 3 elements | 253.8 | 161.8 | 1.57× faster |
| equal | 1,024 elements | 406.8 | 259.3 | 1.57× faster |
| in-place bitwise xor | 3 elements | 1,118.0 | 712.0 | 1.57× faster |
| mod | 1,024 elements | 4,722.5 | 3,007.3 | 1.57× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,110.5 | 707.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,332.0 | 2,121.0 | 1.57× faster |
| integer divmod | 1,024 elements, int64 | 1,893.0 | 1,204.9 | 1.57× faster |
| power | 3 elements | 261.9 | 166.7 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,111.0 | 707.0 | 1.57× faster |
| in-place bitwise or | 3 elements | 1,119.0 | 712.0 | 1.57× faster |
| pow | 3 elements | 262.8 | 167.1 | 1.57× faster |
| degrees | 3 elements | 218.2 | 138.7 | 1.57× faster |
| less equal | 1,024 elements | 412.5 | 262.2 | 1.57× faster |
| integer operator.less equal | 1,024 elements, int64 | 424.6 | 269.8 | 1.57× faster |
| in-place floor divide | 3 elements | 1,119.0 | 711.0 | 1.57× faster |
| iterable | 1,024 elements | 116.9 | 74.2 | 1.58× faster |
| greater equal | 1,024 elements | 405.4 | 257.3 | 1.58× faster |
| concatenate | 1,024 elements | 737.8 | 467.8 | 1.58× faster |
| Arguments: take clip | 8 × 3, float64 | 818.7 | 518.6 | 1.58× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,356.8 | 3,392.8 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,029.0 | 1,918.0 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,896.0 | 6,260.5 | 1.58× faster |
| subtract | 3 elements | 249.8 | 158.0 | 1.58× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,220.3 | 4,566.1 | 1.58× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 959.0 | 606.0 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,877.5 | 1,818.0 | 1.58× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,837.0 | 2,423.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,685.5 | 2,323.0 | 1.59× faster |
| integer operator.add | 1,024 elements, int64 | 413.0 | 260.3 | 1.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,727.0 | 1,717.0 | 1.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,905.0 | 6,866.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,726.0 | 1,716.0 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 403.6 | 254.0 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,727.0 | 1,716.0 | 1.59× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,657.1 | 17,398.0 | 1.59× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 355.9 | 223.7 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,006.5 | 6,917.0 | 1.59× faster |
| greater | 1,024 elements | 410.7 | 257.9 | 1.59× faster |
| logical xor | 1,024 elements | 878.1 | 551.2 | 1.59× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,957.0 | 3,736.0 | 1.59× faster |
| in-place bitwise and | 1,024 elements | 1,220.0 | 762.5 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,231.5 | 2,019.5 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 404.1 | 252.4 | 1.60× faster |
| multiply | 3 elements | 245.6 | 153.4 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,424.0 | 1,514.0 | 1.60× faster |
| Array method: astype | 1,024 elements | 458.3 | 286.2 | 1.60× faster |
| remainder | 1,024 elements | 4,693.3 | 2,929.9 | 1.60× faster |
| flip | 3 elements | 350.8 | 218.6 | 1.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,544.0 | 2,827.0 | 1.61× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,736.0 | 2,323.0 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 2,445.9 | 1,519.6 | 1.61× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,928.0 | 1,818.0 | 1.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,464.0 | 909.0 | 1.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,464.0 | 909.0 | 1.61× faster |
| integer operator.equal | 1,024 elements, int64 | 421.3 | 261.3 | 1.61× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,241.0 | 2,625.0 | 1.62× faster |
| Array method: copy | 3 elements | 171.1 | 105.9 | 1.62× faster |
| left shift | 1,024 elements | 516.4 | 319.6 | 1.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,554.0 | 3,434.0 | 1.62× faster |
| integer operator.less | 1,024 elements, int64 | 416.4 | 257.4 | 1.62× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,433.5 | 2,121.0 | 1.62× faster |
| less | 1,024 elements | 419.7 | 259.2 | 1.62× faster |
| add | 3 elements | 241.6 | 149.2 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,433.0 | 2,120.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,434.0 | 2,120.0 | 1.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,312.0 | 808.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,312.5 | 808.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,938.0 | 2,424.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.5 | 1,616.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,312.0 | 807.5 | 1.62× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,313.0 | 808.0 | 1.62× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,313.0 | 808.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,251.0 | 3,231.0 | 1.63× faster |
| sign | 1,024 elements | 692.9 | 426.3 | 1.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 1,615.0 | 1.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,626.0 | 1,615.0 | 1.63× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,407.2 | 3,322.1 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,535.0 | 2,171.0 | 1.63× faster |
| Array method: flatten | 1,024 elements | 322.9 | 198.1 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,208.0 | 6,867.0 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,635.0 | 2,221.0 | 1.64× faster |
| integer operator.greater equal | 1,024 elements, int64 | 416.9 | 254.7 | 1.64× faster |
| Array method: copy | 1,024 elements | 321.4 | 196.3 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,410.0 | 6,968.0 | 1.64× faster |
| sinh | 3 elements | 227.3 | 138.8 | 1.64× faster |
| integer operator.greater | 1,024 elements, int64 | 418.7 | 255.4 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,161.0 | 707.0 | 1.64× faster |
| Array method: flatten | 3 elements | 175.0 | 106.5 | 1.64× faster |
| Output reuse: concatenate | 8 × 3, float64 | 518.7 | 315.3 | 1.65× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,413.0 | 858.5 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,988.5 | 2,423.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,827.0 | 1,717.0 | 1.65× faster |
| Output reuse: negative | 8 × 3, float64 | 284.7 | 172.9 | 1.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,414.0 | 858.5 | 1.65× faster |
| integer subtract | 1,024 elements, int64 | 469.6 | 285.0 | 1.65× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,414.0 | 858.0 | 1.65× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,414.0 | 858.0 | 1.65× faster |
| random.uniform | 1,024 elements | 4,747.6 | 2,870.8 | 1.65× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,353.1 | 817.9 | 1.65× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,423.0 | 1,464.0 | 1.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,676.0 | 1,616.0 | 1.66× faster |
| frombuffer.writable | 3 elements | 178.0 | 107.3 | 1.66× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,206.7 | 727.0 | 1.66× faster |
| Arguments: bincount weights | 8 elements | 422.1 | 254.3 | 1.66× faster |
| trunc | 3 elements | 224.7 | 135.3 | 1.66× faster |
| integer add | 1,024 elements, int64 | 460.9 | 277.5 | 1.66× faster |
| arcsinh | 3 elements | 231.9 | 139.3 | 1.66× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,534.5 | 2,121.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,029.0 | 1,817.5 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,010.0 | 606.0 | 1.67× faster |
| Arguments: astype dtype | 8 × 3, float64 | 254.2 | 152.5 | 1.67× faster |
| in-place right shift | 3 elements | 1,017.0 | 610.0 | 1.67× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,515.0 | 908.5 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,936.0 | 5,352.0 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,067.8 | 4,230.5 | 1.67× faster |
| operator.left shift | 1,024 elements | 528.1 | 315.9 | 1.67× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 544.0 | 325.4 | 1.67× faster |
| integer multiply | 1,024 elements, int64 | 589.8 | 352.6 | 1.67× faster |
| isnan | 1,024 elements | 371.7 | 222.2 | 1.67× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,392.5 | 2,625.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,887.5 | 2,322.0 | 1.67× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 475.1 | 283.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,736.0 | 2,222.0 | 1.68× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 376.3 | 223.7 | 1.68× faster |
| bitwise not | 1,024 elements | 432.4 | 256.7 | 1.68× faster |
| prod | 1,024 elements | 1,897.1 | 1,125.8 | 1.69× faster |
| in-place bitwise xor | 1,024 elements | 1,372.5 | 814.0 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,726.0 | 1,616.0 | 1.69× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,363.0 | 808.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,726.0 | 1,616.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,727.0 | 1,616.0 | 1.69× faster |
| around.decimals | 1,024 elements | 2,182.9 | 1,291.5 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 430.2 | 254.5 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,443.0 | 2,625.0 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,938.0 | 2,322.5 | 1.70× faster |
| bincount | 3 elements | 247.6 | 145.9 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,655.0 | 3,332.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,716.0 | 1,010.0 | 1.70× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,574.5 | 1,515.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,717.0 | 1,010.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,039.0 | 2,373.0 | 1.70× faster |
| floor divide | 1,024 elements | 5,003.7 | 2,939.2 | 1.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,362.0 | 3,736.0 | 1.70× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,620.3 | 9,172.8 | 1.70× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 467.8 | 274.6 | 1.70× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 381.4 | 223.7 | 1.70× faster |
| bitwise and | 1,024 elements | 481.0 | 282.1 | 1.71× faster |
| Output reuse: positive | 8 × 3, float64 | 294.9 | 172.9 | 1.71× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 479.3 | 280.9 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,534.0 | 2,070.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,534.5 | 2,070.0 | 1.71× faster |
| operator.xor | 1,024 elements | 481.6 | 281.8 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,352.0 | 3,130.0 | 1.71× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,352.0 | 3,130.0 | 1.71× faster |
| flip | 1,024 elements | 413.9 | 242.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,493.0 | 2,626.0 | 1.71× faster |
| Array method: all | 1,024 elements | 761.1 | 444.6 | 1.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,211.0 | 707.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,211.0 | 707.0 | 1.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,989.2 | 1,161.2 | 1.71× faster |
| bitwise or | 1,024 elements | 483.2 | 282.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,211.5 | 707.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,423.5 | 1,414.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,212.0 | 707.0 | 1.71× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,212.0 | 707.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,212.0 | 707.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,212.0 | 707.0 | 1.71× faster |
| Arguments: take wrap | 8 × 3, float64 | 732.2 | 427.1 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,635.0 | 2,120.0 | 1.71× faster |
| integer absolute | 1,024 elements, int64 | 435.0 | 253.7 | 1.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,635.5 | 2,120.0 | 1.71× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,212.0 | 706.5 | 1.72× faster |
| not equal | 1,024 elements | 446.7 | 260.1 | 1.72× faster |
| argmax | 1,024 elements | 1,080.0 | 628.0 | 1.72× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,433.8 | 4,322.1 | 1.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,565.0 | 909.0 | 1.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,524.0 | 1,464.0 | 1.72× faster |
| invert | 1,024 elements | 461.1 | 267.1 | 1.73× faster |
| in-place floor divide | 1,024 elements | 1,932.0 | 1,119.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,837.5 | 2,221.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,625.0 | 1,515.0 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,626.0 | 1,515.0 | 1.73× faster |
| Output reuse: power | 8 × 3, float64 | 528.9 | 305.1 | 1.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,625.0 | 1,514.0 | 1.73× faster |
| bitwise xor | 1,024 elements | 487.2 | 280.9 | 1.73× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,313.0 | 757.0 | 1.73× faster |
| 3D vector addition | pre-existing rows | 261.8 | 150.9 | 1.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,978.5 | 1,716.0 | 1.74× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,332.5 | 1,918.5 | 1.74× faster |
| floor divide | 3 elements | 255.1 | 146.7 | 1.74× faster |
| iterable | 3 elements | 115.9 | 66.6 | 1.74× faster |
| array split | 3 elements | 3,764.2 | 2,155.9 | 1.75× faster |
| bitwise invert | 1,024 elements | 440.3 | 252.0 | 1.75× faster |
| logical not | 1,024 elements | 661.4 | 378.3 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,413.0 | 808.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,413.0 | 808.0 | 1.75× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,413.0 | 808.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,413.0 | 808.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,413.0 | 808.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,413.0 | 808.0 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,120.0 | 1,212.0 | 1.75× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,060.0 | 606.0 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 320.3 | 183.1 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,827.0 | 1,616.0 | 1.75× faster |
| in-place bitwise or | 1,024 elements | 1,424.0 | 814.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,241.0 | 2,424.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,534.5 | 2,020.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,413.0 | 807.5 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,414.0 | 808.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,414.0 | 808.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,414.0 | 808.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.0 | 808.0 | 1.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,414.0 | 808.0 | 1.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,414.0 | 808.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,414.0 | 808.0 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,414.0 | 808.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,414.0 | 808.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,414.0 | 808.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,414.0 | 808.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,414.0 | 808.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,414.0 | 808.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,414.0 | 808.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,414.0 | 808.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,414.0 | 808.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,414.0 | 808.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,414.0 | 808.0 | 1.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,414.0 | 808.0 | 1.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,414.0 | 808.0 | 1.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,121.0 | 1,211.5 | 1.75× faster |
| 2D vector subtraction | pre-existing rows | 259.6 | 147.5 | 1.76× faster |
| Arguments: empty like shape | 8 × 3, float64 | 376.2 | 213.6 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,736.0 | 2,120.5 | 1.76× faster |
| integer operator.subtract | 1,024 elements, int64 | 488.4 | 277.2 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,029.0 | 1,717.0 | 1.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,030.0 | 1,717.0 | 1.76× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,645.0 | 2,625.0 | 1.77× faster |
| atleast 2d | 3 elements | 354.9 | 200.3 | 1.77× faster |
| integer abs | 1,024 elements, int64 | 451.7 | 254.9 | 1.77× faster |
| 3D vector subtraction | pre-existing rows | 261.4 | 147.5 | 1.77× faster |
| 2D vector addition | pre-existing rows | 261.8 | 147.6 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,753.5 | 6,058.0 | 1.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,615.0 | 909.0 | 1.78× faster |
| fromiter | 3 elements | 423.0 | 238.0 | 1.78× faster |
| Output reuse: equal | 512 × 3, float64 | 650.8 | 366.1 | 1.78× faster |
| Output reuse: less | 512 × 3, float64 | 650.8 | 366.1 | 1.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,140.0 | 2,322.0 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,524.0 | 1,414.0 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,525.0 | 1,414.0 | 1.79× faster |
| integer operator.invert | 1,024 elements, int64 | 458.8 | 256.7 | 1.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,824.0 | 7,169.0 | 1.79× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,433.0 | 1,919.0 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,299.0 | 5,755.5 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,259.1 | 2,378.5 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 656.0 | 366.1 | 1.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,171.0 | 1,211.5 | 1.79× faster |
| Output reuse: multiply | 512 × 3, float64 | 711.8 | 396.6 | 1.79× faster |
| integer operator.multiply | 1,024 elements, int64 | 636.3 | 354.5 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,534.0 | 1,968.5 | 1.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,726.0 | 1,515.0 | 1.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,726.0 | 1,515.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,635.0 | 2,020.0 | 1.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,726.0 | 1,514.5 | 1.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,727.0 | 1,515.0 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,818.0 | 1,010.0 | 1.80× faster |
| integer power | 1,024 elements, int64 | 1,283.1 | 712.8 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,906.0 | 6,058.0 | 1.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,726.0 | 1,514.0 | 1.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,726.0 | 1,514.0 | 1.80× faster |
| log2 | 3 elements | 216.1 | 120.0 | 1.80× faster |
| integer maximum | 1,024 elements, int64 | 441.3 | 244.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,837.0 | 2,121.0 | 1.81× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,464.0 | 808.0 | 1.81× faster |
| fabs | 3 elements | 243.0 | 133.7 | 1.82× faster |
| copysign | 3 elements | 266.4 | 146.4 | 1.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,130.0 | 1,717.0 | 1.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,521.0 | 6,866.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,241.0 | 2,322.0 | 1.83× faster |
| integer minimum | 1,024 elements, int64 | 444.6 | 243.3 | 1.83× faster |
| arange | 3 elements | 264.8 | 144.8 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,221.0 | 1,212.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,222.0 | 1,212.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,111.0 | 606.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,111.0 | 606.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,111.0 | 606.0 | 1.83× faster |
| in-place left shift | 3 elements | 1,119.0 | 610.0 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,177.5 | 7,169.0 | 1.84× faster |
| Output reuse: right shift | 8 × 3, int64 | 467.8 | 254.3 | 1.84× faster |
| signbit | 1,024 elements | 336.1 | 182.5 | 1.84× faster |
| sin out | 8 elements | 353.4 | 191.8 | 1.84× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 955.9 | 518.6 | 1.84× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 345.8 | 187.6 | 1.84× faster |
| ndim | 1,024 elements | 163.2 | 88.5 | 1.84× faster |
| integer divmod | 3 elements, int64 | 518.2 | 281.0 | 1.84× faster |
| frombuffer | 1,024 elements | 193.2 | 104.7 | 1.85× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,423.0 | 1,313.0 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,635.0 | 1,969.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,653.0 | 5,756.0 | 1.85× faster |
| integer operator.absolute | 1,024 elements, int64 | 467.9 | 252.8 | 1.85× faster |
| 2D vector component-wise multiplication | pre-existing rows | 261.9 | 141.4 | 1.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,181.0 | 1,717.0 | 1.85× faster |
| arctan2 | 3 elements | 254.6 | 137.3 | 1.85× faster |
| operator.divmod | 3 elements | 563.7 | 303.9 | 1.85× faster |
| divide | 3 elements | 235.2 | 126.8 | 1.85× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,774.6 | 955.9 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,313.0 | 707.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,313.0 | 707.0 | 1.86× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,313.0 | 707.0 | 1.86× faster |
| integer operator.not equal | 1,024 elements, int64 | 464.8 | 250.0 | 1.86× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 671.2 | 361.0 | 1.86× faster |
| ndim | 3 elements | 163.7 | 88.0 | 1.86× faster |
| true divide | 3 elements | 242.2 | 129.9 | 1.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,827.0 | 1,515.0 | 1.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,413.0 | 757.0 | 1.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,827.0 | 1,514.0 | 1.87× faster |
| frombuffer.writable | 1,024 elements | 195.8 | 104.7 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,029.0 | 1,616.0 | 1.87× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,514.5 | 808.0 | 1.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,786.5 | 2,019.0 | 1.88× faster |
| square | 3 elements | 247.1 | 131.7 | 1.88× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,222.7 | 15,004.9 | 1.88× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,231.0 | 1,716.5 | 1.88× faster |
| 3D vector component-wise multiplication | pre-existing rows | 277.5 | 147.4 | 1.88× faster |
| integer pow | 1,024 elements, int64 | 1,348.8 | 714.9 | 1.89× faster |
| where(condition): 1d | 512 elements | 1,009.8 | 535.2 | 1.89× faster |
| fmin | 3 elements | 272.5 | 144.4 | 1.89× faster |
| logical xor | 3 elements | 249.2 | 131.7 | 1.89× faster |
| integer operator.power | 1,024 elements, int64 | 1,360.0 | 718.6 | 1.89× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,271.2 | 671.2 | 1.89× faster |
| fmax | 3 elements | 273.6 | 144.4 | 1.89× faster |
| array split | 1,024 elements | 4,412.5 | 2,327.8 | 1.90× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,918.0 | 1,010.0 | 1.90× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,918.0 | 1,010.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,837.0 | 2,020.0 | 1.90× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,919.0 | 1,010.0 | 1.90× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,919.0 | 1,010.0 | 1.90× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,919.0 | 1,010.0 | 1.90× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,919.0 | 1,010.0 | 1.90× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,918.0 | 1,009.0 | 1.90× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,919.0 | 1,009.5 | 1.90× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,918.5 | 1,009.0 | 1.90× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,919.0 | 1,009.0 | 1.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,919.0 | 1,009.0 | 1.90× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,130.5 | 1,118.6 | 1.90× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,272.8 | 15,363.4 | 1.91× faster |
| Arguments: empty like shape | 512 × 3, float64 | 406.8 | 213.5 | 1.91× faster |
| logical or | 3 elements | 250.2 | 131.2 | 1.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,120.0 | 1,111.0 | 1.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,120.5 | 1,111.0 | 1.91× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,080.4 | 565.5 | 1.91× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,322.5 | 1,212.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,323.0 | 1,212.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,525.0 | 1,313.0 | 1.92× faster |
| atleast 2d | 1,024 elements | 388.5 | 201.9 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,864.5 | 6,160.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,726.0 | 1,414.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,726.0 | 1,414.0 | 1.93× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,363.0 | 707.0 | 1.93× faster |
| frombuffer | 3 elements | 200.9 | 104.2 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,726.0 | 1,413.5 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,727.0 | 1,413.5 | 1.93× faster |
| interp.periodic | 1,024 elements | 23,051.6 | 11,930.3 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,928.0 | 1,515.0 | 1.93× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,339.0 | 1,210.2 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,030.0 | 1,565.0 | 1.94× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,130.0 | 1,616.0 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,232.0 | 1,666.0 | 1.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,665.0 | 3,433.0 | 1.94× faster |
| argmin | 1,024 elements | 1,057.6 | 543.6 | 1.95× faster |
| Array method: astype | 3 elements | 221.0 | 113.5 | 1.95× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,868.0 | 959.0 | 1.95× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,440.7 | 1,250.8 | 1.95× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,969.0 | 1,009.0 | 1.95× faster |
| integer floor divide | 3 elements, int64 | 226.1 | 115.8 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,140.0 | 2,120.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,149.5 | 2,626.0 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,776.5 | 1,414.0 | 1.96× faster |
| normalize | 1,024 elements | 1,824.1 | 928.6 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,915.0 | 6,059.0 | 1.97× faster |
| sqrt out | 8 elements | 318.0 | 161.6 | 1.97× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 640.7 | 325.4 | 1.97× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,483.5 | 1,767.5 | 1.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,338.5 | 7,270.0 | 1.97× faster |
| hypot | 3 elements | 250.7 | 126.5 | 1.98× faster |
| Output reuse: take | 8 × 3, float64 | 1,149.2 | 579.7 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,612.0 | 5,857.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,218.0 | 6,160.0 | 1.98× faster |
| logical or | 1,024 elements | 759.3 | 382.3 | 1.99× faster |
| expm1 | 3 elements | 247.6 | 124.6 | 1.99× faster |
| rint | 3 elements | 238.5 | 120.0 | 1.99× faster |
| minimum | 3 elements | 250.3 | 125.7 | 1.99× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,096.5 | 7,573.0 | 1.99× faster |
| maximum | 3 elements | 249.7 | 125.2 | 1.99× faster |
| arcsin | 3 elements | 247.6 | 124.1 | 2.00× faster |
| empty like | 1,024 elements | 215.1 | 107.8 | 2.00× faster |
| log1p | 3 elements | 251.7 | 126.1 | 2.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,019.0 | 1,010.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,019.0 | 1,010.0 | 2.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,019.0 | 1,010.0 | 2.00× faster |
| arctan | 3 elements | 247.1 | 123.6 | 2.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,625.0 | 1,313.0 | 2.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 1,313.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,827.0 | 1,414.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,827.0 | 1,414.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,827.0 | 1,414.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,433.0 | 1,717.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,433.0 | 1,717.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,019.5 | 1,010.0 | 2.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,019.5 | 1,010.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,241.0 | 2,120.5 | 2.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,818.0 | 909.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,452.0 | 2,726.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,212.0 | 606.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,414.0 | 707.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,414.0 | 707.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,414.0 | 707.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,616.0 | 808.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,424.0 | 712.0 | 2.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,540.5 | 7,270.0 | 2.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 549.1 | 274.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,645.0 | 2,322.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,433.0 | 1,716.0 | 2.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,019.0 | 1,009.0 | 2.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,919.0 | 959.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,020.0 | 1,009.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,020.0 | 1,009.0 | 2.00× faster |
| log10 | 3 elements | 254.7 | 127.1 | 2.00× faster |
| empty like | 3 elements | 188.6 | 94.1 | 2.00× faster |
| ceil | 3 elements | 217.7 | 108.2 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,410.0 | 5,654.0 | 2.02× faster |
| Output reuse: take | 512 × 3, float64 | 2,100.0 | 1,037.3 | 2.02× faster |
| bitwise and | 3 elements | 239.6 | 118.1 | 2.03× faster |
| split | 1,024 elements | 4,915.4 | 2,421.3 | 2.03× faster |
| round.decimals | 1,024 elements | 2,675.1 | 1,317.5 | 2.03× faster |
| bitwise or | 3 elements | 239.3 | 117.8 | 2.03× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,938.9 | 15,227.1 | 2.03× faster |
| integer equal | 3 elements, int64 | 239.4 | 117.7 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,037.0 | 4,443.0 | 2.03× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,868.2 | 15,161.5 | 2.04× faster |
| logical and | 3 elements | 251.0 | 123.2 | 2.04× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,623.5 | 3,736.5 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,571.5 | 6,160.0 | 2.04× faster |
| integer less | 3 elements, int64 | 244.6 | 119.7 | 2.04× faster |
| indices | 32 × 32 | 2,691.8 | 1,316.9 | 2.04× faster |
| floor | 3 elements | 218.2 | 106.7 | 2.04× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,684.0 | 4,241.0 | 2.05× faster |
| integer divide | 1,024 elements, int64 | 1,205.5 | 587.9 | 2.05× faster |
| integer less equal | 3 elements, int64 | 241.9 | 117.9 | 2.05× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,969.0 | 959.5 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,938.5 | 1,918.0 | 2.05× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,868.0 | 909.0 | 2.06× faster |
| less | 3 elements | 251.5 | 122.2 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,534.0 | 1,717.0 | 2.06× faster |
| integer not equal | 3 elements, int64 | 243.5 | 118.3 | 2.06× faster |
| integer greater | 3 elements, int64 | 244.4 | 118.7 | 2.06× faster |
| signbit | 3 elements | 243.0 | 118.0 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,534.0 | 1,716.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,434.0 | 1,666.0 | 2.06× faster |
| unique: return counts | 512 elements | 6,987.5 | 3,387.7 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,231.0 | 1,565.0 | 2.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,130.0 | 1,515.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,130.0 | 1,515.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,130.0 | 1,514.5 | 2.07× faster |
| 3D vector component-wise division | pre-existing rows | 254.9 | 123.3 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,130.0 | 1,514.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,319.0 | 5,958.0 | 2.07× faster |
| exp | 3 elements | 247.1 | 119.5 | 2.07× faster |
| integer pow | 3 elements, int64 | 237.4 | 114.8 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,131.0 | 1,514.0 | 2.07× faster |
| equal | 3 elements | 250.6 | 121.1 | 2.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,928.0 | 1,414.0 | 2.07× faster |
| not equal | 3 elements | 251.2 | 121.3 | 2.07× faster |
| integer greater equal | 3 elements, int64 | 243.8 | 117.7 | 2.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,654.0 | 2,726.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,727.0 | 1,313.0 | 2.08× faster |
| right shift | 3 elements | 247.4 | 119.1 | 2.08× faster |
| bitwise xor | 3 elements | 242.5 | 116.7 | 2.08× faster |
| greater equal | 3 elements | 253.3 | 121.8 | 2.08× faster |
| Output reuse: less equal | 512 × 3, float64 | 655.9 | 315.3 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,525.0 | 1,212.0 | 2.08× faster |
| greater | 3 elements | 249.4 | 119.7 | 2.08× faster |
| tan | 3 elements | 218.2 | 104.5 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,322.5 | 1,111.0 | 2.09× faster |
| left shift | 3 elements | 249.4 | 119.3 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,322.0 | 1,110.5 | 2.09× faster |
| integer multiply | 3 elements, int64 | 243.0 | 116.0 | 2.09× faster |
| isfinite | 3 elements | 244.1 | 116.4 | 2.10× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,224.6 | 583.8 | 2.10× faster |
| diagonal | 1 × 3 | 542.0 | 258.3 | 2.10× faster |
| less equal | 3 elements | 256.0 | 122.0 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,120.0 | 1,010.0 | 2.10× faster |
| 2D vector component-wise division | pre-existing rows | 254.3 | 121.1 | 2.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,401.0 | 4,948.0 | 2.10× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,121.0 | 1,009.0 | 2.10× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,121.0 | 1,009.0 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,121.0 | 1,009.0 | 2.10× faster |
| cos | 3 elements | 218.6 | 103.9 | 2.10× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,019.0 | 959.0 | 2.11× faster |
| Output reuse: vecdot | 8 × 3, float64 | 600.0 | 284.8 | 2.11× faster |
| sin | 3 elements | 219.9 | 104.2 | 2.11× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,918.5 | 909.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,918.5 | 909.0 | 2.11× faster |
| isnan | 3 elements | 211.5 | 100.2 | 2.11× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,919.0 | 909.0 | 2.11× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,919.0 | 909.0 | 2.11× faster |
| integer mod | 3 elements, int64 | 244.9 | 116.0 | 2.11× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,919.0 | 908.0 | 2.11× faster |
| arccos | 3 elements | 220.9 | 104.5 | 2.11× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 984.5 | 464.5 | 2.12× faster |
| integer subtract | 3 elements, int64 | 240.2 | 113.3 | 2.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,534.0 | 1,666.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,717.0 | 808.0 | 2.12× faster |
| integer add | 3 elements, int64 | 242.6 | 114.1 | 2.13× faster |
| integer remainder | 3 elements, int64 | 239.0 | 112.3 | 2.13× faster |
| fmin.different | 3 elements | 245.6 | 115.4 | 2.13× faster |
| Output reuse: fmin | 8 × 3, float64 | 411.9 | 193.2 | 2.13× faster |
| Array protocol: pickle | 3 int64 elements | 4,012.0 | 1,881.7 | 2.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,231.0 | 1,515.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,463.0 | 3,030.0 | 2.13× faster |
| Output reuse: floor divide | 8 × 3, float64 | 564.4 | 264.4 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,372.5 | 1,111.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,130.0 | 1,464.0 | 2.14× faster |
| Output reuse: left shift | 8 × 3, int64 | 544.0 | 254.2 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,029.0 | 1,414.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,029.5 | 1,414.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,029.0 | 1,413.0 | 2.14× faster |
| integer positive | 3 elements, int64 | 214.0 | 99.8 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 256.7 | 119.3 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,241.0 | 1,969.0 | 2.15× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,070.0 | 959.5 | 2.16× faster |
| bitwise not | 3 elements | 212.3 | 98.4 | 2.16× faster |
| Output reuse: minimum | 8 × 3, float64 | 417.0 | 193.2 | 2.16× faster |
| where | 1,024 elements | 1,062.5 | 491.9 | 2.16× faster |
| Output reuse: remainder | 8 × 3, float64 | 549.1 | 254.2 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,704.0 | 4,948.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,625.0 | 1,212.0 | 2.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,969.0 | 909.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,313.0 | 606.0 | 2.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,313.0 | 606.0 | 2.17× faster |
| bitwise invert | 3 elements | 212.1 | 97.5 | 2.18× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,080.0 | 1,414.0 | 2.18× faster |
| isscalar | 1,024 elements | 541.0 | 248.1 | 2.18× faster |
| size | 3 elements | 203.4 | 93.0 | 2.19× faster |
| Output reuse: stack | 512 × 3, float64 | 4,850.8 | 2,216.9 | 2.19× faster |
| integer operator.not equal | 3 elements, int64 | 266.1 | 121.6 | 2.19× faster |
| integer maximum | 3 elements, int64 | 239.9 | 109.6 | 2.19× faster |
| invert | 3 elements | 213.2 | 97.3 | 2.19× faster |
| copy | 1,024 elements | 476.9 | 217.6 | 2.19× faster |
| integer minimum | 3 elements, int64 | 239.8 | 109.3 | 2.19× faster |
| column stack | 1,024 elements | 1,754.7 | 798.8 | 2.20× faster |
| sign | 3 elements | 219.5 | 99.9 | 2.20× faster |
| size | 1,024 elements | 204.4 | 93.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,332.0 | 1,515.0 | 2.20× faster |
| integer negative | 3 elements, int64 | 216.2 | 98.3 | 2.20× faster |
| logical not | 3 elements | 220.6 | 100.3 | 2.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,222.0 | 1,010.0 | 2.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,221.0 | 1,009.5 | 2.20× faster |
| positive | 3 elements | 216.1 | 98.2 | 2.20× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 377.0 | 171.3 | 2.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,221.0 | 1,009.0 | 2.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,222.0 | 1,009.0 | 2.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,222.0 | 1,009.0 | 2.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,222.0 | 1,009.0 | 2.20× faster |
| copy | 3 elements | 314.7 | 142.9 | 2.20× faster |
| linalg.norm | 1,024 elements | 1,214.0 | 550.7 | 2.20× faster |
| integer operator.equal | 3 elements, int64 | 265.4 | 120.3 | 2.21× faster |
| sqrt | 3 elements | 210.3 | 95.2 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,130.0 | 1,414.0 | 2.21× faster |
| integer operator.greater | 3 elements, int64 | 261.5 | 118.0 | 2.22× faster |
| split | 3 elements | 4,292.5 | 1,933.7 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,019.0 | 909.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,019.0 | 909.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,019.0 | 909.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,019.0 | 909.0 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,019.0 | 909.0 | 2.22× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.4 | 119.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,020.0 | 909.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,020.0 | 909.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,020.0 | 909.0 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,020.0 | 909.0 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,020.0 | 909.0 | 2.22× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,030.0 | 1,363.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,019.0 | 908.0 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,928.5 | 1,313.0 | 2.23× faster |
| operator.floordiv | 3 elements | 259.4 | 116.3 | 2.23× faster |
| operator.right shift | 3 elements | 265.7 | 119.1 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,837.0 | 1,717.0 | 2.23× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,919.0 | 858.0 | 2.24× faster |
| integer operator.greater equal | 3 elements, int64 | 267.3 | 119.5 | 2.24× faster |
| integer operator.bitwise and | 3 elements, int64 | 265.2 | 118.3 | 2.24× faster |
| integer operator.less equal | 3 elements, int64 | 267.9 | 119.3 | 2.25× faster |
| diagonal | 32 × 32 | 571.5 | 254.2 | 2.25× faster |
| operator.left shift | 3 elements | 269.6 | 119.9 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,726.0 | 1,212.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,726.0 | 1,212.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,726.0 | 1,212.0 | 2.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,272.0 | 1,010.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,726.5 | 1,212.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,726.5 | 1,212.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,727.0 | 1,212.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,727.0 | 1,212.0 | 2.25× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,327.1 | 589.8 | 2.25× faster |
| copysign | 1,024 elements | 716.4 | 317.8 | 2.25× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,871.2 | 828.8 | 2.26× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,342.0 | 1,919.0 | 2.26× faster |
| outer | 1,024 elements | 6,585.2 | 2,909.0 | 2.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,524.0 | 1,111.0 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,524.0 | 1,111.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,524.0 | 1,111.0 | 2.27× faster |
| Output reuse: positive | 512 × 3, float64 | 762.7 | 335.6 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,524.0 | 1,110.0 | 2.27× faster |
| integer operator.less | 3 elements, int64 | 270.6 | 119.0 | 2.27× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,070.0 | 909.0 | 2.28× faster |
| Arguments: tobytes order | 512 × 3, float64 | 833.9 | 366.1 | 2.28× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,060.2 | 464.5 | 2.28× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,231.0 | 1,414.0 | 2.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,231.0 | 1,414.0 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,231.0 | 1,414.0 | 2.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,231.0 | 1,414.0 | 2.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,231.5 | 1,414.0 | 2.29× faster |
| integer abs | 3 elements, int64 | 219.8 | 96.1 | 2.29× faster |
| negative | 3 elements | 216.4 | 94.6 | 2.29× faster |
| log | 3 elements | 242.5 | 105.8 | 2.29× faster |
| operator.xor | 3 elements | 268.9 | 117.3 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,938.0 | 1,716.0 | 2.29× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,261.0 | 2,727.0 | 2.30× faster |
| integer operator.subtract | 3 elements, int64 | 255.8 | 111.4 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,322.0 | 1,010.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,322.0 | 1,010.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,322.5 | 1,010.0 | 2.30× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,322.5 | 1,010.0 | 2.30× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,322.5 | 1,010.0 | 2.30× faster |
| Output reuse: not equal | 512 × 3, float64 | 701.6 | 305.1 | 2.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,323.0 | 1,010.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,323.0 | 1,010.0 | 2.30× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,322.0 | 1,009.5 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,322.0 | 1,009.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,322.0 | 1,009.0 | 2.30× faster |
| integer positive | 1,024 elements, int64 | 422.2 | 183.2 | 2.30× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,868.0 | 808.0 | 2.31× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,906.8 | 823.7 | 2.31× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 447.4 | 193.2 | 2.32× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 447.4 | 193.2 | 2.32× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,222.0 | 959.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,095.5 | 6,513.5 | 2.32× faster |
| integer operator.multiply | 3 elements, int64 | 267.1 | 115.1 | 2.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,120.0 | 909.0 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,120.0 | 909.0 | 2.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,120.0 | 909.0 | 2.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,120.0 | 909.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,827.5 | 1,212.0 | 2.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,121.0 | 909.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,827.0 | 1,211.0 | 2.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,121.0 | 908.0 | 2.34× faster |
| 2D vector negation | pre-existing rows | 212.6 | 91.0 | 2.34× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,614.0 | 2,827.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,107.0 | 4,746.0 | 2.34× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,098.3 | 467.8 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,727.0 | 1,161.0 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,451.0 | 4,443.0 | 2.35× faster |
| Output reuse: copysign | 8 × 3, float64 | 406.8 | 172.9 | 2.35× faster |
| Output reuse: round | 8 × 3, float64 | 706.7 | 300.0 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,332.0 | 1,414.0 | 2.36× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,332.0 | 1,414.0 | 2.36× faster |
| 2D vector unary plus | pre-existing rows | 228.5 | 96.9 | 2.36× faster |
| 3D vector absolute value | pre-existing rows | 217.3 | 92.1 | 2.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,958.0 | 2,524.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,626.0 | 1,111.0 | 2.36× faster |
| 3D vector unary plus | pre-existing rows | 230.1 | 97.3 | 2.36× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,504.6 | 636.1 | 2.37× faster |
| integer absolute | 3 elements, int64 | 227.9 | 96.2 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,272.0 | 959.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,918.0 | 808.0 | 2.37× faster |
| abs | 3 elements | 219.6 | 92.5 | 2.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,877.5 | 1,212.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,918.5 | 808.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,919.0 | 808.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,919.0 | 808.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,919.0 | 808.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,919.0 | 808.0 | 2.38× faster |
| absolute | 3 elements | 220.4 | 92.8 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,918.0 | 807.5 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,918.0 | 807.5 | 2.38× faster |
| 2D vector absolute value | pre-existing rows | 216.4 | 91.1 | 2.38× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 265.4 | 111.4 | 2.38× faster |
| result type | 1,024 elements | 168.0 | 70.4 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,209.0 | 4,695.0 | 2.39× faster |
| Array method: max | 3 elements | 358.5 | 150.1 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,342.0 | 1,817.5 | 2.39× faster |
| integer operator.positive | 3 elements, int64 | 232.5 | 97.3 | 2.39× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,080.1 | 868.3 | 2.40× faster |
| result type | 3 elements | 168.9 | 70.5 | 2.40× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,767.1 | 737.1 | 2.40× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,423.0 | 1,010.0 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,423.0 | 1,010.0 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,029.0 | 1,262.5 | 2.40× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 793.2 | 330.4 | 2.40× faster |
| integer operator.negative | 3 elements, int64 | 234.0 | 97.4 | 2.40× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,617.0 | 671.2 | 2.41× faster |
| integer operator.invert | 3 elements, int64 | 233.3 | 96.8 | 2.41× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,816.0 | 2,827.0 | 2.41× faster |
| Output reuse: less equal | 8 × 3, float64 | 417.0 | 172.9 | 2.41× faster |
| Output reuse: greater equal | 8 × 3, float64 | 417.0 | 172.9 | 2.41× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,706.4 | 706.9 | 2.41× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,322.0 | 959.0 | 2.42× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,322.0 | 959.0 | 2.42× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,323.0 | 959.0 | 2.42× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,323.0 | 959.0 | 2.42× faster |
| fliplr | 3 elements | 239.0 | 98.6 | 2.42× faster |
| integer power | 3 elements, int64 | 237.3 | 97.8 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,047.0 | 4,140.0 | 2.43× faster |
| vstack | 1,024 elements | 1,702.9 | 701.7 | 2.43× faster |
| Array method: min | 3 elements | 356.8 | 146.9 | 2.43× faster |
| Output reuse: hypot | 8 × 3, float64 | 544.0 | 223.7 | 2.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,969.0 | 808.0 | 2.44× faster |
| integer operator.positive | 1,024 elements, int64 | 455.0 | 186.7 | 2.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,160.0 | 2,524.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,221.0 | 909.0 | 2.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,221.0 | 909.0 | 2.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,221.0 | 909.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,221.5 | 909.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,221.5 | 909.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,222.0 | 908.5 | 2.45× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,222.0 | 908.0 | 2.45× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,222.0 | 908.0 | 2.45× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,391.0 | 3,837.0 | 2.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,059.0 | 2,474.0 | 2.45× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,545.8 | 630.5 | 2.45× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,342.0 | 1,767.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,231.0 | 1,313.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,231.0 | 1,313.0 | 2.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,715.0 | 2,727.0 | 2.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,231.0 | 1,312.0 | 2.46× faster |
| 3D vector negation | pre-existing rows | 225.7 | 91.6 | 2.46× faster |
| squeeze | 1 × 16 × 64 | 231.9 | 94.1 | 2.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,736.0 | 1,515.0 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,988.5 | 1,615.5 | 2.47× faster |
| Output reuse: maximum | 8 × 3, float64 | 477.9 | 193.2 | 2.47× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 478.0 | 193.2 | 2.47× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,650.8 | 1,474.6 | 2.48× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 1,060.0 | 2.48× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,019.0 | 808.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,019.0 | 808.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,019.0 | 808.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,019.0 | 808.0 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,776.5 | 1,111.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,029.0 | 1,212.0 | 2.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,029.0 | 1,212.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,029.0 | 1,212.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,039.0 | 1,616.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,272.0 | 909.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,020.0 | 808.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,020.0 | 808.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,020.0 | 808.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,088.0 | 3,635.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,291.0 | 1,716.0 | 2.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,806.5 | 2,322.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,029.0 | 1,211.0 | 2.50× faster |
| isinf | 3 elements | 250.2 | 99.7 | 2.51× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,391.0 | 3,736.0 | 2.51× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,661.0 | 1,454.2 | 2.52× faster |
| count nonzero | 3 elements | 202.9 | 80.3 | 2.53× faster |
| isscalar | 3 elements | 581.2 | 229.8 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,342.0 | 1,716.0 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,837.0 | 1,515.0 | 2.53× faster |
| bool | scalar 3 | 188.1 | 74.2 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,824.0 | 5,049.0 | 2.54× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,412.0 | 2,524.0 | 2.54× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,206.3 | 868.4 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,827.0 | 1,111.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,827.0 | 1,111.0 | 2.54× faster |
| diag | 32 elements | 973.7 | 382.4 | 2.55× faster |
| unravel index | 3 elements | 509.0 | 199.8 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,575.0 | 1,010.0 | 2.55× faster |
| where(condition): 2d | 512 × 2 | 3,579.5 | 1,403.6 | 2.55× faster |
| integer operator.absolute | 3 elements, int64 | 239.5 | 93.8 | 2.55× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,322.0 | 909.0 | 2.55× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,322.0 | 909.0 | 2.55× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,322.0 | 909.0 | 2.55× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,322.0 | 909.0 | 2.55× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,322.0 | 909.0 | 2.55× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,322.0 | 909.0 | 2.55× faster |
| Output reuse: fmax | 8 × 3, float64 | 467.8 | 183.1 | 2.55× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,322.5 | 909.0 | 2.56× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,322.5 | 909.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,323.0 | 909.0 | 2.56× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,323.0 | 909.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,462.0 | 2,524.0 | 2.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,139.5 | 1,615.0 | 2.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,727.0 | 1,060.5 | 2.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,635.0 | 1,413.0 | 2.57× faster |
| bool | scalar 1,024 | 189.7 | 73.7 | 2.57× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,789.8 | 3,025.5 | 2.57× faster |
| shape | 3 elements | 186.1 | 72.2 | 2.58× faster |
| unravel index | 1,024 elements | 1,839.1 | 712.9 | 2.58× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,130.0 | 1,212.0 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,130.5 | 1,212.0 | 2.58× faster |
| squared distance | 1,024 elements | 1,234.0 | 477.6 | 2.58× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,131.0 | 1,211.0 | 2.59× faster |
| shape | 1,024 elements | 185.6 | 71.7 | 2.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,222.0 | 858.0 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,824.0 | 4,948.0 | 2.59× faster |
| Arguments: reshape copy | 8 × 3, float64 | 844.1 | 325.4 | 2.59× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,969.0 | 757.3 | 2.60× faster |
| column stack | 3 elements | 1,138.5 | 437.8 | 2.60× faster |
| repeat | 1,024 elements | 1,893.0 | 724.1 | 2.61× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,878.2 | 716.9 | 2.62× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,121.0 | 807.5 | 2.63× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,625.7 | 615.9 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,736.0 | 1,414.0 | 2.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,736.0 | 1,413.0 | 2.64× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,676.5 | 1,009.5 | 2.65× faster |
| nonzero | 3 elements | 420.5 | 158.6 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,563.5 | 2,474.0 | 2.65× faster |
| Arguments: index tuple | 512 × 3, float64 | 945.8 | 356.0 | 2.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,907.0 | 2,222.0 | 2.66× faster |
| array equiv | 1,024 elements | 1,290.0 | 484.6 | 2.66× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,640.9 | 616.0 | 2.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,423.0 | 909.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,423.0 | 909.0 | 2.67× faster |
| vstack | 3 elements | 1,252.4 | 469.8 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,231.0 | 1,212.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,424.0 | 909.0 | 2.67× faster |
| integer operator.remainder | 3 elements, int64 | 261.4 | 97.9 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,171.0 | 808.0 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,534.0 | 1,313.0 | 2.69× faster |
| around.decimals | 3 elements | 1,623.5 | 602.5 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,130.0 | 1,161.0 | 2.70× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,596.6 | 589.9 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,322.5 | 858.0 | 2.71× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,837.0 | 1,413.5 | 2.71× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,601.7 | 589.9 | 2.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,463.0 | 2,373.0 | 2.72× faster |
| divmod | 3 elements | 537.6 | 197.1 | 2.73× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,637.3 | 600.0 | 2.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,030.0 | 1,110.0 | 2.73× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,584.5 | 1,313.0 | 2.73× faster |
| round.decimals | 3 elements | 1,621.5 | 593.4 | 2.73× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,221.0 | 808.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,221.0 | 808.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,221.0 | 808.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,221.0 | 808.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,221.0 | 808.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,221.0 | 808.0 | 2.75× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,221.0 | 808.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,221.0 | 808.0 | 2.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,221.0 | 808.0 | 2.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,221.0 | 808.0 | 2.75× faster |
| array equal | 1,024 elements | 1,069.3 | 389.0 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,332.0 | 1,212.0 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,332.0 | 1,212.0 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,332.0 | 1,212.0 | 2.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,887.5 | 1,414.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,221.5 | 808.0 | 2.75× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,221.5 | 808.0 | 2.75× faster |
| Arguments: full like shape | 8 × 3, float64 | 783.1 | 284.8 | 2.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,222.0 | 808.0 | 2.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,775.0 | 2,827.0 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,332.0 | 1,211.5 | 2.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,443.0 | 1,615.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 477.9 | 172.9 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,635.0 | 1,313.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,635.0 | 1,312.0 | 2.77× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,524.0 | 909.0 | 2.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,948.8 | 696.8 | 2.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,828.0 | 1,010.0 | 2.80× faster |
| stack | 1,024 elements | 1,771.7 | 632.5 | 2.80× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,827.0 | 1,009.0 | 2.80× faster |
| reshape | 1,024 elements | 520.2 | 185.6 | 2.80× faster |
| Arguments: interp period | 512 elements | 9,584.7 | 3,416.9 | 2.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,544.0 | 1,616.0 | 2.81× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,130.0 | 1,111.0 | 2.82× faster |
| Output reuse: not equal | 8 × 3, float64 | 488.1 | 172.9 | 2.82× faster |
| nonzero | 1,024 elements | 2,223.0 | 786.1 | 2.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,433.0 | 1,212.0 | 2.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,433.0 | 1,212.0 | 2.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,433.0 | 1,211.5 | 2.83× faster |
| diag | 3 elements | 752.5 | 264.9 | 2.84× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,098.3 | 386.4 | 2.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,736.0 | 1,313.0 | 2.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,736.0 | 1,312.0 | 2.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,614.0 | 2,322.5 | 2.85× faster |
| searchsorted | 1,024 elements | 9,202.8 | 3,224.7 | 2.85× faster |
| full like | 1,024 elements | 815.1 | 285.3 | 2.86× faster |
| Array method: any | 3 elements | 718.0 | 250.7 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,664.5 | 2,323.0 | 2.87× faster |
| transpose | 16 × 64 | 313.7 | 109.3 | 2.87× faster |
| Arguments: unique equal nan | 512 elements | 6,823.7 | 2,374.5 | 2.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,322.0 | 808.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,322.0 | 808.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,322.0 | 808.0 | 2.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,322.0 | 808.0 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,322.0 | 808.0 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,322.0 | 808.0 | 2.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,322.0 | 808.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,322.5 | 808.0 | 2.87× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,322.5 | 808.0 | 2.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,322.5 | 808.0 | 2.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,323.0 | 808.0 | 2.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,322.0 | 807.0 | 2.88× faster |
| Output reuse: equal | 8 × 3, float64 | 498.3 | 172.9 | 2.88× faster |
| Output reuse: less | 8 × 3, float64 | 498.3 | 172.9 | 2.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 909.0 | 2.89× faster |
| Array protocol: iter | 3 int64 elements | 435.4 | 150.6 | 2.89× faster |
| random.randint | 1,024 elements | 8,673.5 | 2,997.4 | 2.89× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 559.3 | 193.2 | 2.89× faster |
| clip | 1,024 elements | 1,663.9 | 574.5 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,705.0 | 1,969.0 | 2.90× faster |
| Array method: prod | 3 elements | 454.6 | 156.6 | 2.90× faster |
| transpose | 1 × 3 | 317.3 | 109.3 | 2.90× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 798.3 | 274.6 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,232.0 | 1,111.0 | 2.91× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,999.3 | 686.6 | 2.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,534.0 | 1,212.0 | 2.92× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,534.0 | 1,212.0 | 2.92× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,797.4 | 615.9 | 2.92× faster |
| matmul | 1,024 elements | 827.6 | 283.1 | 2.92× faster |
| Arguments: index range | 8 × 3, float64 | 1,489.8 | 508.4 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,373.0 | 808.0 | 2.94× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,745.0 | 1,615.0 | 2.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,048.0 | 1,717.0 | 2.94× faster |
| eye | 2 × 2 | 738.8 | 250.7 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,563.0 | 2,221.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,866.5 | 2,323.0 | 2.96× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,804.0 | 3,635.0 | 2.97× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,271.1 | 427.1 | 2.98× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,292.5 | 434.2 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,954.0 | 5,352.0 | 2.98× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,154.2 | 386.5 | 2.99× faster |
| linspace: dtype=float64 | 512 samples | 3,377.6 | 1,131.0 | 2.99× faster |
| int64 | scalar 1,024 | 219.2 | 73.2 | 2.99× faster |
| array equiv | 3 elements | 1,052.5 | 351.4 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,423.0 | 808.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,635.0 | 1,212.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,938.0 | 1,313.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,424.0 | 808.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,424.0 | 808.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,665.0 | 2,221.0 | 3.00× faster |
| intp | scalar 1,024 | 221.7 | 73.7 | 3.01× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,211.8 | 732.2 | 3.02× faster |
| nanmax | 1,024 elements, finite/NaN | 1,807.1 | 598.0 | 3.02× faster |
| intp | scalar 3 | 220.7 | 72.7 | 3.04× faster |
| ones | 1,024 elements | 774.6 | 255.1 | 3.04× faster |
| eye | 32 × 32 | 979.3 | 322.4 | 3.04× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,685.5 | 1,212.0 | 3.04× faster |
| int64 | scalar 3 | 222.2 | 72.7 | 3.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,664.0 | 2,171.0 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,499.5 | 5,049.0 | 3.07× faster |
| full | 1,024 elements | 757.6 | 246.6 | 3.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,736.0 | 1,212.0 | 3.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,736.0 | 1,212.0 | 3.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,737.0 | 1,212.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,736.0 | 1,211.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,736.5 | 1,211.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,433.5 | 1,111.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,867.0 | 2,222.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,867.0 | 2,221.5 | 3.09× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,701.4 | 550.3 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,430.0 | 4,342.0 | 3.09× faster |
| Array method: sum | 1,024 elements | 519.4 | 167.7 | 3.10× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,083.3 | 7,127.9 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,130.0 | 1,010.0 | 3.10× faster |
| Arguments: std correction | 512 × 3, float64 | 14,847.4 | 4,779.6 | 3.11× faster |
| reshape | 3 elements | 533.9 | 170.8 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,270.5 | 2,322.0 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,967.5 | 2,221.5 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,222.0 | 707.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,222.0 | 707.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,222.0 | 707.0 | 3.14× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,373.2 | 434.2 | 3.16× faster |
| Array protocol: iter | 1,024 int64 elements | 22,286.8 | 7,042.2 | 3.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,878.0 | 909.0 | 3.17× faster |
| stack | 3 elements | 1,333.4 | 421.1 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,371.0 | 2,323.0 | 3.17× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,098.3 | 345.8 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,534.0 | 1,111.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,534.0 | 1,111.0 | 3.18× faster |
| sort | 3 elements, non-monotonic | 562.9 | 176.9 | 3.18× faster |
| Output reuse: stack | 8 × 3, float64 | 1,749.1 | 549.2 | 3.18× faster |
| nanmin | 1,024 elements, finite/NaN | 1,768.5 | 555.2 | 3.19× faster |
| positive | 1,024 elements | 597.1 | 187.1 | 3.19× faster |
| around | 1,024 elements | 898.0 | 280.7 | 3.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,421.9 | 4,820.3 | 3.20× faster |
| diff | 1,024 elements | 1,655.1 | 517.1 | 3.20× faster |
| matmul | 3 elements | 464.3 | 145.0 | 3.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,762.1 | 550.3 | 3.20× faster |
| Output reuse: sum | 512 × 3, float64 | 4,835.6 | 1,505.1 | 3.21× faster |
| Array protocol: repr | 1,024 int64 elements | 17,273.9 | 5,359.7 | 3.22× faster |
| operator.matmul | 1,024 elements | 762.7 | 236.4 | 3.23× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,169.0 | 2,222.0 | 3.23× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,792.3 | 555.4 | 3.23× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,442.3 | 4,779.6 | 3.23× faster |
| trace | 32 × 32 | 770.3 | 238.0 | 3.24× faster |
| all | 1,024 elements | 1,339.7 | 413.1 | 3.24× faster |
| 2D vector addition | indexed row, tuple as right operand | 502.6 | 154.0 | 3.26× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,585.4 | 484.7 | 3.27× faster |
| trace | 1 × 3 | 748.5 | 228.8 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,635.0 | 1,111.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,635.0 | 1,111.0 | 3.27× faster |
| fliplr | 1,024 elements | 278.1 | 84.9 | 3.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,322.0 | 707.0 | 3.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,323.0 | 707.0 | 3.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,323.0 | 707.0 | 3.29× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,644.5 | 1,413.0 | 3.29× faster |
| vecdot | 3 elements | 376.3 | 114.4 | 3.29× faster |
| ones like | 1,024 elements | 935.6 | 283.7 | 3.30× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,995.0 | 4,544.0 | 3.30× faster |
| random.rand | 3 elements | 413.4 | 125.1 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,674.0 | 2,322.0 | 3.30× faster |
| Output reuse: clip | 8 × 3, float64 | 1,479.6 | 447.5 | 3.31× faster |
| distance | 1,024 elements | 1,717.9 | 515.7 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,039.0 | 1,212.0 | 3.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,039.0 | 1,211.5 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,039.0 | 1,211.0 | 3.34× faster |
| linspace: dtype=int64 | 512 samples | 4,059.2 | 1,211.7 | 3.35× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 503.8 | 150.3 | 3.35× faster |
| cumprod | 1,024 elements | 3,803.2 | 1,134.6 | 3.35× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 473.6 | 141.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,472.0 | 2,221.0 | 3.36× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,952.5 | 579.7 | 3.37× faster |
| round | 1,024 elements | 857.4 | 254.4 | 3.37× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 495.3 | 146.6 | 3.38× faster |
| Arguments: ones like shape | 8 × 3, float64 | 793.2 | 233.9 | 3.39× faster |
| 2D vector addition | indexed row, tuple as left operand | 504.0 | 148.5 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,866.0 | 2,020.0 | 3.40× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 506.2 | 148.8 | 3.40× faster |
| Arguments: searchsorted right | 512 elements | 833.9 | 244.1 | 3.42× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 512.4 | 149.9 | 3.42× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 510.2 | 147.7 | 3.45× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 519.6 | 150.0 | 3.46× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 504.3 | 145.5 | 3.47× faster |
| Array method: sum | 3 elements | 370.4 | 106.8 | 3.47× faster |
| ix  | 1,024 elements | 1,670.0 | 479.7 | 3.48× faster |
| broadcast arrays | 3 elements | 927.5 | 266.4 | 3.48× faster |
| isneginf | 1,024 elements | 1,118.6 | 320.8 | 3.49× faster |
| 3D vector addition | indexed row, tuple as right operand | 528.0 | 151.3 | 3.49× faster |
| 3D vector addition | indexed row, tuple as left operand | 520.2 | 148.7 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,534.0 | 1,010.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,534.0 | 1,010.0 | 3.50× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,171.1 | 620.4 | 3.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,828.0 | 808.0 | 3.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,706.4 | 484.7 | 3.52× faster |
| dot | 1,024 elements | 733.0 | 208.2 | 3.52× faster |
| Output reuse: argmax | 8 × 3, float64 | 823.8 | 233.9 | 3.52× faster |
| Arguments: searchsorted right | 8 elements | 681.3 | 193.2 | 3.53× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,852.9 | 525.1 | 3.53× faster |
| Array method: any | 1,024 elements | 868.5 | 246.1 | 3.53× faster |
| frombuffer.offset | 1,024 elements | 416.9 | 118.0 | 3.53× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,322.4 | 656.4 | 3.54× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 522.1 | 147.2 | 3.55× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,444.1 | 406.8 | 3.55× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 522.9 | 146.8 | 3.56× faster |
| moveaxis | 1 × 3 | 2,011.0 | 561.9 | 3.58× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,171.0 | 605.8 | 3.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.3 | 585.6 | 3.59× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,806.7 | 1,616.9 | 3.59× faster |
| flatnonzero | 3 elements | 765.3 | 212.5 | 3.60× faster |
| linspace: retstep=True | 512 samples | 3,130.2 | 868.4 | 3.60× faster |
| frombuffer.offset | 3 elements | 424.1 | 117.5 | 3.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,928.0 | 808.0 | 3.62× faster |
| moveaxis | 16 × 64 | 2,036.9 | 561.4 | 3.63× faster |
| inner | 1,024 elements | 854.7 | 235.4 | 3.63× faster |
| deg2rad | 1,024 elements | 1,104.1 | 304.0 | 3.63× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 530.4 | 146.0 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,039.0 | 1,111.0 | 3.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,039.0 | 1,111.0 | 3.64× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,837.7 | 504.9 | 3.64× faster |
| linspace: dtype=bool | 512 samples | 3,130.3 | 858.3 | 3.65× faster |
| integer operator.matmul | 3 elements, int64 | 465.1 | 127.2 | 3.66× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,135.6 | 1,403.3 | 3.66× faster |
| squared length | 1,024 elements | 762.3 | 208.0 | 3.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,443.0 | 1,212.0 | 3.67× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,145.7 | 1,403.4 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 541.1 | 147.4 | 3.67× faster |
| ix  | 3 elements | 1,676.3 | 456.2 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,089.5 | 1,111.0 | 3.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,089.5 | 1,111.0 | 3.68× faster |
| integer divide | 3 elements, int64 | 516.9 | 140.3 | 3.68× faster |
| 2D vector subtraction | existing row, tuple as right operand | 401.4 | 108.8 | 3.69× faster |
| where | 3 elements | 494.1 | 133.9 | 3.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 416.8 | 112.7 | 3.70× faster |
| identity | 32 × 32 | 1,369.8 | 368.1 | 3.72× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,484.0 | 666.4 | 3.73× faster |
| Output reuse: argmin | 8 × 3, float64 | 833.9 | 223.7 | 3.73× faster |
| zeros like: dtype=bool | 8 elements | 717.0 | 191.8 | 3.74× faster |
| ravel multi index | 3 elements | 614.7 | 163.7 | 3.76× faster |
| 2D vector subtraction | existing row, tuple as left operand | 418.7 | 111.3 | 3.76× faster |
| Arguments: var correction | 512 × 3, float64 | 12,869.4 | 3,416.9 | 3.77× faster |
| Array method: all | 3 elements | 582.8 | 154.7 | 3.77× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,190.5 | 1,110.0 | 3.78× faster |
| integer true divide | 3 elements, int64 | 516.7 | 136.8 | 3.78× faster |
| 2D vector addition | existing row, tuple as left operand | 425.9 | 112.4 | 3.79× faster |
| flatnonzero | 1,024 elements | 3,044.2 | 803.4 | 3.79× faster |
| array equal | 3 elements | 1,127.8 | 297.5 | 3.79× faster |
| diff | 3 elements | 1,388.1 | 365.1 | 3.80× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 418.8 | 109.9 | 3.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,241.0 | 1,111.0 | 3.82× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,696.4 | 444.3 | 3.82× faster |
| 3D vector addition | existing row, tuple as left operand | 428.3 | 111.4 | 3.84× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 422.3 | 109.6 | 3.85× faster |
| meshgrid | two 32-element vectors | 7,891.0 | 2,045.6 | 3.86× faster |
| hstack | 1,024 elements | 1,421.2 | 368.3 | 3.86× faster |
| 2D vector addition | existing row, tuple as right operand | 423.0 | 109.5 | 3.86× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 419.4 | 108.2 | 3.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 436.8 | 112.5 | 3.88× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,484.7 | 381.4 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,938.0 | 1,010.0 | 3.90× faster |
| broadcast shapes | 1,024 elements | 922.9 | 234.4 | 3.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 439.4 | 111.0 | 3.96× faster |
| 3D vector subtraction | existing row, tuple as left operand | 440.3 | 110.8 | 3.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 436.0 | 109.7 | 3.97× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 406.8 | 102.2 | 3.98× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 854.2 | 213.6 | 4.00× faster |
| zeros like: dtype=bool | 512 elements | 767.4 | 191.8 | 4.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,484.0 | 615.9 | 4.03× faster |
| identity | 2 × 2 | 1,098.8 | 271.0 | 4.05× faster |
| zeros like: dtype=int | 8 elements | 737.1 | 181.7 | 4.06× faster |
| rollaxis | 1 × 3 | 513.6 | 126.6 | 4.06× faster |
| rollaxis | 16 × 64 | 513.6 | 126.6 | 4.06× faster |
| Output reuse: mean | 512 × 3, float64 | 6,132.1 | 1,505.1 | 4.07× faster |
| meshgrid | two 3-element vectors | 7,206.6 | 1,768.5 | 4.07× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,347.7 | 575.6 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,948.0 | 1,212.0 | 4.08× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,933.4 | 716.9 | 4.09× faster |
| take | 3 elements | 673.7 | 164.2 | 4.10× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,423.7 | 345.7 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,534.0 | 858.0 | 4.12× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,813.3 | 6,992.6 | 4.12× faster |
| 3D vector addition | existing row, tuple as right operand | 453.4 | 109.3 | 4.15× faster |
| integer operator.true divide | 3 elements, int64 | 549.5 | 132.2 | 4.16× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 439.5 | 105.5 | 4.17× faster |
| Output reuse: radians | 512 × 3, float64 | 1,779.6 | 427.1 | 4.17× faster |
| zeros like: dtype=float | 8 elements | 716.9 | 171.7 | 4.18× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,530.4 | 366.1 | 4.18× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,353.6 | 6,997.6 | 4.19× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,708.5 | 406.8 | 4.20× faster |
| full like | 3 elements | 587.3 | 139.8 | 4.20× faster |
| radians | 1,024 elements | 1,195.8 | 284.0 | 4.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,866.0 | 1,615.5 | 4.25× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,896.0 | 2,323.0 | 4.26× faster |
| unique: return index | 512 elements | 7,462.1 | 1,741.8 | 4.28× faster |
| expand dims | 3 elements | 1,172.0 | 273.0 | 4.29× faster |
| linspace: endpoint=False | 512 samples | 2,993.9 | 696.7 | 4.30× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,372.5 | 782.5 | 4.31× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,923.7 | 3,452.5 | 4.32× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,938.0 | 909.0 | 4.33× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,322.0 | 305.1 | 4.33× faster |
| expand dims | 1,024 elements | 1,190.3 | 274.1 | 4.34× faster |
| zeros like: dtype=float | 512 elements | 878.5 | 201.9 | 4.35× faster |
| operator.matmul | 3 elements | 432.7 | 99.2 | 4.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,959.3 | 3,406.8 | 4.39× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,474.6 | 1,016.9 | 4.40× faster |
| rad2deg | 1,024 elements | 1,102.0 | 250.3 | 4.40× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,959.3 | 2,033.9 | 4.40× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,795.0 | 2,222.0 | 4.41× faster |
| cumsum | 1,024 elements | 3,869.0 | 877.6 | 4.41× faster |
| degrees | 1,024 elements | 1,104.5 | 250.4 | 4.41× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,852.5 | 646.2 | 4.41× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,066.7 | 5,902.0 | 4.42× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,169.4 | 1,622.0 | 4.42× faster |
| Output reuse: logical and | 8 × 3, float64 | 905.1 | 203.3 | 4.45× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,222.9 | 6,088.8 | 4.47× faster |
| Output reuse: amax | 512 × 3, float64 | 8,506.8 | 1,901.7 | 4.47× faster |
| isposinf | 1,024 elements | 1,427.8 | 317.8 | 4.49× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,088.1 | 3,569.5 | 4.51× faster |
| broadcast to | 1,024 elements | 1,621.5 | 359.5 | 4.51× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,083.0 | 905.1 | 4.51× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,042.4 | 894.9 | 4.52× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,805.1 | 1,062.7 | 4.52× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 918.9 | 202.0 | 4.55× faster |
| zeros like: dtype=int | 512 elements | 878.5 | 191.9 | 4.58× faster |
| broadcast arrays | 1,024 elements | 1,191.9 | 256.8 | 4.64× faster |
| 2D vector cross product | pre-existing rows | 340.4 | 73.0 | 4.66× faster |
| 3D vector dot product | pre-existing rows | 346.7 | 74.3 | 4.67× faster |
| 2D vector dot product | pre-existing rows | 343.9 | 73.6 | 4.67× faster |
| inner | 3 elements | 439.3 | 93.6 | 4.69× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,840.6 | 1,027.1 | 4.71× faster |
| interp | 3 elements | 553.7 | 117.0 | 4.73× faster |
| dot | 3 elements | 353.5 | 74.5 | 4.74× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,810.2 | 381.4 | 4.75× faster |
| repeat | 3 elements | 628.5 | 132.2 | 4.75× faster |
| std | 1,024 elements | 5,859.1 | 1,232.0 | 4.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,261.0 | 1,312.5 | 4.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,260.5 | 1,312.0 | 4.77× faster |
| integer true divide | 1,024 elements, int64 | 2,927.0 | 605.9 | 4.83× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,393.1 | 494.8 | 4.84× faster |
| Output reuse: logical xor | 8 × 3, float64 | 935.6 | 193.2 | 4.84× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,837.4 | 585.7 | 4.84× faster |
| broadcast to | 3 elements | 1,630.7 | 335.1 | 4.87× faster |
| array | 1,024 elements | 18,774.5 | 3,853.1 | 4.87× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,789.8 | 976.3 | 4.91× faster |
| argwhere | 1,024 elements | 3,396.4 | 691.1 | 4.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,664.0 | 1,312.0 | 5.08× faster |
| Output reuse: prod | 512 × 3, float64 | 4,393.2 | 864.4 | 5.08× faster |
| interp.unordered | 3 elements | 514.6 | 101.2 | 5.08× faster |
| Output reuse: isneginf | 8 × 3, float64 | 884.8 | 172.9 | 5.12× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,218.3 | 5,119.5 | 5.12× faster |
| Output reuse: sum | 8 × 3, float64 | 1,205.1 | 233.9 | 5.15× faster |
| fabs | 1,024 elements | 2,026.3 | 393.1 | 5.15× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,793.4 | 5,361.8 | 5.18× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,884.4 | 5,351.7 | 5.21× faster |
| vector norm: ord=1, axis=0 | 8 elements | 954.3 | 181.8 | 5.25× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,354.3 | 5,210.3 | 5.25× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,016.9 | 193.2 | 5.26× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,774.6 | 335.6 | 5.29× faster |
| cross | 1,024 × 3 | 16,682.7 | 3,150.7 | 5.29× faster |
| full | 3 elements | 478.0 | 90.0 | 5.31× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,486.2 | 4,750.9 | 5.36× faster |
| Arguments: unique options | 512 elements | 15,966.0 | 2,969.5 | 5.38× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,098.3 | 203.4 | 5.40× faster |
| 3D vector squared length | pre-existing rows | 375.0 | 69.2 | 5.42× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,632.2 | 4,897.3 | 5.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,059.0 | 1,111.0 | 5.45× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,025.4 | 549.2 | 5.51× faster |
| squared length | 3 elements | 388.0 | 70.3 | 5.52× faster |
| hstack | 3 elements | 927.4 | 167.6 | 5.53× faster |
| broadcast shapes | 3 elements | 1,153.7 | 206.9 | 5.58× faster |
| determinant | 32 × 32 | 5,954.6 | 1,062.4 | 5.60× faster |
| 2D vector squared length | pre-existing rows | 382.1 | 68.0 | 5.62× faster |
| Array method: mean | 1,024 elements | 1,586.9 | 282.2 | 5.62× faster |
| Output reuse: power | 512 × 3, float64 | 49,728.6 | 8,816.8 | 5.64× faster |
| linalg.det | 32 × 32 | 5,999.1 | 1,056.5 | 5.68× faster |
| Array method: mean | 3 elements | 1,430.3 | 250.7 | 5.71× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,688.1 | 4,493.4 | 5.72× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,342.4 | 233.9 | 5.74× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,270.0 | 1,262.0 | 5.76× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,697.9 | 4,629.8 | 5.77× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,136.0 | 196.9 | 5.77× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,856.5 | 1,009.5 | 5.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,462.0 | 1,111.0 | 5.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,674.0 | 1,313.0 | 5.84× faster |
| unique: return index | 8 elements | 2,423.4 | 414.0 | 5.85× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,512.5 | 1,111.0 | 5.86× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,825.3 | 1,504.6 | 5.87× faster |
| ones | 3 elements | 552.2 | 93.7 | 5.89× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,644.0 | 447.4 | 5.91× faster |
| linspace: dtype=int64 | 8 samples | 3,372.6 | 565.4 | 5.96× faster |
| Output reuse: floor | 512 × 3, float64 | 2,613.5 | 437.3 | 5.98× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,716.3 | 454.4 | 5.98× faster |
| diagflat | 32 elements | 2,551.5 | 426.6 | 5.98× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,786.9 | 464.5 | 6.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,132.2 | 1,515.3 | 6.03× faster |
| linspace: dtype=float64 | 8 samples | 2,933.3 | 484.7 | 6.05× faster |
| Arguments: index memoryview | 8 × 3, float64 | 955.9 | 157.6 | 6.07× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,765.0 | 1,111.0 | 6.09× faster |
| unique: return index, return counts, return inverse | 512 elements | 15,302.8 | 2,509.3 | 6.10× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,118.6 | 183.1 | 6.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,554.0 | 909.0 | 6.11× faster |
| Array protocol: contains | 1,024 int64 elements | 1,162.3 | 189.8 | 6.12× faster |
| Output reuse: amax | 8 × 3, float64 | 1,433.9 | 233.9 | 6.13× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 9,567.4 | 1,555.0 | 6.15× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,120.9 | 181.8 | 6.17× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,881.4 | 305.1 | 6.17× faster |
| Output reuse: prod | 8 × 3, float64 | 1,322.1 | 213.6 | 6.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,655.0 | 909.0 | 6.22× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,318.6 | 854.2 | 6.23× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,703.5 | 1,716.0 | 6.24× faster |
| Output reuse: amin | 512 × 3, float64 | 8,639.0 | 1,383.0 | 6.25× faster |
| argmin | 3 elements | 778.5 | 124.6 | 6.25× faster |
| Output reuse: all | 8 × 3, float64 | 1,342.4 | 213.6 | 6.28× faster |
| around | 3 elements | 739.3 | 117.5 | 6.29× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,805.0 | 1,717.0 | 6.29× faster |
| argmax | 3 elements | 776.9 | 123.1 | 6.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,018.0 | 1,111.0 | 6.32× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,133.8 | 1,118.7 | 6.38× faster |
| Output reuse: any | 8 × 3, float64 | 1,362.7 | 213.6 | 6.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,118.5 | 1,111.0 | 6.41× faster |
| Output reuse: amin | 8 × 3, float64 | 1,433.9 | 223.7 | 6.41× faster |
| ravel multi index | 1,024 elements | 3,735.7 | 580.7 | 6.43× faster |
| argsort | 3 elements, non-monotonic | 819.2 | 127.1 | 6.45× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 9,769.3 | 1,514.7 | 6.45× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,444.0 | 223.7 | 6.46× faster |
| nansum | 1,024 elements, finite/NaN | 4,273.2 | 661.0 | 6.46× faster |
| sum | 1,024 elements | 1,150.0 | 177.7 | 6.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,219.5 | 1,111.0 | 6.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,958.0 | 909.0 | 6.55× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,774.5 | 269.5 | 6.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,664.5 | 1,010.0 | 6.60× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,566.0 | 2,049.8 | 6.62× faster |
| linspace: retstep=True | 8 samples | 2,741.5 | 414.0 | 6.62× faster |
| ones like | 3 elements | 770.3 | 115.9 | 6.65× faster |
| linspace: dtype=bool | 8 samples | 3,165.5 | 474.6 | 6.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,472.0 | 1,110.5 | 6.73× faster |
| zeros like | 1,024 elements | 905.4 | 134.5 | 6.73× faster |
| isclose | 1,024 elements | 10,384.0 | 1,507.6 | 6.89× faster |
| round | 3 elements | 659.6 | 94.6 | 6.97× faster |
| linspace | 1,024 elements | 3,136.9 | 448.1 | 7.00× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,349.3 | 1,762.0 | 7.01× faster |
| Arguments: interp period | 8 elements | 5,862.7 | 833.9 | 7.03× faster |
| linspace: endpoint=False | 8 samples | 2,302.2 | 323.2 | 7.12× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,694.9 | 376.2 | 7.16× faster |
| zeros like | 3 elements | 670.0 | 93.5 | 7.17× faster |
| tile | 1,024 elements | 2,280.5 | 317.8 | 7.18× faster |
| isneginf | 3 elements | 837.5 | 116.4 | 7.20× faster |
| Output reuse: maximum | 512 × 3, float64 | 4,322.0 | 600.0 | 7.20× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,856.5 | 808.0 | 7.25× faster |
| outer | 3 elements | 1,118.1 | 154.1 | 7.26× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,857.0 | 807.0 | 7.26× faster |
| searchsorted | 3 elements | 654.9 | 89.5 | 7.32× faster |
| interp.unordered | 1,024 elements | 39,683.2 | 5,395.9 | 7.35× faster |
| random.uniform | 3 elements | 1,068.8 | 144.9 | 7.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,765.5 | 909.0 | 7.44× faster |
| any | 3 elements | 1,202.5 | 160.7 | 7.48× faster |
| ptp | 3 elements | 1,293.0 | 168.3 | 7.68× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,881.3 | 244.0 | 7.71× faster |
| cumsum | 3 elements | 1,027.1 | 131.7 | 7.80× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,361.0 | 808.0 | 7.87× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,412.0 | 808.0 | 7.94× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,861.0 | 233.9 | 7.96× faster |
| allclose | 1,024 elements | 11,530.1 | 1,420.2 | 8.12× faster |
| amax | 3 elements | 913.2 | 112.4 | 8.12× faster |
| 3D vector squared distance | pre-existing rows | 598.8 | 72.6 | 8.25× faster |
| 2D vector squared distance | pre-existing rows | 597.7 | 72.4 | 8.26× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,009.5 | 242.4 | 8.29× faster |
| squared distance | 3 elements | 621.6 | 74.8 | 8.31× faster |
| sum | 3 elements | 954.3 | 114.7 | 8.32× faster |
| cumprod | 3 elements | 955.9 | 114.8 | 8.33× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,029.6 | 242.4 | 8.37× faster |
| any | 1,024 elements | 1,367.8 | 161.7 | 8.46× faster |
| amin | 3 elements | 928.8 | 109.3 | 8.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,866.0 | 807.5 | 8.50× faster |
| mean | 1,024 elements | 1,877.3 | 220.2 | 8.53× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,464.2 | 171.7 | 8.53× faster |
| isposinf | 3 elements | 1,020.5 | 118.0 | 8.65× faster |
| prod | 3 elements | 963.6 | 110.3 | 8.74× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,886.5 | 213.6 | 8.83× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,891.5 | 213.6 | 8.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,961.9 | 898.7 | 8.86× faster |
| Output reuse: mean | 8 × 3, float64 | 2,100.0 | 233.9 | 8.98× faster |
| 2D vector length (norm) | pre-existing rows | 727.5 | 79.8 | 9.12× faster |
| clip | 3 elements | 1,330.6 | 145.7 | 9.13× faster |
| 3D vector length (norm) | pre-existing rows | 731.4 | 79.2 | 9.23× faster |
| diagflat | 3 elements | 2,946.1 | 316.8 | 9.30× faster |
| interp.periodic | 3 elements | 5,442.7 | 582.2 | 9.35× faster |
| linalg.norm | 3 elements | 755.4 | 80.4 | 9.40× faster |
| 3D vector distance | pre-existing rows | 994.5 | 105.6 | 9.42× faster |
| 2D vector distance | pre-existing rows | 992.1 | 104.0 | 9.54× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 17,521.5 | 1,833.6 | 9.56× faster |
| roll | 1,024 elements | 4,343.4 | 453.6 | 9.58× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,751.9 | 181.8 | 9.64× faster |
| all | 3 elements | 1,138.1 | 116.4 | 9.78× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,230.4 | 1,646.9 | 9.86× faster |
| distance | 3 elements | 1,050.0 | 106.1 | 9.90× faster |
| indices | 2 × 2 | 1,665.2 | 161.7 | 10.30× faster |
| Output reuse: any | 512 × 3, float64 | 4,993.2 | 477.9 | 10.45× faster |
| nansum | 3 elements, finite/NaN | 2,280.0 | 212.0 | 10.75× faster |
| Output reuse: std | 8 × 3, float64 | 5,583.0 | 488.1 | 11.44× faster |
| Output reuse: all | 512 × 3, float64 | 5,125.4 | 447.5 | 11.45× faster |
| determinant | 3 × 3 | 1,452.8 | 125.7 | 11.56× faster |
| linalg.det | 3 × 3 | 1,466.8 | 126.0 | 11.64× faster |
| random.randint | 3 elements | 2,622.7 | 224.2 | 11.70× faster |
| Arguments: unique equal nan | 8 elements | 5,038.9 | 427.1 | 11.80× faster |
| linspace | 3 elements | 2,390.0 | 200.7 | 11.91× faster |
| normalize | 3 elements | 1,152.1 | 92.9 | 12.40× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,806.7 | 223.7 | 12.55× faster |
| 3D vector normalization | pre-existing rows | 1,152.0 | 91.4 | 12.60× faster |
| unique: return counts | 8 elements | 4,735.7 | 373.6 | 12.68× faster |
| 2D vector normalization | pre-existing rows | 1,148.9 | 89.8 | 12.79× faster |
| Arguments: index range | 512 × 3, float64 | 83,531.8 | 6,518.6 | 12.81× faster |
| argwhere | 3 elements | 1,547.4 | 119.1 | 12.99× faster |
| mean | 3 elements | 1,708.5 | 131.2 | 13.02× faster |
| Output reuse: var | 8 × 3, float64 | 5,277.9 | 396.6 | 13.31× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,318.6 | 381.4 | 13.94× faster |
| unique: axis=0, return counts | 512 × 2 | 134,948.6 | 9,537.1 | 14.15× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,376.2 | 515.0 | 14.32× faster |
| Arguments: var correction | 8 × 3, float64 | 5,425.5 | 376.3 | 14.42× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,022.5 | 555.4 | 14.44× faster |
| tile | 3 elements | 1,949.5 | 134.7 | 14.47× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,246.7 | 10,102.6 | 14.77× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,606.8 | 305.0 | 15.10× faster |
| nanmax | 3 elements, finite/NaN | 1,666.3 | 110.3 | 15.11× faster |
| Array protocol: contains | 3 int64 elements | 983.1 | 64.5 | 15.24× faster |
| unique: axis=0, return index | 512 × 2 | 140,456.8 | 9,108.0 | 15.42× faster |
| roll | 3 elements | 4,173.0 | 269.5 | 15.48× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,471.2 | 350.8 | 15.60× faster |
| Arguments: unique options | 8 elements | 8,542.3 | 528.8 | 16.15× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,138.1 | 11,628.7 | 16.61× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,771.2 | 345.8 | 16.69× faster |
| Arguments: std correction | 8 × 3, float64 | 5,700.0 | 325.5 | 17.51× faster |
| nanmin | 3 elements, finite/NaN | 1,721.2 | 92.0 | 18.71× faster |
| unique | 3 elements | 5,289.0 | 225.4 | 23.46× faster |
| std | 3 elements | 5,174.2 | 200.8 | 25.77× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,290.7 | 727.0 | 29.29× faster |
| unique: axis=0, return index | 8 × 2 | 13,985.1 | 464.5 | 30.11× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,154.2 | 610.2 | 31.39× faster |
| isclose | 3 elements | 8,215.9 | 251.2 | 32.71× faster |
| unique: axis=0, return counts | 8 × 2 | 17,504.1 | 484.7 | 36.11× faster |
| allclose | 3 elements | 9,465.2 | 144.4 | 65.55× faster |
| 3D vector cross product | pre-existing rows | 10,274.5 | 95.8 | 107.25× faster |
| cross | 3 elements | 11,155.0 | 96.2 | 115.96× faster |
| Array protocol: repr | 3 int64 elements | 12,797.6 | 104.9 | 122.00× faster |
| coplanar | 4 points | 13,300.6 | 45.8 | 290.41× faster |
| coplanar | 1,024 points | 678,423.1 | 980.3 | 692.06× faster |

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
