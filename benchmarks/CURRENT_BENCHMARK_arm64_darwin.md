# nvarray full benchmark (arm64, darwin)

**2026-12-16 00:53 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.75× faster** · Average nvarray vs NumPy: **4.46× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.2 | 329.2 | 1.08× slower |
| exp **NumPy wins** | 1,024 elements | 2,701.5 | 2,814.2 | 1.04× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,395.5 | 7,520.5 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,968.8 | 4,035.4 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 59.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.7 | 59.2 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 1,024 elements | 59.0 | 58.8 | 1.00× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 8,375.0 | 1.01× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,667.0 | 7,625.0 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.7 | 9,954.2 | 1.01× faster |
| asarray | 3 elements | 59.4 | 59.0 | 1.01× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 8,146.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,091.7 | 11,866.7 | 1.02× faster |
| Array protocol: reversed | 3 int64 elements | 201.6 | 196.4 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 7,292.0 | 1.03× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,291.6 | 3,179.2 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,834.0 | 9,458.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,584.0 | 9,209.0 | 1.04× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,462.5 | 3,316.6 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 218.6 | 207.7 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,770.5 | 7,375.0 | 1.05× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,850.0 | 7,254.2 | 1.08× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 416.7 | 383.3 | 1.09× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 891.7 | 1.09× faster |
| Array method: tolist | 3 elements | 110.3 | 101.1 | 1.09× faster |
| Output reuse: minimum | 512 × 3, float64 | 975.0 | 891.7 | 1.09× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 416.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 11,890.8 | 10,717.1 | 1.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,084.0 | 1,875.0 | 1.11× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.5 | 7,833.0 | 1.11× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,625.0 | 7,750.0 | 1.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 2,125.0 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 9,459.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,732.9 | 46,759.6 | 1.13× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 3,354.5 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,153.3 | 58,308.8 | 1.13× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 19,458.0 | 1.13× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,291.5 | 19,541.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,697.7 | 51,436.7 | 1.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 958.0 | 833.0 | 1.15× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,662.5 | 9,227.1 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 2,125.0 | 1.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 7,916.5 | 1.16× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 395.5 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 2,083.5 | 1.16× faster |
| Output reuse: cos | 512 × 3, float64 | 3,770.8 | 3,250.0 | 1.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,145.5 | 7,875.0 | 1.16× faster |
| divmod | 1,024 elements | 5,251.1 | 4,519.2 | 1.16× faster |
| hypot | 1,024 elements | 2,276.4 | 1,957.5 | 1.16× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,512.5 | 1,300.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,911.5 | 38,590.0 | 1.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,604.5 | 8,250.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,251.9 | 1,072.6 | 1.17× faster |
| Array method: transpose | 3 elements | 150.0 | 127.7 | 1.17× faster |
| arcsinh | 1,024 elements | 7,262.9 | 6,176.0 | 1.18× faster |
| vecdot | 1,024 elements | 600.8 | 510.2 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,275.0 | 5,323.0 | 1.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 2,083.5 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.3 | 7,329.1 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,375.0 | 2,845.8 | 1.19× faster |
| floor divide | 1,024 elements | 5,158.5 | 4,343.8 | 1.19× faster |
| Array method: transpose | 1,024 elements | 150.6 | 126.7 | 1.19× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 417.0 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 1,875.0 | 1.20× faster |
| Output reuse: sin | 512 × 3, float64 | 3,779.2 | 3,141.7 | 1.20× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.7 | 262.5 | 1.21× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,459.0 | 7,833.0 | 1.21× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 7,500.0 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,754.1 | 5,550.0 | 1.22× faster |
| Output reuse: stack | 512 × 3, float64 | 6,150.0 | 5,033.3 | 1.22× faster |
| Output reuse: log | 8 × 3, float64 | 320.9 | 262.5 | 1.22× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 750.0 | 1.22× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 254.1 | 1.23× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 7,604.5 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,312.5 | 1,875.0 | 1.23× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 337.5 | 1.23× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 337.5 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,395.5 | 7,584.0 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,720.0 | 1,387.5 | 1.24× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 7,750.0 | 1.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.5 | 1,375.0 | 1.24× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 833.0 | 1.25× faster |
| Output reuse: log10 | 8 × 3, float64 | 329.2 | 262.5 | 1.25× faster |
| Array method: ravel | 3 elements | 97.2 | 77.5 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.2 | 77.5 | 1.25× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 258.3 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 760.4 | 604.2 | 1.26× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 8,042.0 | 1.26× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.5 | 8,187.5 | 1.26× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,916.0 | 7,854.5 | 1.26× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,352.0 | 1,070.8 | 1.26× faster |
| fromiter | 1,024 elements | 11,804.2 | 9,313.1 | 1.27× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 245.9 | 1.27× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.4 | 3,704.2 | 1.27× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 245.8 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 458.0 | 1.28× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 458.0 | 1.28× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 270.8 | 1.28× faster |
| Arguments: fromiter count | 512 Python integers | 6,104.1 | 4,779.1 | 1.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,334.0 | 1.28× faster |
| Output reuse: arctan | 8 × 3, float64 | 341.7 | 266.6 | 1.28× faster |
| remainder | 1,024 elements | 5,196.1 | 4,047.2 | 1.28× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 262.5 | 1.29× faster |
| arctan2 | 1,024 elements | 6,844.5 | 5,321.4 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.4 | 132.1 | 1.29× faster |
| Output reuse: square | 512 × 3, float64 | 441.7 | 341.6 | 1.29× faster |
| mod | 1,024 elements | 5,231.9 | 4,034.6 | 1.30× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 7,229.5 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 132.1 | 101.5 | 1.30× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.5 | 416.0 | 1.30× faster |
| log | 1,024 elements | 3,187.1 | 2,446.5 | 1.30× faster |
| concatenate | 3 elements | 385.8 | 296.0 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 114.5 | 87.5 | 1.31× faster |
| Array method: reshape | 1,024 elements | 143.5 | 109.6 | 1.31× faster |
| cos | 1,024 elements | 2,851.4 | 2,165.7 | 1.32× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 3,595.8 | 1.32× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 245.8 | 1.32× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.9 | 204.2 | 1.33× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 4,145.5 | 1.33× faster |
| sin | 1,024 elements | 2,784.0 | 2,096.4 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,500.0 | 11,620.8 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,485.4 | 11,604.2 | 1.33× faster |
| zeros | 1,024 elements | 240.1 | 179.3 | 1.34× faster |
| squeeze | 1 × 3 | 193.1 | 144.0 | 1.34× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.9 | 291.7 | 1.36× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,750.0 | 7,916.5 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,806.2 | 11,631.3 | 1.36× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 254.2 | 1.36× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,179.2 | 866.7 | 1.36× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,270.5 | 9,000.0 | 1.36× faster |
| log2 | 1,024 elements | 3,303.5 | 2,421.9 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.0 | 1,075.7 | 1.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,729.5 | 1.37× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,291.5 | 3,125.0 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,145.5 | 834.0 | 1.37× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 804.2 | 585.4 | 1.37× faster |
| concatenate | 1,024 elements | 682.7 | 495.6 | 1.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 804.2 | 583.3 | 1.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 1,750.0 | 1.38× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 183.4 | 1.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,709.0 | 1.39× faster |
| float64 | scalar 3 | 84.8 | 61.0 | 1.39× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 2,125.0 | 1.39× faster |
| float64 | scalar 1,024 | 85.2 | 61.2 | 1.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.0 | 8,479.5 | 1.40× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 3,243.7 | 1.40× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,709.0 | 9,083.0 | 1.40× faster |
| left shift | 1,024 elements | 462.4 | 329.3 | 1.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 3,702.1 | 1.40× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 645.5 | 458.5 | 1.41× faster |
| right shift | 1,024 elements | 491.2 | 348.7 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,979.0 | 7,792.0 | 1.41× faster |
| log10 | 1,024 elements | 3,518.5 | 2,492.7 | 1.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 2,125.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,125.0 | 1.41× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 2,125.0 | 1.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 8,584.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.5 | 1,709.0 | 1.41× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.5 | 6,333.0 | 1.41× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,895.5 | 2,042.0 | 1.42× faster |
| Output reuse: logical not | 512 × 3, float64 | 800.0 | 562.5 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 6,292.0 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,959.0 | 6,292.0 | 1.42× faster |
| integer maximum | 1,024 elements, int64 | 508.4 | 356.5 | 1.43× faster |
| nvarray | 1,024 elements | 239.5 | 167.9 | 1.43× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.2 | 3,295.8 | 1.43× faster |
| integer minimum | 1,024 elements, int64 | 509.0 | 356.6 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,917.0 | 2,042.0 | 1.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,292.0 | 1.43× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 7,250.0 | 1.43× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.6 | 308.3 | 1.43× faster |
| Output reuse: ceil | 512 × 3, float64 | 439.6 | 306.2 | 1.44× faster |
| Output reuse: round | 512 × 3, float64 | 804.2 | 558.4 | 1.44× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.3 | 179.2 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 3,292.0 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,033.6 | 1,408.0 | 1.44× faster |
| divide | 1,024 elements | 482.8 | 332.7 | 1.45× faster |
| Output reuse: floor | 512 × 3, float64 | 441.7 | 304.2 | 1.45× faster |
| true divide | 1,024 elements | 483.4 | 332.8 | 1.45× faster |
| Output reuse: divmod | 8 × 3, float64 | 825.0 | 566.7 | 1.46× faster |
| expm1 | 1,024 elements | 3,234.2 | 2,220.0 | 1.46× faster |
| operator.right shift | 1,024 elements | 504.7 | 346.0 | 1.46× faster |
| integer floor divide | 1,024 elements, int64 | 1,579.3 | 1,079.9 | 1.46× faster |
| sinh | 1,024 elements | 3,432.7 | 2,345.0 | 1.46× faster |
| operator.left shift | 1,024 elements | 479.6 | 325.7 | 1.47× faster |
| frombuffer.writable | 3 elements | 139.2 | 94.2 | 1.48× faster |
| frombuffer.writable | 1,024 elements | 138.8 | 93.7 | 1.48× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,375.0 | 8,979.5 | 1.49× faster |
| in-place mod | 1,024 elements | 1,958.5 | 1,312.5 | 1.49× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 9,083.5 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,611.9 | 1,075.3 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 166.5 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 166.5 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 416.0 | 1.50× faster |
| logical xor | 1,024 elements | 971.5 | 646.2 | 1.50× faster |
| Array method: reshape | 3 elements | 143.5 | 95.4 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 250.0 | 166.0 | 1.51× faster |
| atleast 1d | 1,024 elements | 159.4 | 105.8 | 1.51× faster |
| sqrt | 1,024 elements | 595.6 | 394.9 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,739.6 | 2,479.1 | 1.51× faster |
| flip | 3 elements | 268.5 | 177.7 | 1.51× faster |
| atleast 1d | 3 elements | 160.0 | 105.8 | 1.51× faster |
| flip | 1,024 elements | 267.3 | 176.5 | 1.51× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 283.3 | 1.52× faster |
| sin out | 512 elements | 1,783.3 | 1,170.8 | 1.52× faster |
| Arguments: transpose axes | 512 × 3, float64 | 325.0 | 212.5 | 1.53× faster |
| sqrt out | 512 elements | 425.0 | 277.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,458.0 | 2,250.0 | 1.54× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 675.0 | 1.54× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 834.0 | 541.0 | 1.54× faster |
| repeat | 1,024 elements | 1,243.1 | 805.4 | 1.54× faster |
| prod | 1,024 elements | 2,109.0 | 1,366.2 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,479.5 | 2,250.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 1,750.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 175.0 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| maximum | 1,024 elements | 496.4 | 320.3 | 1.55× faster |
| Arguments: fromiter count | 8 Python integers | 433.4 | 279.2 | 1.55× faster |
| Output reuse: rint | 512 × 3, float64 | 433.4 | 279.1 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.0 | 6,292.0 | 1.56× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,220.8 | 3,993.7 | 1.56× faster |
| Output reuse: negative | 512 × 3, float64 | 448.0 | 287.5 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,729.5 | 1,750.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 2,083.0 | 1.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.0 | 6,270.5 | 1.56× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,850.0 | 3,745.8 | 1.56× faster |
| iterable | 3 elements | 92.9 | 59.4 | 1.56× faster |
| iterable | 1,024 elements | 92.9 | 59.4 | 1.56× faster |
| empty | 1,024 elements | 141.8 | 90.6 | 1.57× faster |
| arccos | 1,024 elements | 4,176.1 | 2,659.5 | 1.57× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.2 | 3,487.5 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,750.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,750.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,084.0 | 1,959.0 | 1.57× faster |
| minimum | 1,024 elements | 497.1 | 315.5 | 1.58× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 237.5 | 1.58× faster |
| arctan | 1,024 elements | 3,910.2 | 2,471.9 | 1.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 2,042.0 | 1.59× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 417.0 | 1.60× faster |
| Output reuse: abs | 512 × 3, float64 | 460.4 | 287.5 | 1.60× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 910.4 | 566.7 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,083.0 | 1,292.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.5 | 1,834.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,833.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,959.0 | 1,833.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,104.5 | 1,917.0 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 1,883.4 | 1,162.3 | 1.62× faster |
| var | 1,024 elements | 5,041.7 | 3,103.3 | 1.62× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 500.0 | 1.62× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,459.0 | 3,354.5 | 1.63× faster |
| Output reuse: trunc | 8 × 3, float64 | 258.3 | 158.3 | 1.63× faster |
| isinf | 1,024 elements | 381.5 | 233.7 | 1.63× faster |
| nvarray | 3 elements | 123.0 | 75.3 | 1.63× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 459.0 | 1.63× faster |
| isnan | 1,024 elements | 381.7 | 233.3 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,833.0 | 1.64× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 458.0 | 1.64× faster |
| empty | 3 elements | 117.1 | 71.3 | 1.64× faster |
| add | 1,024 elements | 455.6 | 276.7 | 1.65× faster |
| tan | 1,024 elements | 3,564.2 | 2,164.5 | 1.65× faster |
| multiply | 1,024 elements | 455.7 | 276.3 | 1.65× faster |
| pow | 3 elements | 273.7 | 165.9 | 1.65× faster |
| power | 3 elements | 273.7 | 165.9 | 1.65× faster |
| array | 3 elements | 222.5 | 134.8 | 1.65× faster |
| Output reuse: power | 8 × 3, float64 | 585.4 | 354.2 | 1.65× faster |
| integer remainder | 1,024 elements, int64 | 1,813.5 | 1,090.4 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 500.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.5 | 500.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 834.0 | 500.0 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 834.0 | 500.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 250.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 250.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 250.0 | 1.67× faster |
| integer mod | 1,024 elements, int64 | 1,819.5 | 1,090.8 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,500.0 | 6,291.5 | 1.67× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,120.9 | 1,270.8 | 1.67× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.3 | 3,987.5 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 406.3 | 1.67× faster |
| var | 3 elements | 4,305.0 | 2,573.5 | 1.67× faster |
| zeros | 3 elements | 123.5 | 73.8 | 1.67× faster |
| Array method: flatten | 1,024 elements | 339.4 | 202.8 | 1.67× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 645.8 | 383.3 | 1.68× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,162.5 | 1,283.3 | 1.69× faster |
| square | 3 elements | 231.3 | 137.1 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 1,750.0 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,750.0 | 1.69× faster |
| square | 1,024 elements | 401.0 | 237.1 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,584.0 | 2,708.0 | 1.69× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 383.3 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 417.0 | 1.70× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 417.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 1,791.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.5 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| Array method: copy | 1,024 elements | 338.4 | 198.8 | 1.70× faster |
| sin out | 8 elements | 262.5 | 154.2 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 416.0 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,334.0 | 5,479.5 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 416.0 | 1.70× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 654.2 | 383.3 | 1.71× faster |
| frombuffer | 1,024 elements | 158.3 | 92.7 | 1.71× faster |
| log1p | 1,024 elements | 4,498.1 | 2,628.7 | 1.71× faster |
| subtract | 1,024 elements | 471.8 | 275.6 | 1.71× faster |
| ndim | 1,024 elements | 120.2 | 70.2 | 1.71× faster |
| frombuffer | 3 elements | 158.5 | 92.5 | 1.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.5 | 7,708.0 | 1.71× faster |
| ndim | 3 elements | 120.2 | 70.0 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,375.0 | 5,458.5 | 1.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 7,833.0 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,750.0 | 5,667.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,521.0 | 2,625.0 | 1.72× faster |
| Arguments: empty like shape | 8 × 3, float64 | 273.0 | 158.3 | 1.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,750.0 | 5,645.5 | 1.73× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 716.7 | 414.5 | 1.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,958.0 | 6,312.5 | 1.74× faster |
| round.decimals | 1,024 elements | 1,929.6 | 1,109.8 | 1.74× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 834.0 | 479.5 | 1.74× faster |
| around.decimals | 1,024 elements | 1,931.7 | 1,108.3 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.5 | 167.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 166.5 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,520.5 | 2,583.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,521.0 | 2,583.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 166.0 | 1.76× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,836.6 | 1,042.0 | 1.76× faster |
| trunc | 1,024 elements | 410.4 | 232.7 | 1.76× faster |
| fromiter | 3 elements | 349.6 | 198.1 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 441.7 | 250.0 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,054.5 | 1,728.6 | 1.77× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 375.0 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,975.0 | 5,612.5 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 395.5 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 1,792.0 | 1.79× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,681.3 | 17,133.3 | 1.79× faster |
| linalg.norm | 1,024 elements | 809.8 | 451.9 | 1.79× faster |
| Output reuse: left shift | 512 × 3, int64 | 650.0 | 362.5 | 1.79× faster |
| Output reuse: abs | 8 × 3, float64 | 254.2 | 141.7 | 1.79× faster |
| Output reuse: negative | 8 × 3, float64 | 254.2 | 141.7 | 1.79× faster |
| trunc | 3 elements | 239.2 | 133.3 | 1.79× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 329.2 | 183.4 | 1.79× faster |
| Arguments: take clip | 8 × 3, float64 | 733.3 | 408.4 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 693.8 | 1.80× faster |
| Output reuse: right shift | 512 × 3, int64 | 645.8 | 358.3 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 416.0 | 1.80× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 416.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| logical not | 1,024 elements | 634.5 | 351.7 | 1.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.7 | 300.0 | 1.81× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 459.0 | 1.81× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 834.0 | 459.0 | 1.82× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 834.0 | 459.0 | 1.82× faster |
| isfinite | 1,024 elements | 370.2 | 203.1 | 1.82× faster |
| Output reuse: positive | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 479.5 | 1.82× faster |
| Array method: copy | 3 elements | 169.4 | 92.8 | 1.83× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 287.5 | 1.83× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,258.3 | 17,095.8 | 1.83× faster |
| where(condition): 1d | 8 elements | 266.7 | 145.8 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 1,750.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 375.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| Array method: flatten | 3 elements | 176.2 | 96.0 | 1.84× faster |
| sqrt out | 8 elements | 245.8 | 133.3 | 1.84× faster |
| Arguments: bincount weights | 8 elements | 345.8 | 187.5 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,458.0 | 5,667.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,541.5 | 1,917.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,541.5 | 2,458.0 | 1.85× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.1 | 137.5 | 1.85× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 141.7 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,500.0 | 5,666.5 | 1.85× faster |
| fmax | 1,024 elements | 497.3 | 268.3 | 1.85× faster |
| fmin | 1,024 elements | 497.9 | 268.3 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,167.0 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,104.5 | 5,437.5 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 2,416.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,208.0 | 1.86× faster |
| arange | 1,024 elements | 425.5 | 228.4 | 1.86× faster |
| floor | 1,024 elements | 400.5 | 214.6 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 816.7 | 437.5 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 816.7 | 437.5 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 439.5 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 133.3 | 1.88× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 133.3 | 1.88× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,458.5 | 2,375.0 | 1.88× faster |
| mod | 3 elements | 268.7 | 143.1 | 1.88× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,543.8 | 820.8 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,354.5 | 5,500.0 | 1.88× faster |
| rint | 1,024 elements | 395.6 | 209.8 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,541.5 | 1,875.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| remainder | 3 elements | 270.4 | 142.7 | 1.89× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 300.0 | 158.3 | 1.90× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 158.3 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,166.5 | 1,667.0 | 1.90× faster |
| ceil | 1,024 elements | 403.9 | 212.5 | 1.90× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 395.5 | 208.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,520.5 | 2,375.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 416.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 1,312.5 | 1.90× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 468.7 | 245.8 | 1.91× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 458.5 | 1.91× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 275.0 | 1.91× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.8 | 245.8 | 1.92× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.9 | 245.8 | 1.92× faster |
| integer add | 1,024 elements, int64 | 449.2 | 234.3 | 1.92× faster |
| diagonal | 1 × 3 | 402.5 | 209.8 | 1.92× faster |
| subtract | 3 elements | 256.4 | 133.3 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,166.0 | 1,645.5 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,209.0 | 1,667.0 | 1.93× faster |
| diagonal | 32 × 32 | 403.1 | 209.4 | 1.93× faster |
| fmin.different | 1,024 elements | 473.8 | 246.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,125.0 | 1.93× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 2,333.0 | 1.93× faster |
| integer subtract | 1,024 elements, int64 | 447.3 | 231.7 | 1.93× faster |
| Output reuse: subtract | 512 × 3, float64 | 595.8 | 308.4 | 1.93× faster |
| add | 3 elements | 258.8 | 133.9 | 1.93× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.2 | 312.5 | 1.93× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 133.4 | 1.94× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 133.3 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 133.3 | 1.94× faster |
| multiply | 3 elements | 257.8 | 133.0 | 1.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 843.6 | 434.1 | 1.94× faster |
| negative | 1,024 elements | 403.8 | 207.7 | 1.94× faster |
| Output reuse: take | 8 × 3, float64 | 1,029.1 | 529.2 | 1.94× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 375.0 | 1.95× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 308.4 | 1.95× faster |
| Arguments: take wrap | 8 × 3, float64 | 745.9 | 383.3 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,625.0 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,625.0 | 1.95× faster |
| atleast 2d | 3 elements | 303.5 | 155.4 | 1.95× faster |
| atleast 2d | 1,024 elements | 303.7 | 155.2 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,041.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,209.0 | 1,125.0 | 1.96× faster |
| bitwise xor | 1,024 elements | 450.5 | 229.2 | 1.97× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,670.9 | 17,129.2 | 1.97× faster |
| bitwise or | 1,024 elements | 450.9 | 229.2 | 1.97× faster |
| size | 3 elements | 144.6 | 73.5 | 1.97× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 129.2 | 1.97× faster |
| bitwise and | 1,024 elements | 451.4 | 229.4 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,583.0 | 1.97× faster |
| normalize | 1,024 elements | 1,466.4 | 742.6 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 1,667.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,459.0 | 1,750.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,770.5 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,084.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,083.5 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| empty like | 3 elements | 182.7 | 92.1 | 1.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,941.7 | 17,100.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,479.5 | 1,750.0 | 1.99× faster |
| absolute | 1,024 elements | 407.6 | 204.9 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,770.5 | 5,917.0 | 1.99× faster |
| bincount | 3 elements | 233.7 | 117.3 | 1.99× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 334.0 | 1.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 334.0 | 2.00× faster |
| size | 1,024 elements | 147.3 | 73.8 | 2.00× faster |
| abs | 1,024 elements | 406.3 | 203.5 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.5 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 354.5 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 258.3 | 129.2 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.5 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| interp.periodic | 1,024 elements | 21,636.2 | 10,816.9 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.5 | 1,583.0 | 2.00× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.7 | 283.3 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 833.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| arcsin | 1,024 elements | 4,512.7 | 2,251.9 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| fabs | 3 elements | 231.0 | 114.8 | 2.01× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.5 | 1,500.0 | 2.01× faster |
| degrees | 3 elements | 227.7 | 113.0 | 2.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,625.0 | 2,292.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,187.5 | 1,083.0 | 2.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,758.3 | 3,345.8 | 2.02× faster |
| copysign | 3 elements | 255.6 | 126.5 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,959.0 | 1,958.5 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,750.0 | 2.02× faster |
| integer less equal | 1,024 elements, int64 | 429.9 | 212.2 | 2.03× faster |
| operator.divmod | 1,024 elements | 2,242.5 | 1,106.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,500.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 1,458.5 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,458.5 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,450.0 | 2,191.7 | 2.03× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.9 | 133.4 | 2.03× faster |
| fmin | 3 elements | 264.0 | 130.0 | 2.03× faster |
| signbit | 1,024 elements | 350.0 | 172.3 | 2.03× faster |
| integer negative | 1,024 elements, int64 | 407.6 | 200.5 | 2.03× faster |
| integer divmod | 1,024 elements, int64 | 2,228.5 | 1,095.9 | 2.03× faster |
| integer equal | 1,024 elements, int64 | 430.0 | 211.4 | 2.03× faster |
| integer multiply | 1,024 elements, int64 | 724.2 | 356.0 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,209.0 | 1,084.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.0 | 1,083.0 | 2.04× faster |
| integer less | 1,024 elements, int64 | 431.2 | 211.3 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,395.5 | 5,583.0 | 2.04× faster |
| integer operator.add | 1,024 elements, int64 | 465.4 | 228.0 | 2.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 464.6 | 227.6 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 1,000.0 | 2.04× faster |
| rad2deg | 3 elements | 229.1 | 112.2 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 1,958.5 | 2.04× faster |
| integer operator.subtract | 1,024 elements, int64 | 462.3 | 226.2 | 2.04× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,235.5 | 1,091.7 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,791.5 | 5,750.0 | 2.05× faster |
| arange | 3 elements | 255.3 | 124.4 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,375.0 | 5,541.5 | 2.05× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 316.7 | 154.2 | 2.05× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 375.0 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,591.9 | 774.6 | 2.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,625.0 | 2,250.0 | 2.06× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 466.9 | 227.0 | 2.06× faster |
| integer greater | 1,024 elements, int64 | 434.7 | 211.3 | 2.06× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 354.5 | 2.06× faster |
| arcsinh | 3 elements | 254.6 | 123.7 | 2.06× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 334.0 | 2.06× faster |
| integer abs | 1,024 elements, int64 | 411.0 | 199.6 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,667.0 | 5,666.0 | 2.06× faster |
| integer greater equal | 1,024 elements, int64 | 435.1 | 211.3 | 2.06× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 279.2 | 2.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,595.4 | 774.2 | 2.06× faster |
| operator.xor | 1,024 elements | 467.8 | 227.0 | 2.06× faster |
| deg2rad | 3 elements | 227.9 | 110.5 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,062.5 | 1,000.0 | 2.06× faster |
| fmax | 3 elements | 265.2 | 128.5 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 1,167.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 587.5 | 283.3 | 2.07× faster |
| copy | 1,024 elements | 451.7 | 217.7 | 2.07× faster |
| 3D vector subtraction | pre-existing rows | 271.8 | 130.9 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| power | 1,024 elements | 7,677.3 | 3,694.0 | 2.08× faster |
| pow | 1,024 elements | 7,678.3 | 3,693.3 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| integer not equal | 1,024 elements, int64 | 441.4 | 211.7 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 959.0 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 2,803.2 | 1,342.1 | 2.09× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,750.0 | 5,625.0 | 2.09× faster |
| integer positive | 1,024 elements, int64 | 406.1 | 194.4 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.0 | 458.5 | 2.09× faster |
| logical xor | 3 elements | 259.0 | 123.8 | 2.09× faster |
| radians | 3 elements | 228.6 | 109.1 | 2.10× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,793.7 | 854.2 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 833.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 416.5 | 2.10× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 350.0 | 166.6 | 2.10× faster |
| integer absolute | 1,024 elements, int64 | 415.6 | 197.7 | 2.10× faster |
| 2D vector subtraction | pre-existing rows | 270.2 | 128.3 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 791.0 | 2.11× faster |
| integer operator.equal | 1,024 elements, int64 | 445.0 | 211.1 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.2 | 130.4 | 2.11× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 375.0 | 2.11× faster |
| integer operator.less | 1,024 elements, int64 | 445.5 | 211.0 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,667.0 | 2,208.5 | 2.11× faster |
| arcsin | 3 elements | 241.9 | 114.4 | 2.11× faster |
| logical or | 3 elements | 261.6 | 123.6 | 2.12× faster |
| integer operator.less equal | 1,024 elements, int64 | 446.7 | 211.0 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,604.5 | 4,062.5 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,750.0 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,312.5 | 5,334.0 | 2.12× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 334.0 | 2.12× faster |
| integer operator.multiply | 1,024 elements, int64 | 741.6 | 349.6 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,271.0 | 5,312.5 | 2.12× faster |
| Array method: astype | 3 elements | 212.6 | 100.2 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.7 | 108.7 | 2.12× faster |
| 3D vector addition | pre-existing rows | 276.4 | 130.2 | 2.12× faster |
| Output reuse: sum | 512 × 3, float64 | 4,212.5 | 1,983.3 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 16,831.2 | 7,916.7 | 2.13× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| floor divide | 3 elements | 268.3 | 126.1 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 958.0 | 2.13× faster |
| rint | 3 elements | 227.5 | 106.7 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,625.0 | 2,167.0 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 312.5 | 2.13× faster |
| integer operator.greater equal | 1,024 elements, int64 | 450.7 | 211.0 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 979.5 | 458.0 | 2.14× faster |
| 2D vector component-wise multiplication | pre-existing rows | 274.3 | 128.1 | 2.14× faster |
| 2D vector addition | pre-existing rows | 276.0 | 128.6 | 2.15× faster |
| integer operator.greater | 1,024 elements, int64 | 453.1 | 211.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.5 | 1,375.0 | 2.15× faster |
| Output reuse: left shift | 8 × 3, int64 | 466.7 | 216.7 | 2.15× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 216.7 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.1 | 350.0 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,416.5 | 5,292.0 | 2.16× faster |
| integer operator.negative | 1,024 elements, int64 | 423.4 | 195.7 | 2.16× faster |
| log1p | 3 elements | 241.0 | 111.3 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,417.0 | 5,270.5 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| integer operator.not equal | 1,024 elements, int64 | 458.1 | 211.3 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,958.5 | 4,125.0 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.5 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,666.5 | 5,333.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,937.5 | 4,083.5 | 2.19× faster |
| integer operator.absolute | 1,024 elements, int64 | 427.1 | 195.1 | 2.19× faster |
| sign | 1,024 elements | 978.6 | 446.7 | 2.19× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,027.1 | 9,141.7 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.5 | 209.0 | 2.19× faster |
| bitwise not | 1,024 elements | 419.5 | 190.9 | 2.20× faster |
| bitwise invert | 1,024 elements | 419.6 | 190.7 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,937.5 | 1,333.0 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 459.0 | 208.0 | 2.21× faster |
| invert | 1,024 elements | 422.1 | 190.7 | 2.21× faster |
| sinh | 3 elements | 235.0 | 106.0 | 2.22× faster |
| arctan | 3 elements | 238.3 | 107.3 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,666.5 | 750.0 | 2.22× faster |
| Output reuse: vecdot | 8 × 3, float64 | 583.4 | 262.5 | 2.22× faster |
| log2 | 3 elements | 239.6 | 107.7 | 2.22× faster |
| Array method: max | 1,024 elements | 467.0 | 209.6 | 2.23× faster |
| log | 3 elements | 234.4 | 105.2 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,708.0 | 5,250.0 | 2.23× faster |
| true divide | 3 elements | 250.7 | 112.4 | 2.23× faster |
| expm1 | 3 elements | 239.8 | 107.5 | 2.23× faster |
| integer operator.positive | 1,024 elements, int64 | 425.3 | 190.6 | 2.23× faster |
| unique | 1,024 elements | 13,611.7 | 6,099.1 | 2.23× faster |
| divide | 3 elements | 250.9 | 112.4 | 2.23× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 354.5 | 2.23× faster |
| log10 | 3 elements | 236.9 | 106.0 | 2.23× faster |
| Array method: min | 1,024 elements | 467.5 | 209.0 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 202.3 | 90.4 | 2.24× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,072.9 | 925.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 1,291.0 | 2.24× faster |
| fmin.different | 3 elements | 239.8 | 106.9 | 2.24× faster |
| random.rand | 1,024 elements | 3,710.8 | 1,654.0 | 2.24× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 286.5 | 127.7 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 334.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 334.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,333.5 | 5,042.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,625.0 | 3,834.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.2 | 445.9 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,375.0 | 5,041.0 | 2.26× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.0 | 312.5 | 2.27× faster |
| exp | 3 elements | 234.6 | 103.5 | 2.27× faster |
| logical and | 1,024 elements | 1,057.5 | 466.4 | 2.27× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.5 | 1,000.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,125.0 | 1,375.0 | 2.27× faster |
| shape | 1,024 elements | 135.0 | 59.4 | 2.27× faster |
| empty like | 1,024 elements | 208.5 | 91.7 | 2.27× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,750.0 | 1,208.0 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,208.0 | 2.28× faster |
| shape | 3 elements | 135.2 | 59.2 | 2.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 292.0 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 1,167.0 | 2.29× faster |
| Output reuse: var | 512 × 3, float64 | 12,985.4 | 5,677.1 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.0 | 291.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,292.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 1,000.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,000.0 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 416.0 | 2.30× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 334.0 | 2.31× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 334.0 | 2.31× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 770.5 | 334.0 | 2.31× faster |
| Array method: all | 1,024 elements | 1,083.9 | 469.8 | 2.31× faster |
| signbit | 3 elements | 226.9 | 98.3 | 2.31× faster |
| integer divide | 1,024 elements, int64 | 1,572.0 | 679.9 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,312.5 | 1,000.0 | 2.31× faster |
| integer true divide | 1,024 elements, int64 | 1,573.6 | 680.2 | 2.31× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 770.5 | 333.0 | 2.31× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,108.3 | 3,491.6 | 2.32× faster |
| vstack | 1,024 elements | 1,459.4 | 625.8 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,770.5 | 1,187.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.0 | 250.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| Arguments: var correction | 512 × 3, float64 | 12,997.9 | 5,562.5 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,958.5 | 3,833.5 | 2.34× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,437.5 | 1,042.0 | 2.34× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,437.5 | 1,042.0 | 2.34× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,108.3 | 5,595.8 | 2.34× faster |
| squared distance | 1,024 elements | 982.3 | 419.3 | 2.34× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 1,208.0 | 2.35× faster |
| operator.divmod | 3 elements | 616.7 | 262.4 | 2.35× faster |
| Output reuse: std | 512 × 3, float64 | 13,450.0 | 5,710.4 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,750.0 | 2.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,983.4 | 5,504.1 | 2.36× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,254.2 | 531.3 | 2.36× faster |
| arctan2 | 3 elements | 266.1 | 112.7 | 2.36× faster |
| Output reuse: divide | 8 × 3, float64 | 393.8 | 166.7 | 2.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,586.8 | 671.6 | 2.36× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,020.5 | 2.37× faster |
| integer operator.invert | 1,024 elements, int64 | 433.5 | 182.9 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,000.0 | 3,792.0 | 2.37× faster |
| maximum | 3 elements | 259.7 | 109.4 | 2.37× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 1,000.0 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,625.0 | 3,625.0 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,625.0 | 3,625.0 | 2.38× faster |
| minimum | 3 elements | 259.9 | 109.2 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.0 | 1,750.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,166.0 | 1,750.0 | 2.38× faster |
| integer divmod | 3 elements, int64 | 600.0 | 251.8 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 2,270.5 | 2.39× faster |
| Arguments: tobytes order | 8 × 3, float64 | 258.4 | 108.3 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 209.0 | 2.39× faster |
| copy | 3 elements | 282.3 | 117.9 | 2.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 166.7 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 312.5 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,750.0 | 2.40× faster |
| Output reuse: subtract | 8 × 3, float64 | 395.9 | 164.6 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 917.0 | 2.41× faster |
| Output reuse: hypot | 8 × 3, float64 | 441.7 | 183.4 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,812.5 | 1,167.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,812.5 | 1,167.0 | 2.41× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,395.9 | 579.1 | 2.41× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,037.5 | 429.2 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 604.5 | 250.0 | 2.42× faster |
| isnan | 3 elements | 234.4 | 96.9 | 2.42× faster |
| Arguments: std correction | 512 × 3, float64 | 13,466.7 | 5,566.6 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,625.0 | 1,084.0 | 2.42× faster |
| column stack | 1,024 elements | 1,837.5 | 757.7 | 2.43× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,556.2 | 5,589.6 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,583.5 | 1,062.5 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,459.0 | 1,833.0 | 2.43× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,333.0 | 958.0 | 2.44× faster |
| integer pow | 3 elements, int64 | 256.8 | 105.0 | 2.45× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 591.6 | 241.6 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,541.5 | 1,854.5 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.5 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 833.0 | 2.45× faster |
| integer power | 3 elements, int64 | 256.7 | 104.7 | 2.45× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,493.7 | 5,498.0 | 2.45× faster |
| arccos | 3 elements | 235.3 | 95.8 | 2.46× faster |
| isinf | 3 elements | 236.7 | 96.3 | 2.46× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 100.0 | 2.46× faster |
| unravel index | 3 elements | 456.0 | 185.2 | 2.46× faster |
| isfinite | 3 elements | 236.9 | 96.0 | 2.47× faster |
| Output reuse: round | 8 × 3, float64 | 608.3 | 245.8 | 2.47× faster |
| floor | 3 elements | 231.5 | 93.4 | 2.48× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,041.5 | 2.48× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,041.0 | 2.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,208.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,520.5 | 1,417.0 | 2.48× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.1 | 162.5 | 2.49× faster |
| tan | 3 elements | 235.3 | 94.6 | 2.49× faster |
| Arguments: interp period | 512 elements | 9,420.8 | 3,787.5 | 2.49× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.2 | 162.5 | 2.49× faster |
| ceil | 3 elements | 232.5 | 93.4 | 2.49× faster |
| transpose | 1 × 3 | 238.5 | 95.8 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,500.0 | 5,416.0 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 334.0 | 2.49× faster |
| transpose | 16 × 64 | 239.0 | 95.8 | 2.49× faster |
| logical and | 3 elements | 261.6 | 104.8 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,541.5 | 1,416.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 520.5 | 208.0 | 2.50× faster |
| sin | 3 elements | 235.0 | 93.8 | 2.51× faster |
| where(condition): 1d | 512 elements | 1,091.7 | 435.5 | 2.51× faster |
| integer floor divide | 3 elements, int64 | 256.0 | 102.1 | 2.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,958.5 | 2,375.0 | 2.51× faster |
| cos | 3 elements | 236.7 | 94.3 | 2.51× faster |
| integer negative | 3 elements, int64 | 234.8 | 93.2 | 2.52× faster |
| positive | 3 elements | 234.5 | 92.7 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 312.5 | 2.53× faster |
| bitwise invert | 3 elements | 231.0 | 91.2 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,458.5 | 5,312.5 | 2.53× faster |
| bitwise not | 3 elements | 229.6 | 90.6 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 312.5 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,166.5 | 2.54× faster |
| nonzero | 3 elements | 331.7 | 130.8 | 2.54× faster |
| unique: return counts | 512 elements | 7,552.1 | 2,975.0 | 2.54× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.8 | 579.1 | 2.54× faster |
| Arguments: reshape copy | 512 × 3, float64 | 920.8 | 362.5 | 2.54× faster |
| 3D vector component-wise division | pre-existing rows | 267.0 | 105.0 | 2.54× faster |
| integer positive | 3 elements, int64 | 235.8 | 92.7 | 2.54× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.3 | 160.5 | 2.54× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.3 | 160.5 | 2.54× faster |
| integer add | 3 elements, int64 | 254.6 | 100.0 | 2.55× faster |
| Output reuse: clip | 512 × 3, float64 | 2,229.2 | 875.0 | 2.55× faster |
| integer less equal | 3 elements, int64 | 257.6 | 101.1 | 2.55× faster |
| invert | 3 elements | 231.6 | 90.8 | 2.55× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 158.4 | 2.55× faster |
| count nonzero | 3 elements | 164.4 | 64.4 | 2.55× faster |
| sign | 3 elements | 235.5 | 92.1 | 2.56× faster |
| integer mod | 3 elements, int64 | 256.2 | 100.1 | 2.56× faster |
| integer less | 3 elements, int64 | 256.1 | 100.0 | 2.56× faster |
| integer multiply | 3 elements, int64 | 255.5 | 99.7 | 2.56× faster |
| integer remainder | 3 elements, int64 | 256.3 | 99.9 | 2.57× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,250.0 | 2.57× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,918.8 | 2,695.8 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| hypot | 3 elements | 258.2 | 100.4 | 2.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 1,020.5 | 2.57× faster |
| integer absolute | 3 elements, int64 | 236.1 | 91.7 | 2.57× faster |
| integer greater equal | 3 elements, int64 | 257.7 | 100.0 | 2.58× faster |
| integer equal | 3 elements, int64 | 257.4 | 99.7 | 2.58× faster |
| integer not equal | 3 elements, int64 | 257.4 | 99.7 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 1,000.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,000.0 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,000.0 | 2.58× faster |
| logical not | 3 elements | 234.6 | 90.7 | 2.59× faster |
| integer abs | 3 elements, int64 | 236.2 | 91.3 | 2.59× faster |
| integer greater | 3 elements, int64 | 259.0 | 100.0 | 2.59× faster |
| 2D vector component-wise division | pre-existing rows | 266.3 | 102.7 | 2.59× faster |
| integer subtract | 3 elements, int64 | 254.0 | 97.9 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,542.0 | 1,750.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,542.0 | 1,750.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.0 | 208.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,125.0 | 5,042.0 | 2.60× faster |
| less | 3 elements | 263.0 | 100.7 | 2.61× faster |
| less equal | 3 elements | 262.5 | 100.5 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,020.5 | 2.61× faster |
| right shift | 3 elements | 254.7 | 97.4 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,187.5 | 5,042.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 334.0 | 2.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.1 | 154.2 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 154.2 | 2.62× faster |
| equal | 3 elements | 262.6 | 100.0 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 333.0 | 2.63× faster |
| result type | 1,024 elements | 134.3 | 51.1 | 2.63× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 139.5 | 2.63× faster |
| result type | 3 elements | 134.6 | 51.1 | 2.63× faster |
| left shift | 3 elements | 256.6 | 97.3 | 2.64× faster |
| greater equal | 3 elements | 264.0 | 100.0 | 2.64× faster |
| isscalar | 3 elements | 461.7 | 174.8 | 2.64× faster |
| bitwise xor | 3 elements | 256.9 | 97.2 | 2.64× faster |
| isscalar | 1,024 elements | 461.2 | 174.4 | 2.64× faster |
| bitwise and | 3 elements | 256.6 | 97.0 | 2.65× faster |
| not equal | 3 elements | 264.1 | 99.8 | 2.65× faster |
| bincount | 1,024 elements | 1,520.2 | 574.2 | 2.65× faster |
| bitwise or | 3 elements | 257.2 | 97.1 | 2.65× faster |
| Output reuse: mean | 512 × 3, float64 | 5,241.7 | 1,975.0 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.0 | 2,291.5 | 2.65× faster |
| unravel index | 1,024 elements | 1,844.8 | 694.6 | 2.66× faster |
| greater | 3 elements | 264.2 | 99.4 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,417.0 | 5,041.5 | 2.66× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| integer maximum | 3 elements, int64 | 256.0 | 95.7 | 2.68× faster |
| searchsorted | 1,024 elements | 7,972.1 | 2,979.0 | 2.68× faster |
| count nonzero | 1,024 elements | 502.3 | 187.5 | 2.68× faster |
| integer operator.power | 3 elements, int64 | 268.9 | 100.3 | 2.68× faster |
| sqrt | 3 elements | 225.8 | 84.2 | 2.68× faster |
| copysign | 1,024 elements | 690.6 | 256.9 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,458.5 | 5,000.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,584.0 | 958.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 834.0 | 2.70× faster |
| integer minimum | 3 elements, int64 | 257.0 | 95.1 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.5 | 2,250.0 | 2.70× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 383.3 | 141.7 | 2.71× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,714.5 | 633.3 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 1,000.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,167.0 | 4,854.5 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,808.4 | 666.6 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 291.5 | 2.71× faster |
| diag | 32 elements | 890.4 | 327.9 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.5 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,667.0 | 4,292.0 | 2.72× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,229.5 | 1,187.5 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| integer operator.not equal | 3 elements, int64 | 272.3 | 100.0 | 2.72× faster |
| integer operator.less equal | 3 elements, int64 | 273.0 | 100.2 | 2.72× faster |
| reshape | 1,024 elements | 412.1 | 151.0 | 2.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,959.0 | 1,083.5 | 2.73× faster |
| integer operator.equal | 3 elements, int64 | 272.2 | 99.6 | 2.73× faster |
| integer operator.less | 3 elements, int64 | 273.2 | 99.9 | 2.73× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,745.8 | 3,197.9 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 792.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 958.5 | 2.74× faster |
| integer operator.greater equal | 3 elements, int64 | 273.6 | 99.9 | 2.74× faster |
| integer operator.greater | 3 elements, int64 | 273.7 | 99.9 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,187.5 | 4,812.5 | 2.74× faster |
| negative | 3 elements | 234.6 | 85.6 | 2.74× faster |
| Array method: sum | 1,024 elements | 572.7 | 208.8 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,167.0 | 4,792.0 | 2.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,706.2 | 620.8 | 2.75× faster |
| abs | 3 elements | 235.4 | 85.6 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,750.0 | 4,271.0 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 833.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 333.0 | 2.75× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 941.7 | 341.7 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,042.0 | 2.76× faster |
| Arguments: tobytes order | 512 × 3, float64 | 862.5 | 312.5 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,125.0 | 4,750.0 | 2.76× faster |
| round.decimals | 3 elements | 1,390.2 | 502.5 | 2.77× faster |
| absolute | 3 elements | 237.8 | 85.9 | 2.77× faster |
| 3D vector absolute value | pre-existing rows | 237.4 | 85.7 | 2.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.0 | 375.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,937.5 | 4,645.5 | 2.78× faster |
| 2D vector absolute value | pre-existing rows | 236.3 | 84.8 | 2.79× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 285.4 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 791.5 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,916.5 | 4,625.0 | 2.79× faster |
| diff | 1,024 elements | 1,291.5 | 462.1 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 583.0 | 208.5 | 2.80× faster |
| integer pow | 1,024 elements, int64 | 1,814.3 | 648.6 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.0 | 1,042.0 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,917.0 | 1,042.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 312.5 | 2.80× faster |
| column stack | 3 elements | 1,063.8 | 379.6 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| operator.floordiv | 3 elements | 275.3 | 98.0 | 2.81× faster |
| vstack | 3 elements | 1,126.5 | 401.0 | 2.81× faster |
| integer operator.remainder | 3 elements, int64 | 266.7 | 94.7 | 2.82× faster |
| stack | 1,024 elements | 1,573.1 | 558.1 | 2.82× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,204.2 | 427.1 | 2.82× faster |
| Arguments: bincount weights | 512 elements | 1,633.3 | 579.1 | 2.82× faster |
| around.decimals | 3 elements | 1,426.7 | 502.9 | 2.84× faster |
| integer power | 1,024 elements, int64 | 1,813.5 | 639.1 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,042.0 | 2.84× faster |
| 2D vector unary plus | pre-existing rows | 243.6 | 85.5 | 2.85× faster |
| 3D vector unary plus | pre-existing rows | 244.7 | 85.8 | 2.85× faster |
| integer operator.positive | 3 elements, int64 | 245.0 | 85.9 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| operator.right shift | 3 elements | 271.3 | 95.1 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.5 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| integer operator.negative | 3 elements, int64 | 243.9 | 85.2 | 2.86× faster |
| integer operator.bitwise and | 3 elements, int64 | 273.3 | 95.4 | 2.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,271.0 | 792.0 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,875.0 | 1,000.0 | 2.88× faster |
| Output reuse: copysign | 8 × 3, float64 | 395.8 | 137.5 | 2.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 995.8 | 345.9 | 2.88× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.0 | 634.4 | 2.88× faster |
| integer operator.invert | 3 elements, int64 | 242.3 | 84.1 | 2.88× faster |
| integer operator.subtract | 3 elements, int64 | 268.6 | 93.2 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,166.5 | 4,562.5 | 2.89× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.9 | 94.9 | 2.89× faster |
| operator.left shift | 3 elements | 273.6 | 94.7 | 2.89× faster |
| bool | scalar 3 | 160.2 | 55.4 | 2.89× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 958.0 | 2.89× faster |
| integer operator.multiply | 3 elements, int64 | 273.2 | 94.4 | 2.89× faster |
| Array method: astype | 1,024 elements | 648.8 | 224.1 | 2.90× faster |
| bool | scalar 1,024 | 160.6 | 55.4 | 2.90× faster |
| integer operator.add | 3 elements, int64 | 272.8 | 94.1 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,209.0 | 4,542.0 | 2.91× faster |
| operator.xor | 3 elements | 275.5 | 94.7 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 959.0 | 2.91× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.5 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.0 | 2.91× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,033.3 | 354.2 | 2.92× faster |
| distance | 1,024 elements | 1,303.3 | 446.1 | 2.92× faster |
| Array protocol: iter | 1,024 int64 elements | 19,880.8 | 6,800.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 270.5 | 2.92× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,602.9 | 6,703.3 | 2.92× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,402.1 | 479.2 | 2.93× faster |
| matmul | 1,024 elements | 661.7 | 225.9 | 2.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 958.0 | 2.94× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,041.0 | 354.5 | 2.94× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 425.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 750.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 750.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 750.0 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,792.0 | 4,334.0 | 2.95× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 139.6 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 958.5 | 2.96× faster |
| integer operator.absolute | 3 elements, int64 | 246.4 | 83.3 | 2.96× faster |
| random.uniform | 1,024 elements | 5,101.0 | 1,721.0 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,854.5 | 4,334.0 | 2.97× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,854.5 | 625.0 | 2.97× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 243.5 | 81.9 | 2.97× faster |
| Arguments: searchsorted right | 512 elements | 658.4 | 220.9 | 2.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,479.5 | 1,167.0 | 2.98× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 625.0 | 209.0 | 2.99× faster |
| fliplr | 1,024 elements | 229.4 | 76.7 | 2.99× faster |
| fliplr | 3 elements | 230.0 | 76.9 | 2.99× faster |
| dot | 1,024 elements | 506.4 | 169.2 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| take | 1,024 elements | 2,837.7 | 946.0 | 3.00× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| Output reuse: stack | 8 × 3, float64 | 1,525.0 | 508.3 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,083.0 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.0 | 3.01× faster |
| array | 1,024 elements | 20,038.5 | 6,653.4 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| determinant | 32 × 32 | 4,845.7 | 1,602.9 | 3.02× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,583.0 | 3,167.0 | 3.03× faster |
| reshape | 3 elements | 421.5 | 139.0 | 3.03× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.9 | 245.9 | 3.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,720.8 | 1,554.2 | 3.04× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,812.5 | 595.8 | 3.04× faster |
| Array method: max | 3 elements | 373.9 | 122.6 | 3.05× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,917.0 | 3,250.0 | 3.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,687.5 | 1,208.0 | 3.05× faster |
| diag | 3 elements | 649.0 | 212.3 | 3.06× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,070.8 | 3,945.9 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.0 | 3,250.0 | 3.06× faster |
| linalg.det | 32 × 32 | 4,897.8 | 1,597.3 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,584.0 | 3,125.0 | 3.07× faster |
| Array method: min | 3 elements | 374.5 | 121.8 | 3.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,333.5 | 1,084.0 | 3.08× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,512.5 | 491.7 | 3.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,633.3 | 529.2 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| broadcast arrays | 3 elements | 754.6 | 243.8 | 3.10× faster |
| broadcast arrays | 1,024 elements | 754.6 | 243.8 | 3.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,639.6 | 529.2 | 3.10× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,233.3 | 720.8 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 833.0 | 3.10× faster |
| Arguments: reshape copy | 8 × 3, float64 | 691.6 | 222.9 | 3.10× faster |
| in-place bitwise xor | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,167.0 | 3.11× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 939.6 | 302.1 | 3.11× faster |
| array equiv | 3 elements | 919.6 | 295.6 | 3.11× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,042.0 | 3.12× faster |
| random.rand | 3 elements | 346.7 | 111.0 | 3.12× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,164.6 | 691.6 | 3.13× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 625.0 | 3.13× faster |
| flatnonzero | 3 elements | 572.5 | 182.7 | 3.13× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,168.8 | 691.6 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.0 | 292.0 | 3.14× faster |
| not equal | 1,024 elements | 669.5 | 213.2 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 292.0 | 3.14× faster |
| positive | 1,024 elements | 634.7 | 201.9 | 3.14× faster |
| sort | 3 elements, non-monotonic | 508.3 | 161.3 | 3.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 542.0 | 3.15× faster |
| equal | 1,024 elements | 667.0 | 211.5 | 3.15× faster |
| inner | 1,024 elements | 599.2 | 190.0 | 3.15× faster |
| Array method: prod | 3 elements | 428.5 | 135.8 | 3.16× faster |
| less equal | 1,024 elements | 670.0 | 212.1 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| greater | 1,024 elements | 667.9 | 211.4 | 3.16× faster |
| 3D vector negation | pre-existing rows | 245.5 | 77.7 | 3.16× faster |
| Arguments: unique equal nan | 512 elements | 7,466.6 | 2,362.5 | 3.16× faster |
| less | 1,024 elements | 668.6 | 211.4 | 3.16× faster |
| greater equal | 1,024 elements | 668.8 | 211.4 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| Arguments: ones like shape | 512 × 3, float64 | 962.5 | 304.1 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 500.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 959.0 | 3.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 958.0 | 3.18× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,258.3 | 1,970.8 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,708.0 | 1,166.0 | 3.18× faster |
| frombuffer.offset | 1,024 elements | 312.9 | 98.3 | 3.18× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,116.7 | 350.0 | 3.19× faster |
| 2D vector negation | pre-existing rows | 245.7 | 76.9 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 833.0 | 3.20× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 987.5 | 308.4 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place right shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,208.5 | 1,000.0 | 3.21× faster |
| hstack | 1,024 elements | 1,135.5 | 353.5 | 3.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,541.5 | 479.5 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 583.0 | 3.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 966.7 | 300.0 | 3.22× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 542.0 | 3.23× faster |
| squared length | 1,024 elements | 518.3 | 160.1 | 3.24× faster |
| moveaxis | 1 × 3 | 1,556.0 | 480.6 | 3.24× faster |
| eye | 32 × 32 | 980.6 | 302.3 | 3.24× faster |
| frombuffer.offset | 3 elements | 319.0 | 98.3 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 167.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 167.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 167.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 167.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,896.0 | 583.5 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.5 | 3.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 958.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,770.5 | 541.0 | 3.27× faster |
| moveaxis | 16 × 64 | 1,572.9 | 479.6 | 3.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 583.0 | 3.29× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,658.3 | 808.4 | 3.29× faster |
| Output reuse: clip | 8 × 3, float64 | 1,212.5 | 366.7 | 3.31× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,170.9 | 1,562.5 | 3.31× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,187.5 | 958.0 | 3.33× faster |
| Array protocol: repr | 1,024 int64 elements | 14,192.5 | 4,261.0 | 3.33× faster |
| array equiv | 1,024 elements | 1,368.7 | 409.8 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,208.0 | 958.0 | 3.35× faster |
| all | 1,024 elements | 1,454.8 | 434.1 | 3.35× faster |
| cumprod | 1,024 elements | 4,496.8 | 1,340.5 | 3.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 459.0 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,042.0 | 3.36× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,231.2 | 662.5 | 3.37× faster |
| Array protocol: iter | 3 int64 elements | 424.0 | 125.6 | 3.38× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,712.5 | 1,395.8 | 3.38× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,127.0 | 333.3 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 542.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,834.0 | 542.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.5 | 541.0 | 3.39× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,177.1 | 345.8 | 3.40× faster |
| array equal | 3 elements | 767.3 | 225.4 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 709.0 | 208.0 | 3.41× faster |
| full | 1,024 elements | 627.3 | 184.0 | 3.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 1,531.3 | 3.41× faster |
| intp | scalar 3 | 185.0 | 54.2 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,833.0 | 1,708.0 | 3.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,000.0 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,125.0 | 1,791.0 | 3.42× faster |
| ix  | 1,024 elements | 1,288.0 | 376.5 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| int64 | scalar 3 | 185.0 | 54.0 | 3.43× faster |
| intp | scalar 1,024 | 185.0 | 54.0 | 3.43× faster |
| rollaxis | 1 × 3 | 389.2 | 113.5 | 3.43× faster |
| rollaxis | 16 × 64 | 390.0 | 113.7 | 3.43× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,145.5 | 625.0 | 3.43× faster |
| operator.matmul | 1,024 elements | 656.3 | 191.0 | 3.44× faster |
| Arguments: index tuple | 8 × 3, float64 | 945.8 | 275.0 | 3.44× faster |
| logical or | 1,024 elements | 1,057.6 | 307.5 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 1,042.0 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,166.5 | 1,792.0 | 3.44× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 1,000.0 | 3.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,000.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| int64 | scalar 1,024 | 186.9 | 54.0 | 3.46× faster |
| in-place power | 3 elements | 292.0 | 84.0 | 3.48× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 1,000.0 | 3.48× faster |
| diff | 3 elements | 1,106.0 | 317.7 | 3.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,792.0 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,104.5 | 1,750.0 | 3.49× faster |
| trace | 32 × 32 | 681.7 | 195.2 | 3.49× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,646.0 | 1,042.0 | 3.50× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 275.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 729.5 | 208.0 | 3.51× faster |
| eye | 2 × 2 | 683.7 | 194.8 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,145.5 | 1,750.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,729.5 | 1,625.0 | 3.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.0 | 542.0 | 3.54× faster |
| Output reuse: copysign | 512 × 3, float64 | 989.6 | 279.2 | 3.54× faster |
| array equal | 1,024 elements | 1,220.6 | 342.9 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,791.5 | 1,625.0 | 3.56× faster |
| ix  | 3 elements | 1,293.6 | 361.4 | 3.58× faster |
| Arguments: index tuple | 512 × 3, float64 | 941.7 | 262.5 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,084.0 | 1,416.5 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,395.5 | 1,500.0 | 3.60× faster |
| Array method: any | 3 elements | 724.2 | 201.3 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 625.0 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,708.5 | 1,583.5 | 3.60× faster |
| divmod | 3 elements | 610.2 | 168.7 | 3.62× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,725.0 | 1,306.2 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 1,416.5 | 3.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 541.0 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 541.0 | 3.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.5 | 437.5 | 3.62× faster |
| full like | 1,024 elements | 732.7 | 202.1 | 3.63× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,677.0 | 462.5 | 3.63× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,147.9 | 1,970.8 | 3.63× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 959.0 | 3.63× faster |
| Arguments: astype dtype | 512 × 3, float64 | 877.1 | 241.7 | 3.63× faster |
| Output reuse: argmax | 8 × 3, float64 | 620.8 | 170.9 | 3.63× faster |
| where | 1,024 elements | 1,054.6 | 290.3 | 3.63× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.8 | 170.8 | 3.63× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,998.0 | 6,600.0 | 3.64× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,825.0 | 500.0 | 3.65× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,016.7 | 6,554.1 | 3.66× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,229.2 | 1,970.8 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,812.5 | 1,583.0 | 3.67× faster |
| Output reuse: amax | 512 × 3, float64 | 6,633.3 | 1,800.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,458.5 | 1,750.0 | 3.69× faster |
| Output reuse: less | 512 × 3, float64 | 968.8 | 262.5 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 417.0 | 3.70× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,854.0 | 500.0 | 3.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,854.5 | 500.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,874.5 | 1,583.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,875.0 | 1,583.0 | 3.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,562.0 | 958.0 | 3.72× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,466.6 | 6,570.9 | 3.72× faster |
| trace | 1 × 3 | 675.2 | 181.2 | 3.73× faster |
| Output reuse: equal | 512 × 3, float64 | 962.5 | 258.3 | 3.73× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 258.3 | 3.73× faster |
| Output reuse: greater equal | 512 × 3, float64 | 964.6 | 258.4 | 3.73× faster |
| meshgrid | two 32-element vectors | 6,281.5 | 1,680.8 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,541.0 | 1,750.0 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,458.5 | 1,459.0 | 3.74× faster |
| Output reuse: greater | 512 × 3, float64 | 966.6 | 258.3 | 3.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,543.8 | 412.5 | 3.74× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,027.1 | 1,877.1 | 3.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,629.1 | 6,543.7 | 3.76× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 729.5 | 3.77× faster |
| identity | 32 × 32 | 1,216.9 | 322.5 | 3.77× faster |
| ones | 1,024 elements | 695.1 | 184.2 | 3.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,167.0 | 3.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,895.5 | 500.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,708.0 | 3.81× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,583.0 | 1,729.5 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,395.5 | 1,417.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,812.5 | 1,000.0 | 3.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,164.6 | 6,589.6 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,812.0 | 1,520.5 | 3.82× faster |
| take | 3 elements | 575.4 | 150.4 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,500.0 | 3.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,687.5 | 958.5 | 3.85× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,289.6 | 6,573.0 | 3.85× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,466.7 | 1,420.8 | 3.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,687.5 | 958.0 | 3.85× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,366.7 | 6,583.3 | 3.85× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,477.1 | 1,420.9 | 3.85× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,875.0 | 1,000.0 | 3.88× faster |
| Output reuse: prod | 512 × 3, float64 | 3,837.5 | 989.6 | 3.88× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,183.3 | 820.8 | 3.88× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,177.1 | 816.6 | 3.89× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,812.5 | 979.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,566.7 | 6,537.5 | 3.91× faster |
| isneginf | 1,024 elements | 1,131.9 | 289.0 | 3.92× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 515.8 | 131.6 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,208.0 | 1,583.0 | 3.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.0 | 959.0 | 3.93× faster |
| around | 1,024 elements | 780.0 | 198.1 | 3.94× faster |
| stack | 3 elements | 1,236.0 | 313.6 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,458.0 | 3.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 521.8 | 132.3 | 3.94× faster |
| expand dims | 1,024 elements | 920.6 | 233.1 | 3.95× faster |
| ravel multi index | 3 elements | 592.3 | 149.8 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,437.5 | 1,375.0 | 3.95× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,812.0 | 458.0 | 3.96× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,583.3 | 400.0 | 3.96× faster |
| expand dims | 3 elements | 920.4 | 232.5 | 3.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.5 | 1,020.5 | 3.96× faster |
| 2D vector addition | indexed row, tuple as left operand | 525.2 | 132.3 | 3.97× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 452.8 | 114.0 | 3.97× faster |
| Arguments: searchsorted right | 8 elements | 645.9 | 162.5 | 3.97× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 167.0 | 3.99× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,650.0 | 412.5 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 333.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.5 | 333.0 | 4.00× faster |
| round | 1,024 elements | 788.9 | 196.8 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 540.8 | 134.0 | 4.04× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 516.9 | 127.9 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,229.0 | 1,541.0 | 4.04× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,208.0 | 1,041.0 | 4.04× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.2 | 124.9 | 4.04× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,668.7 | 412.5 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,250.0 | 1,542.0 | 4.05× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,116.7 | 275.0 | 4.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,270.5 | 1,542.0 | 4.07× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,837.5 | 695.9 | 4.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,458.5 | 1,333.0 | 4.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.0 | 1,000.0 | 4.10× faster |
| broadcast shapes | 3 elements | 758.3 | 184.2 | 4.12× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 687.5 | 167.0 | 4.12× faster |
| broadcast shapes | 1,024 elements | 757.1 | 183.8 | 4.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.0 | 1,000.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.5 | 625.0 | 4.13× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 546.0 | 131.0 | 4.17× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 529.1 | 126.9 | 4.17× faster |
| 3D vector addition | indexed row, tuple as left operand | 547.2 | 131.0 | 4.18× faster |
| argmax | 1,024 elements | 1,274.2 | 304.6 | 4.18× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,395.5 | 333.0 | 4.19× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 521.5 | 124.4 | 4.19× faster |
| cumsum | 1,024 elements | 4,381.3 | 1,044.4 | 4.20× faster |
| 2D vector addition | indexed row, tuple as right operand | 522.5 | 124.3 | 4.20× faster |
| integer true divide | 3 elements, int64 | 537.2 | 127.6 | 4.21× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 510.9 | 121.3 | 4.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,458.0 | 1,292.0 | 4.22× faster |
| integer divide | 3 elements, int64 | 539.4 | 127.5 | 4.23× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 708.0 | 167.0 | 4.24× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 541.3 | 127.6 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.5 | 167.0 | 4.24× faster |
| Arguments: take clip | 512 × 3, float64 | 4,456.2 | 1,050.0 | 4.24× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.4 | 502.1 | 4.25× faster |
| 3D vector addition | indexed row, tuple as right operand | 545.8 | 128.3 | 4.25× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 546.2 | 128.3 | 4.26× faster |
| ptp | 1,024 elements | 1,469.4 | 344.8 | 4.26× faster |
| Arguments: ones like shape | 8 × 3, float64 | 800.0 | 187.5 | 4.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,229.5 | 1,458.5 | 4.27× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,141.7 | 266.7 | 4.28× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 785.4 | 183.4 | 4.28× faster |
| Output reuse: take | 512 × 3, float64 | 3,908.3 | 912.5 | 4.28× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,091.6 | 487.5 | 4.29× faster |
| Array method: mean | 1,024 elements | 1,346.7 | 313.5 | 4.30× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| Array method: sum | 3 elements | 379.5 | 88.3 | 4.30× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,418.8 | 329.2 | 4.31× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,150.0 | 266.7 | 4.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 475.0 | 4.32× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| interp.unordered | 3 elements | 502.7 | 116.3 | 4.32× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 535.5 | 123.8 | 4.33× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 595.8 | 137.5 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| array split | 1,024 elements | 3,424.0 | 788.1 | 4.34× faster |
| identity | 2 × 2 | 906.9 | 208.1 | 4.36× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 781.2 | 179.2 | 4.36× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,562.5 | 583.0 | 4.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 312.5 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 917.0 | 4.41× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,156.2 | 941.7 | 4.41× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.0 | 1,000.0 | 4.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,416.5 | 1,000.0 | 4.42× faster |
| interp | 3 elements | 501.5 | 113.5 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,583.0 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,583.0 | 583.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,816.7 | 1,533.3 | 4.45× faster |
| integer operator.true divide | 3 elements, int64 | 541.5 | 121.1 | 4.47× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.8 | 183.4 | 4.48× faster |
| split | 1,024 elements | 3,766.5 | 839.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,583.5 | 1,020.5 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,345.8 | 298.0 | 4.52× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,541.5 | 562.5 | 4.52× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,954.1 | 1,091.7 | 4.54× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 458.0 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,520.5 | 333.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,854.5 | 625.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,666.5 | 583.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,334.0 | 291.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 666.0 | 145.5 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 145.5 | 4.58× faster |
| array split | 3 elements | 2,980.6 | 648.8 | 4.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| indices | 32 × 32 | 2,026.0 | 437.7 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,095.8 | 668.7 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| broadcast to | 1,024 elements | 1,370.0 | 295.6 | 4.63× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,354.5 | 292.0 | 4.64× faster |
| 2D vector subtraction | existing row, tuple as left operand | 452.2 | 97.2 | 4.65× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,354.5 | 291.0 | 4.65× faster |
| zeros like: dtype=float | 512 elements | 816.6 | 175.0 | 4.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,547.9 | 545.9 | 4.67× faster |
| full | 3 elements | 471.5 | 101.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 312.5 | 4.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 454.8 | 97.1 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| split | 3 elements | 3,308.5 | 705.2 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,542.0 | 541.5 | 4.69× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,112.5 | 450.0 | 4.69× faster |
| ones like | 1,024 elements | 858.8 | 182.9 | 4.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,937.5 | 625.0 | 4.70× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,243.7 | 477.0 | 4.70× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,147.9 | 456.2 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| where | 3 elements | 519.3 | 110.2 | 4.71× faster |
| broadcast to | 3 elements | 1,391.7 | 295.0 | 4.72× faster |
| meshgrid | two 3-element vectors | 5,744.2 | 1,216.2 | 4.72× faster |
| 2D vector addition | existing row, tuple as left operand | 455.8 | 96.5 | 4.72× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 917.0 | 4.73× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 440.5 | 93.2 | 4.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.0 | 916.5 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,562.5 | 542.0 | 4.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,562.5 | 542.0 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 167.0 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,584.0 | 333.0 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,584.0 | 333.0 | 4.76× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,584.0 | 333.0 | 4.76× faster |
| 2D vector addition | existing row, tuple as right operand | 451.7 | 94.8 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 541.5 | 4.77× faster |
| 2D vector subtraction | existing row, tuple as right operand | 448.4 | 94.0 | 4.77× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 451.2 | 94.5 | 4.77× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| matmul | 3 elements | 516.8 | 108.1 | 4.78× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,635.4 | 6,804.2 | 4.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| full like | 3 elements | 577.1 | 120.2 | 4.80× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 442.3 | 92.1 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,604.5 | 541.0 | 4.81× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,850.0 | 1,002.1 | 4.84× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| flatnonzero | 1,024 elements | 2,580.4 | 530.4 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.5 | 291.0 | 4.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,437.5 | 500.0 | 4.88× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 32,948.0 | 6,758.3 | 4.88× faster |
| zeros like: dtype=int | 512 elements | 812.5 | 166.6 | 4.88× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 708.0 | 4.88× faster |
| nonzero | 1,024 elements | 2,339.2 | 477.9 | 4.89× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 465.5 | 94.9 | 4.91× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 541.5 | 4.93× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,872.9 | 583.3 | 4.93× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,333.0 | 270.5 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 541.0 | 4.93× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.5 | 270.5 | 4.93× faster |
| zeros like | 1,024 elements | 816.3 | 165.5 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 312.5 | 4.93× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,583.3 | 320.9 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,084.0 | 625.0 | 4.93× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 479.5 | 4.95× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,875.0 | 579.2 | 4.96× faster |
| 3D vector subtraction | existing row, tuple as right operand | 474.4 | 95.5 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as left operand | 476.6 | 95.9 | 4.97× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 478.5 | 96.2 | 4.97× faster |
| 3D vector addition | existing row, tuple as left operand | 479.4 | 96.2 | 4.98× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,667.0 | 334.0 | 4.99× faster |
| std | 1,024 elements | 5,337.7 | 1,069.2 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,916.5 | 584.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| vecdot | 3 elements | 460.4 | 92.1 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| repeat | 3 elements | 554.2 | 110.8 | 5.00× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 468.3 | 93.6 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 541.0 | 5.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 476.6 | 95.2 | 5.01× faster |
| 3D vector addition | existing row, tuple as right operand | 476.2 | 95.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| sum | 1,024 elements | 1,060.5 | 210.8 | 5.03× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,146.0 | 625.0 | 5.03× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,829.1 | 558.4 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,647.9 | 5,845.9 | 5.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 542.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 479.5 | 5.08× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,333.0 | 458.0 | 5.09× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,792.0 | 1,917.0 | 5.11× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,125.0 | 416.0 | 5.11× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,813.0 | 1,916.5 | 5.12× faster |
| rad2deg | 1,024 elements | 1,272.9 | 248.6 | 5.12× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 341.7 | 5.16× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 250.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,729.5 | 334.0 | 5.18× faster |
| degrees | 1,024 elements | 1,271.4 | 245.3 | 5.18× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,816.7 | 541.6 | 5.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| integer operator.matmul | 3 elements, int64 | 497.1 | 95.4 | 5.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 375.0 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 375.0 | 5.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,792.0 | 917.0 | 5.23× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,243.8 | 5,779.2 | 5.23× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,658.3 | 316.6 | 5.24× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,291.7 | 437.5 | 5.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| clip | 1,024 elements | 1,877.5 | 357.6 | 5.25× faster |
| 2D vector cross product | pre-existing rows | 301.6 | 57.2 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,416.0 | 458.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| amax | 1,024 elements | 924.0 | 174.8 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.5 | 291.5 | 5.29× faster |
| Output reuse: logical and | 8 × 3, float64 | 937.5 | 177.1 | 5.29× faster |
| amin | 1,024 elements | 922.4 | 174.1 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 541.5 | 5.31× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 270.5 | 5.31× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,229.5 | 417.0 | 5.35× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| Output reuse: logical xor | 8 × 3, float64 | 937.5 | 175.0 | 5.36× faster |
| zeros like: dtype=int | 8 elements | 716.7 | 133.3 | 5.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 542.0 | 5.38× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,506.3 | 279.1 | 5.40× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,512.5 | 279.1 | 5.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,167.0 | 584.0 | 5.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,854.0 | 709.0 | 5.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,959.0 | 542.0 | 5.46× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,600.0 | 1,025.0 | 5.46× faster |
| Array method: all | 3 elements | 666.4 | 121.5 | 5.48× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,209.0 | 583.0 | 5.50× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 129.2 | 5.51× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 129.2 | 5.51× faster |
| zeros like: dtype=bool | 512 elements | 758.4 | 137.5 | 5.52× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.5 | 625.0 | 5.53× faster |
| random.randint | 1,024 elements | 8,349.6 | 1,504.2 | 5.55× faster |
| Output reuse: radians | 512 × 3, float64 | 1,764.5 | 316.7 | 5.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| ravel multi index | 1,024 elements | 3,562.3 | 638.1 | 5.58× faster |
| Array method: any | 1,024 elements | 1,121.5 | 200.8 | 5.59× faster |
| interp.unordered | 1,024 elements | 51,969.6 | 9,304.4 | 5.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.0 | 417.0 | 5.59× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,562.5 | 458.0 | 5.59× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,383.3 | 425.0 | 5.61× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,354.5 | 417.0 | 5.65× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,062.5 | 542.0 | 5.65× faster |
| radians | 1,024 elements | 1,272.1 | 224.8 | 5.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| linspace: dtype=float64 | 512 samples | 3,020.8 | 533.3 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,208.0 | 917.0 | 5.68× faster |
| deg2rad | 1,024 elements | 1,271.8 | 223.4 | 5.69× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,554.2 | 272.9 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 270.5 | 5.70× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 437.5 | 5.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 459.0 | 5.72× faster |
| argmin | 3 elements | 598.8 | 104.6 | 5.72× faster |
| fabs | 1,024 elements | 1,262.9 | 219.6 | 5.75× faster |
| Output reuse: amin | 512 × 3, float64 | 6,633.4 | 1,150.0 | 5.77× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,400.0 | 762.5 | 5.77× faster |
| argmax | 3 elements | 594.6 | 102.7 | 5.79× faster |
| Output reuse: logical or | 8 × 3, float64 | 941.7 | 162.5 | 5.80× faster |
| tile | 1,024 elements | 1,848.1 | 317.9 | 5.81× faster |
| searchsorted | 3 elements | 558.3 | 96.0 | 5.82× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.5 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 250.0 | 5.84× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,137.5 | 537.5 | 5.84× faster |
| Array method: mean | 3 elements | 1,153.3 | 196.9 | 5.86× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,417.0 | 583.0 | 5.86× faster |
| Output reuse: sum | 8 × 3, float64 | 1,175.0 | 200.0 | 5.88× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 792.0 | 5.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 417.0 | 5.89× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| inner | 3 elements | 460.6 | 77.1 | 5.97× faster |
| argwhere | 1,024 elements | 3,808.2 | 636.4 | 5.98× faster |
| in-place bitwise and | 3 elements | 500.0 | 83.5 | 5.99× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 375.0 | 6.00× faster |
| unique: return index | 512 elements | 13,562.5 | 2,254.2 | 6.02× faster |
| Output reuse: isneginf | 8 × 3, float64 | 806.2 | 133.3 | 6.05× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,414.6 | 397.9 | 6.07× faster |
| around | 3 elements | 604.6 | 99.0 | 6.11× faster |
| hstack | 3 elements | 832.3 | 136.2 | 6.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,333.5 | 709.0 | 6.11× faster |
| operator.matmul | 3 elements | 507.5 | 82.9 | 6.12× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,191.7 | 356.2 | 6.15× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 950.0 | 154.2 | 6.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,646.0 | 916.0 | 6.16× faster |
| linspace: dtype=int64 | 512 samples | 3,737.5 | 604.2 | 6.19× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,252.1 | 362.5 | 6.21× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,554.1 | 410.4 | 6.22× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,089.6 | 175.0 | 6.23× faster |
| argmin | 1,024 elements | 1,276.0 | 203.7 | 6.26× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,633.3 | 258.3 | 6.32× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,167.0 | 500.0 | 6.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,768.8 | 279.2 | 6.34× faster |
| argsort | 3 elements, non-monotonic | 732.9 | 115.2 | 6.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 416.0 | 6.41× faster |
| Output reuse: prod | 8 × 3, float64 | 1,154.2 | 179.2 | 6.44× faster |
| Output reuse: amax | 8 × 3, float64 | 1,225.0 | 189.5 | 6.46× faster |
| mean | 1,024 elements | 1,544.0 | 238.7 | 6.47× faster |
| unique: return index | 8 elements | 2,593.7 | 397.9 | 6.52× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,375.0 | 209.0 | 6.58× faster |
| 3D vector dot product | pre-existing rows | 362.9 | 54.9 | 6.61× faster |
| dot | 3 elements | 362.9 | 54.9 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,041.5 | 458.0 | 6.64× faster |
| diagflat | 32 elements | 2,471.3 | 371.2 | 6.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,395.5 | 209.0 | 6.68× faster |
| 2D vector dot product | pre-existing rows | 362.1 | 54.2 | 6.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 458.0 | 6.69× faster |
| ones | 3 elements | 537.6 | 80.2 | 6.70× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 458.0 | 6.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: amin | 8 × 3, float64 | 1,220.9 | 179.2 | 6.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,125.0 | 458.0 | 6.82× faster |
| Arguments: unique options | 512 elements | 20,187.5 | 2,950.0 | 6.84× faster |
| Output reuse: any | 8 × 3, float64 | 1,170.8 | 170.8 | 6.85× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.0 | 333.0 | 6.88× faster |
| Output reuse: all | 512 × 3, float64 | 4,508.3 | 654.2 | 6.89× faster |
| round | 3 elements | 585.2 | 84.8 | 6.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 416.0 | 6.91× faster |
| Output reuse: all | 8 × 3, float64 | 1,181.3 | 170.8 | 6.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,021.0 | 291.5 | 6.93× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 792.0 | 6.94× faster |
| ones like | 3 elements | 690.4 | 99.4 | 6.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,042.0 | 292.0 | 6.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 416.5 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,645.5 | 375.0 | 7.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,958.0 | 417.0 | 7.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| squared length | 3 elements | 380.9 | 53.6 | 7.11× faster |
| isclose | 1,024 elements | 9,533.8 | 1,339.0 | 7.12× faster |
| 3D vector squared length | pre-existing rows | 382.0 | 53.6 | 7.13× faster |
| linspace: dtype=int64 | 8 samples | 3,000.0 | 420.8 | 7.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,291.0 | 459.0 | 7.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D vector squared length | pre-existing rows | 381.3 | 53.1 | 7.18× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,731.3 | 1,770.8 | 7.19× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.5 | 7.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| linspace: dtype=bool | 512 samples | 3,400.0 | 470.9 | 7.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,709.0 | 375.0 | 7.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,020.5 | 417.0 | 7.24× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,625.0 | 1,604.5 | 7.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 375.0 | 7.28× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,420.9 | 1,704.2 | 7.29× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,491.6 | 1,700.0 | 7.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 208.0 | 7.41× faster |
| allclose | 1,024 elements | 10,423.5 | 1,396.9 | 7.46× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,506.3 | 335.5 | 7.47× faster |
| outer | 3 elements | 1,062.3 | 141.2 | 7.52× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,506.2 | 200.0 | 7.53× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,479.2 | 329.1 | 7.53× faster |
| isposinf | 1,024 elements | 1,445.6 | 190.4 | 7.59× faster |
| ptp | 3 elements | 1,290.8 | 169.0 | 7.64× faster |
| cumsum | 3 elements | 828.1 | 108.3 | 7.65× faster |
| linspace: dtype=float64 | 8 samples | 2,587.5 | 337.5 | 7.67× faster |
| vector norm: ord=1, axis=0 | 8 elements | 962.5 | 125.0 | 7.70× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,858.3 | 2,706.3 | 7.71× faster |
| Array protocol: contains | 1,024 int64 elements | 1,152.5 | 149.2 | 7.72× faster |
| Arguments: interp period | 8 elements | 5,412.5 | 700.0 | 7.73× faster |
| nansum | 1,024 elements, finite/NaN | 4,063.1 | 522.1 | 7.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,979.5 | 250.0 | 7.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 966.6 | 120.8 | 8.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,667.0 | 208.0 | 8.01× faster |
| outer | 1,024 elements | 8,459.8 | 1,051.0 | 8.05× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,041.7 | 129.2 | 8.06× faster |
| random.uniform | 3 elements | 1,071.5 | 131.7 | 8.14× faster |
| squared distance | 3 elements | 624.2 | 76.7 | 8.14× faster |
| 3D vector squared distance | pre-existing rows | 626.7 | 76.6 | 8.18× faster |
| prod | 3 elements | 826.7 | 100.6 | 8.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,083.0 | 375.0 | 8.22× faster |
| zeros like | 3 elements | 656.8 | 79.8 | 8.23× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,612.5 | 195.8 | 8.24× faster |
| diagflat | 3 elements | 2,168.5 | 261.7 | 8.29× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,627.1 | 195.8 | 8.31× faster |
| cross | 1,024 × 3 | 14,907.9 | 1,789.1 | 8.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 375.0 | 8.33× faster |
| Output reuse: any | 512 × 3, float64 | 4,166.7 | 500.0 | 8.33× faster |
| isneginf | 3 elements | 786.0 | 94.2 | 8.34× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,460.4 | 650.0 | 8.40× faster |
| linspace: retstep=True | 512 samples | 2,854.1 | 339.6 | 8.40× faster |
| indices | 2 × 2 | 1,477.5 | 175.4 | 8.42× faster |
| 2D vector squared distance | pre-existing rows | 622.3 | 73.8 | 8.43× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,604.5 | 1,375.0 | 8.44× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,127.1 | 133.3 | 8.46× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 167.0 | 8.48× faster |
| linspace: endpoint=False | 512 samples | 2,654.2 | 312.5 | 8.49× faster |
| linspace: dtype=bool | 8 samples | 2,770.9 | 325.0 | 8.53× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,250.0 | 145.9 | 8.57× faster |
| cumprod | 3 elements | 815.5 | 95.0 | 8.58× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,114.6 | 129.2 | 8.63× faster |
| any | 3 elements | 1,076.5 | 123.3 | 8.73× faster |
| linspace: retstep=True | 8 samples | 2,437.5 | 270.9 | 9.00× faster |
| linspace: endpoint=False | 8 samples | 2,222.9 | 245.9 | 9.04× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,183.3 | 129.2 | 9.16× faster |
| 3D vector distance | pre-existing rows | 948.9 | 103.1 | 9.20× faster |
| interp.periodic | 3 elements | 5,184.2 | 560.2 | 9.25× faster |
| distance | 3 elements | 960.4 | 103.4 | 9.29× faster |
| sum | 3 elements | 851.7 | 90.8 | 9.38× faster |
| 2D vector distance | pre-existing rows | 948.2 | 100.1 | 9.47× faster |
| linspace | 1,024 elements | 2,973.9 | 313.7 | 9.48× faster |
| amax | 3 elements | 823.6 | 86.4 | 9.53× faster |
| amin | 3 elements | 824.6 | 86.4 | 9.54× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,166.6 | 225.0 | 9.63× faster |
| clip | 3 elements | 1,146.4 | 119.0 | 9.63× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,175.0 | 225.0 | 9.67× faster |
| roll | 1,024 elements | 3,410.0 | 349.6 | 9.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,104.5 | 625.0 | 9.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,125.0 | 625.0 | 9.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,458.5 | 625.0 | 10.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,062.5 | 584.0 | 10.38× faster |
| Output reuse: mean | 8 × 3, float64 | 2,083.3 | 200.0 | 10.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,146.0 | 584.0 | 10.52× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,804.2 | 170.9 | 10.56× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,675.0 | 158.3 | 10.58× faster |
| isposinf | 3 elements | 1,005.4 | 94.0 | 10.70× faster |
| linalg.norm | 3 elements | 669.4 | 61.7 | 10.85× faster |
| 3D vector length (norm) | pre-existing rows | 670.5 | 61.7 | 10.87× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,435.5 | 683.3 | 10.88× faster |
| 2D vector length (norm) | pre-existing rows | 669.8 | 60.7 | 11.03× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,459.0 | 584.0 | 11.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,458.5 | 583.5 | 11.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 584.0 | 11.13× faster |
| mean | 3 elements | 1,341.0 | 120.4 | 11.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.5 | 11.39× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 208.0 | 11.42× faster |
| nansum | 3 elements, finite/NaN | 2,086.3 | 181.0 | 11.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,556.3 | 1,254.1 | 11.61× faster |
| random.randint | 3 elements | 2,169.4 | 186.7 | 11.62× faster |
| interp | 1,024 elements | 4,864.2 | 416.9 | 11.67× faster |
| any | 1,024 elements | 1,474.4 | 123.5 | 11.94× faster |
| all | 3 elements | 1,047.4 | 85.2 | 12.29× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,489.6 | 120.8 | 12.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,833.0 | 458.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,833.5 | 458.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,854.5 | 458.0 | 12.78× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,558.3 | 200.0 | 12.79× faster |
| unique: return counts | 8 elements | 4,468.8 | 345.9 | 12.92× faster |
| roll | 3 elements | 3,220.0 | 248.1 | 12.98× faster |
| Output reuse: var | 8 × 3, float64 | 5,141.6 | 387.5 | 13.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,291.0 | 395.5 | 13.38× faster |
| argwhere | 3 elements | 1,252.4 | 93.4 | 13.41× faster |
| determinant | 3 × 3 | 1,480.3 | 109.9 | 13.47× faster |
| linalg.det | 3 × 3 | 1,481.5 | 109.9 | 13.48× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,304.2 | 170.9 | 13.48× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,714.6 | 570.8 | 13.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,229.5 | 458.0 | 13.60× faster |
| Output reuse: std | 8 × 3, float64 | 5,425.0 | 395.9 | 13.70× faster |
| normalize | 3 elements | 1,077.5 | 78.6 | 13.71× faster |
| tile | 3 elements | 1,598.5 | 115.4 | 13.85× faster |
| 3D vector normalization | pre-existing rows | 1,098.2 | 78.7 | 13.95× faster |
| Arguments: unique equal nan | 8 elements | 4,362.5 | 312.5 | 13.96× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,870.9 | 133.3 | 14.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,875.0 | 417.0 | 14.09× faster |
| linspace | 3 elements | 2,285.2 | 161.7 | 14.13× faster |
| 2D vector normalization | pre-existing rows | 1,098.6 | 77.2 | 14.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,250.0 | 437.5 | 14.29× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,937.5 | 334.0 | 14.78× faster |
| Arguments: unique options | 8 elements | 7,550.0 | 508.3 | 14.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,270.5 | 417.0 | 15.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,292.0 | 417.0 | 15.09× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,062.5 | 333.0 | 15.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,708.5 | 375.0 | 15.22× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,793.8 | 437.5 | 15.53× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,200.0 | 333.3 | 15.60× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,737.5 | 814.6 | 15.64× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,387.5 | 1,708.3 | 16.03× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,675.0 | 1,708.4 | 16.20× faster |
| Arguments: var correction | 8 × 3, float64 | 5,147.9 | 316.7 | 16.25× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,493.8 | 1,679.2 | 16.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,458.0 | 333.0 | 16.39× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,479.0 | 334.0 | 16.40× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,348.5 | 1,667.1 | 16.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,479.5 | 334.0 | 16.41× faster |
| nanmax | 3 elements, finite/NaN | 1,496.5 | 90.6 | 16.52× faster |
| nanmin | 3 elements, finite/NaN | 1,486.3 | 89.4 | 16.63× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,941.7 | 1,679.2 | 16.64× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,542.0 | 333.0 | 16.64× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,041.7 | 300.0 | 16.81× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,558.3 | 329.2 | 16.88× faster |
| random.seed | seed value | 1,482.3 | 86.7 | 17.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 334.0 | 17.22× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,833.4 | 1,447.9 | 17.84× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,977.1 | 1,445.8 | 17.97× faster |
| Arguments: std correction | 8 × 3, float64 | 5,510.5 | 304.2 | 18.11× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,448.0 | 300.0 | 18.16× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,439.6 | 1,412.5 | 18.72× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,635.5 | 1,412.5 | 18.86× faster |
| Array protocol: contains | 3 int64 elements | 961.9 | 50.5 | 19.05× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,454.2 | 691.6 | 19.45× faster |
| unique | 3 elements | 3,833.0 | 182.0 | 21.06× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,783.3 | 625.0 | 25.25× faster |
| std | 3 elements | 4,617.7 | 173.8 | 26.57× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,214.0 | 1,303.1 | 28.56× faster |
| unique: axis=0, return index | 8 × 2 | 12,814.6 | 445.9 | 28.74× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,964.6 | 618.7 | 29.04× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,716.6 | 5,433.3 | 31.60× faster |
| unique: axis=0, return counts | 512 × 2 | 124,995.8 | 3,923.0 | 31.86× faster |
| unique: axis=0, return counts | 8 × 2 | 14,750.0 | 450.0 | 32.78× faster |
| isclose | 3 elements | 7,279.0 | 213.1 | 34.16× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 140,560.4 | 4,000.0 | 35.14× faster |
| unique: axis=0, return index | 512 × 2 | 133,472.9 | 3,400.0 | 39.26× faster |
| allclose | 3 elements | 8,136.5 | 120.2 | 67.69× faster |
| 3D vector cross product | pre-existing rows | 9,544.6 | 82.7 | 115.41× faster |
| cross | 3 elements | 9,529.2 | 81.6 | 116.78× faster |
| Array protocol: repr | 3 int64 elements | 10,005.4 | 81.8 | 122.32× faster |
| coplanar | 4 points | 11,514.0 | 48.8 | 235.94× faster |
| coplanar | 1,024 points | 682,905.0 | 1,063.1 | 642.37× faster |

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
