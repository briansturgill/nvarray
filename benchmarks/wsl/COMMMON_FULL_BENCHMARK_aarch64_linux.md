# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 19:33 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1978/1997**
Median nvarray vs NumPy: **2.01× faster** · Average nvarray vs NumPy: **3.39× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| divide **NumPy wins** | 1,024 elements | 413.8 | 561.2 | 1.36× slower |
| true divide **NumPy wins** | 1,024 elements | 417.9 | 562.0 | 1.34× slower |
| fmin **NumPy wins** | 1,024 elements | 391.0 | 475.7 | 1.22× slower |
| fmax **NumPy wins** | 1,024 elements | 393.1 | 475.2 | 1.21× slower |
| fmin.different **NumPy wins** | 1,024 elements | 369.7 | 444.8 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 8,539.5 | 9,353.0 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 8,337.0 | 9,048.0 | 1.09× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.3 | 61.4 | 1.05× slower |
| maximum **NumPy wins** | 1,024 elements | 389.9 | 409.0 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 58.3 | 60.4 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 60.4 | 1.04× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,674.0 | 10,878.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 59.3 | 60.4 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.3 | 48.0 | 1.01× slower |
| Array method: tolistoftuples.int **NumPy wins** | 1,024 × 3 int64 | 51,223.3 | 51,874.0 | 1.01× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 10,776.5 | 10,878.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.4 | 47.8 | 1.01× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,776.5 | 10,827.5 | 1.00× slower |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,233.0 | 14,233.0 | same speed |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,118.5 | 1,118.0 | 1.00× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,055.0 | 1,048.5 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,895.0 | 11,793.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,198.0 | 17,995.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,775.0 | 16,572.0 | 1.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,268.0 | 10,115.5 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,462.8 | 8,320.6 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,997.0 | 11,793.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,978.0 | 16,673.0 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,143.6 | 8,970.9 | 1.02× faster |
| Array method: tolist | 3 elements | 114.6 | 112.4 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 6,583.4 | 6,451.3 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,862.0 | 9,658.5 | 1.02× faster |
| arctan2 | 1,024 elements | 7,252.0 | 7,091.7 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 5,394.7 | 5,272.8 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,420.0 | 13,115.0 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,216.0 | 12,911.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,375.2 | 6,227.8 | 1.02× faster |
| arcsinh | 1,024 elements | 5,916.1 | 5,777.7 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,539.0 | 8,337.0 | 1.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,079.8 | 4,957.8 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,588.5 | 14,233.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,604.0 | 18,147.5 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,234.5 | 8,032.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 5,597.9 | 5,455.6 | 1.03× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,590.5 | 8,336.0 | 1.03× faster |
| arcsin | 1,024 elements | 3,488.3 | 3,384.9 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,317.8 | 4,185.8 | 1.03× faster |
| sinh | 1,024 elements | 5,555.0 | 5,385.1 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 4,805.5 | 4,653.0 | 1.03× faster |
| log10 | 1,024 elements | 4,691.3 | 4,535.1 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,570.3 | 9,245.1 | 1.04× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,641.0 | 8,337.0 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 11,082.0 | 10,675.0 | 1.04× faster |
| log1p | 1,024 elements | 4,291.7 | 4,127.9 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,471.5 | 10,065.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,370.0 | 9,964.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 186.6 | 178.4 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 75,515.3 | 72,120.3 | 1.05× faster |
| expm1 | 1,024 elements | 3,280.9 | 3,128.7 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,743.0 | 8,336.5 | 1.05× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,743.0 | 8,336.0 | 1.05× faster |
| arccos | 1,024 elements | 3,763.5 | 3,586.6 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 65,090.4 | 61,937.3 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,370.0 | 9,861.0 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,100.1 | 4,846.0 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,166.0 | 9,659.0 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 5,059.5 | 4,805.5 | 1.05× faster |
| arctan | 1,024 elements | 2,928.9 | 2,773.2 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,777.0 | 10,166.5 | 1.06× faster |
| tan | 1,024 elements | 3,983.9 | 3,730.4 | 1.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 772.1 | 721.3 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,675.0 | 9,963.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 152.4 | 142.2 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 152.4 | 142.2 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 152.4 | 142.2 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 152.4 | 142.2 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,471.0 | 9,760.0 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,471.0 | 9,760.0 | 1.07× faster |
| sin | 1,024 elements | 3,744.7 | 3,484.2 | 1.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,336.0 | 7,726.5 | 1.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,337.0 | 7,726.0 | 1.08× faster |
| Array method: tolist | 1,024 elements | 14,851.2 | 13,760.1 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 229.5 | 212.5 | 1.08× faster |
| cos | 1,024 elements | 3,967.9 | 3,669.4 | 1.08× faster |
| Array method: min | 1,024 elements | 423.9 | 392.0 | 1.08× faster |
| Array method: max | 1,024 elements | 416.8 | 385.3 | 1.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 782.2 | 721.3 | 1.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,336.0 | 7,675.5 | 1.09× faster |
| Array method: tobytes | 3 elements | 85.6 | 78.7 | 1.09× faster |
| sin out | 512 elements | 1,972.3 | 1,809.7 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,220.0 | 1,118.0 | 1.09× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,220.0 | 1,118.0 | 1.09× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,118.0 | 1,017.0 | 1.10× faster |
| Output reuse: square | 512 × 3, float64 | 436.9 | 396.2 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,438.0 | 7,625.0 | 1.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,438.0 | 7,625.0 | 1.11× faster |
| minimum | 1,024 elements | 437.8 | 394.3 | 1.11× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,016.0 | 915.0 | 1.11× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,017.0 | 915.0 | 1.11× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,017.0 | 915.0 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,017.0 | 915.0 | 1.11× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,017.0 | 914.5 | 1.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,839.0 | 2,535.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,738.0 | 2,434.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,738.0 | 2,434.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,738.0 | 2,434.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,738.0 | 2,433.0 | 1.13× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 915.0 | 813.0 | 1.13× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 915.0 | 813.0 | 1.13× faster |
| Output reuse: sqrt | 512 × 3, float64 | 721.4 | 640.0 | 1.13× faster |
| sqrt out | 512 elements | 437.2 | 386.4 | 1.13× faster |
| Output reuse: trunc | 512 × 3, float64 | 436.9 | 386.1 | 1.13× faster |
| bincount | 1,024 elements | 1,080.3 | 952.0 | 1.13× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,168.6 | 1,029.5 | 1.14× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,859.2 | 1,635.7 | 1.14× faster |
| Arguments: bincount weights | 512 elements | 843.2 | 741.6 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 162.6 | 142.2 | 1.14× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 814.0 | 711.0 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,788.5 | 2,433.5 | 1.15× faster |
| log2 | 1,024 elements | 3,153.6 | 2,735.2 | 1.15× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,364.9 | 5,516.6 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 191.7 | 165.8 | 1.16× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,440.1 | 11,610.1 | 1.16× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,462.0 | 3,854.0 | 1.16× faster |
| logical and | 1,024 elements | 648.5 | 559.5 | 1.16× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,450.3 | 11,579.6 | 1.16× faster |
| Output reuse: ceil | 512 × 3, float64 | 436.8 | 375.9 | 1.16× faster |
| Output reuse: floor | 512 × 3, float64 | 436.9 | 375.9 | 1.16× faster |
| Output reuse: divmod | 8 × 3, float64 | 721.3 | 619.7 | 1.16× faster |
| Output reuse: power | 512 × 3, float64 | 8,788.0 | 7,538.4 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,839.0 | 2,434.0 | 1.17× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,067.5 | 915.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,738.0 | 2,332.5 | 1.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,016.0 | 864.5 | 1.18× faster |
| Output reuse: rint | 512 × 3, float64 | 436.9 | 370.8 | 1.18× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,354.0 | 7,930.0 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 124.8 | 105.5 | 1.18× faster |
| Array method: transpose | 1,024 elements | 160.3 | 135.4 | 1.18× faster |
| power | 1,024 elements | 6,047.3 | 5,104.3 | 1.18× faster |
| Output reuse: abs | 512 × 3, float64 | 447.0 | 375.9 | 1.19× faster |
| pow | 1,024 elements | 6,066.7 | 5,089.1 | 1.19× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,854.1 | 9,881.9 | 1.20× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,220.0 | 1,017.0 | 1.20× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,220.0 | 1,017.0 | 1.20× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,220.0 | 1,017.0 | 1.20× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,220.0 | 1,017.0 | 1.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,042.0 | 2,535.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 915.0 | 762.5 | 1.20× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,220.0 | 1,016.5 | 1.20× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,220.0 | 1,016.5 | 1.20× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,602.2 | 3,830.1 | 1.20× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,034.5 | 56,569.4 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,512.5 | 3,752.0 | 1.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,687.0 | 2,231.0 | 1.20× faster |
| log | 1,024 elements | 3,121.1 | 2,581.0 | 1.21× faster |
| interp | 1,024 elements | 2,871.1 | 2,372.5 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 172.7 | 142.2 | 1.21× faster |
| Output reuse: negative | 512 × 3, float64 | 457.2 | 375.9 | 1.22× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,658.0 | 7,930.0 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.0 | 915.0 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.0 | 915.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.0 | 915.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.0 | 915.0 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.0 | 915.0 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.0 | 915.0 | 1.22× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,118.0 | 915.0 | 1.22× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,118.0 | 915.0 | 1.22× faster |
| in-place power | 1,024 elements | 1,117.0 | 914.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,116.0 | 913.0 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.5 | 915.0 | 1.22× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.1 | 914.5 | 1.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,119.0 | 915.0 | 1.22× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,119.0 | 915.0 | 1.22× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,119.0 | 915.0 | 1.22× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,119.0 | 915.0 | 1.22× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,119.0 | 915.0 | 1.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,119.0 | 915.0 | 1.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,119.0 | 915.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,116.0 | 912.5 | 1.22× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,119.0 | 914.5 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.0 | 912.0 | 1.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,116.0 | 912.0 | 1.22× faster |
| Arguments: fromiter count | 512 Python integers | 6,060.2 | 4,947.7 | 1.22× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,353.0 | 7,625.0 | 1.23× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,744.5 | 2,237.0 | 1.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,738.0 | 2,231.0 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,202.6 | 979.2 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,435.8 | 1,167.0 | 1.23× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 192.2 | 156.0 | 1.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 426.7 | 345.4 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,557.0 | 7,726.0 | 1.24× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 894.0 | 721.3 | 1.24× faster |
| Output reuse: log | 512 × 3, float64 | 4,602.3 | 3,698.0 | 1.24× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,268.0 | 8,235.0 | 1.25× faster |
| Array method: reshape | 1,024 elements | 145.8 | 116.9 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,016.5 | 814.0 | 1.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 1,017.0 | 814.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,016.0 | 813.0 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,042.0 | 2,434.0 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,042.0 | 2,434.0 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 2,434.0 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,042.0 | 2,434.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,014.0 | 810.9 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,270.5 | 1,016.0 | 1.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 1,017.0 | 813.0 | 1.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 1,017.0 | 813.0 | 1.25× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 1,017.0 | 813.0 | 1.25× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 904.2 | 721.3 | 1.25× faster |
| Array method: transpose | 3 elements | 171.9 | 136.9 | 1.26× faster |
| sqrt | 1,024 elements | 499.9 | 397.8 | 1.26× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,220.0 | 965.5 | 1.26× faster |
| zeros | 1,024 elements | 173.2 | 136.6 | 1.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 22,254.4 | 17,537.2 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,423.0 | 1,119.0 | 1.27× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,423.0 | 1,118.0 | 1.27× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,166.0 | 912.5 | 1.28× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,166.0 | 912.0 | 1.28× faster |
| Array method: ravel | 3 elements | 99.6 | 77.9 | 1.28× faster |
| Output reuse: sinh | 8 × 3, float64 | 416.5 | 325.1 | 1.28× faster |
| Array method: ravel | 1,024 elements | 99.9 | 77.8 | 1.28× faster |
| ptp | 1,024 elements | 1,350.6 | 1,051.4 | 1.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 915.0 | 712.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 915.0 | 712.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 915.0 | 712.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 915.0 | 712.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 915.0 | 712.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 915.0 | 712.0 | 1.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,745.0 | 2,135.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 915.0 | 711.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,143.0 | 2,433.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.0 | 864.5 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.0 | 864.5 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,118.1 | 864.5 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,115.0 | 862.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,235.0 | 1,727.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,119.0 | 864.5 | 1.29× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,118.5 | 864.0 | 1.29× faster |
| Output reuse: logical not | 512 × 3, float64 | 843.2 | 650.2 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,092.5 | 2,383.0 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,321.0 | 1,017.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,321.0 | 1,017.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,321.5 | 1,017.0 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,643.0 | 2,034.0 | 1.30× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,318.0 | 1,014.0 | 1.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,318.0 | 1,014.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,322.0 | 1,017.0 | 1.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,321.0 | 1,016.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,322.0 | 1,016.5 | 1.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,322.0 | 1,016.5 | 1.30× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,322.0 | 1,016.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.5 | 2,332.0 | 1.30× faster |
| exp | 1,024 elements | 2,915.2 | 2,231.0 | 1.31× faster |
| nvarray | 3 elements | 111.4 | 85.2 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 22,910.2 | 17,521.9 | 1.31× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,457.0 | 2,643.0 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 22,905.1 | 17,496.5 | 1.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,795.5 | 2,134.5 | 1.31× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 1,067.5 | 813.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,738.0 | 2,078.5 | 1.32× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,144.0 | 17,527.0 | 1.32× faster |
| unique | 1,024 elements | 7,085.0 | 5,360.5 | 1.32× faster |
| right shift | 1,024 elements | 495.9 | 375.1 | 1.32× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,337.0 | 6,303.5 | 1.32× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 619.8 | 467.3 | 1.33× faster |
| less equal | 1,024 elements | 351.3 | 264.6 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,216.0 | 913.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,244.0 | 2,434.0 | 1.33× faster |
| trunc | 1,024 elements | 333.2 | 250.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,217.0 | 913.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,217.0 | 913.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,217.0 | 913.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,216.5 | 912.5 | 1.33× faster |
| Output reuse: log1p | 8 × 3, float64 | 365.7 | 274.3 | 1.33× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,137.8 | 853.4 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,220.0 | 915.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,220.0 | 915.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,220.0 | 915.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,220.0 | 915.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,220.0 | 915.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,220.0 | 915.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,220.0 | 915.0 | 1.33× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,220.0 | 915.0 | 1.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,220.0 | 915.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,220.0 | 915.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,220.0 | 915.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,220.0 | 915.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,220.0 | 915.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,220.0 | 915.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,220.0 | 915.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,220.0 | 915.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,220.0 | 915.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,220.0 | 915.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,627.0 | 1,220.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,217.0 | 912.5 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,217.0 | 912.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,217.0 | 912.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,217.0 | 912.0 | 1.33× faster |
| in-place power | 3 elements | 813.0 | 609.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,766.0 | 3,549.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,766.0 | 3,549.0 | 1.34× faster |
| iterable | 1,024 elements | 99.4 | 74.0 | 1.34× faster |
| Output reuse: log10 | 8 × 3, float64 | 396.2 | 294.6 | 1.34× faster |
| Output reuse: expm1 | 8 × 3, float64 | 355.6 | 264.1 | 1.35× faster |
| Output reuse: arcsin | 8 × 3, float64 | 355.6 | 264.1 | 1.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,774.8 | 20,607.5 | 1.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,152.0 | 2,338.0 | 1.35× faster |
| square | 1,024 elements | 335.2 | 248.5 | 1.35× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,368.5 | 1,014.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,738.0 | 2,028.0 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,738.0 | 2,028.0 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,738.0 | 2,028.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,738.0 | 2,028.0 | 1.35× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,169.5 | 864.5 | 1.35× faster |
| Output reuse: exp | 512 × 3, float64 | 4,023.1 | 2,971.6 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,295.5 | 2,434.0 | 1.35× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,540.0 | 6,304.0 | 1.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,784.4 | 17,537.2 | 1.36× faster |
| arange | 1,024 elements | 542.1 | 397.8 | 1.36× faster |
| squared distance | 1,024 elements | 1,096.2 | 803.9 | 1.36× faster |
| Output reuse: degrees | 8 × 3, float64 | 304.8 | 223.5 | 1.36× faster |
| hypot | 1,024 elements | 3,627.6 | 2,658.6 | 1.36× faster |
| Output reuse: clip | 512 × 3, float64 | 1,595.0 | 1,168.4 | 1.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 23,916.7 | 17,516.9 | 1.37× faster |
| Output reuse: isfinite | 512 × 3, float64 | 416.6 | 304.7 | 1.37× faster |
| Output reuse: round | 512 × 3, float64 | 863.5 | 629.9 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.0 | 812.0 | 1.37× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.0 | 814.0 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.0 | 814.0 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.0 | 814.0 | 1.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.0 | 814.0 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.0 | 814.0 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.0 | 814.0 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.0 | 814.0 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.0 | 814.0 | 1.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.0 | 814.0 | 1.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.0 | 814.0 | 1.37× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 1,118.0 | 814.0 | 1.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.0 | 811.5 | 1.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.5 | 814.0 | 1.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.0 | 813.5 | 1.37× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,119.0 | 814.0 | 1.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,115.0 | 811.0 | 1.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.0 | 813.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,118.0 | 813.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 1,118.0 | 813.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 1,118.0 | 813.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 1,118.0 | 813.0 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 1,118.0 | 813.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,119.0 | 813.0 | 1.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,119.0 | 813.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,152.0 | 2,287.5 | 1.38× faster |
| Output reuse: invert | 512 × 3, int64 | 518.2 | 375.9 | 1.38× faster |
| Output reuse: sign | 512 × 3, float64 | 868.7 | 629.9 | 1.38× faster |
| where(condition): 1d | 8 elements | 294.8 | 213.5 | 1.38× faster |
| Output reuse: logical not | 8 × 3, float64 | 294.6 | 213.3 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 915.0 | 660.5 | 1.39× faster |
| isnan | 1,024 elements | 320.0 | 230.8 | 1.39× faster |
| Output reuse: concatenate | 8 × 3, float64 | 528.3 | 380.9 | 1.39× faster |
| random.rand | 1,024 elements | 3,412.8 | 2,458.8 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,965.0 | 8,619.0 | 1.39× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,270.5 | 915.0 | 1.39× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,270.5 | 915.0 | 1.39× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,271.0 | 915.0 | 1.39× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,267.5 | 912.0 | 1.39× faster |
| isfinite | 1,024 elements | 309.4 | 222.6 | 1.39× faster |
| multiply | 1,024 elements | 385.6 | 277.4 | 1.39× faster |
| count nonzero | 1,024 elements | 437.7 | 314.5 | 1.39× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 935.3 | 671.0 | 1.39× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 467.4 | 335.2 | 1.39× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,423.0 | 1,017.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,419.0 | 1,014.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,839.0 | 2,028.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,839.0 | 2,028.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,419.5 | 1,014.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,420.0 | 1,014.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,420.0 | 1,014.0 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,420.0 | 1,014.0 | 1.40× faster |
| Arguments: fromiter count | 8 Python integers | 528.3 | 375.9 | 1.41× faster |
| rint | 1,024 elements | 339.3 | 241.4 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,836.0 | 6,996.0 | 1.41× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,159.0 | 823.5 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,140.0 | 7,200.0 | 1.41× faster |
| zeros | 3 elements | 111.8 | 79.3 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 6,491.9 | 4,602.3 | 1.41× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,220.0 | 864.5 | 1.41× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,220.0 | 864.5 | 1.41× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,220.0 | 864.5 | 1.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,220.0 | 864.5 | 1.41× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,217.0 | 862.0 | 1.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,220.0 | 864.0 | 1.41× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.6 | 294.6 | 1.41× faster |
| subtract | 1,024 elements | 398.7 | 281.7 | 1.42× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 345.4 | 243.8 | 1.42× faster |
| Output reuse: log | 8 × 3, float64 | 345.4 | 243.8 | 1.42× faster |
| Output reuse: arctan | 8 × 3, float64 | 345.4 | 243.8 | 1.42× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,001.5 | 1,412.2 | 1.42× faster |
| Arguments: transpose axes | 512 × 3, float64 | 396.2 | 279.4 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,738.0 | 1,927.0 | 1.42× faster |
| empty | 1,024 elements | 135.0 | 95.0 | 1.42× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,762.0 | 2,643.5 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,014.0 | 710.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,014.0 | 710.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,014.0 | 710.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,014.0 | 710.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,014.0 | 710.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,014.0 | 710.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,014.0 | 710.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,014.0 | 710.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,014.0 | 710.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,014.0 | 710.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,017.0 | 712.0 | 1.43× faster |
| empty | 3 elements | 109.7 | 76.8 | 1.43× faster |
| Arguments: astype dtype | 512 × 3, float64 | 508.0 | 355.6 | 1.43× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,525.0 | 1,067.5 | 1.43× faster |
| in-place floor divide | 3 elements | 1,016.0 | 711.0 | 1.43× faster |
| in-place mod | 3 elements | 1,016.0 | 711.0 | 1.43× faster |
| Output reuse: radians | 8 × 3, float64 | 304.8 | 213.3 | 1.43× faster |
| ceil | 1,024 elements | 337.6 | 236.1 | 1.43× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,076.9 | 751.8 | 1.43× faster |
| Array method: reshape | 3 elements | 145.3 | 101.3 | 1.43× faster |
| argmax | 1,024 elements | 898.7 | 626.4 | 1.43× faster |
| fromiter | 1,024 elements | 11,598.0 | 8,080.8 | 1.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,022.4 | 711.1 | 1.44× faster |
| isinf | 1,024 elements | 321.0 | 223.2 | 1.44× faster |
| random.seed | seed value | 1,183.2 | 822.6 | 1.44× faster |
| Output reuse: arccos | 8 × 3, float64 | 365.7 | 254.0 | 1.44× faster |
| Arguments: bincount weights | 8 elements | 365.8 | 254.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,651.0 | 2,535.0 | 1.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,321.5 | 915.0 | 1.44× faster |
| atleast 1d | 3 elements | 178.0 | 123.2 | 1.44× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,322.0 | 915.0 | 1.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,637.0 | 1,825.0 | 1.44× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,318.0 | 912.0 | 1.45× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 477.5 | 330.2 | 1.45× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 955.6 | 660.8 | 1.45× faster |
| logical xor | 1,024 elements | 776.7 | 536.4 | 1.45× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 817.8 | 563.9 | 1.45× faster |
| Output reuse: add | 512 × 3, float64 | 589.3 | 406.3 | 1.45× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,474.5 | 1,016.0 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,245.0 | 2,231.0 | 1.45× faster |
| floor | 1,024 elements | 343.7 | 236.3 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,627.0 | 1,118.0 | 1.46× faster |
| Output reuse: cos | 8 × 3, float64 | 355.6 | 243.8 | 1.46× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,159.6 | 2,163.9 | 1.46× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 467.3 | 320.0 | 1.46× faster |
| add | 1,024 elements | 409.9 | 280.6 | 1.46× faster |
| Output reuse: signbit | 512 × 3, float64 | 386.1 | 264.1 | 1.46× faster |
| operator.right shift | 1,024 elements | 546.9 | 373.1 | 1.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,542.0 | 1,729.0 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,494.6 | 1,696.7 | 1.47× faster |
| concatenate | 1,024 elements | 595.9 | 405.2 | 1.47× faster |
| Output reuse: minimum | 512 × 3, float64 | 762.0 | 518.1 | 1.47× faster |
| integer negative | 1,024 elements, int64 | 335.9 | 228.1 | 1.47× faster |
| atleast 1d | 1,024 elements | 178.5 | 121.2 | 1.47× faster |
| Output reuse: invert | 8 × 3, int64 | 284.4 | 193.1 | 1.47× faster |
| flip | 1,024 elements | 299.7 | 203.4 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 284.5 | 193.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,423.5 | 965.5 | 1.47× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 629.9 | 426.7 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,143.5 | 2,129.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,143.5 | 2,129.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,144.0 | 2,129.0 | 1.48× faster |
| Output reuse: log2 | 8 × 3, float64 | 345.4 | 233.7 | 1.48× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,343.0 | 6,997.0 | 1.48× faster |
| divmod | 1,024 elements | 4,518.7 | 3,056.2 | 1.48× faster |
| nvarray | 1,024 elements | 185.8 | 125.5 | 1.48× faster |
| Arguments: transpose axes | 8 × 3, float64 | 406.3 | 274.3 | 1.48× faster |
| abs | 1,024 elements | 335.8 | 226.7 | 1.48× faster |
| squeeze | 1 × 3 | 203.4 | 136.9 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,055.2 | 709.9 | 1.49× faster |
| Output reuse: subtract | 512 × 3, float64 | 589.3 | 396.3 | 1.49× faster |
| Output reuse: multiply | 512 × 3, float64 | 589.3 | 396.3 | 1.49× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,397.0 | 2,281.5 | 1.49× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 711.2 | 477.5 | 1.49× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 711.2 | 477.5 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,348.3 | 2,915.7 | 1.49× faster |
| integer remainder | 1,024 elements, int64 | 1,401.6 | 936.8 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,220.0 | 814.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,220.0 | 814.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,220.0 | 814.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,220.0 | 814.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,220.0 | 814.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,220.0 | 814.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,220.0 | 814.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,220.0 | 814.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,220.0 | 814.0 | 1.50× faster |
| in-place bitwise or | 1,024 elements | 1,219.0 | 813.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,220.0 | 813.5 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,220.0 | 813.5 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,220.0 | 813.5 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,220.0 | 813.5 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,220.0 | 813.5 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,220.0 | 813.5 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,220.0 | 813.5 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,220.0 | 813.5 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,346.0 | 2,231.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,135.0 | 1,423.5 | 1.50× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,560.2 | 1,706.8 | 1.50× faster |
| Output reuse: tan | 8 × 3, float64 | 365.7 | 243.8 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,042.0 | 2,028.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,042.0 | 2,028.0 | 1.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,042.0 | 2,028.0 | 1.50× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 915.0 | 610.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 320.0 | 213.3 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 2,033.0 | 1.50× faster |
| in-place bitwise xor | 1,024 elements | 1,219.0 | 812.5 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,135.0 | 1,423.0 | 1.50× faster |
| Output reuse: sin | 8 × 3, float64 | 365.8 | 243.8 | 1.50× faster |
| concatenate | 3 elements | 343.9 | 229.2 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,220.0 | 813.0 | 1.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,440.0 | 1,626.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,220.0 | 813.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,220.0 | 813.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,220.0 | 813.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,220.0 | 813.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,220.0 | 813.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,220.0 | 813.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,220.0 | 813.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,220.0 | 813.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,220.0 | 813.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,220.0 | 813.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,220.0 | 813.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,220.0 | 813.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,220.0 | 813.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,220.0 | 813.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,220.0 | 813.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,220.0 | 813.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,220.0 | 813.0 | 1.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,220.0 | 813.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,217.0 | 811.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,525.0 | 1,016.0 | 1.50× faster |
| in-place bitwise and | 1,024 elements | 1,219.0 | 812.0 | 1.50× faster |
| in-place right shift | 1,024 elements | 1,219.0 | 812.0 | 1.50× faster |
| flip | 3 elements | 304.3 | 202.4 | 1.50× faster |
| integer divmod | 1,024 elements, int64 | 1,634.0 | 1,085.6 | 1.51× faster |
| integer mod | 1,024 elements, int64 | 1,407.6 | 932.8 | 1.51× faster |
| absolute | 1,024 elements | 341.3 | 226.1 | 1.51× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 721.3 | 477.5 | 1.51× faster |
| Output reuse: right shift | 512 × 3, int64 | 721.3 | 477.5 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,093.4 | 3,365.1 | 1.51× faster |
| float64 | scalar 3 | 107.5 | 71.0 | 1.51× faster |
| logical or | 1,024 elements | 645.4 | 426.2 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,462.0 | 2,940.0 | 1.52× faster |
| array | 3 elements | 188.5 | 124.2 | 1.52× faster |
| float64 | scalar 1,024 | 107.0 | 70.5 | 1.52× faster |
| Output reuse: isnan | 512 × 3, float64 | 431.8 | 284.5 | 1.52× faster |
| Output reuse: maximum | 512 × 3, float64 | 772.1 | 508.0 | 1.52× faster |
| Output reuse: fmax | 512 × 3, float64 | 772.2 | 507.9 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,088.3 | 3,344.8 | 1.52× faster |
| Output reuse: left shift | 512 × 3, int64 | 711.2 | 467.3 | 1.52× faster |
| Arguments: take clip | 512 × 3, float64 | 1,656.0 | 1,087.1 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,207.5 | 4,074.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,245.0 | 2,129.0 | 1.52× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,108.2 | 726.9 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,092.5 | 2,028.0 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,948.0 | 1,932.0 | 1.53× faster |
| integer greater equal | 1,024 elements, int64 | 341.8 | 223.4 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 342.4 | 223.7 | 1.53× faster |
| integer operator.negative | 1,024 elements, int64 | 347.2 | 226.8 | 1.53× faster |
| mod | 3 elements | 216.6 | 141.4 | 1.53× faster |
| negative | 1,024 elements | 350.0 | 228.4 | 1.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,338.0 | 1,525.0 | 1.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,338.5 | 1,525.0 | 1.53× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,372.0 | 2,847.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,900.5 | 7,098.0 | 1.54× faster |
| where(condition): 2d | 8 × 2 | 437.2 | 284.6 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,140.0 | 6,591.0 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,050.0 | 1,982.5 | 1.54× faster |
| Output reuse: fmin | 512 × 3, float64 | 782.3 | 508.0 | 1.54× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,346.9 | 1,523.9 | 1.54× faster |
| var | 1,024 elements | 4,791.2 | 3,109.0 | 1.54× faster |
| pow | 3 elements | 227.2 | 147.2 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,923.0 | 5,780.0 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,724.0 | 1,116.0 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,724.0 | 1,116.0 | 1.54× faster |
| Output reuse: vecdot | 8 × 3, float64 | 518.1 | 335.3 | 1.55× faster |
| Output reuse: exp | 8 × 3, float64 | 345.4 | 223.5 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,448.0 | 2,231.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,448.0 | 2,231.0 | 1.55× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,456.0 | 2,236.0 | 1.55× faster |
| integer less | 1,024 elements, int64 | 345.3 | 223.4 | 1.55× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,151.0 | 2,033.0 | 1.55× faster |
| greater | 1,024 elements | 347.4 | 224.1 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,144.0 | 2,028.0 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,849.5 | 6,997.0 | 1.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,545.0 | 6,794.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,546.0 | 6,794.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,545.5 | 6,793.5 | 1.55× faster |
| power | 3 elements | 227.4 | 146.4 | 1.55× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,423.0 | 915.0 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 284.5 | 182.9 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,423.5 | 915.0 | 1.56× faster |
| remainder | 3 elements | 217.7 | 139.9 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,424.0 | 915.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,424.0 | 915.0 | 1.56× faster |
| Output reuse: sqrt | 8 × 3, float64 | 284.5 | 182.8 | 1.56× faster |
| operator.divmod | 1,024 elements | 1,725.8 | 1,107.9 | 1.56× faster |
| deg2rad | 3 elements | 191.1 | 122.6 | 1.56× faster |
| operator.left shift | 1,024 elements | 473.2 | 303.5 | 1.56× faster |
| integer greater | 1,024 elements, int64 | 349.3 | 223.8 | 1.56× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,270.5 | 814.0 | 1.56× faster |
| degrees | 3 elements | 192.0 | 123.0 | 1.56× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,430.8 | 916.5 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,512.5 | 2,890.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,270.5 | 813.5 | 1.56× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,434.2 | 17,557.5 | 1.56× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 508.0 | 325.1 | 1.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,270.5 | 813.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,270.5 | 813.0 | 1.56× faster |
| radians | 3 elements | 192.9 | 123.4 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,650.5 | 2,332.0 | 1.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,389.5 | 1,524.5 | 1.57× faster |
| greater equal | 1,024 elements | 358.0 | 228.4 | 1.57× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,948.0 | 1,880.5 | 1.57× faster |
| Output reuse: left shift | 8 × 3, int64 | 462.3 | 294.6 | 1.57× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,118.0 | 712.0 | 1.57× faster |
| sign | 1,024 elements | 622.9 | 396.5 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,355.0 | 2,135.0 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 409.9 | 260.8 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,619.0 | 5,476.0 | 1.57× faster |
| rad2deg | 3 elements | 193.8 | 123.1 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,661.0 | 7,402.0 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 1,932.0 | 1.58× faster |
| equal | 1,024 elements | 354.7 | 224.6 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,050.0 | 1,931.0 | 1.58× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,156.7 | 3,891.1 | 1.58× faster |
| add | 3 elements | 211.2 | 133.4 | 1.58× faster |
| in-place left shift | 3 elements | 965.0 | 609.0 | 1.58× faster |
| logical not | 1,024 elements | 605.5 | 382.1 | 1.58× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,259.1 | 2,687.5 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,295.5 | 2,078.5 | 1.59× faster |
| Output reuse: right shift | 8 × 3, int64 | 467.3 | 294.6 | 1.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,339.0 | 1,474.5 | 1.59× faster |
| sqrt out | 8 elements | 274.5 | 172.8 | 1.59× faster |
| subtract | 3 elements | 211.0 | 132.8 | 1.59× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 355.6 | 223.5 | 1.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,360.0 | 2,738.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,592.5 | 1,627.0 | 1.59× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,185.0 | 3,254.0 | 1.59× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,185.0 | 3,253.5 | 1.59× faster |
| less | 1,024 elements | 360.9 | 226.4 | 1.59× faster |
| Array method: copy | 3 elements | 151.7 | 95.0 | 1.60× faster |
| integer operator.less | 1,024 elements, int64 | 363.7 | 227.7 | 1.60× faster |
| var | 3 elements | 4,111.6 | 2,573.9 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,244.0 | 2,028.0 | 1.60× faster |
| in-place left shift | 1,024 elements | 1,219.0 | 762.0 | 1.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,440.0 | 1,525.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,440.0 | 1,525.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,440.0 | 1,525.0 | 1.60× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,220.0 | 762.5 | 1.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,253.0 | 2,033.0 | 1.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,253.5 | 2,033.0 | 1.60× faster |
| iterable | 3 elements | 98.4 | 61.4 | 1.60× faster |
| Array method: flatten | 3 elements | 154.5 | 96.4 | 1.60× faster |
| Array method: all | 1,024 elements | 668.0 | 416.2 | 1.60× faster |
| Array method: astype | 1,024 elements | 403.2 | 251.0 | 1.61× faster |
| integer operator.equal | 1,024 elements, int64 | 360.8 | 224.6 | 1.61× faster |
| left shift | 1,024 elements | 451.1 | 280.8 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,938.0 | 6,186.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,752.0 | 2,332.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,633.0 | 5,982.0 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 2,195.0 | 1,362.8 | 1.61× faster |
| mod | 1,024 elements | 4,200.1 | 2,605.5 | 1.61× faster |
| Arguments: take clip | 8 × 3, float64 | 721.3 | 447.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,135.0 | 1,322.0 | 1.61× faster |
| integer operator.absolute | 1,024 elements, int64 | 410.7 | 254.2 | 1.62× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,259.0 | 2,636.0 | 1.62× faster |
| multiply | 3 elements | 210.2 | 130.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,447.5 | 2,130.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,448.0 | 2,130.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,321.0 | 814.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,321.0 | 814.0 | 1.62× faster |
| integer operator.less equal | 1,024 elements, int64 | 363.7 | 224.1 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,322.0 | 814.0 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,643.0 | 1,627.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,643.0 | 1,627.0 | 1.62× faster |
| Output reuse: divide | 512 × 3, float64 | 660.3 | 406.4 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,321.0 | 813.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,321.0 | 813.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,322.0 | 813.5 | 1.63× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,322.0 | 813.5 | 1.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,322.0 | 813.5 | 1.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,321.5 | 813.0 | 1.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,321.5 | 813.0 | 1.63× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,322.0 | 813.0 | 1.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,322.0 | 813.0 | 1.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,319.0 | 811.0 | 1.63× faster |
| integer operator.greater | 1,024 elements, int64 | 367.8 | 225.8 | 1.63× faster |
| indices | 32 × 32 | 2,041.9 | 1,253.2 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,143.0 | 1,926.0 | 1.63× faster |
| vecdot | 1,024 elements | 730.8 | 447.3 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,785.0 | 5,983.0 | 1.64× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,097.2 | 670.6 | 1.64× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 365.7 | 223.5 | 1.64× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 365.7 | 223.5 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.5 | 2,231.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,650.0 | 2,230.5 | 1.64× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,651.0 | 2,230.0 | 1.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,999.5 | 1,830.0 | 1.64× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,338.0 | 1,424.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,339.0 | 1,424.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,338.0 | 1,423.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,338.0 | 1,423.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,338.5 | 1,423.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,339.0 | 1,423.0 | 1.64× faster |
| Array method: copy | 1,024 elements | 330.5 | 201.0 | 1.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,423.0 | 864.5 | 1.65× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,424.0 | 864.5 | 1.65× faster |
| Output reuse: abs | 8 × 3, float64 | 284.5 | 172.7 | 1.65× faster |
| Output reuse: negative | 8 × 3, float64 | 284.5 | 172.7 | 1.65× faster |
| Output reuse: isnan | 8 × 3, float64 | 284.5 | 172.7 | 1.65× faster |
| Output reuse: isinf | 8 × 3, float64 | 284.5 | 172.7 | 1.65× faster |
| Output reuse: isfinite | 8 × 3, float64 | 284.5 | 172.7 | 1.65× faster |
| Output reuse: signbit | 8 × 3, float64 | 284.5 | 172.7 | 1.65× faster |
| remainder | 1,024 elements | 4,218.8 | 2,558.2 | 1.65× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,355.0 | 2,034.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,346.0 | 2,028.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,346.0 | 2,028.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,346.0 | 2,028.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,346.0 | 2,028.0 | 1.65× faster |
| integer add | 1,024 elements, int64 | 403.8 | 243.5 | 1.66× faster |
| integer operator.greater equal | 1,024 elements, int64 | 374.2 | 225.6 | 1.66× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,016.0 | 610.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,042.0 | 1,826.0 | 1.67× faster |
| sin out | 8 elements | 304.9 | 183.0 | 1.67× faster |
| integer not equal | 1,024 elements, int64 | 374.4 | 224.7 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,541.0 | 1,525.0 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,016.5 | 610.0 | 1.67× faster |
| Output reuse: take | 8 × 3, float64 | 965.2 | 579.1 | 1.67× faster |
| Array method: flatten | 1,024 elements | 289.7 | 173.8 | 1.67× faster |
| Arguments: astype dtype | 8 × 3, float64 | 253.9 | 152.3 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 355.6 | 213.3 | 1.67× faster |
| in-place bitwise and | 3 elements | 1,016.0 | 609.0 | 1.67× faster |
| in-place bitwise or | 3 elements | 1,016.0 | 609.0 | 1.67× faster |
| in-place bitwise xor | 3 elements | 1,016.0 | 609.0 | 1.67× faster |
| in-place right shift | 3 elements | 1,016.0 | 609.0 | 1.67× faster |
| around.decimals | 1,024 elements | 1,860.3 | 1,113.2 | 1.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,287.0 | 3,752.0 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,050.0 | 3,606.6 | 1.68× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,382.6 | 823.5 | 1.68× faster |
| prod | 1,024 elements | 1,882.6 | 1,120.3 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,752.0 | 2,231.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,752.0 | 2,231.0 | 1.68× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 375.9 | 223.5 | 1.68× faster |
| operator.xor | 1,024 elements | 486.3 | 288.9 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,253.0 | 1,932.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,253.0 | 1,931.0 | 1.68× faster |
| Arguments: tobytes order | 8 × 3, float64 | 274.3 | 162.6 | 1.69× faster |
| bitwise not | 1,024 elements | 386.1 | 227.9 | 1.69× faster |
| bincount | 3 elements | 211.5 | 124.8 | 1.69× faster |
| not equal | 1,024 elements | 380.1 | 224.1 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,829.0 | 2,847.0 | 1.70× faster |
| Output reuse: ceil | 8 × 3, float64 | 284.5 | 167.6 | 1.70× faster |
| round.decimals | 1,024 elements | 1,910.5 | 1,124.9 | 1.70× faster |
| integer pow | 3 elements, int64 | 207.5 | 122.1 | 1.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,457.0 | 2,033.0 | 1.70× faster |
| integer absolute | 1,024 elements, int64 | 384.5 | 225.8 | 1.70× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 13,623.9 | 8,000.7 | 1.70× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 553.7 | 325.1 | 1.70× faster |
| fromiter | 3 elements | 422.0 | 247.5 | 1.71× faster |
| take | 1,024 elements | 1,200.5 | 703.5 | 1.71× faster |
| bitwise invert | 1,024 elements | 389.3 | 228.1 | 1.71× faster |
| bitwise and | 1,024 elements | 423.5 | 247.8 | 1.71× faster |
| integer abs | 1,024 elements, int64 | 386.5 | 226.1 | 1.71× faster |
| invert | 1,024 elements | 389.8 | 227.9 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,220.0 | 712.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,220.0 | 712.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,220.0 | 712.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,220.0 | 712.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,220.0 | 712.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,220.0 | 712.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,220.0 | 712.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,220.0 | 712.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,220.0 | 712.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,220.0 | 712.0 | 1.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,220.0 | 712.0 | 1.71× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,434.0 | 1,420.0 | 1.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,707.9 | 996.3 | 1.71× faster |
| Arguments: take wrap | 8 × 3, float64 | 731.5 | 426.7 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,650.0 | 2,129.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,220.0 | 711.5 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,440.0 | 1,423.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,440.0 | 1,423.0 | 1.71× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,220.0 | 711.5 | 1.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,651.0 | 2,129.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,220.0 | 711.0 | 1.72× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,220.0 | 711.0 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,143.0 | 1,825.0 | 1.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,144.0 | 1,825.0 | 1.72× faster |
| random.uniform | 1,024 elements | 4,318.6 | 2,503.9 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,853.0 | 2,231.0 | 1.73× faster |
| integer subtract | 1,024 elements, int64 | 421.3 | 243.9 | 1.73× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,354.8 | 3,677.8 | 1.73× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 426.3 | 246.4 | 1.73× faster |
| floor divide | 3 elements | 222.2 | 128.4 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,643.0 | 1,525.0 | 1.73× faster |
| Output reuse: power | 8 × 3, float64 | 528.3 | 304.8 | 1.73× faster |
| Output reuse: sign | 8 × 3, float64 | 299.7 | 172.7 | 1.74× faster |
| Output reuse: fabs | 8 × 3, float64 | 299.7 | 172.7 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,346.0 | 1,927.0 | 1.74× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,778.0 | 2,745.0 | 1.74× faster |
| Output reuse: greater | 512 × 3, float64 | 548.6 | 314.9 | 1.74× faster |
| bitwise xor | 1,024 elements | 433.1 | 248.5 | 1.74× faster |
| frombuffer.writable | 1,024 elements | 159.3 | 91.3 | 1.74× faster |
| 2D vector addition | pre-existing rows | 229.1 | 131.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,846.0 | 1,627.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,424.0 | 814.0 | 1.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,839.5 | 1,623.0 | 1.75× faster |
| Output reuse: floor | 8 × 3, float64 | 284.5 | 162.6 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,558.0 | 2,033.5 | 1.75× faster |
| integer operator.multiply | 1,024 elements, int64 | 554.5 | 316.9 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,847.1 | 1,627.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,549.0 | 2,028.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,549.0 | 2,028.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,549.0 | 2,028.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,135.0 | 1,220.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,135.0 | 1,220.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,135.0 | 1,220.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,135.0 | 1,220.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,135.0 | 1,220.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,423.0 | 813.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,423.0 | 813.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,423.0 | 813.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,423.0 | 813.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,423.0 | 813.0 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,779.5 | 1,016.5 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,847.0 | 1,626.0 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,420.0 | 811.0 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,420.0 | 811.0 | 1.75× faster |
| bitwise or | 1,024 elements | 431.5 | 246.4 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,424.0 | 813.0 | 1.75× faster |
| integer operator.not equal | 1,024 elements, int64 | 393.4 | 224.4 | 1.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,850.0 | 6,185.5 | 1.75× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 802.6 | 457.2 | 1.76× faster |
| Output reuse: rint | 8 × 3, float64 | 294.6 | 167.6 | 1.76× faster |
| Output reuse: less equal | 512 × 3, float64 | 553.7 | 314.9 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,185.0 | 2,948.0 | 1.76× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 518.2 | 294.6 | 1.76× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 432.6 | 245.5 | 1.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,588.0 | 7,706.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,050.0 | 1,728.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,050.0 | 1,728.0 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,050.0 | 1,728.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,338.0 | 1,322.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,338.0 | 1,322.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,338.0 | 1,322.0 | 1.77× faster |
| integer maximum | 1,024 elements, int64 | 387.6 | 218.7 | 1.77× faster |
| 3D vector addition | pre-existing rows | 230.4 | 130.0 | 1.77× faster |
| 3D vector subtraction | pre-existing rows | 229.9 | 129.7 | 1.77× faster |
| integer minimum | 1,024 elements, int64 | 405.2 | 228.5 | 1.77× faster |
| fabs | 3 elements | 205.9 | 116.1 | 1.77× faster |
| Output reuse: greater equal | 512 × 3, float64 | 558.8 | 315.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,577.0 | 3,143.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,577.0 | 3,143.0 | 1.77× faster |
| Output reuse: equal | 512 × 3, float64 | 558.8 | 314.9 | 1.77× faster |
| Output reuse: less | 512 × 3, float64 | 558.8 | 314.9 | 1.77× faster |
| integer operator.add | 1,024 elements, int64 | 426.1 | 240.1 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,440.0 | 1,372.5 | 1.78× faster |
| Output reuse: floor divide | 8 × 3, float64 | 487.7 | 274.3 | 1.78× faster |
| integer operator.subtract | 1,024 elements, int64 | 429.4 | 241.4 | 1.78× faster |
| 2D vector subtraction | pre-existing rows | 229.2 | 128.6 | 1.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,030.5 | 7,301.0 | 1.78× faster |
| 3D vector component-wise multiplication | pre-existing rows | 230.8 | 129.3 | 1.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,053.0 | 6,185.0 | 1.79× faster |
| integer operator.invert | 1,024 elements, int64 | 405.0 | 226.6 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,430.0 | 5,273.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,447.0 | 1,927.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,075.5 | 5,070.0 | 1.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,457.0 | 1,931.0 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,705.6 | 2,068.6 | 1.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,092.5 | 1,724.0 | 1.79× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,745.0 | 1,525.0 | 1.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,745.0 | 1,525.0 | 1.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,745.0 | 1,525.0 | 1.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,745.0 | 1,525.0 | 1.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,745.0 | 1,525.0 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,745.0 | 1,525.0 | 1.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,389.0 | 3,549.0 | 1.80× faster |
| minimum | 3 elements | 228.4 | 126.7 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,389.0 | 1,322.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,766.0 | 2,637.0 | 1.81× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,778.0 | 2,643.0 | 1.81× faster |
| trunc | 3 elements | 209.0 | 115.6 | 1.81× faster |
| Output reuse: positive | 8 × 3, float64 | 294.6 | 162.6 | 1.81× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,474.5 | 813.0 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,849.5 | 5,982.0 | 1.81× faster |
| frombuffer.writable | 3 elements | 162.3 | 89.3 | 1.82× faster |
| argmin | 1,024 elements | 906.3 | 498.6 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,255.0 | 6,186.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,143.0 | 1,724.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,143.0 | 1,724.0 | 1.82× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 24,186.0 | 13,236.8 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,118.0 | 610.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,118.0 | 610.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,118.0 | 610.0 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,795.5 | 1,525.0 | 1.83× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,355.0 | 1,830.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,118.5 | 610.0 | 1.83× faster |
| signbit | 1,024 elements | 291.1 | 158.7 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,119.0 | 610.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,119.0 | 610.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,119.0 | 610.0 | 1.83× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,457.0 | 1,880.5 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,795.0 | 3,152.0 | 1.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,795.0 | 3,152.0 | 1.84× faster |
| Output reuse: remainder | 8 × 3, float64 | 467.3 | 254.0 | 1.84× faster |
| logical and | 3 elements | 232.5 | 126.1 | 1.84× faster |
| unique: return counts | 512 elements | 6,262.5 | 3,395.6 | 1.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,850.0 | 5,882.0 | 1.84× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,087.8 | 589.6 | 1.84× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,867.0 | 2,637.0 | 1.85× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,220.0 | 660.5 | 1.85× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,220.0 | 660.5 | 1.85× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,220.0 | 660.5 | 1.85× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,440.0 | 1,321.0 | 1.85× faster |
| divide | 3 elements | 208.9 | 113.0 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 563.8 | 304.8 | 1.85× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,318.5 | 710.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,637.0 | 1,420.0 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,637.0 | 1,420.0 | 1.86× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,643.0 | 1,423.0 | 1.86× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,319.0 | 710.0 | 1.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,321.0 | 711.0 | 1.86× faster |
| true divide | 3 elements | 208.6 | 112.0 | 1.86× faster |
| square | 3 elements | 209.0 | 112.1 | 1.86× faster |
| arcsinh | 3 elements | 220.6 | 118.2 | 1.87× faster |
| arctan2 | 3 elements | 229.8 | 122.9 | 1.87× faster |
| ndim | 3 elements | 140.5 | 75.1 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,965.0 | 6,388.0 | 1.87× faster |
| logical xor | 3 elements | 212.5 | 113.4 | 1.87× faster |
| copysign | 3 elements | 228.2 | 121.7 | 1.88× faster |
| Array method: astype | 3 elements | 193.5 | 103.1 | 1.88× faster |
| ndim | 1,024 elements | 141.0 | 75.1 | 1.88× faster |
| copy | 3 elements | 260.7 | 138.5 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,253.0 | 1,728.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,140.0 | 5,374.0 | 1.89× faster |
| where(condition): 1d | 512 elements | 1,016.7 | 538.8 | 1.89× faster |
| fmax | 3 elements | 234.8 | 124.3 | 1.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,457.0 | 1,830.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,168.0 | 6,439.0 | 1.89× faster |
| sinh | 3 elements | 219.6 | 116.1 | 1.89× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,687.0 | 1,420.0 | 1.89× faster |
| floor divide | 1,024 elements | 4,885.1 | 2,580.2 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,930.0 | 1,016.0 | 1.90× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,123.3 | 1,117.5 | 1.90× faster |
| arange | 3 elements | 237.2 | 124.3 | 1.91× faster |
| integer pow | 1,024 elements, int64 | 1,477.1 | 774.0 | 1.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,332.0 | 1,217.0 | 1.92× faster |
| integer divmod | 3 elements, int64 | 473.8 | 247.2 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,836.0 | 5,120.5 | 1.92× faster |
| integer power | 1,024 elements, int64 | 1,284.0 | 667.3 | 1.92× faster |
| rint | 3 elements | 200.3 | 104.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,940.0 | 1,525.0 | 1.93× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,745.0 | 1,423.0 | 1.93× faster |
| sum method: out | 8 × 4 × 3, float64 | 914.9 | 472.8 | 1.94× faster |
| Output reuse: not equal | 512 × 3, float64 | 609.6 | 314.9 | 1.94× faster |
| integer power | 3 elements, int64 | 207.5 | 107.0 | 1.94× faster |
| operator.divmod | 3 elements | 507.0 | 261.1 | 1.94× faster |
| empty like | 3 elements | 184.1 | 94.8 | 1.94× faster |
| Output reuse: round | 8 × 3, float64 | 690.9 | 355.6 | 1.94× faster |
| integer floor divide | 3 elements, int64 | 207.3 | 106.6 | 1.94× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 375.9 | 193.0 | 1.95× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,021.7 | 1,036.2 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,360.0 | 2,231.0 | 1.95× faster |
| atleast 2d | 3 elements | 333.2 | 170.4 | 1.96× faster |
| integer operator.power | 1,024 elements, int64 | 1,309.6 | 669.3 | 1.96× faster |
| integer divide | 1,024 elements, int64 | 1,073.8 | 548.4 | 1.96× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,795.5 | 1,423.0 | 1.96× faster |
| atleast 2d | 1,024 elements | 335.2 | 170.4 | 1.97× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 27,322.4 | 13,861.9 | 1.97× faster |
| integer true divide | 1,024 elements, int64 | 1,080.0 | 547.6 | 1.97× faster |
| arcsin | 3 elements | 209.5 | 106.0 | 1.98× faster |
| fmin | 3 elements | 237.9 | 120.2 | 1.98× faster |
| integer multiply | 1,024 elements, int64 | 619.5 | 312.5 | 1.98× faster |
| copy | 1,024 elements | 395.1 | 198.8 | 1.99× faster |
| log10 | 3 elements | 214.0 | 107.5 | 1.99× faster |
| floor | 3 elements | 194.8 | 97.8 | 1.99× faster |
| log1p | 3 elements | 213.5 | 107.0 | 2.00× faster |
| linalg.norm | 1,024 elements | 1,024.7 | 513.2 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,359.8 | 1,681.8 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,457.0 | 1,729.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,303.0 | 3,152.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,462.0 | 2,231.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,230.0 | 1,115.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,220.0 | 610.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,220.0 | 610.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,220.0 | 610.0 | 2.00× faster |
| bitwise and | 3 elements | 211.2 | 105.6 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,636.5 | 1,318.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,637.0 | 1,318.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,231.0 | 1,115.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,231.0 | 1,115.0 | 2.00× faster |
| maximum | 3 elements | 213.7 | 106.7 | 2.00× faster |
| ceil | 3 elements | 194.7 | 97.2 | 2.00× faster |
| sign | 3 elements | 181.9 | 90.8 | 2.00× faster |
| bitwise or | 3 elements | 210.6 | 105.1 | 2.00× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,095.9 | 545.3 | 2.01× faster |
| interp.periodic | 1,024 elements | 21,666.9 | 10,775.4 | 2.01× faster |
| integer not equal | 3 elements, int64 | 212.9 | 105.7 | 2.01× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 26,560.0 | 13,186.0 | 2.01× faster |
| integer equal | 3 elements, int64 | 209.0 | 103.7 | 2.02× faster |
| bitwise xor | 3 elements | 211.6 | 104.9 | 2.02× faster |
| left shift | 3 elements | 209.1 | 103.6 | 2.02× faster |
| integer greater equal | 3 elements, int64 | 208.9 | 103.3 | 2.02× faster |
| integer greater | 3 elements, int64 | 209.0 | 103.3 | 2.02× faster |
| hypot | 3 elements | 218.2 | 107.8 | 2.02× faster |
| arctan | 3 elements | 209.5 | 103.5 | 2.02× faster |
| normalize | 1,024 elements | 1,614.8 | 796.4 | 2.03× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 320.5 | 157.7 | 2.03× faster |
| right shift | 3 elements | 210.2 | 103.4 | 2.03× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,687.0 | 1,318.0 | 2.04× faster |
| greater equal | 3 elements | 214.5 | 104.9 | 2.04× faster |
| exp | 3 elements | 208.4 | 101.9 | 2.05× faster |
| tan | 3 elements | 195.4 | 95.4 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,157.0 | 2,028.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,056.0 | 1,977.5 | 2.05× faster |
| Output reuse: take | 512 × 3, float64 | 1,803.3 | 878.8 | 2.05× faster |
| Output reuse: minimum | 8 × 3, float64 | 396.3 | 193.0 | 2.05× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 27,098.8 | 13,196.1 | 2.05× faster |
| greater | 3 elements | 214.2 | 104.2 | 2.06× faster |
| sin | 3 elements | 196.7 | 95.6 | 2.06× faster |
| equal | 3 elements | 213.8 | 103.9 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,558.0 | 1,729.0 | 2.06× faster |
| less | 3 elements | 220.8 | 107.1 | 2.06× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 986.1 | 477.8 | 2.06× faster |
| signbit | 3 elements | 208.5 | 100.9 | 2.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,638.5 | 6,591.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,948.0 | 1,424.0 | 2.07× faster |
| isnan | 3 elements | 212.0 | 102.4 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,940.0 | 1,420.0 | 2.07× faster |
| not equal | 3 elements | 214.5 | 103.6 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,948.5 | 1,423.0 | 2.07× faster |
| diagonal | 32 × 32 | 456.5 | 220.1 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,745.0 | 1,322.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,738.0 | 1,318.5 | 2.08× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,737.0 | 1,318.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,738.0 | 1,318.0 | 2.08× faster |
| log | 3 elements | 214.0 | 103.0 | 2.08× faster |
| integer add | 3 elements, int64 | 209.5 | 100.8 | 2.08× faster |
| integer less | 3 elements, int64 | 218.5 | 105.1 | 2.08× faster |
| Output reuse: maximum | 8 × 3, float64 | 401.3 | 193.0 | 2.08× faster |
| 3D vector component-wise division | pre-existing rows | 224.8 | 108.1 | 2.08× faster |
| isinf | 3 elements | 210.0 | 100.9 | 2.08× faster |
| log2 | 3 elements | 210.0 | 100.9 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 1,220.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 1,220.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 1,220.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 1,220.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 1,220.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 1,220.0 | 2.08× faster |
| integer multiply | 3 elements, int64 | 211.5 | 101.5 | 2.08× faster |
| 2D vector component-wise division | pre-existing rows | 223.5 | 107.1 | 2.09× faster |
| cos | 3 elements | 198.7 | 95.1 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,332.0 | 1,116.0 | 2.09× faster |
| Output reuse: hypot | 8 × 3, float64 | 467.3 | 223.5 | 2.09× faster |
| integer operator.power | 3 elements, int64 | 225.2 | 107.7 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,332.0 | 1,115.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,332.5 | 1,115.0 | 2.09× faster |
| arccos | 3 elements | 197.1 | 94.2 | 2.09× faster |
| isfinite | 3 elements | 214.5 | 102.4 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,231.0 | 1,064.5 | 2.10× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,330.9 | 634.9 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,591.0 | 3,144.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,129.0 | 1,014.5 | 2.10× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,407.1 | 670.5 | 2.10× faster |
| 2D vector component-wise multiplication | pre-existing rows | 270.6 | 128.9 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,129.0 | 1,014.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,129.0 | 1,014.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,130.0 | 1,014.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,130.0 | 1,014.0 | 2.10× faster |
| integer remainder | 3 elements, int64 | 212.6 | 101.1 | 2.10× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 406.4 | 193.0 | 2.11× faster |
| Output reuse: multiply | 8 × 3, float64 | 406.4 | 193.0 | 2.11× faster |
| less equal | 3 elements | 222.4 | 105.5 | 2.11× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,927.0 | 913.0 | 2.11× faster |
| integer minimum | 3 elements, int64 | 210.3 | 99.6 | 2.11× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,926.0 | 912.0 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,926.0 | 912.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,926.5 | 912.0 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,284.0 | 6,287.0 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,284.0 | 6,287.0 | 2.11× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,927.0 | 912.0 | 2.11× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,927.0 | 912.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,927.0 | 912.0 | 2.11× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,927.0 | 912.0 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,927.0 | 912.0 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,927.0 | 912.0 | 2.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,927.0 | 912.0 | 2.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,651.0 | 1,723.5 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,651.0 | 1,723.0 | 2.12× faster |
| diagonal | 1 × 3 | 462.5 | 218.1 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,546.0 | 4,969.0 | 2.12× faster |
| integer mod | 3 elements, int64 | 216.1 | 101.8 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,928.5 | 6,084.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,456.0 | 1,626.0 | 2.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,457.0 | 1,626.0 | 2.13× faster |
| empty like | 1,024 elements | 194.2 | 91.3 | 2.13× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,600.1 | 751.8 | 2.13× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,082.0 | 507.9 | 2.13× faster |
| Output reuse: subtract | 8 × 3, float64 | 411.4 | 193.0 | 2.13× faster |
| integer positive | 3 elements, int64 | 192.5 | 90.3 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,253.0 | 1,525.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,245.0 | 1,521.0 | 2.13× faster |
| size | 3 elements | 170.9 | 80.1 | 2.13× faster |
| isscalar | 1,024 elements | 457.0 | 214.0 | 2.14× faster |
| invert | 3 elements | 190.0 | 88.9 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,951.0 | 5,120.5 | 2.14× faster |
| frombuffer | 1,024 elements | 190.2 | 88.8 | 2.14× faster |
| logical not | 3 elements | 195.2 | 91.0 | 2.15× faster |
| fmin.different | 3 elements | 209.0 | 97.4 | 2.15× faster |
| bitwise not | 3 elements | 188.7 | 87.9 | 2.15× faster |
| integer subtract | 3 elements, int64 | 216.1 | 100.5 | 2.15× faster |
| integer maximum | 3 elements, int64 | 213.6 | 99.3 | 2.15× faster |
| integer negative | 3 elements, int64 | 191.8 | 89.1 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,259.0 | 1,977.5 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,839.0 | 1,318.0 | 2.15× faster |
| Output reuse: divide | 8 × 3, float64 | 416.5 | 193.1 | 2.16× faster |
| positive | 3 elements | 194.2 | 90.0 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,472.5 | 5,780.0 | 2.16× faster |
| Output reuse: add | 8 × 3, float64 | 416.5 | 193.0 | 2.16× faster |
| frombuffer | 3 elements | 191.7 | 88.8 | 2.16× faster |
| Output reuse: copysign | 8 × 3, float64 | 396.2 | 182.9 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,643.5 | 1,220.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,637.0 | 1,217.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,637.0 | 1,217.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,637.0 | 1,217.0 | 2.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,977.5 | 912.5 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,637.0 | 1,216.5 | 2.17× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,637.0 | 1,216.5 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,636.0 | 1,216.0 | 2.17× faster |
| isscalar | 3 elements | 456.4 | 210.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,751.5 | 1,724.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,752.0 | 1,724.0 | 2.18× faster |
| integer less equal | 3 elements, int64 | 224.1 | 102.7 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,434.0 | 1,115.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,434.0 | 1,115.0 | 2.18× faster |
| size | 1,024 elements | 175.0 | 80.1 | 2.18× faster |
| integer operator.not equal | 3 elements, int64 | 227.9 | 103.8 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,230.0 | 1,014.0 | 2.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,231.0 | 1,014.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,231.0 | 1,014.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,231.0 | 1,014.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,231.0 | 1,014.0 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 205.4 | 93.3 | 2.20× faster |
| operator.floordiv | 3 elements | 228.3 | 103.7 | 2.20× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 340.7 | 154.6 | 2.20× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,813.5 | 822.9 | 2.20× faster |
| integer operator.bitwise or | 3 elements, int64 | 229.4 | 104.0 | 2.21× faster |
| integer operator.greater equal | 3 elements, int64 | 232.9 | 105.4 | 2.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,259.0 | 1,927.0 | 2.21× faster |
| integer operator.greater | 3 elements, int64 | 233.2 | 105.4 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,143.0 | 1,419.0 | 2.21× faster |
| Output reuse: stack | 512 × 3, float64 | 4,185.7 | 1,889.6 | 2.22× faster |
| column stack | 1,024 elements | 1,503.3 | 678.6 | 2.22× faster |
| integer operator.equal | 3 elements, int64 | 229.1 | 103.4 | 2.22× faster |
| sqrt | 3 elements | 189.4 | 85.4 | 2.22× faster |
| where | 1,024 elements | 955.3 | 430.7 | 2.22× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,028.0 | 913.0 | 2.22× faster |
| Output reuse: fmin | 8 × 3, float64 | 406.3 | 182.9 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,028.0 | 912.5 | 2.22× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,028.0 | 912.0 | 2.22× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,028.0 | 912.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,028.0 | 912.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,028.0 | 912.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,028.0 | 912.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,028.0 | 912.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,028.0 | 912.0 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,028.0 | 912.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,028.0 | 912.0 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,028.0 | 912.0 | 2.22× faster |
| logical or | 3 elements | 252.4 | 113.4 | 2.23× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,927.0 | 862.0 | 2.24× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,927.0 | 862.0 | 2.24× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,927.0 | 861.5 | 2.24× faster |
| integer absolute | 3 elements, int64 | 196.6 | 87.8 | 2.24× faster |
| integer operator.bitwise and | 3 elements, int64 | 231.8 | 103.5 | 2.24× faster |
| shape | 1,024 elements | 159.3 | 71.0 | 2.24× faster |
| integer operator.less equal | 3 elements, int64 | 233.8 | 104.2 | 2.24× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,869.3 | 833.1 | 2.24× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,830.0 | 814.0 | 2.25× faster |
| integer operator.less | 3 elements, int64 | 238.7 | 106.1 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,738.0 | 1,217.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,738.0 | 1,217.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,738.0 | 1,217.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,738.0 | 1,217.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,745.0 | 1,220.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,745.0 | 1,220.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,745.0 | 1,220.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,745.0 | 1,220.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,745.0 | 1,220.0 | 2.25× faster |
| negative | 3 elements | 189.7 | 84.3 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,825.0 | 811.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,825.5 | 811.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,825.5 | 811.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,825.5 | 811.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,825.5 | 811.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,826.0 | 811.0 | 2.25× faster |
| integer abs | 3 elements, int64 | 198.0 | 87.7 | 2.26× faster |
| Arguments: tobytes order | 512 × 3, float64 | 711.2 | 315.0 | 2.26× faster |
| operator.xor | 3 elements | 230.3 | 102.0 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,456.0 | 1,525.0 | 2.27× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 416.5 | 182.9 | 2.28× faster |
| Output reuse: fmax | 8 × 3, float64 | 416.5 | 182.9 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,245.0 | 1,420.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,788.5 | 1,217.0 | 2.29× faster |
| integer positive | 1,024 elements, int64 | 377.8 | 164.7 | 2.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,977.5 | 862.0 | 2.29× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,448.4 | 1,066.8 | 2.30× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,977.5 | 861.5 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,619.0 | 3,752.0 | 2.30× faster |
| result type | 3 elements | 144.5 | 62.9 | 2.30× faster |
| operator.right shift | 3 elements | 230.9 | 100.5 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,332.0 | 1,014.0 | 2.30× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.0 | 1,014.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,333.0 | 1,014.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,333.0 | 1,014.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,872.5 | 3,853.5 | 2.30× faster |
| result type | 1,024 elements | 144.6 | 62.7 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,647.0 | 4,613.5 | 2.31× faster |
| operator.left shift | 3 elements | 232.4 | 100.7 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,876.0 | 812.0 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,876.0 | 811.0 | 2.31× faster |
| integer operator.positive | 3 elements, int64 | 202.8 | 87.6 | 2.32× faster |
| 2D vector unary plus | pre-existing rows | 200.8 | 86.6 | 2.32× faster |
| integer operator.multiply | 3 elements, int64 | 234.1 | 100.7 | 2.32× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,846.0 | 1,220.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,847.0 | 1,220.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,847.0 | 1,220.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,847.0 | 1,220.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,847.0 | 1,220.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,847.0 | 1,220.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,259.0 | 1,825.0 | 2.33× faster |
| abs | 3 elements | 192.3 | 82.4 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,129.5 | 912.0 | 2.33× faster |
| Output reuse: stack | 8 × 3, float64 | 1,498.6 | 640.1 | 2.34× faster |
| integer operator.add | 3 elements, int64 | 232.5 | 99.3 | 2.34× faster |
| absolute | 3 elements | 196.7 | 84.0 | 2.34× faster |
| 3D vector absolute value | pre-existing rows | 193.1 | 82.3 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,383.0 | 1,014.0 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,383.0 | 1,014.0 | 2.35× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,361.4 | 579.1 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,028.0 | 862.5 | 2.35× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,028.0 | 862.0 | 2.35× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,028.0 | 862.0 | 2.35× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,028.0 | 862.0 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,028.0 | 862.0 | 2.35× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,028.0 | 862.0 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,028.0 | 862.0 | 2.35× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,028.0 | 862.0 | 2.35× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,028.0 | 862.0 | 2.35× faster |
| expm1 | 3 elements | 246.0 | 104.5 | 2.35× faster |
| copysign | 1,024 elements | 617.7 | 262.2 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 934.7 | 396.2 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,619.5 | 3,651.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,637.0 | 1,116.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,636.1 | 1,115.0 | 2.36× faster |
| integer operator.subtract | 3 elements, int64 | 237.2 | 100.3 | 2.36× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,931.0 | 814.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,927.0 | 812.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,927.0 | 812.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,927.0 | 812.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,927.0 | 812.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,927.0 | 812.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,927.0 | 812.0 | 2.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,927.0 | 812.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,927.0 | 812.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,926.0 | 811.5 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,927.0 | 811.5 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,927.0 | 811.5 | 2.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,926.0 | 811.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,926.0 | 811.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,926.0 | 811.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,926.0 | 811.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,926.0 | 811.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,926.0 | 811.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,931.0 | 813.0 | 2.38× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,931.0 | 813.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,931.5 | 813.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,927.0 | 811.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,927.0 | 811.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,927.0 | 811.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,927.0 | 811.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,927.0 | 811.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,927.0 | 811.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,927.0 | 811.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,927.0 | 811.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,927.0 | 811.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,927.0 | 811.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,927.0 | 811.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,927.0 | 811.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,927.0 | 811.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,927.0 | 811.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,927.0 | 811.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,927.0 | 811.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,932.0 | 813.0 | 2.38× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,525.0 | 640.5 | 2.38× faster |
| Output reuse: clip | 8 × 3, float64 | 1,270.0 | 533.4 | 2.38× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,769.0 | 742.2 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,151.0 | 1,322.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,143.0 | 1,318.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,143.0 | 1,318.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,144.0 | 1,318.1 | 2.39× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,697.8 | 711.7 | 2.39× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,715.5 | 2,814.2 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,360.0 | 1,825.0 | 2.39× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,788.5 | 1,166.0 | 2.39× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 680.7 | 284.4 | 2.39× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,434.0 | 1,014.0 | 2.40× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,434.0 | 1,014.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,651.0 | 1,521.0 | 2.40× faster |
| 2D vector absolute value | pre-existing rows | 195.9 | 81.6 | 2.40× faster |
| 3D vector unary plus | pre-existing rows | 202.4 | 84.3 | 2.40× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 548.7 | 228.5 | 2.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,686.5 | 1,116.0 | 2.41× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,694.5 | 1,118.0 | 2.41× faster |
| Output reuse: greater equal | 8 × 3, float64 | 416.6 | 172.8 | 2.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,078.5 | 862.0 | 2.41× faster |
| Output reuse: equal | 8 × 3, float64 | 416.5 | 172.7 | 2.41× faster |
| Output reuse: not equal | 8 × 3, float64 | 416.5 | 172.7 | 2.41× faster |
| Output reuse: less equal | 8 × 3, float64 | 416.5 | 172.7 | 2.41× faster |
| Output reuse: less | 8 × 3, float64 | 416.6 | 172.7 | 2.41× faster |
| Output reuse: greater | 8 × 3, float64 | 416.6 | 172.7 | 2.41× faster |
| Array method: max | 3 elements | 314.3 | 130.1 | 2.42× faster |
| integer operator.negative | 3 elements, int64 | 237.3 | 98.2 | 2.42× faster |
| Output reuse: copysign | 512 × 3, float64 | 934.7 | 386.1 | 2.42× faster |
| Array method: min | 3 elements | 318.8 | 131.1 | 2.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,977.5 | 812.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,977.5 | 811.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,977.5 | 811.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,977.5 | 811.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,977.5 | 811.0 | 2.44× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,098.6 | 1,269.9 | 2.44× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,430.0 | 3,853.0 | 2.45× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,484.5 | 1,014.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,738.0 | 1,116.0 | 2.45× faster |
| searchsorted | 1,024 elements | 7,892.6 | 3,215.5 | 2.45× faster |
| integer operator.absolute | 3 elements, int64 | 213.4 | 86.7 | 2.46× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,666.2 | 675.6 | 2.47× faster |
| integer operator.invert | 3 elements, int64 | 207.2 | 83.9 | 2.47× faster |
| vstack | 1,024 elements | 1,405.9 | 569.0 | 2.47× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,432.5 | 579.1 | 2.47× faster |
| Output reuse: argmax | 8 × 3, float64 | 695.9 | 279.4 | 2.49× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,545.3 | 620.2 | 2.49× faster |
| integer operator.positive | 1,024 elements, int64 | 403.2 | 161.5 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,028.0 | 812.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,028.0 | 812.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,028.0 | 812.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,028.0 | 812.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,028.0 | 812.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,028.0 | 812.0 | 2.50× faster |
| Arguments: unique equal nan | 512 elements | 6,065.3 | 2,428.2 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,028.0 | 811.5 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,033.0 | 813.5 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,126.0 | 3,650.5 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,535.0 | 1,014.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,577.0 | 2,230.5 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,033.0 | 813.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,028.0 | 811.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,028.0 | 811.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,028.0 | 811.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,028.0 | 811.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,028.0 | 811.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,028.0 | 811.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,028.0 | 811.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,028.0 | 811.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,028.0 | 811.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,028.0 | 811.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,028.0 | 811.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,028.0 | 811.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,028.0 | 811.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,028.0 | 811.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,028.0 | 811.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,028.0 | 811.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,028.0 | 811.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,028.0 | 811.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,028.0 | 811.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,028.0 | 811.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,028.0 | 811.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,028.0 | 811.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,028.0 | 811.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,028.0 | 811.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,034.0 | 813.0 | 2.50× faster |
| 2D vector negation | pre-existing rows | 203.3 | 81.2 | 2.50× faster |
| 3D vector negation | pre-existing rows | 205.9 | 82.2 | 2.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,606.3 | 640.5 | 2.51× faster |
| Arguments: full like shape | 512 × 3, float64 | 995.7 | 396.2 | 2.51× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,431.0 | 3,752.0 | 2.51× faster |
| repeat | 1,024 elements | 1,616.4 | 640.6 | 2.52× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,227.0 | 3,650.0 | 2.53× faster |
| Arguments: reshape copy | 8 × 3, float64 | 721.3 | 284.5 | 2.54× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,911.3 | 752.3 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,678.0 | 2,231.0 | 2.55× faster |
| amin | 1,024 elements | 918.5 | 359.2 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 3,614.2 | 1,413.2 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,154.0 | 4,360.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,079.0 | 812.0 | 2.56× faster |
| bitwise invert | 3 elements | 216.9 | 84.6 | 2.56× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,982.4 | 772.6 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,030.0 | 5,070.0 | 2.57× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,292.6 | 889.5 | 2.58× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,143.0 | 1,217.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,144.0 | 1,217.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,144.0 | 1,217.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,152.0 | 1,220.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,143.0 | 1,216.5 | 2.58× faster |
| array equiv | 1,024 elements | 1,080.8 | 416.9 | 2.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,098.0 | 2,737.5 | 2.59× faster |
| shape | 3 elements | 158.2 | 60.9 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,636.0 | 1,014.0 | 2.60× faster |
| amax | 1,024 elements | 916.3 | 352.4 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,637.0 | 1,014.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,637.0 | 1,014.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,637.0 | 1,014.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,637.0 | 1,014.0 | 2.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,997.0 | 2,687.0 | 2.60× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,138.7 | 437.1 | 2.61× faster |
| Output reuse: positive | 512 × 3, float64 | 741.7 | 284.4 | 2.61× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,646.9 | 630.3 | 2.61× faster |
| full | 1,024 elements | 607.1 | 231.8 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,129.0 | 811.5 | 2.62× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,129.0 | 811.5 | 2.62× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,026.1 | 391.1 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,135.0 | 813.5 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,135.0 | 813.5 | 2.62× faster |
| integer operator.remainder | 3 elements, int64 | 255.1 | 97.2 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,453.0 | 2,839.5 | 2.62× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,194.5 | 1,217.0 | 2.62× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,194.5 | 1,217.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,129.0 | 811.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,129.0 | 811.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,129.0 | 811.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,129.0 | 811.0 | 2.63× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,129.0 | 811.0 | 2.63× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,194.5 | 1,216.0 | 2.63× faster |
| bool | scalar 3 | 165.3 | 62.9 | 2.63× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,016.0 | 386.1 | 2.63× faster |
| unravel index | 3 elements | 441.2 | 167.4 | 2.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,881.0 | 2,230.5 | 2.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,503.5 | 2,839.0 | 2.64× faster |
| diag | 32 elements | 817.0 | 308.9 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,878.0 | 4,867.0 | 2.65× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,687.0 | 1,014.0 | 2.65× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,941.8 | 732.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,053.0 | 4,158.0 | 2.66× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,840.1 | 691.3 | 2.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,244.0 | 1,217.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,244.0 | 1,217.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,245.0 | 1,217.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,245.0 | 1,217.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,253.0 | 1,220.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,253.0 | 1,220.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,253.0 | 1,220.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,253.0 | 1,220.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,253.0 | 1,220.0 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,440.0 | 915.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,244.5 | 1,216.5 | 2.67× faster |
| round.decimals | 3 elements | 1,361.2 | 509.2 | 2.67× faster |
| column stack | 3 elements | 1,004.7 | 375.8 | 2.67× faster |
| nonzero | 3 elements | 355.5 | 132.4 | 2.69× faster |
| array equal | 1,024 elements | 939.3 | 349.4 | 2.69× faster |
| around.decimals | 3 elements | 1,362.3 | 506.2 | 2.69× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,474.6 | 1,290.3 | 2.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,287.0 | 2,332.0 | 2.70× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,144.0 | 1,166.0 | 2.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,738.0 | 1,014.0 | 2.70× faster |
| unravel index | 1,024 elements | 1,618.9 | 598.5 | 2.70× faster |
| Output reuse: argmin | 8 × 3, float64 | 701.0 | 259.1 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,931.0 | 712.0 | 2.71× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,863.0 | 1,424.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,926.5 | 710.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,927.0 | 710.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,927.0 | 710.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,927.0 | 710.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,927.0 | 710.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,926.0 | 709.5 | 2.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,863.0 | 1,423.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,853.0 | 1,419.0 | 2.72× faster |
| Output reuse: sum | 512 × 3, float64 | 4,124.8 | 1,513.7 | 2.72× faster |
| matmul | 3 elements | 391.9 | 143.8 | 2.73× faster |
| Arguments: index range | 512 × 3, float64 | 15,066.5 | 5,526.8 | 2.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,084.0 | 2,231.0 | 2.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,115.0 | 2.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,794.0 | 2,484.5 | 2.73× faster |
| ones | 1,024 elements | 666.3 | 243.5 | 2.74× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,637.0 | 963.5 | 2.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,388.0 | 2,332.0 | 2.74× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,983.0 | 2,180.5 | 2.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,134.5 | 2,231.0 | 2.75× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,408.5 | 1,239.4 | 2.75× faster |
| reshape | 1,024 elements | 443.3 | 160.3 | 2.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,185.0 | 2,231.0 | 2.77× faster |
| Array protocol: repr | 1,024 int64 elements | 15,221.3 | 5,481.0 | 2.78× faster |
| Array method: prod | 3 elements | 392.6 | 141.0 | 2.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,909.0 | 2,839.0 | 2.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,965.0 | 1,423.0 | 2.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,965.0 | 1,423.0 | 2.79× faster |
| diag | 3 elements | 653.7 | 234.3 | 2.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,678.0 | 2,028.0 | 2.80× faster |
| divmod | 3 elements | 483.0 | 172.4 | 2.80× faster |
| vstack | 3 elements | 1,093.5 | 389.0 | 2.81× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,143.5 | 1,116.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,144.0 | 1,116.0 | 2.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,729.5 | 2,028.0 | 2.83× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,881.0 | 2,078.5 | 2.83× faster |
| random.randint | 1,024 elements | 7,593.4 | 2,680.9 | 2.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,447.0 | 1,216.5 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,752.0 | 1,318.0 | 2.85× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,641.5 | 2,332.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,028.0 | 710.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,028.0 | 710.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,028.0 | 710.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,028.0 | 710.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,028.0 | 710.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,028.0 | 710.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,028.0 | 710.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,028.0 | 710.0 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,084.0 | 2,129.5 | 2.86× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 256.6 | 89.8 | 2.86× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,067.0 | 1,423.0 | 2.86× faster |
| clip | 1,024 elements | 1,447.7 | 506.3 | 2.86× faster |
| stack | 1,024 elements | 1,549.1 | 541.2 | 2.86× faster |
| full like | 1,024 elements | 737.4 | 257.6 | 2.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,388.0 | 2,231.0 | 2.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,692.0 | 2,333.0 | 2.87× faster |
| Arguments: interp period | 512 elements | 8,305.5 | 2,895.4 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,693.0 | 2,332.0 | 2.87× faster |
| nanmax | 1,024 elements, finite/NaN | 1,525.1 | 531.0 | 2.87× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,498.5 | 1,216.0 | 2.88× faster |
| count nonzero | 3 elements | 197.3 | 68.5 | 2.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,439.0 | 2,231.0 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,636.5 | 913.0 | 2.89× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,965.0 | 1,372.5 | 2.89× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,616.5 | 559.1 | 2.89× faster |
| Array protocol: iter | 3 int64 elements | 446.8 | 154.2 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,941.0 | 1,014.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,841.5 | 4,766.0 | 2.90× faster |
| nonzero | 1,024 elements | 1,953.6 | 672.5 | 2.90× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,244.0 | 1,116.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,244.0 | 1,116.0 | 2.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,043.4 | 701.5 | 2.91× faster |
| Array method: any | 3 elements | 654.3 | 223.7 | 2.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,548.4 | 529.0 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,325.0 | 5,577.0 | 2.93× faster |
| eye | 32 × 32 | 875.9 | 298.7 | 2.93× faster |
| array equiv | 3 elements | 892.6 | 303.8 | 2.94× faster |
| transpose | 1 × 3 | 272.9 | 92.8 | 2.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,679.0 | 1,926.5 | 2.95× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,991.5 | 1,014.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,983.0 | 2,028.0 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,591.0 | 2,230.5 | 2.95× faster |
| transpose | 16 × 64 | 272.9 | 92.3 | 2.96× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,379.0 | 803.1 | 2.96× faster |
| all | 1,024 elements | 1,147.7 | 387.1 | 2.96× faster |
| outer | 1,024 elements | 5,799.0 | 1,955.7 | 2.97× faster |
| Arguments: index range | 8 × 3, float64 | 1,270.0 | 426.7 | 2.98× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,098.0 | 2,383.0 | 2.98× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,879.5 | 629.9 | 2.98× faster |
| Output reuse: std | 512 × 3, float64 | 12,740.1 | 4,267.0 | 2.99× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,687.7 | 564.3 | 2.99× faster |
| Array protocol: iter | 1,024 int64 elements | 19,124.2 | 6,386.9 | 2.99× faster |
| intp | scalar 3 | 185.6 | 61.9 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,389.0 | 2,130.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,818.0 | 5,273.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,042.0 | 1,014.0 | 3.00× faster |
| linspace: dtype=float64 | 512 samples | 2,897.4 | 965.8 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,650.0 | 1,216.5 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,346.0 | 1,115.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,434.0 | 811.0 | 3.00× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,879.6 | 624.9 | 3.01× faster |
| eye | 2 × 2 | 645.1 | 214.0 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,486.0 | 4,461.0 | 3.02× faster |
| int64 | scalar 3 | 187.7 | 61.9 | 3.03× faster |
| intp | scalar 1,024 | 187.7 | 61.9 | 3.03× faster |
| random.rand | 3 elements | 335.7 | 110.6 | 3.04× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,396.5 | 1,116.0 | 3.04× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,794.0 | 2,231.0 | 3.05× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,331.9 | 437.2 | 3.05× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,092.5 | 1,014.0 | 3.05× faster |
| Arguments: index tuple | 8 × 3, float64 | 934.7 | 304.8 | 3.07× faster |
| Arguments: index tuple | 512 × 3, float64 | 934.7 | 304.8 | 3.07× faster |
| int64 | scalar 1,024 | 188.7 | 61.4 | 3.07× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,219.2 | 396.2 | 3.08× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,447.5 | 1,115.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,448.0 | 1,115.0 | 3.09× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,448.0 | 1,115.0 | 3.09× faster |
| broadcast arrays | 1,024 elements | 790.7 | 255.6 | 3.09× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,229.3 | 396.2 | 3.10× faster |
| sort | 3 elements, non-monotonic | 487.9 | 157.2 | 3.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,541.0 | 814.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,535.0 | 811.5 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,535.0 | 811.0 | 3.13× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,875.8 | 599.8 | 3.13× faster |
| diff | 1,024 elements | 1,409.9 | 450.4 | 3.13× faster |
| stack | 3 elements | 1,118.2 | 356.6 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,231.0 | 710.0 | 3.14× faster |
| Arguments: std dtype | 512 × 3, float64 | 12,897.6 | 4,094.2 | 3.15× faster |
| flatnonzero | 1,024 elements | 2,286.3 | 724.7 | 3.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,042.0 | 963.5 | 3.16× faster |
| positive | 1,024 elements | 530.0 | 167.8 | 3.16× faster |
| matmul | 1,024 elements | 764.5 | 241.9 | 3.16× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,799.4 | 569.3 | 3.16× faster |
| isneginf | 1,024 elements | 1,006.7 | 318.5 | 3.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,853.0 | 1,217.0 | 3.17× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,129.9 | 671.0 | 3.17× faster |
| Arguments: std correction | 512 × 3, float64 | 13,004.2 | 4,094.3 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,549.0 | 1,116.0 | 3.18× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,075.3 | 4,109.6 | 3.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,549.0 | 1,115.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,549.0 | 1,115.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,549.0 | 1,115.0 | 3.18× faster |
| reshape | 3 elements | 462.0 | 145.0 | 3.19× faster |
| Array method: sum | 1,024 elements | 484.4 | 151.3 | 3.20× faster |
| Arguments: full like shape | 8 × 3, float64 | 782.3 | 243.9 | 3.21× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,606.3 | 498.1 | 3.22× faster |
| array equal | 3 elements | 745.0 | 230.8 | 3.23× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 772.1 | 238.8 | 3.23× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,586.0 | 488.0 | 3.25× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 433.1 | 132.5 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,651.0 | 1,116.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,651.0 | 1,116.0 | 3.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,650.0 | 1,115.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,651.0 | 1,115.0 | 3.27× faster |
| Arguments: searchsorted right | 512 elements | 701.0 | 213.3 | 3.29× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 441.3 | 133.6 | 3.30× faster |
| linspace: dtype=int64 | 512 samples | 3,476.9 | 1,047.1 | 3.32× faster |
| trace | 32 × 32 | 663.9 | 199.8 | 3.32× faster |
| ix  | 1,024 elements | 1,477.3 | 443.8 | 3.33× faster |
| around | 1,024 elements | 784.1 | 235.3 | 3.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,130.4 | 6,619.3 | 3.34× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 445.4 | 133.1 | 3.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,397.0 | 1,014.0 | 3.35× faster |
| 2D vector addition | indexed row, tuple as left operand | 443.4 | 132.3 | 3.35× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 448.3 | 133.4 | 3.36× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 448.1 | 133.2 | 3.36× faster |
| cumprod | 1,024 elements | 3,823.7 | 1,132.3 | 3.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,599.5 | 1,065.0 | 3.38× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 721.3 | 213.4 | 3.38× faster |
| round | 1,024 elements | 766.9 | 226.5 | 3.39× faster |
| 3D vector addition | indexed row, tuple as left operand | 458.8 | 135.5 | 3.39× faster |
| Output reuse: mean | 512 × 3, float64 | 5,130.6 | 1,513.8 | 3.39× faster |
| Array method: any | 1,024 elements | 756.7 | 223.2 | 3.39× faster |
| Arguments: ones like shape | 8 × 3, float64 | 792.4 | 233.7 | 3.39× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 443.2 | 130.5 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,447.5 | 1,014.0 | 3.40× faster |
| fliplr | 1,024 elements | 243.4 | 71.5 | 3.40× faster |
| distance | 1,024 elements | 1,500.4 | 439.6 | 3.41× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,494.5 | 437.2 | 3.42× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 460.9 | 134.4 | 3.43× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 462.4 | 134.7 | 3.43× faster |
| fliplr | 3 elements | 244.0 | 71.0 | 3.44× faster |
| trace | 1 × 3 | 652.2 | 189.7 | 3.44× faster |
| 2D vector addition | indexed row, tuple as right operand | 458.1 | 133.1 | 3.44× faster |
| Array method: sum | 3 elements | 317.7 | 92.2 | 3.45× faster |
| bool | scalar 1,024 | 217.1 | 62.9 | 3.45× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 462.3 | 133.9 | 3.45× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,901.2 | 549.0 | 3.46× faster |
| Arguments: searchsorted right | 8 elements | 670.5 | 193.0 | 3.47× faster |
| 3D vector addition | indexed row, tuple as right operand | 463.5 | 133.3 | 3.48× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 466.9 | 133.9 | 3.49× faster |
| zeros like: dtype=bool | 8 elements | 782.8 | 223.7 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,259.0 | 1,217.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,549.0 | 1,014.0 | 3.50× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,572.1 | 732.0 | 3.51× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,328.1 | 660.8 | 3.52× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 460.5 | 130.6 | 3.53× faster |
| vecdot | 3 elements | 353.5 | 99.9 | 3.54× faster |
| integer operator.matmul | 3 elements, int64 | 451.3 | 127.0 | 3.55× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,448.0 | 963.5 | 3.58× faster |
| Output reuse: radians | 512 × 3, float64 | 1,493.4 | 416.5 | 3.59× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,957.9 | 1,381.7 | 3.59× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,606.3 | 447.3 | 3.59× faster |
| frombuffer.offset | 3 elements | 355.5 | 98.9 | 3.59× faster |
| where | 3 elements | 420.9 | 117.0 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,650.0 | 1,014.0 | 3.60× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 358.5 | 99.3 | 3.61× faster |
| frombuffer.offset | 1,024 elements | 360.6 | 99.4 | 3.63× faster |
| broadcast arrays | 3 elements | 805.9 | 221.1 | 3.64× faster |
| ones like | 1,024 elements | 882.0 | 241.9 | 3.65× faster |
| moveaxis | 16 × 64 | 1,751.8 | 478.8 | 3.66× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,129.9 | 1,127.7 | 3.66× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,409.2 | 1,203.9 | 3.66× faster |
| linspace: retstep=True | 512 samples | 2,684.0 | 732.0 | 3.67× faster |
| 2D vector subtraction | existing row, tuple as left operand | 370.2 | 100.8 | 3.67× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,145.0 | 1,127.7 | 3.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,549.0 | 963.5 | 3.68× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,982.0 | 1,623.0 | 3.69× faster |
| linspace: dtype=bool | 512 samples | 3,151.6 | 854.0 | 3.69× faster |
| moveaxis | 1 × 3 | 1,766.0 | 478.3 | 3.69× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,399.1 | 1,188.7 | 3.70× faster |
| 2D vector addition | existing row, tuple as right operand | 370.8 | 100.1 | 3.70× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 371.5 | 99.7 | 3.73× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 373.8 | 100.2 | 3.73× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,142.9 | 304.8 | 3.75× faster |
| ix  | 3 elements | 1,477.5 | 393.9 | 3.75× faster |
| operator.matmul | 1,024 elements | 753.7 | 200.3 | 3.76× faster |
| inner | 1,024 elements | 757.7 | 200.8 | 3.77× faster |
| flatnonzero | 3 elements | 674.5 | 178.0 | 3.79× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 365.4 | 96.4 | 3.79× faster |
| meshgrid | two 32-element vectors | 6,774.3 | 1,786.3 | 3.79× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 383.2 | 101.0 | 3.79× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,470.4 | 650.6 | 3.80× faster |
| isposinf | 1,024 elements | 1,208.1 | 318.0 | 3.80× faster |
| integer true divide | 3 elements, int64 | 459.4 | 120.6 | 3.81× faster |
| 3D vector addition | existing row, tuple as left operand | 387.4 | 101.2 | 3.83× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 384.4 | 100.4 | 3.83× faster |
| ravel multi index | 3 elements | 540.1 | 141.0 | 3.83× faster |
| broadcast shapes | 3 elements | 764.3 | 199.3 | 3.83× faster |
| Output reuse: isneginf | 8 × 3, float64 | 782.3 | 203.2 | 3.85× faster |
| identity | 32 × 32 | 1,228.9 | 319.0 | 3.85× faster |
| dot | 1,024 elements | 684.3 | 177.5 | 3.86× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,843.2 | 2,031.9 | 3.86× faster |
| 3D vector addition | existing row, tuple as right operand | 386.8 | 100.1 | 3.86× faster |
| 3D vector subtraction | existing row, tuple as right operand | 388.1 | 100.3 | 3.87× faster |
| Output reuse: amax | 512 × 3, float64 | 7,365.7 | 1,899.8 | 3.88× faster |
| diff | 3 elements | 1,211.6 | 312.4 | 3.88× faster |
| integer divide | 3 elements, int64 | 465.3 | 119.9 | 3.88× faster |
| broadcast shapes | 1,024 elements | 760.2 | 195.8 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,549.0 | 913.0 | 3.89× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 521.2 | 133.3 | 3.91× faster |
| deg2rad | 1,024 elements | 1,023.9 | 261.1 | 3.92× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,484.8 | 883.9 | 3.94× faster |
| zeros like: dtype=int | 8 elements | 721.8 | 183.0 | 3.94× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 382.8 | 96.9 | 3.95× faster |
| 2D vector addition | existing row, tuple as left operand | 393.6 | 99.6 | 3.95× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,494.8 | 883.9 | 3.95× faster |
| Output reuse: ptp | 512 × 3, float64 | 14,065.8 | 3,555.9 | 3.96× faster |
| radians | 1,024 elements | 1,040.8 | 262.7 | 3.96× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,085.5 | 1,523.9 | 3.99× faster |
| Array method: all | 3 elements | 526.0 | 131.5 | 4.00× faster |
| hstack | 1,024 elements | 1,261.2 | 315.0 | 4.00× faster |
| squared length | 1,024 elements | 708.1 | 176.6 | 4.01× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,143.0 | 284.4 | 4.02× faster |
| rollaxis | 1 × 3 | 438.2 | 108.0 | 4.06× faster |
| Output reuse: var | 512 × 3, float64 | 12,348.9 | 3,037.7 | 4.07× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,028.2 | 498.2 | 4.07× faster |
| rollaxis | 16 × 64 | 440.2 | 108.0 | 4.08× faster |
| zeros like: dtype=bool | 512 elements | 793.0 | 193.2 | 4.10× faster |
| take | 3 elements | 571.1 | 139.0 | 4.11× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,511.1 | 610.0 | 4.12× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,300.4 | 315.0 | 4.13× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 25,131.6 | 6,084.6 | 4.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,941.0 | 710.0 | 4.14× faster |
| 3D vector subtraction | existing row, tuple as left operand | 416.8 | 100.6 | 4.14× faster |
| zeros like: dtype=float | 8 elements | 716.7 | 172.9 | 4.15× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,483.3 | 355.5 | 4.17× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,043.5 | 488.0 | 4.19× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 25,548.4 | 6,069.4 | 4.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,991.5 | 710.0 | 4.21× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,958.5 | 701.5 | 4.22× faster |
| Arguments: var correction | 512 × 3, float64 | 12,384.5 | 2,926.0 | 4.23× faster |
| integer operator.true divide | 3 elements, int64 | 497.5 | 117.4 | 4.24× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,536.9 | 2,956.4 | 4.24× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,420.0 | 2,920.9 | 4.25× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 431.1 | 101.2 | 4.26× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,937.0 | 2,332.0 | 4.26× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,938.0 | 2,332.0 | 4.26× faster |
| identity | 2 × 2 | 982.4 | 230.3 | 4.27× faster |
| linspace: endpoint=False | 512 samples | 2,511.1 | 579.5 | 4.33× faster |
| zeros like: dtype=int | 512 elements | 884.5 | 203.3 | 4.35× faster |
| cumsum | 1,024 elements | 3,789.1 | 869.8 | 4.36× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,483.3 | 340.3 | 4.36× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 22,757.6 | 5,215.4 | 4.36× faster |
| Output reuse: prod | 512 × 3, float64 | 3,748.9 | 853.4 | 4.39× faster |
| expand dims | 3 elements | 1,029.1 | 233.8 | 4.40× faster |
| expand dims | 1,024 elements | 1,029.6 | 233.3 | 4.41× faster |
| 2D vector subtraction | existing row, tuple as right operand | 444.7 | 99.9 | 4.45× faster |
| operator.matmul | 3 elements | 377.8 | 84.7 | 4.46× faster |
| Output reuse: amax | 8 × 3, float64 | 1,229.3 | 274.3 | 4.48× faster |
| Arguments: index memoryview | 512 × 3, float64 | 3,972.4 | 883.9 | 4.49× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,119.7 | 914.4 | 4.51× faster |
| rad2deg | 1,024 elements | 1,023.5 | 226.0 | 4.53× faster |
| Output reuse: logical and | 8 × 3, float64 | 899.2 | 198.2 | 4.54× faster |
| degrees | 1,024 elements | 1,029.3 | 226.2 | 4.55× faster |
| Output reuse: any | 8 × 3, float64 | 1,158.2 | 254.0 | 4.56× faster |
| Output reuse: logical xor | 8 × 3, float64 | 883.9 | 193.1 | 4.58× faster |
| Output reuse: all | 8 × 3, float64 | 1,168.4 | 254.0 | 4.60× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 935.3 | 203.3 | 4.60× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,570.4 | 558.7 | 4.60× faster |
| full like | 3 elements | 538.6 | 116.6 | 4.62× faster |
| zeros like: dtype=float | 512 elements | 894.7 | 193.2 | 4.63× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,554.5 | 335.2 | 4.64× faster |
| std | 1,024 elements | 5,104.2 | 1,098.5 | 4.65× faster |
| 3D vector dot product | pre-existing rows | 299.0 | 64.2 | 4.66× faster |
| argwhere | 1,024 elements | 2,980.7 | 638.1 | 4.67× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,544.2 | 330.2 | 4.68× faster |
| full | 3 elements | 422.5 | 90.3 | 4.68× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 24,323.3 | 5,195.0 | 4.68× faster |
| Output reuse: isposinf | 8 × 3, float64 | 955.0 | 203.2 | 4.70× faster |
| 2D vector cross product | pre-existing rows | 297.7 | 63.3 | 4.70× faster |
| broadcast to | 1,024 elements | 1,391.7 | 295.7 | 4.71× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,114.6 | 873.8 | 4.71× faster |
| array | 1,024 elements | 16,258.2 | 3,442.8 | 4.72× faster |
| inner | 3 elements | 379.4 | 80.1 | 4.74× faster |
| Output reuse: logical or | 8 × 3, float64 | 914.3 | 193.0 | 4.74× faster |
| dot | 3 elements | 308.0 | 64.9 | 4.75× faster |
| broadcast to | 3 elements | 1,411.0 | 297.2 | 4.75× faster |
| 2D vector dot product | pre-existing rows | 303.4 | 63.4 | 4.79× faster |
| array split | 1,024 elements | 3,865.7 | 801.3 | 4.82× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,127.7 | 233.7 | 4.83× faster |
| interp | 3 elements | 489.9 | 101.4 | 4.83× faster |
| interp.unordered | 3 elements | 492.5 | 101.9 | 4.83× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,856.8 | 589.6 | 4.85× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,676.3 | 345.4 | 4.85× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,381.7 | 284.5 | 4.86× faster |
| split | 1,024 elements | 4,237.4 | 867.3 | 4.89× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 23,693.0 | 4,834.2 | 4.90× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,084.1 | 833.1 | 4.90× faster |
| mean method: out | 512 × 4 × 3, float64 | 23,708.3 | 4,829.1 | 4.91× faster |
| array split | 3 elements | 3,326.0 | 675.6 | 4.92× faster |
| repeat | 3 elements | 553.3 | 112.1 | 4.94× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,265.5 | 457.1 | 4.96× faster |
| meshgrid | two 3-element vectors | 6,258.0 | 1,257.3 | 4.98× faster |
| unique: return index | 512 elements | 8,722.8 | 1,748.6 | 4.99× faster |
| Output reuse: sum | 8 × 3, float64 | 1,173.4 | 233.6 | 5.02× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,353.5 | 467.7 | 5.03× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 22,330.6 | 4,412.2 | 5.06× faster |
| sum method: out | 512 × 4 × 3, float64 | 22,290.0 | 4,402.1 | 5.06× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,373.8 | 467.7 | 5.08× faster |
| linalg.det | 32 × 32 | 5,425.6 | 1,066.4 | 5.09× faster |
| determinant | 32 × 32 | 5,403.9 | 1,061.0 | 5.09× faster |
| mean function: out | 512 × 4 × 3, float64 | 24,785.9 | 4,808.8 | 5.15× faster |
| split | 3 elements | 3,830.2 | 739.5 | 5.18× faster |
| vector norm: ord=1, axis=0 | 8 elements | 950.6 | 183.0 | 5.19× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,863.5 | 1,513.7 | 5.19× faster |
| sum function: out | 512 × 4 × 3, float64 | 22,915.2 | 4,376.7 | 5.24× faster |
| Array method: mean | 1,024 elements | 1,402.3 | 266.3 | 5.27× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 23,072.8 | 4,371.6 | 5.28× faster |
| Output reuse: prod | 8 × 3, float64 | 1,127.7 | 213.4 | 5.28× faster |
| cross | 1,024 × 3 | 14,386.6 | 2,719.4 | 5.29× faster |
| Output reuse: nansum | 512 × 3, float64 | 5,978.9 | 1,122.6 | 5.33× faster |
| Output reuse: amin | 512 × 3, float64 | 7,385.9 | 1,371.6 | 5.38× faster |
| Arguments: index memoryview | 8 × 3, float64 | 944.9 | 172.7 | 5.47× faster |
| Output reuse: amin | 8 × 3, float64 | 1,239.5 | 223.5 | 5.55× faster |
| squared length | 3 elements | 334.1 | 60.2 | 5.55× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,523.9 | 274.3 | 5.56× faster |
| 3D vector squared length | pre-existing rows | 336.8 | 60.4 | 5.58× faster |
| 2D vector squared length | pre-existing rows | 333.5 | 59.5 | 5.61× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,595.1 | 284.4 | 5.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,402.0 | 1,318.0 | 5.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,403.0 | 1,318.0 | 5.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,287.0 | 1,115.0 | 5.64× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,148.8 | 203.3 | 5.65× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,737.3 | 304.8 | 5.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,388.0 | 1,115.0 | 5.73× faster |
| Arguments: unique options | 512 elements | 14,355.4 | 2,489.0 | 5.77× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,410.5 | 1,799.5 | 5.79× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,691.5 | 2,013.0 | 5.81× faster |
| Array protocol: contains | 1,024 int64 elements | 1,023.5 | 176.2 | 5.81× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,890.6 | 1,525.0 | 5.83× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,883.8 | 2,546.7 | 5.84× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,171.3 | 4,808.8 | 5.86× faster |
| Array method: mean | 3 elements | 1,243.6 | 212.0 | 5.87× faster |
| ones | 3 elements | 480.1 | 81.8 | 5.87× faster |
| isclose | 1,024 elements | 8,862.8 | 1,507.3 | 5.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,808.0 | 1,318.0 | 5.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,808.0 | 1,318.0 | 5.92× faster |
| hstack | 3 elements | 851.6 | 143.7 | 5.93× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,692.5 | 1,116.0 | 6.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,692.0 | 1,115.5 | 6.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,084.0 | 1,014.0 | 6.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,084.0 | 1,014.0 | 6.00× faster |
| linspace: dtype=int64 | 8 samples | 2,877.1 | 477.9 | 6.02× faster |
| diagflat | 32 elements | 2,218.4 | 368.2 | 6.02× faster |
| unique: return index | 8 elements | 2,470.4 | 406.7 | 6.07× faster |
| nansum | 1,024 elements, finite/NaN | 3,744.4 | 614.7 | 6.09× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,615.4 | 264.1 | 6.12× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,128.5 | 183.0 | 6.17× faster |
| linspace: dtype=float64 | 8 samples | 2,511.1 | 406.6 | 6.18× faster |
| ravel multi index | 1,024 elements | 3,381.3 | 545.2 | 6.20× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,137.9 | 182.9 | 6.22× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,556.6 | 731.5 | 6.23× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,748.0 | 1,724.0 | 6.23× faster |
| sum | 1,024 elements | 982.1 | 156.3 | 6.28× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,850.0 | 1,724.0 | 6.29× faster |
| zeros like | 1,024 elements | 800.0 | 126.5 | 6.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,438.5 | 1,014.0 | 6.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,098.0 | 1,115.0 | 6.37× faster |
| argmax | 3 elements | 657.8 | 103.0 | 6.39× faster |
| around | 3 elements | 636.5 | 99.4 | 6.40× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,239.5 | 193.0 | 6.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,881.0 | 913.0 | 6.44× faster |
| linspace: retstep=True | 8 samples | 2,328.1 | 355.8 | 6.54× faster |
| argmin | 3 elements | 674.0 | 103.0 | 6.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,983.0 | 913.0 | 6.55× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,395.2 | 1,586.0 | 6.55× faster |
| linspace: dtype=bool | 8 samples | 2,734.8 | 416.8 | 6.56× faster |
| linspace | 1,024 elements | 2,716.2 | 413.7 | 6.57× faster |
| random.uniform | 3 elements | 927.6 | 141.0 | 6.58× faster |
| linspace: endpoint=False | 8 samples | 2,180.7 | 325.3 | 6.70× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,605.0 | 1,116.0 | 6.81× faster |
| searchsorted | 3 elements | 549.3 | 80.6 | 6.82× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,605.0 | 1,115.5 | 6.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,577.0 | 811.0 | 6.88× faster |
| round | 3 elements | 593.5 | 86.2 | 6.89× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,679.0 | 811.0 | 7.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,679.0 | 811.0 | 7.00× faster |
| argsort | 3 elements, non-monotonic | 788.1 | 112.1 | 7.03× faster |
| allclose | 1,024 elements | 9,978.6 | 1,416.0 | 7.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 7,148.5 | 1,014.0 | 7.05× faster |
| outer | 3 elements | 943.8 | 133.4 | 7.07× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,690.1 | 1,504.7 | 7.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,490.0 | 913.0 | 7.11× faster |
| fabs | 1,024 elements | 1,827.9 | 257.1 | 7.11× faster |
| Arguments: interp period | 8 elements | 5,100.1 | 716.3 | 7.12× faster |
| ones like | 3 elements | 700.9 | 98.4 | 7.12× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,692.3 | 375.9 | 7.16× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,830.5 | 811.0 | 7.19× faster |
| zeros like | 3 elements | 685.7 | 95.2 | 7.20× faster |
| tile | 1,024 elements | 1,929.8 | 267.8 | 7.21× faster |
| isneginf | 3 elements | 742.0 | 100.9 | 7.35× faster |
| diagflat | 3 elements | 1,995.7 | 270.8 | 7.37× faster |
| prod | 3 elements | 810.5 | 106.0 | 7.65× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,635.7 | 213.4 | 7.66× faster |
| any | 3 elements | 1,036.2 | 134.9 | 7.68× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,286.0 | 811.0 | 7.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,620.4 | 208.2 | 7.78× faster |
| cumsum | 3 elements | 874.4 | 111.6 | 7.84× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,388.0 | 811.0 | 7.88× faster |
| squared distance | 3 elements | 536.5 | 66.2 | 8.10× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,484.3 | 183.0 | 8.11× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,043.4 | 249.1 | 8.20× faster |
| cumprod | 3 elements | 826.3 | 100.2 | 8.25× faster |
| amax | 3 elements | 791.3 | 95.9 | 8.25× faster |
| amin | 3 elements | 799.9 | 96.7 | 8.27× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,063.8 | 249.1 | 8.29× faster |
| 3D vector squared distance | pre-existing rows | 530.1 | 63.6 | 8.33× faster |
| 2D vector squared distance | pre-existing rows | 530.4 | 63.5 | 8.35× faster |
| interp.unordered | 1,024 elements | 39,519.8 | 4,706.5 | 8.40× faster |
| ptp | 3 elements | 1,212.1 | 144.0 | 8.42× faster |
| sum | 3 elements | 816.1 | 96.1 | 8.49× faster |
| mean | 1,024 elements | 1,601.6 | 184.6 | 8.68× faster |
| any | 1,024 elements | 1,199.5 | 136.4 | 8.79× faster |
| clip | 3 elements | 1,150.0 | 130.7 | 8.80× faster |
| Output reuse: mean | 8 × 3, float64 | 2,072.5 | 233.7 | 8.87× faster |
| Output reuse: any | 512 × 3, float64 | 4,246.7 | 477.5 | 8.89× faster |
| indices | 2 × 2 | 1,454.6 | 163.3 | 8.91× faster |
| isposinf | 3 elements | 915.4 | 99.4 | 9.21× faster |
| linalg.norm | 3 elements | 652.8 | 70.4 | 9.27× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,804.6 | 193.1 | 9.35× faster |
| 3D vector length (norm) | pre-existing rows | 644.0 | 68.5 | 9.40× faster |
| 2D vector length (norm) | pre-existing rows | 647.5 | 68.5 | 9.45× faster |
| distance | 3 elements | 903.8 | 95.0 | 9.51× faster |
| roll | 1,024 elements | 3,902.7 | 408.3 | 9.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,436.8 | 777.8 | 9.56× faster |
| Output reuse: all | 512 × 3, float64 | 4,388.9 | 447.0 | 9.82× faster |
| 2D vector distance | pre-existing rows | 899.2 | 91.5 | 9.83× faster |
| Output reuse: std | 8 × 3, float64 | 4,795.3 | 487.7 | 9.83× faster |
| Output reuse: var | 8 × 3, float64 | 4,551.5 | 462.3 | 9.85× faster |
| 3D vector distance | pre-existing rows | 902.6 | 91.6 | 9.85× faster |
| all | 3 elements | 989.7 | 100.3 | 9.87× faster |
| interp.periodic | 3 elements | 4,960.6 | 499.1 | 9.94× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 17,011.0 | 1,636.6 | 10.39× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,397.6 | 223.5 | 10.73× faster |
| mean | 3 elements | 1,444.4 | 128.3 | 11.26× faster |
| determinant | 3 × 3 | 1,277.7 | 113.4 | 11.27× faster |
| linalg.det | 3 × 3 | 1,291.3 | 113.3 | 11.40× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,396.9 | 1,413.5 | 11.60× faster |
| unique: return counts | 8 elements | 4,386.9 | 376.2 | 11.66× faster |
| nansum | 3 elements, finite/NaN | 2,073.8 | 177.0 | 11.72× faster |
| normalize | 3 elements | 998.5 | 83.1 | 12.02× faster |
| Arguments: unique equal nan | 8 elements | 4,348.3 | 355.6 | 12.23× faster |
| linspace | 3 elements | 2,099.8 | 170.8 | 12.29× faster |
| unique: axis=0, return counts | 512 × 2 | 120,066.1 | 9,556.5 | 12.56× faster |
| 3D vector normalization | pre-existing rows | 1,016.9 | 80.3 | 12.66× faster |
| 2D vector normalization | pre-existing rows | 1,023.6 | 78.8 | 12.99× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,892.9 | 528.6 | 13.04× faster |
| argwhere | 3 elements | 1,315.9 | 100.4 | 13.11× faster |
| random.randint | 3 elements | 2,347.2 | 176.5 | 13.30× faster |
| unique: axis=0, return index | 512 × 2 | 125,495.1 | 9,210.9 | 13.62× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,693.7 | 340.3 | 13.79× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,731.6 | 559.1 | 13.83× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 137,171.2 | 9,830.9 | 13.95× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,942.6 | 350.5 | 14.10× faster |
| Arguments: var correction | 8 × 3, float64 | 4,683.5 | 325.1 | 14.41× faster |
| nanmax | 3 elements, finite/NaN | 1,429.2 | 98.9 | 14.45× faster |
| Arguments: unique options | 8 elements | 7,680.6 | 528.3 | 14.54× faster |
| tile | 3 elements | 1,688.9 | 114.1 | 14.80× faster |
| Arguments: std correction | 8 × 3, float64 | 4,896.9 | 330.2 | 14.83× faster |
| roll | 3 elements | 3,690.7 | 247.5 | 14.91× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,896.9 | 325.1 | 15.06× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,617.5 | 304.8 | 15.15× faster |
| nanmin | 3 elements, finite/NaN | 1,446.5 | 92.8 | 15.59× faster |
| Array protocol: contains | 3 int64 elements | 879.0 | 56.3 | 15.61× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 175,160.3 | 9,971.5 | 17.57× faster |
| unique | 3 elements | 4,470.5 | 188.5 | 23.72× faster |
| std | 3 elements | 4,449.4 | 177.0 | 25.14× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,915.6 | 609.6 | 27.75× faster |
| unique: axis=0, return index | 8 × 2 | 13,973.9 | 477.8 | 29.25× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,163.9 | 620.2 | 30.90× faster |
| unique: axis=0, return counts | 8 × 2 | 15,671.6 | 488.0 | 32.11× faster |
| isclose | 3 elements | 7,328.6 | 210.0 | 34.90× faster |
| allclose | 3 elements | 8,257.8 | 123.8 | 66.70× faster |
| 3D vector cross product | pre-existing rows | 9,420.2 | 84.1 | 112.01× faster |
| cross | 3 elements | 9,566.7 | 85.3 | 112.15× faster |
| Array protocol: repr | 3 int64 elements | 11,276.1 | 92.3 | 122.17× faster |
| coplanar | 4 points | 11,689.3 | 45.6 | 256.34× faster |
| coplanar | 1,024 points | 590,380.9 | 844.9 | 698.76× faster |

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
