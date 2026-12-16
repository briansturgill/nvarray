# nvarray full benchmark (arm64, darwin)

**2026-12-16 01:06 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.77× faster** · Average nvarray vs NumPy: **4.41× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 308.3 | 333.3 | 1.08× slower |
| exp **NumPy wins** | 1,024 elements | 2,749.8 | 2,820.2 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 59.6 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.3 | 59.2 | 1.02× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,417.0 | 7,500.0 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Array method: tobytes | 1,024 elements | 207.8 | 207.5 | 1.00× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,416.0 | 8,395.5 | 1.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 7,604.0 | 1.00× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 8,167.0 | 1.01× faster |
| Output reuse: exp | 512 × 3, float64 | 4,087.4 | 4,039.6 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,137.5 | 9,954.2 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,087.5 | 11,866.7 | 1.02× faster |
| asarray | 3 elements | 60.2 | 58.8 | 1.02× faster |
| asarray | 1,024 elements | 60.4 | 58.8 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,520.5 | 7,291.0 | 1.03× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,792.0 | 9,458.0 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,584.0 | 9,250.0 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 206.4 | 198.2 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 7,395.5 | 1.05× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 408.3 | 387.5 | 1.05× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Array method: tolist | 3 elements | 110.3 | 100.7 | 1.10× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 417.0 | 1.10× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 417.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 11,880.8 | 10,705.4 | 1.11× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,083.5 | 1,875.0 | 1.11× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,667.0 | 7,791.0 | 1.11× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.5 | 9,459.0 | 1.12× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,666.0 | 7,708.0 | 1.12× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,750.0 | 3,334.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,738.5 | 46,862.7 | 1.13× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 812.5 | 1.13× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,770.5 | 3,333.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,991.7 | 58,178.8 | 1.13× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,062.0 | 19,417.0 | 1.14× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,464.6 | 9,195.8 | 1.14× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,292.0 | 19,541.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,715.4 | 51,435.0 | 1.14× faster |
| Output reuse: cos | 512 × 3, float64 | 3,698.0 | 3,225.0 | 1.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,145.5 | 7,958.0 | 1.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,167.0 | 7,917.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,991.9 | 38,715.4 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,251.7 | 1,076.6 | 1.16× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,518.7 | 7,325.0 | 1.16× faster |
| divmod | 1,024 elements | 5,257.1 | 4,511.2 | 1.17× faster |
| hypot | 1,024 elements | 2,279.5 | 1,956.0 | 1.17× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,584.0 | 8,208.5 | 1.17× faster |
| Array method: transpose | 3 elements | 148.5 | 126.9 | 1.17× faster |
| Output reuse: log | 8 × 3, float64 | 312.5 | 266.7 | 1.17× faster |
| Output reuse: log2 | 8 × 3, float64 | 312.5 | 266.6 | 1.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,516.7 | 1,293.7 | 1.17× faster |
| Array method: transpose | 1,024 elements | 149.8 | 127.3 | 1.18× faster |
| arcsinh | 1,024 elements | 7,261.9 | 6,149.6 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,287.5 | 5,322.9 | 1.18× faster |
| Output reuse: sin | 512 × 3, float64 | 3,697.9 | 3,125.0 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.6 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.2 | 2,850.0 | 1.19× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 1,895.5 | 1.19× faster |
| Output reuse: log10 | 8 × 3, float64 | 316.7 | 266.7 | 1.19× faster |
| Arguments: asarray copy | 512 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| floor divide | 1,024 elements | 5,158.1 | 4,320.4 | 1.19× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 417.0 | 1.20× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 417.0 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 416.0 | 1.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 7,834.0 | 1.21× faster |
| Output reuse: expm1 | 8 × 3, float64 | 308.4 | 254.2 | 1.21× faster |
| Output reuse: sinh | 8 × 3, float64 | 318.8 | 262.5 | 1.21× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.0 | 1,916.5 | 1.22× faster |
| Output reuse: stack | 512 × 3, float64 | 6,145.8 | 5,041.7 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,762.5 | 5,545.9 | 1.22× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 750.0 | 1.22× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 7,458.0 | 1.22× faster |
| vecdot | 1,024 elements | 614.8 | 500.4 | 1.23× faster |
| Array method: ravel | 3 elements | 97.2 | 79.1 | 1.23× faster |
| Array method: ravel | 1,024 elements | 97.2 | 79.1 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 750.0 | 608.3 | 1.23× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,354.5 | 7,583.0 | 1.23× faster |
| Output reuse: tan | 8 × 3, float64 | 316.7 | 256.2 | 1.24× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 437.5 | 1.24× faster |
| Output reuse: sin | 8 × 3, float64 | 304.2 | 245.9 | 1.24× faster |
| Output reuse: cos | 8 × 3, float64 | 304.2 | 245.9 | 1.24× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,375.0 | 1.24× faster |
| Output reuse: log1p | 8 × 3, float64 | 341.7 | 275.0 | 1.24× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 7,542.0 | 1.24× faster |
| Output reuse: isnan | 512 × 3, float64 | 414.5 | 333.4 | 1.24× faster |
| Output reuse: isinf | 512 × 3, float64 | 420.9 | 337.5 | 1.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,875.0 | 7,917.0 | 1.25× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 7,709.0 | 1.25× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 833.0 | 1.25× faster |
| Output reuse: log | 512 × 3, float64 | 4,618.7 | 3,679.1 | 1.26× faster |
| Output reuse: arctan | 8 × 3, float64 | 337.5 | 268.7 | 1.26× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 8,020.5 | 1.26× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,352.1 | 1,070.8 | 1.26× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.5 | 8,166.0 | 1.27× faster |
| Array method: prod | 1,024 elements | 1,755.0 | 1,385.8 | 1.27× faster |
| fromiter | 1,024 elements | 11,816.9 | 9,311.5 | 1.27× faster |
| Output reuse: arccos | 8 × 3, float64 | 333.4 | 262.5 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.0 | 458.5 | 1.27× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 458.0 | 1.28× faster |
| remainder | 1,024 elements | 5,191.9 | 4,058.1 | 1.28× faster |
| arctan2 | 1,024 elements | 6,826.7 | 5,321.4 | 1.28× faster |
| mod | 1,024 elements | 5,223.1 | 4,063.3 | 1.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 875.0 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 112.5 | 87.5 | 1.29× faster |
| Arguments: fromiter count | 512 Python integers | 6,047.9 | 4,691.6 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.8 | 132.3 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 7,208.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 132.5 | 101.7 | 1.30× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,662.5 | 3,570.8 | 1.31× faster |
| Output reuse: degrees | 8 × 3, float64 | 266.7 | 204.2 | 1.31× faster |
| Output reuse: arcsin | 8 × 3, float64 | 337.5 | 258.3 | 1.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,250.0 | 7,833.0 | 1.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,333.0 | 1.31× faster |
| log | 1,024 elements | 3,246.5 | 2,472.7 | 1.31× faster |
| Array method: reshape | 1,024 elements | 143.4 | 109.0 | 1.32× faster |
| concatenate | 3 elements | 392.3 | 297.9 | 1.32× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 4,166.5 | 1.32× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,327.1 | 11,585.4 | 1.32× faster |
| cos | 1,024 elements | 2,852.5 | 2,152.6 | 1.33× faster |
| squeeze | 1 × 3 | 193.1 | 145.6 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,358.3 | 11,579.2 | 1.33× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,525.0 | 11,700.0 | 1.33× faster |
| sin | 1,024 elements | 2,774.1 | 2,083.8 | 1.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 1,750.0 | 1.33× faster |
| Output reuse: square | 512 × 3, float64 | 456.2 | 341.7 | 1.34× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 189.5 | 1.34× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,750.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 1,750.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 1,750.0 | 1.36× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,770.5 | 7,917.0 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,473.5 | 1,080.2 | 1.36× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,187.5 | 866.7 | 1.37× faster |
| Output reuse: logical not | 512 × 3, float64 | 783.3 | 570.8 | 1.37× faster |
| zeros | 1,024 elements | 243.3 | 177.0 | 1.37× faster |
| log2 | 1,024 elements | 3,299.8 | 2,400.4 | 1.37× faster |
| Output reuse: tan | 512 × 3, float64 | 4,445.8 | 3,227.1 | 1.38× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,312.5 | 3,125.0 | 1.38× faster |
| Output reuse: trunc | 512 × 3, float64 | 431.3 | 312.5 | 1.38× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,100.0 | 3,681.3 | 1.39× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,417.0 | 8,958.0 | 1.39× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 812.5 | 583.3 | 1.39× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 812.5 | 581.3 | 1.40× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.5 | 9,083.0 | 1.40× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 83.4 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,916.5 | 2,083.0 | 1.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,854.5 | 8,458.0 | 1.40× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,620.8 | 3,287.5 | 1.41× faster |
| float64 | scalar 1,024 | 87.3 | 62.1 | 1.41× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,917.0 | 6,333.0 | 1.41× faster |
| float64 | scalar 3 | 87.5 | 62.1 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 645.5 | 458.0 | 1.41× faster |
| right shift | 1,024 elements | 493.6 | 349.9 | 1.41× faster |
| concatenate | 1,024 elements | 692.9 | 490.8 | 1.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 8,583.0 | 1.41× faster |
| left shift | 1,024 elements | 467.5 | 330.8 | 1.41× faster |
| Output reuse: isfinite | 512 × 3, float64 | 412.5 | 291.6 | 1.41× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.5 | 500.0 | 1.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,333.0 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,917.0 | 6,271.0 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 508.7 | 357.4 | 1.42× faster |
| Output reuse: floor | 512 × 3, float64 | 433.3 | 304.2 | 1.42× faster |
| Output reuse: ceil | 512 × 3, float64 | 433.3 | 304.2 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,979.5 | 6,291.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.0 | 2,042.0 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 183.4 | 1.43× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,333.5 | 7,208.0 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 509.1 | 354.7 | 1.44× faster |
| nvarray | 1,024 elements | 235.1 | 162.8 | 1.44× faster |
| log10 | 1,024 elements | 3,571.5 | 2,471.7 | 1.44× faster |
| divide | 1,024 elements | 482.6 | 332.0 | 1.45× faster |
| Output reuse: round | 512 × 3, float64 | 812.5 | 558.3 | 1.46× faster |
| Arguments: transpose axes | 8 × 3, float64 | 325.0 | 223.0 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,007.7 | 1,373.0 | 1.46× faster |
| true divide | 1,024 elements | 486.2 | 332.1 | 1.46× faster |
| expm1 | 1,024 elements | 3,232.1 | 2,205.2 | 1.47× faster |
| operator.right shift | 1,024 elements | 508.5 | 346.2 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,588.3 | 1,081.2 | 1.47× faster |
| operator.left shift | 1,024 elements | 480.1 | 325.4 | 1.48× faster |
| logical xor | 1,024 elements | 971.1 | 654.0 | 1.48× faster |
| Output reuse: radians | 8 × 3, float64 | 266.7 | 179.2 | 1.49× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 8,958.0 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,603.0 | 1,076.8 | 1.49× faster |
| frombuffer.writable | 3 elements | 140.0 | 94.0 | 1.49× faster |
| frombuffer.writable | 1,024 elements | 140.2 | 94.0 | 1.49× faster |
| sinh | 1,024 elements | 3,497.1 | 2,344.0 | 1.49× faster |
| atleast 1d | 3 elements | 159.0 | 106.5 | 1.49× faster |
| Output reuse: sign | 512 × 3, float64 | 1,016.6 | 679.2 | 1.50× faster |
| atleast 1d | 1,024 elements | 158.8 | 106.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 417.0 | 1.50× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 9,062.5 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 166.0 | 1.51× faster |
| Array method: reshape | 3 elements | 143.4 | 94.9 | 1.51× faster |
| Output reuse: invert | 512 × 3, int64 | 429.1 | 283.4 | 1.51× faster |
| flip | 3 elements | 267.9 | 176.9 | 1.51× faster |
| flip | 1,024 elements | 267.9 | 176.9 | 1.51× faster |
| sin out | 512 elements | 1,770.9 | 1,168.8 | 1.52× faster |
| in-place mod | 1,024 elements | 1,958.0 | 1,291.0 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,417.0 | 6,187.5 | 1.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,417.0 | 6,167.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,291.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,437.5 | 2,250.0 | 1.53× faster |
| sqrt | 1,024 elements | 600.4 | 392.8 | 1.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,750.0 | 6,375.0 | 1.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,750.0 | 6,375.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,708.5 | 1,770.5 | 1.53× faster |
| Output reuse: divmod | 8 × 3, float64 | 833.3 | 543.8 | 1.53× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 214.5 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,687.5 | 1,750.0 | 1.54× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,104.2 | 3,973.0 | 1.54× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,733.4 | 2,429.1 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,459.0 | 2,250.0 | 1.54× faster |
| Output reuse: rint | 512 × 3, float64 | 429.2 | 279.1 | 1.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 6,333.5 | 1.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 6,333.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.0 | 2,083.0 | 1.54× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,381.2 | 3,491.6 | 1.54× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,737.5 | 3,712.5 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,479.5 | 2,250.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 1,750.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,645.5 | 1,708.5 | 1.55× faster |
| repeat | 1,024 elements | 1,274.2 | 821.0 | 1.55× faster |
| maximum | 1,024 elements | 497.1 | 319.6 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 160.5 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 2,083.0 | 1.56× faster |
| prod | 1,024 elements | 2,119.8 | 1,358.1 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.0 | 1,333.0 | 1.56× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 287.5 | 1.57× faster |
| Arguments: fromiter count | 8 Python integers | 441.7 | 281.2 | 1.57× faster |
| arccos | 1,024 elements | 4,172.8 | 2,651.0 | 1.57× faster |
| minimum | 1,024 elements | 497.1 | 315.5 | 1.58× faster |
| empty | 1,024 elements | 142.0 | 89.8 | 1.58× faster |
| iterable | 3 elements | 95.2 | 60.2 | 1.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,417.0 | 2,791.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| Output reuse: negative | 512 × 3, float64 | 450.0 | 283.4 | 1.59× faster |
| iterable | 1,024 elements | 95.4 | 60.0 | 1.59× faster |
| arctan | 1,024 elements | 3,980.0 | 2,497.5 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,333.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 1,958.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 417.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 417.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 416.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,937.5 | 1,833.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,520.5 | 2,812.5 | 1.61× faster |
| var | 1,024 elements | 5,082.1 | 3,161.3 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,959.0 | 1,833.0 | 1.61× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 541.0 | 1.62× faster |
| Output reuse: power | 8 × 3, float64 | 573.0 | 354.2 | 1.62× faster |
| nvarray | 3 elements | 123.9 | 76.5 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,125.0 | 6,250.0 | 1.62× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 920.9 | 566.7 | 1.63× faster |
| array | 3 elements | 221.8 | 135.9 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,083.0 | 6,166.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,458.5 | 6,395.5 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,834.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,750.0 | 1.64× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 458.0 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 389.6 | 237.5 | 1.64× faster |
| Output reuse: divide | 512 × 3, float64 | 666.7 | 406.2 | 1.64× faster |
| empty | 3 elements | 118.2 | 72.0 | 1.64× faster |
| multiply | 1,024 elements | 455.6 | 277.3 | 1.64× faster |
| isnan | 1,024 elements | 384.0 | 233.1 | 1.65× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 417.0 | 1.65× faster |
| var | 3 elements | 4,425.0 | 2,683.5 | 1.65× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 3,334.0 | 1.65× faster |
| zeros | 3 elements | 123.0 | 74.5 | 1.65× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 416.0 | 1.65× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 416.0 | 1.65× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,543.7 | 3,958.3 | 1.65× faster |
| power | 3 elements | 272.5 | 164.7 | 1.65× faster |
| pow | 3 elements | 272.4 | 164.6 | 1.65× faster |
| tan | 1,024 elements | 3,566.0 | 2,153.5 | 1.66× faster |
| sqrt out | 512 elements | 462.5 | 279.1 | 1.66× faster |
| Array method: flatten | 1,024 elements | 336.8 | 203.2 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,834.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 2,708.5 | 1.66× faster |
| isinf | 1,024 elements | 386.2 | 232.3 | 1.66× faster |
| subtract | 1,024 elements | 456.7 | 274.6 | 1.66× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 1,791.0 | 1.66× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 375.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 250.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 250.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 250.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,500.0 | 6,292.0 | 1.67× faster |
| square | 3 elements | 230.8 | 138.3 | 1.67× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,108.4 | 1,262.5 | 1.67× faster |
| add | 1,024 elements | 457.1 | 273.7 | 1.67× faster |
| integer mod | 1,024 elements, int64 | 1,826.1 | 1,093.4 | 1.67× faster |
| integer remainder | 1,024 elements, int64 | 1,826.1 | 1,093.1 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,792.0 | 1.67× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 641.7 | 383.3 | 1.67× faster |
| Array method: copy | 1,024 elements | 335.6 | 200.2 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,541.5 | 2,708.0 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 1,883.4 | 1,122.2 | 1.68× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 645.9 | 383.4 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 2,667.0 | 1.69× faster |
| frombuffer | 1,024 elements | 157.5 | 93.1 | 1.69× faster |
| frombuffer | 3 elements | 157.1 | 92.7 | 1.69× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,175.0 | 1,283.3 | 1.69× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 383.4 | 1.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,812.0 | 6,375.0 | 1.70× faster |
| square | 1,024 elements | 397.5 | 234.2 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 417.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 417.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.5 | 1.70× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 416.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 416.0 | 1.70× faster |
| ndim | 3 elements | 120.0 | 70.4 | 1.70× faster |
| Arguments: take clip | 8 × 3, float64 | 716.7 | 418.7 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,750.0 | 1.71× faster |
| ndim | 1,024 elements | 120.4 | 70.2 | 1.72× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 529.2 | 308.3 | 1.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,875.5 | 6,334.0 | 1.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,209.0 | 7,666.5 | 1.72× faster |
| log1p | 1,024 elements | 4,581.9 | 2,659.2 | 1.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,459.0 | 7,792.0 | 1.73× faster |
| sin out | 8 elements | 266.7 | 154.2 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,479.5 | 2,584.0 | 1.73× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 479.5 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 167.0 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 167.0 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 167.0 | 1.74× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 500.0 | 1.75× faster |
| logical not | 1,024 elements | 635.1 | 362.3 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 166.0 | 1.75× faster |
| where(condition): 2d | 8 × 2 | 445.8 | 254.1 | 1.75× faster |
| Output reuse: positive | 8 × 3, float64 | 256.2 | 145.9 | 1.76× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.9 | 154.1 | 1.76× faster |
| trunc | 3 elements | 236.3 | 134.0 | 1.76× faster |
| trunc | 1,024 elements | 407.3 | 230.4 | 1.77× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,840.3 | 1,040.8 | 1.77× faster |
| fromiter | 3 elements | 348.3 | 196.9 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,583.5 | 2,584.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,145.5 | 1,208.5 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 375.0 | 1.78× faster |
| round.decimals | 1,024 elements | 1,976.9 | 1,112.3 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 187.5 | 1.78× faster |
| linalg.norm | 1,024 elements | 818.6 | 460.4 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| Output reuse: negative | 8 × 3, float64 | 252.1 | 141.7 | 1.78× faster |
| Output reuse: right shift | 512 × 3, int64 | 645.9 | 362.5 | 1.78× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 720.8 | 404.2 | 1.78× faster |
| floor | 1,024 elements | 403.1 | 225.8 | 1.79× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,272.9 | 712.5 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 1,792.0 | 1.79× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,720.8 | 17,156.2 | 1.79× faster |
| ceil | 1,024 elements | 405.4 | 226.3 | 1.79× faster |
| Output reuse: abs | 8 × 3, float64 | 254.1 | 141.7 | 1.79× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 209.0 | 1.79× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 417.0 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 417.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 417.0 | 1.80× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 208.5 | 1.80× faster |
| where(condition): 1d | 8 elements | 262.5 | 145.8 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.5 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 416.5 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 416.0 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| Output reuse: left shift | 512 × 3, int64 | 662.5 | 366.7 | 1.81× faster |
| around.decimals | 1,024 elements | 1,969.4 | 1,090.0 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,057.9 | 1,685.0 | 1.81× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 459.0 | 1.81× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 472.9 | 260.4 | 1.82× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 137.5 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,167.0 | 1.82× faster |
| Arguments: bincount weights | 8 elements | 341.7 | 187.5 | 1.82× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.1 | 166.7 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 479.5 | 1.82× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,254.2 | 17,108.3 | 1.83× faster |
| Output reuse: fmin | 512 × 3, float64 | 804.2 | 439.6 | 1.83× faster |
| Array method: flatten | 3 elements | 174.8 | 95.4 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 687.5 | 375.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.5 | 1,750.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| isfinite | 1,024 elements | 371.7 | 202.5 | 1.84× faster |
| Array method: copy | 3 elements | 169.5 | 92.3 | 1.84× faster |
| sqrt out | 8 elements | 245.8 | 133.3 | 1.84× faster |
| Output reuse: fmax | 512 × 3, float64 | 808.3 | 437.5 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,542.0 | 1,917.0 | 1.85× faster |
| Arguments: take wrap | 8 × 3, float64 | 739.5 | 400.0 | 1.85× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 825.0 | 445.9 | 1.85× faster |
| fmax | 1,024 elements | 505.8 | 273.3 | 1.85× faster |
| fmin | 1,024 elements | 506.0 | 273.3 | 1.85× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,158.4 | 5,483.3 | 1.85× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 316.7 | 170.8 | 1.85× faster |
| arange | 1,024 elements | 427.8 | 229.3 | 1.87× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 854.5 | 458.0 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 833.3 | 445.8 | 1.87× faster |
| Output reuse: floor divide | 8 × 3, float64 | 537.5 | 287.5 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,104.5 | 1,125.0 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 133.4 | 1.87× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,529.1 | 814.6 | 1.88× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,604.5 | 1,917.0 | 1.88× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 354.0 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 354.5 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 266.7 | 141.7 | 1.88× faster |
| diagonal | 32 × 32 | 400.6 | 212.7 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| diagonal | 1 × 3 | 402.1 | 212.9 | 1.89× faster |
| rint | 1,024 elements | 389.8 | 206.3 | 1.89× faster |
| mod | 3 elements | 268.9 | 142.3 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| Output reuse: floor | 8 × 3, float64 | 252.1 | 133.3 | 1.89× faster |
| Output reuse: ceil | 8 × 3, float64 | 252.1 | 133.3 | 1.89× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| remainder | 3 elements | 269.8 | 142.1 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 416.5 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,562.5 | 1,875.0 | 1.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,666.5 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 1,708.0 | 1.90× faster |
| Output reuse: signbit | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| Output reuse: invert | 8 × 3, int64 | 254.2 | 133.3 | 1.91× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 458.5 | 1.91× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 275.0 | 1.91× faster |
| integer operator.matmul | 1,024 elements, int64 | 843.2 | 440.8 | 1.91× faster |
| Output reuse: subtract | 512 × 3, float64 | 587.5 | 306.3 | 1.92× faster |
| fmin.different | 1,024 elements | 481.9 | 251.2 | 1.92× faster |
| Output reuse: add | 512 × 3, float64 | 591.6 | 308.3 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,166.5 | 1,645.5 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,208.0 | 1,667.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,166.0 | 1,125.0 | 1.93× faster |
| normalize | 1,024 elements | 1,448.2 | 750.8 | 1.93× faster |
| Output reuse: multiply | 512 × 3, float64 | 587.5 | 304.2 | 1.93× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.9 | 243.8 | 1.93× faster |
| integer add | 1,024 elements, int64 | 452.6 | 234.3 | 1.93× faster |
| integer abs | 1,024 elements, int64 | 407.7 | 210.9 | 1.93× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 333.5 | 1.94× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,521.0 | 2,334.0 | 1.94× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 133.3 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 133.3 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 133.3 | 1.94× faster |
| atleast 2d | 3 elements | 302.7 | 156.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,125.0 | 1.94× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,604.5 | 1.95× faster |
| add | 3 elements | 261.2 | 133.9 | 1.95× faster |
| integer subtract | 1,024 elements, int64 | 451.1 | 231.0 | 1.95× faster |
| Output reuse: take | 8 × 3, float64 | 1,054.1 | 539.6 | 1.95× faster |
| atleast 2d | 1,024 elements | 303.3 | 155.2 | 1.95× faster |
| copysign | 3 elements | 258.1 | 131.9 | 1.96× faster |
| negative | 1,024 elements | 406.2 | 207.5 | 1.96× faster |
| bitwise or | 1,024 elements | 449.3 | 229.5 | 1.96× faster |
| size | 1,024 elements | 144.4 | 73.7 | 1.96× faster |
| subtract | 3 elements | 260.2 | 132.8 | 1.96× faster |
| bitwise and | 1,024 elements | 450.3 | 229.8 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,084.0 | 2,084.0 | 1.96× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 318.7 | 162.5 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,041.0 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,664.6 | 17,150.0 | 1.96× faster |
| bitwise xor | 1,024 elements | 452.0 | 230.1 | 1.96× faster |
| multiply | 3 elements | 259.6 | 132.1 | 1.97× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 241.7 | 1.97× faster |
| fabs | 3 elements | 230.2 | 116.9 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,104.5 | 2,083.0 | 1.97× faster |
| absolute | 1,024 elements | 406.7 | 206.3 | 1.97× faster |
| bincount | 3 elements | 235.4 | 119.4 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,166.0 | 1,604.5 | 1.97× faster |
| size | 3 elements | 144.8 | 73.3 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,770.5 | 5,958.0 | 1.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 1,750.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 1,750.0 | 1.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.0 | 1,791.0 | 1.98× faster |
| empty like | 3 elements | 178.5 | 90.2 | 1.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,981.3 | 17,120.8 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,145.5 | 1,584.0 | 1.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,479.5 | 1,750.0 | 1.99× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,629.2 | 3,333.3 | 1.99× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,895.5 | 1,958.0 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,708.0 | 5,875.0 | 1.99× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 334.0 | 1.99× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 334.0 | 2.00× faster |
| integer negative | 1,024 elements, int64 | 411.9 | 206.4 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,479.5 | 5,750.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 354.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.0 | 1,583.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,167.0 | 1,083.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| integer positive | 1,024 elements, int64 | 405.9 | 202.5 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| interp.periodic | 1,024 elements | 21,719.4 | 10,820.8 | 2.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,604.5 | 2,291.5 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,729.5 | 5,833.0 | 2.01× faster |
| arcsinh | 3 elements | 250.2 | 124.4 | 2.01× faster |
| abs | 1,024 elements | 410.1 | 203.9 | 2.01× faster |
| degrees | 3 elements | 228.5 | 113.6 | 2.01× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 1,479.5 | 2.01× faster |
| integer divmod | 1,024 elements, int64 | 2,222.4 | 1,102.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,395.5 | 5,645.5 | 2.02× faster |
| arcsin | 1,024 elements | 4,517.7 | 2,238.1 | 2.02× faster |
| operator.divmod | 1,024 elements | 2,244.5 | 1,110.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,375.0 | 5,625.0 | 2.02× faster |
| rad2deg | 3 elements | 230.9 | 113.9 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 1,459.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,458.5 | 2.03× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,222.9 | 1,095.8 | 2.03× faster |
| logical or | 3 elements | 261.4 | 128.8 | 2.03× faster |
| copy | 1,024 elements | 444.2 | 218.7 | 2.03× faster |
| integer operator.negative | 1,024 elements, int64 | 414.1 | 203.8 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,450.0 | 2,187.5 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,167.0 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,792.0 | 5,791.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.0 | 1,084.0 | 2.04× faster |
| integer absolute | 1,024 elements, int64 | 406.4 | 199.5 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,104.5 | 2.04× faster |
| integer equal | 1,024 elements, int64 | 432.0 | 211.9 | 2.04× faster |
| integer less | 1,024 elements, int64 | 433.0 | 212.2 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,000.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 1,000.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| integer operator.subtract | 1,024 elements, int64 | 462.6 | 226.4 | 2.04× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 579.1 | 283.4 | 2.04× faster |
| integer multiply | 1,024 elements, int64 | 727.6 | 355.7 | 2.05× faster |
| integer operator.add | 1,024 elements, int64 | 466.1 | 227.6 | 2.05× faster |
| fmin | 3 elements | 266.7 | 130.2 | 2.05× faster |
| integer less equal | 1,024 elements, int64 | 434.7 | 212.2 | 2.05× faster |
| fmax | 3 elements | 265.8 | 129.6 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 833.0 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,708.0 | 2,292.0 | 2.05× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 375.0 | 2.05× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 375.0 | 2.05× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 375.0 | 2.05× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 466.3 | 226.7 | 2.06× faster |
| integer greater | 1,024 elements, int64 | 436.8 | 212.1 | 2.06× faster |
| integer greater equal | 1,024 elements, int64 | 436.5 | 211.9 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,417.0 | 5,542.0 | 2.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,630.8 | 789.8 | 2.06× faster |
| deg2rad | 3 elements | 228.4 | 110.5 | 2.07× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 467.5 | 225.9 | 2.07× faster |
| nanmax | 1,024 elements, finite/NaN | 1,633.7 | 789.2 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| power | 1,024 elements | 7,678.9 | 3,691.3 | 2.08× faster |
| pow | 1,024 elements | 7,681.5 | 3,691.7 | 2.08× faster |
| radians | 3 elements | 231.4 | 111.2 | 2.08× faster |
| arange | 3 elements | 259.3 | 124.5 | 2.08× faster |
| logical xor | 3 elements | 258.0 | 123.8 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 979.5 | 2.08× faster |
| operator.xor | 1,024 elements | 471.7 | 226.2 | 2.09× faster |
| signbit | 1,024 elements | 355.6 | 170.4 | 2.09× faster |
| integer not equal | 1,024 elements, int64 | 445.0 | 212.9 | 2.09× faster |
| Output reuse: fabs | 8 × 3, float64 | 279.1 | 133.4 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 458.0 | 2.09× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,708.0 | 5,584.0 | 2.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,708.5 | 5,583.0 | 2.10× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 350.0 | 166.7 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 833.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,645.5 | 2,209.0 | 2.10× faster |
| arcsin | 3 elements | 240.6 | 114.4 | 2.10× faster |
| Output reuse: concatenate | 8 × 3, float64 | 587.5 | 279.2 | 2.10× faster |
| floor divide | 3 elements | 270.2 | 128.4 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,895.5 | 1,375.0 | 2.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 228.3 | 108.4 | 2.11× faster |
| integer operator.positive | 1,024 elements, int64 | 412.5 | 195.8 | 2.11× faster |
| integer operator.absolute | 1,024 elements, int64 | 411.8 | 195.4 | 2.11× faster |
| Array protocol: pickle | 3 int64 elements | 2,804.4 | 1,329.9 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,458.5 | 5,416.5 | 2.12× faster |
| 3D vector subtraction | pre-existing rows | 272.5 | 128.6 | 2.12× faster |
| Output reuse: sum | 512 × 3, float64 | 4,185.4 | 1,975.0 | 2.12× faster |
| log1p | 3 elements | 241.7 | 114.0 | 2.12× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 583.4 | 275.0 | 2.12× faster |
| integer operator.multiply | 1,024 elements, int64 | 743.5 | 350.4 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 334.0 | 2.12× faster |
| bitwise invert | 1,024 elements | 403.9 | 190.2 | 2.12× faster |
| invert | 1,024 elements | 405.3 | 190.8 | 2.12× faster |
| integer operator.equal | 1,024 elements, int64 | 447.2 | 210.4 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.0 | 333.0 | 2.13× faster |
| bitwise not | 1,024 elements | 406.5 | 191.1 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,437.5 | 5,375.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 959.0 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 709.0 | 333.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 958.5 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,708.5 | 2,208.5 | 2.13× faster |
| Output reuse: right shift | 8 × 3, int64 | 470.8 | 220.8 | 2.13× faster |
| integer operator.less | 1,024 elements, int64 | 449.0 | 210.5 | 2.13× faster |
| integer operator.less equal | 1,024 elements, int64 | 449.1 | 210.5 | 2.13× faster |
| Array method: astype | 3 elements | 213.3 | 99.9 | 2.14× faster |
| 2D vector subtraction | pre-existing rows | 270.9 | 126.8 | 2.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,750.0 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,458.0 | 5,334.0 | 2.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,827.1 | 850.0 | 2.15× faster |
| Array method: max | 1,024 elements | 468.3 | 217.8 | 2.15× faster |
| integer operator.greater | 1,024 elements, int64 | 452.5 | 210.3 | 2.15× faster |
| integer operator.greater equal | 1,024 elements, int64 | 453.3 | 210.6 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,333.0 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 791.5 | 2.16× faster |
| log | 3 elements | 238.5 | 110.4 | 2.16× faster |
| Arguments: index range | 512 × 3, float64 | 16,804.2 | 7,775.0 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,645.5 | 4,000.0 | 2.16× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,041.0 | 2.16× faster |
| rint | 3 elements | 225.8 | 104.4 | 2.16× faster |
| 3D vector addition | pre-existing rows | 276.5 | 127.8 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 5,312.5 | 2.16× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,500.0 | 2.17× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 758.4 | 350.0 | 2.17× faster |
| sign | 1,024 elements | 980.7 | 452.5 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,041.0 | 4,167.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,958.0 | 4,125.0 | 2.17× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.9 | 216.7 | 2.17× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.5 | 128.1 | 2.17× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.8 | 211.2 | 2.18× faster |
| sinh | 3 elements | 240.8 | 110.6 | 2.18× faster |
| 2D vector addition | pre-existing rows | 276.0 | 126.5 | 2.18× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 995.8 | 456.2 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D vector component-wise multiplication | pre-existing rows | 276.5 | 126.5 | 2.19× faster |
| Array method: min | 1,024 elements | 469.6 | 214.4 | 2.19× faster |
| log2 | 3 elements | 238.1 | 108.7 | 2.19× faster |
| arctan | 3 elements | 240.4 | 109.6 | 2.19× faster |
| log10 | 3 elements | 238.5 | 108.7 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 209.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,708.0 | 3,958.0 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| expm1 | 3 elements | 237.7 | 107.7 | 2.21× faster |
| unique | 1,024 elements | 13,542.1 | 6,125.3 | 2.21× faster |
| exp | 3 elements | 236.0 | 106.5 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,292.0 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 201.5 | 90.4 | 2.23× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 354.5 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 354.5 | 2.23× faster |
| integer operator.invert | 1,024 elements, int64 | 415.7 | 186.3 | 2.23× faster |
| random.rand | 1,024 elements | 3,771.7 | 1,687.1 | 2.24× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 791.5 | 354.0 | 2.24× faster |
| Array method: all | 1,024 elements | 1,057.6 | 473.0 | 2.24× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 284.8 | 127.1 | 2.24× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,064.6 | 920.8 | 2.24× faster |
| fmin.different | 3 elements | 242.7 | 108.1 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,020.5 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 937.5 | 417.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,687.5 | 750.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 1,292.0 | 2.26× faster |
| logical and | 1,024 elements | 1,054.3 | 465.4 | 2.27× faster |
| Output reuse: var | 512 × 3, float64 | 12,950.0 | 5,714.5 | 2.27× faster |
| empty like | 1,024 elements | 207.5 | 91.5 | 2.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,270.5 | 1,000.0 | 2.27× faster |
| divide | 3 elements | 252.1 | 111.0 | 2.27× faster |
| shape | 1,024 elements | 135.0 | 59.4 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,042.0 | 2.28× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 1,042.0 | 2.28× faster |
| true divide | 3 elements | 253.5 | 111.0 | 2.28× faster |
| shape | 3 elements | 134.8 | 59.0 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 1,167.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,291.5 | 1,000.0 | 2.29× faster |
| floor | 3 elements | 230.2 | 100.4 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,770.5 | 1,208.0 | 2.29× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,129.2 | 8,727.1 | 2.31× faster |
| integer negative | 3 elements, int64 | 230.7 | 99.7 | 2.31× faster |
| integer true divide | 1,024 elements, int64 | 1,574.3 | 680.3 | 2.31× faster |
| integer divide | 1,024 elements, int64 | 1,574.2 | 680.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,187.5 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 1,167.0 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 1,041.0 | 2.32× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,114.5 | 3,495.8 | 2.32× faster |
| Output reuse: divide | 8 × 3, float64 | 387.5 | 166.7 | 2.32× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,225.0 | 5,683.3 | 2.33× faster |
| squared distance | 1,024 elements | 977.8 | 419.9 | 2.33× faster |
| Output reuse: vecdot | 8 × 3, float64 | 587.5 | 252.1 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,166.5 | 1,354.5 | 2.34× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,266.6 | 541.6 | 2.34× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,377.0 | 587.5 | 2.34× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,104.5 | 1,750.0 | 2.35× faster |
| Arguments: tobytes order | 8 × 3, float64 | 254.2 | 108.3 | 2.35× faster |
| operator.divmod | 3 elements | 615.3 | 262.1 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 979.5 | 417.0 | 2.35× faster |
| vstack | 1,024 elements | 1,466.7 | 624.4 | 2.35× faster |
| copy | 3 elements | 278.8 | 118.5 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 1,770.5 | 2.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,167.0 | 2.36× faster |
| ceil | 3 elements | 235.0 | 99.7 | 2.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,750.0 | 2.36× faster |
| sign | 3 elements | 237.6 | 100.8 | 2.36× faster |
| integer abs | 3 elements, int64 | 232.9 | 98.8 | 2.36× faster |
| Output reuse: std | 512 × 3, float64 | 13,481.3 | 5,716.7 | 2.36× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 1,145.5 | 2.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,586.7 | 671.1 | 2.36× faster |
| Output reuse: minimum | 8 × 3, float64 | 404.1 | 170.9 | 2.36× faster |
| signbit | 3 elements | 228.5 | 96.5 | 2.37× faster |
| isnan | 3 elements | 234.0 | 98.7 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 791.0 | 333.5 | 2.37× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,333.0 | 2.38× faster |
| arctan2 | 3 elements | 268.5 | 113.0 | 2.38× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,843.7 | 5,404.2 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| integer absolute | 3 elements, int64 | 233.1 | 98.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,083.5 | 2.38× faster |
| integer divmod | 3 elements, int64 | 603.7 | 253.0 | 2.39× faster |
| Output reuse: hypot | 8 × 3, float64 | 437.5 | 183.3 | 2.39× faster |
| isinf | 3 elements | 233.5 | 97.7 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.5 | 1,167.0 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 209.0 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 209.0 | 2.39× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,037.5 | 433.3 | 2.39× faster |
| integer positive | 3 elements, int64 | 233.5 | 97.4 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.5 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,875.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 312.5 | 2.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 312.5 | 2.40× faster |
| result type | 3 elements | 134.6 | 56.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| minimum | 3 elements | 260.1 | 108.2 | 2.40× faster |
| arccos | 3 elements | 234.5 | 97.5 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,020.5 | 3,750.0 | 2.41× faster |
| isfinite | 3 elements | 234.2 | 97.3 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 2,250.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,979.5 | 3,729.5 | 2.41× faster |
| result type | 1,024 elements | 134.8 | 55.9 | 2.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.5 | 1,000.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 604.5 | 250.0 | 2.42× faster |
| maximum | 3 elements | 260.7 | 107.5 | 2.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,750.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,458.0 | 1,833.0 | 2.43× faster |
| positive | 3 elements | 235.7 | 96.9 | 2.43× faster |
| Arguments: var correction | 512 × 3, float64 | 13,329.2 | 5,477.1 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,625.0 | 3,541.5 | 2.44× faster |
| Output reuse: multiply | 8 × 3, float64 | 395.9 | 162.5 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 333.0 | 2.44× faster |
| bitwise not | 3 elements | 229.3 | 93.8 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,667.0 | 3,542.0 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 834.0 | 2.45× faster |
| tan | 3 elements | 236.1 | 96.4 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.5 | 833.0 | 2.45× faster |
| sin | 3 elements | 236.1 | 96.0 | 2.46× faster |
| transpose | 16 × 64 | 236.9 | 96.3 | 2.46× faster |
| bitwise invert | 3 elements | 231.5 | 94.1 | 2.46× faster |
| cos | 3 elements | 236.5 | 96.1 | 2.46× faster |
| Output reuse: fmax | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| integer floor divide | 3 elements, int64 | 256.5 | 104.2 | 2.46× faster |
| integer pow | 3 elements, int64 | 256.1 | 103.9 | 2.46× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,745.9 | 5,566.6 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,416.0 | 2.47× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,389.6 | 5,410.5 | 2.47× faster |
| transpose | 1 × 3 | 238.1 | 96.2 | 2.48× faster |
| invert | 3 elements | 233.7 | 94.4 | 2.48× faster |
| integer power | 3 elements, int64 | 257.5 | 103.9 | 2.48× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,042.0 | 2.48× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,583.5 | 1,041.5 | 2.48× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,041.0 | 2.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,208.0 | 2.48× faster |
| unravel index | 3 elements | 458.3 | 184.4 | 2.49× faster |
| Output reuse: maximum | 8 × 3, float64 | 404.1 | 162.5 | 2.49× faster |
| Output reuse: add | 8 × 3, float64 | 414.6 | 166.7 | 2.49× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.2 | 162.5 | 2.49× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 1,020.5 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,917.0 | 2,375.0 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.5 | 2.50× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 583.4 | 233.4 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| Output reuse: round | 8 × 3, float64 | 620.8 | 248.0 | 2.50× faster |
| Arguments: std correction | 512 × 3, float64 | 13,679.2 | 5,460.4 | 2.51× faster |
| Arguments: reshape copy | 512 × 3, float64 | 908.4 | 362.5 | 2.51× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.4 | 162.5 | 2.51× faster |
| Output reuse: minimum | 512 × 3, float64 | 966.7 | 383.3 | 2.52× faster |
| Output reuse: clip | 512 × 3, float64 | 2,250.0 | 891.7 | 2.52× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,520.5 | 1,791.0 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,209.0 | 875.0 | 2.52× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 158.4 | 2.53× faster |
| unique: return counts | 512 elements | 7,529.2 | 2,979.1 | 2.53× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,835.4 | 2,702.0 | 2.53× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 383.3 | 2.53× faster |
| column stack | 1,024 elements | 1,847.5 | 729.2 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 312.5 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 312.5 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,167.0 | 2.54× faster |
| isscalar | 1,024 elements | 467.7 | 184.4 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,541.5 | 1,395.5 | 2.54× faster |
| integer operator.negative | 3 elements, int64 | 242.2 | 95.4 | 2.54× faster |
| logical and | 3 elements | 261.4 | 102.9 | 2.54× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 1,000.0 | 2.54× faster |
| Arguments: astype dtype | 8 × 3, float64 | 243.8 | 95.9 | 2.54× faster |
| nonzero | 3 elements | 337.1 | 132.5 | 2.54× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 427.1 | 2.55× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,445.8 | 566.6 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,583.0 | 1,791.0 | 2.56× faster |
| Arguments: interp period | 512 elements | 9,529.1 | 3,722.9 | 2.56× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 1,041.0 | 2.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 854.5 | 333.0 | 2.57× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,250.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 875.0 | 2.57× faster |
| count nonzero | 3 elements | 169.8 | 66.0 | 2.57× faster |
| integer operator.invert | 3 elements, int64 | 243.2 | 94.5 | 2.57× faster |
| integer operator.absolute | 3 elements, int64 | 244.7 | 95.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.0 | 2.58× faster |
| isscalar | 3 elements | 467.1 | 181.2 | 2.58× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.4 | 158.3 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,000.0 | 2.58× faster |
| logical not | 3 elements | 235.2 | 91.0 | 2.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 1,208.0 | 2.59× faster |
| integer remainder | 3 elements, int64 | 256.6 | 99.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,625.0 | 5,250.0 | 2.60× faster |
| bincount | 1,024 elements | 1,549.2 | 596.5 | 2.60× faster |
| integer mod | 3 elements, int64 | 256.9 | 98.9 | 2.60× faster |
| integer operator.positive | 3 elements, int64 | 245.0 | 94.1 | 2.60× faster |
| integer greater equal | 3 elements, int64 | 259.6 | 99.6 | 2.61× faster |
| integer equal | 3 elements, int64 | 259.0 | 99.2 | 2.61× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,020.5 | 2.61× faster |
| hypot | 3 elements | 259.8 | 99.3 | 2.62× faster |
| integer greater | 3 elements, int64 | 258.8 | 98.9 | 2.62× faster |
| left shift | 3 elements | 259.7 | 99.2 | 2.62× faster |
| integer not equal | 3 elements, int64 | 259.7 | 99.2 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,270.5 | 5,062.5 | 2.62× faster |
| 2D vector unary plus | pre-existing rows | 244.6 | 93.3 | 2.62× faster |
| 3D vector component-wise division | pre-existing rows | 268.0 | 102.2 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,667.0 | 5,208.0 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 1,000.0 | 2.62× faster |
| integer add | 3 elements, int64 | 259.1 | 98.7 | 2.63× faster |
| integer less | 3 elements, int64 | 261.0 | 99.4 | 2.63× faster |
| integer less equal | 3 elements, int64 | 260.6 | 99.2 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 333.0 | 2.63× faster |
| integer multiply | 3 elements, int64 | 259.3 | 98.6 | 2.63× faster |
| right shift | 3 elements | 258.6 | 98.3 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 604.5 | 229.5 | 2.63× faster |
| less | 3 elements | 262.5 | 99.6 | 2.64× faster |
| integer subtract | 3 elements, int64 | 256.4 | 97.2 | 2.64× faster |
| 3D vector unary plus | pre-existing rows | 245.9 | 93.2 | 2.64× faster |
| Array method: sum | 1,024 elements | 571.8 | 216.7 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 770.5 | 292.0 | 2.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,104.5 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,333.5 | 5,042.0 | 2.64× faster |
| bitwise and | 3 elements | 257.8 | 97.4 | 2.65× faster |
| not equal | 3 elements | 263.6 | 99.2 | 2.66× faster |
| unravel index | 1,024 elements | 1,848.1 | 695.4 | 2.66× faster |
| bitwise or | 3 elements | 258.9 | 97.3 | 2.66× faster |
| Output reuse: mean | 512 × 3, float64 | 5,258.4 | 1,975.0 | 2.66× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 1,000.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 1,000.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 1,000.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 1,000.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 1,000.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 1,000.0 | 2.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 137.5 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| equal | 3 elements | 265.1 | 99.4 | 2.67× faster |
| bitwise xor | 3 elements | 260.6 | 97.7 | 2.67× faster |
| copysign | 1,024 elements | 702.9 | 263.5 | 2.67× faster |
| less equal | 3 elements | 264.4 | 99.1 | 2.67× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,814.5 | 679.2 | 2.67× faster |
| reshape | 1,024 elements | 405.6 | 151.7 | 2.67× faster |
| searchsorted | 1,024 elements | 8,110.2 | 3,032.9 | 2.67× faster |
| 2D vector component-wise division | pre-existing rows | 267.0 | 99.8 | 2.68× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 379.2 | 141.7 | 2.68× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,583.3 | 3,204.1 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,125.0 | 792.0 | 2.68× faster |
| Output reuse: copysign | 8 × 3, float64 | 391.7 | 145.8 | 2.69× faster |
| count nonzero | 1,024 elements | 516.3 | 191.9 | 2.69× faster |
| integer maximum | 3 elements, int64 | 255.9 | 95.1 | 2.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 2,250.0 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.5 | 2,250.0 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,062.5 | 2.71× faster |
| integer minimum | 3 elements, int64 | 256.8 | 94.9 | 2.71× faster |
| negative | 3 elements | 235.7 | 87.1 | 2.71× faster |
| integer operator.power | 3 elements, int64 | 268.9 | 99.3 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| greater equal | 3 elements | 270.2 | 99.7 | 2.71× faster |
| Output reuse: positive | 512 × 3, float64 | 779.2 | 287.5 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| operator.floordiv | 3 elements | 276.1 | 101.6 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 1,042.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,712.5 | 629.2 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,062.0 | 4,792.0 | 2.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,704.2 | 625.0 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,708.0 | 4,291.5 | 2.73× faster |
| greater | 3 elements | 269.8 | 98.8 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,250.0 | 1,187.5 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| absolute | 3 elements | 235.8 | 86.1 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,604.5 | 4,959.0 | 2.74× faster |
| 3D vector absolute value | pre-existing rows | 238.3 | 86.8 | 2.75× faster |
| 2D vector absolute value | pre-existing rows | 237.4 | 86.4 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 916.5 | 333.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 333.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 333.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,666.5 | 4,958.5 | 2.76× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 770.5 | 2.76× faster |
| diag | 32 elements | 908.5 | 329.4 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,791.0 | 4,270.5 | 2.76× faster |
| abs | 3 elements | 238.1 | 86.1 | 2.77× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,187.5 | 791.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,375.0 | 4,833.0 | 2.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.0 | 375.0 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,333.0 | 4,792.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,333.0 | 4,792.0 | 2.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,167.0 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 209.0 | 2.79× faster |
| integer pow | 1,024 elements, int64 | 1,815.3 | 650.0 | 2.79× faster |
| integer power | 1,024 elements, int64 | 1,815.6 | 649.7 | 2.79× faster |
| sqrt | 3 elements | 228.4 | 81.7 | 2.80× faster |
| integer operator.equal | 3 elements, int64 | 272.9 | 97.6 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.5 | 208.5 | 2.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 933.4 | 333.4 | 2.80× faster |
| integer operator.greater equal | 3 elements, int64 | 274.4 | 98.0 | 2.80× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,204.1 | 429.2 | 2.81× faster |
| column stack | 3 elements | 1,064.6 | 379.0 | 2.81× faster |
| integer operator.greater | 3 elements, int64 | 275.0 | 97.9 | 2.81× faster |
| integer operator.less | 3 elements, int64 | 275.5 | 98.0 | 2.81× faster |
| bool | scalar 1,024 | 160.4 | 56.9 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,416.5 | 4,750.0 | 2.82× faster |
| integer operator.not equal | 3 elements, int64 | 275.7 | 97.6 | 2.82× faster |
| round.decimals | 3 elements | 1,450.2 | 513.3 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,354.5 | 833.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 854.5 | 2.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 708.0 | 250.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,187.5 | 1,125.0 | 2.83× faster |
| integer operator.less equal | 3 elements, int64 | 276.5 | 97.5 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,042.0 | 2.84× faster |
| bool | scalar 3 | 160.4 | 56.5 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,083.5 | 4,604.5 | 2.84× faster |
| matmul | 1,024 elements | 659.6 | 232.1 | 2.84× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 979.5 | 2.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 833.0 | 2.85× faster |
| Output reuse: equal | 8 × 3, float64 | 404.2 | 141.7 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| vstack | 3 elements | 1,149.4 | 402.9 | 2.85× faster |
| Output reuse: greater equal | 8 × 3, float64 | 404.2 | 141.6 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 292.0 | 2.86× faster |
| Array method: astype | 1,024 elements | 648.6 | 226.6 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| Array method: max | 3 elements | 375.3 | 131.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 770.5 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| integer operator.remainder | 3 elements, int64 | 267.3 | 93.2 | 2.87× faster |
| integer operator.bitwise and | 3 elements, int64 | 273.9 | 95.5 | 2.87× faster |
| diff | 1,024 elements | 1,328.8 | 463.3 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.5 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.5 | 2.87× faster |
| Arguments: bincount weights | 512 elements | 1,627.1 | 566.7 | 2.87× faster |
| distance | 1,024 elements | 1,299.0 | 452.0 | 2.87× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 958.0 | 333.0 | 2.88× faster |
| Arguments: tobytes order | 512 × 3, float64 | 887.5 | 308.3 | 2.88× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,404.1 | 487.5 | 2.88× faster |
| Output reuse: greater | 8 × 3, float64 | 408.3 | 141.7 | 2.88× faster |
| Output reuse: not equal | 8 × 3, float64 | 408.4 | 141.7 | 2.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.5 | 750.0 | 2.89× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 959.0 | 2.89× faster |
| integer operator.subtract | 3 elements, int64 | 269.8 | 93.3 | 2.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,000.0 | 345.8 | 2.89× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.7 | 94.6 | 2.89× faster |
| integer operator.power | 1,024 elements, int64 | 1,828.7 | 632.0 | 2.89× faster |
| stack | 1,024 elements | 1,590.3 | 549.6 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 792.0 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| around.decimals | 3 elements | 1,426.9 | 491.9 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 833.0 | 2.90× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,029.2 | 354.2 | 2.91× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 238.7 | 82.1 | 2.91× faster |
| Arguments: index range | 8 × 3, float64 | 1,225.0 | 420.9 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.5 | 2.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,916.0 | 1,000.0 | 2.92× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 950.0 | 325.0 | 2.92× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,608.3 | 550.0 | 2.92× faster |
| integer operator.add | 3 elements, int64 | 274.9 | 94.0 | 2.92× faster |
| operator.right shift | 3 elements | 275.6 | 94.2 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 270.5 | 2.93× faster |
| Output reuse: less | 8 × 3, float64 | 408.3 | 139.5 | 2.93× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,400.0 | 1,158.3 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,458.0 | 4,583.0 | 2.94× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,638.8 | 6,686.9 | 2.94× faster |
| Output reuse: less equal | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| integer operator.multiply | 3 elements, int64 | 277.1 | 94.1 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 792.0 | 2.95× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,864.6 | 4,027.1 | 2.95× faster |
| fliplr | 3 elements | 228.3 | 77.3 | 2.95× faster |
| random.uniform | 1,024 elements | 5,103.3 | 1,724.8 | 2.96× faster |
| operator.left shift | 3 elements | 278.0 | 93.9 | 2.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,354.5 | 792.0 | 2.97× faster |
| Array method: min | 3 elements | 376.2 | 126.5 | 2.97× faster |
| Array protocol: iter | 1,024 int64 elements | 19,874.6 | 6,682.5 | 2.97× faster |
| operator.xor | 3 elements | 279.4 | 93.9 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,396.0 | 4,500.0 | 2.98× faster |
| fliplr | 1,024 elements | 229.6 | 77.1 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,042.0 | 4,375.0 | 2.98× faster |
| Arguments: reshape copy | 8 × 3, float64 | 683.4 | 229.2 | 2.98× faster |
| dot | 1,024 elements | 504.9 | 169.3 | 2.98× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,454.1 | 487.5 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,083.5 | 4,375.0 | 2.99× faster |
| Output reuse: stack | 8 × 3, float64 | 1,552.1 | 518.7 | 2.99× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| reshape | 3 elements | 413.7 | 137.9 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 625.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,500.0 | 500.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 220.8 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place right shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| array | 1,024 elements | 20,031.9 | 6,654.2 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| linalg.det | 32 × 32 | 4,822.9 | 1,600.8 | 3.01× faster |
| determinant | 32 × 32 | 4,828.0 | 1,601.3 | 3.02× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,725.0 | 1,562.5 | 3.02× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.5 | 3,292.0 | 3.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 3,167.0 | 3.03× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.5 | 1,083.0 | 3.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,083.0 | 3.04× faster |
| take | 1,024 elements | 2,898.1 | 951.3 | 3.05× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 833.0 | 3.05× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 758.3 | 248.0 | 3.06× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,145.5 | 3.06× faster |
| broadcast arrays | 3 elements | 758.7 | 247.1 | 3.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,666.5 | 542.0 | 3.07× faster |
| broadcast arrays | 1,024 elements | 761.0 | 246.9 | 3.08× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,152.1 | 695.8 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,229.5 | 3.10× faster |
| 3D vector negation | pre-existing rows | 245.8 | 79.3 | 3.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,334.0 | 750.0 | 3.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.5 | 1,104.5 | 3.11× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,212.5 | 710.4 | 3.11× faster |
| diag | 3 elements | 664.2 | 213.1 | 3.12× faster |
| Array method: prod | 3 elements | 434.4 | 139.2 | 3.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,645.5 | 1,167.0 | 3.12× faster |
| random.rand | 3 elements | 345.6 | 110.6 | 3.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,562.5 | 500.0 | 3.12× faster |
| positive | 1,024 elements | 634.0 | 202.6 | 3.13× faster |
| 2D vector negation | pre-existing rows | 245.9 | 78.5 | 3.13× faster |
| flatnonzero | 3 elements | 581.7 | 185.6 | 3.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,437.5 | 458.5 | 3.14× faster |
| less | 1,024 elements | 668.5 | 213.0 | 3.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.0 | 584.0 | 3.14× faster |
| array equiv | 3 elements | 923.1 | 294.0 | 3.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,834.0 | 583.0 | 3.15× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,658.3 | 527.1 | 3.15× faster |
| not equal | 1,024 elements | 669.3 | 212.7 | 3.15× faster |
| Arguments: ones like shape | 512 × 3, float64 | 970.8 | 308.3 | 3.15× faster |
| less equal | 1,024 elements | 668.6 | 212.3 | 3.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,708.0 | 542.0 | 3.15× faster |
| equal | 1,024 elements | 669.8 | 212.3 | 3.15× faster |
| hstack | 1,024 elements | 1,163.3 | 368.7 | 3.16× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,837.5 | 581.3 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,162.5 | 683.3 | 3.16× faster |
| inner | 1,024 elements | 600.2 | 189.6 | 3.17× faster |
| greater | 1,024 elements | 674.5 | 213.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| sort | 3 elements, non-monotonic | 520.2 | 163.8 | 3.18× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.8 | 352.1 | 3.18× faster |
| squared length | 1,024 elements | 519.2 | 163.0 | 3.19× faster |
| greater equal | 1,024 elements | 676.4 | 212.3 | 3.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 625.0 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 833.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,291.6 | 1,025.0 | 3.21× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,167.0 | 3.21× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,333.3 | 1,970.9 | 3.21× faster |
| in-place power | 3 elements | 270.5 | 84.0 | 3.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 983.3 | 304.2 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 979.5 | 3.23× faster |
| frombuffer.offset | 1,024 elements | 318.5 | 98.5 | 3.23× faster |
| eye | 32 × 32 | 975.0 | 300.8 | 3.24× faster |
| Arguments: unique equal nan | 512 elements | 7,545.9 | 2,325.0 | 3.25× faster |
| in-place power | 1,024 elements | 812.5 | 250.0 | 3.25× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,062.5 | 3.26× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 959.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 541.0 | 166.0 | 3.26× faster |
| frombuffer.offset | 3 elements | 320.4 | 98.3 | 3.26× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 958.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.0 | 3.27× faster |
| ix  | 1,024 elements | 1,290.4 | 394.0 | 3.28× faster |
| Output reuse: clip | 8 × 3, float64 | 1,208.4 | 368.7 | 3.28× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,146.0 | 958.5 | 3.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,041.0 | 3.28× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,000.0 | 304.1 | 3.29× faster |
| Array protocol: repr | 1,024 int64 elements | 14,040.0 | 4,260.2 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,229.0 | 979.5 | 3.30× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 1,041.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,791.5 | 542.0 | 3.31× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,172.9 | 1,564.6 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,792.0 | 542.0 | 3.31× faster |
| moveaxis | 1 × 3 | 1,560.6 | 471.9 | 3.31× faster |
| all | 1,024 elements | 1,456.7 | 440.1 | 3.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 541.0 | 3.31× faster |
| moveaxis | 16 × 64 | 1,570.2 | 472.7 | 3.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,041.0 | 3.32× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,041.0 | 3.32× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,041.0 | 3.32× faster |
| cumprod | 1,024 elements | 4,469.8 | 1,342.7 | 3.33× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,133.4 | 337.5 | 3.36× faster |
| Array protocol: iter | 3 int64 elements | 420.9 | 125.1 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,750.0 | 1,708.5 | 3.37× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 979.5 | 291.0 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,104.0 | 1,812.5 | 3.37× faster |
| array equiv | 1,024 elements | 1,369.0 | 406.3 | 3.37× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,172.9 | 348.0 | 3.37× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,725.0 | 1,400.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,833.0 | 542.0 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,834.0 | 542.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,979.0 | 584.0 | 3.39× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,834.0 | 541.0 | 3.39× faster |
| Arguments: index tuple | 8 × 3, float64 | 933.3 | 275.0 | 3.39× faster |
| rollaxis | 16 × 64 | 388.5 | 114.4 | 3.40× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,225.0 | 654.2 | 3.40× faster |
| array equal | 3 elements | 765.4 | 225.0 | 3.40× faster |
| Output reuse: not equal | 512 × 3, float64 | 964.6 | 283.4 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 709.0 | 208.0 | 3.41× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,000.0 | 3.42× faster |
| rollaxis | 1 × 3 | 390.4 | 114.2 | 3.42× faster |
| logical or | 1,024 elements | 1,053.8 | 308.2 | 3.42× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,729.1 | 797.9 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,854.5 | 542.0 | 3.42× faster |
| int64 | scalar 3 | 189.8 | 55.4 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 583.0 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,292.0 | 959.0 | 3.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 1,042.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,791.0 | 520.5 | 3.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,167.0 | 1,792.0 | 3.44× faster |
| int64 | scalar 1,024 | 190.0 | 55.2 | 3.44× faster |
| intp | scalar 3 | 190.0 | 55.2 | 3.44× faster |
| intp | scalar 1,024 | 189.6 | 55.0 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,750.0 | 1,667.0 | 3.45× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 229.5 | 3.45× faster |
| operator.matmul | 1,024 elements | 656.7 | 190.2 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,187.5 | 1,791.5 | 3.45× faster |
| full | 1,024 elements | 637.9 | 184.6 | 3.46× faster |
| trace | 32 × 32 | 692.7 | 200.4 | 3.46× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| ix  | 3 elements | 1,298.6 | 373.9 | 3.47× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,895.5 | 833.0 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,083.5 | 1,750.0 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,084.0 | 1,750.0 | 3.48× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,216.7 | 1,500.0 | 3.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,959.0 | 562.5 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,666.0 | 1,625.0 | 3.49× faster |
| eye | 2 × 2 | 679.8 | 194.6 | 3.49× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 833.5 | 3.50× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 270.9 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,708.5 | 1,625.0 | 3.51× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,521.0 | 1,000.0 | 3.52× faster |
| Output reuse: copysign | 512 × 3, float64 | 987.5 | 279.1 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,458.5 | 1,541.5 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 541.0 | 3.54× faster |
| diff | 3 elements | 1,145.6 | 323.3 | 3.54× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.5 | 834.0 | 3.55× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.0 | 1,062.5 | 3.55× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,012.5 | 1,975.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,959.0 | 833.0 | 3.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,813.0 | 1,625.0 | 3.58× faster |
| Array method: any | 3 elements | 718.1 | 200.4 | 3.58× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,250.0 | 625.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,104.5 | 1,417.0 | 3.60× faster |
| full like | 1,024 elements | 736.5 | 204.4 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,459.0 | 1,791.0 | 3.61× faster |
| Output reuse: amax | 512 × 3, float64 | 6,510.4 | 1,804.1 | 3.61× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,820.8 | 504.2 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,417.0 | 1,500.0 | 3.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 1,416.0 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,375.0 | 1,208.5 | 3.62× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 266.7 | 3.62× faster |
| Output reuse: less | 512 × 3, float64 | 966.7 | 266.6 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,791.0 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,750.0 | 1,583.5 | 3.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,543.8 | 425.0 | 3.63× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,897.9 | 6,572.9 | 3.64× faster |
| where | 1,024 elements | 1,049.0 | 287.8 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,912.5 | 6,560.4 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 417.0 | 3.65× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,791.7 | 1,310.4 | 3.66× faster |
| array equal | 1,024 elements | 1,230.4 | 336.0 | 3.66× faster |
| divmod | 3 elements | 617.3 | 168.5 | 3.66× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,291.0 | 625.0 | 3.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,666.5 | 1,000.0 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.0 | 520.5 | 3.68× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,272.9 | 1,975.0 | 3.68× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.7 | 262.5 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,375.0 | 1,458.0 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 417.0 | 3.70× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,687.5 | 456.2 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,708.5 | 1,542.0 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,479.5 | 1,750.0 | 3.70× faster |
| Output reuse: argmin | 8 × 3, float64 | 633.3 | 170.8 | 3.71× faster |
| Output reuse: equal | 512 × 3, float64 | 966.7 | 260.5 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,750.0 | 3.71× faster |
| Arguments: astype dtype | 512 × 3, float64 | 883.3 | 237.5 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,812.5 | 1,562.5 | 3.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 750.0 | 3.72× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,406.2 | 6,554.1 | 3.72× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,891.7 | 1,850.0 | 3.73× faster |
| trace | 1 × 3 | 692.9 | 185.4 | 3.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,437.5 | 6,535.4 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,312.5 | 1,417.0 | 3.75× faster |
| Output reuse: greater | 512 × 3, float64 | 970.8 | 258.4 | 3.76× faster |
| meshgrid | two 32-element vectors | 6,387.1 | 1,695.8 | 3.77× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,077.1 | 6,595.8 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| Output reuse: argmax | 8 × 3, float64 | 650.0 | 170.9 | 3.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,708.5 | 1,500.0 | 3.81× faster |
| take | 3 elements | 582.1 | 152.7 | 3.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,729.5 | 1,500.0 | 3.82× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,562.5 | 408.4 | 3.83× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,197.9 | 6,581.3 | 3.83× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 125.0 | 3.84× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,393.7 | 6,616.6 | 3.84× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,350.0 | 1,391.7 | 3.84× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,354.2 | 1,391.7 | 3.85× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,604.5 | 417.0 | 3.85× faster |
| ones | 1,024 elements | 698.5 | 181.2 | 3.85× faster |
| Output reuse: prod | 512 × 3, float64 | 3,825.0 | 991.7 | 3.86× faster |
| identity | 32 × 32 | 1,228.8 | 317.9 | 3.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,791.5 | 979.5 | 3.87× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,791.5 | 979.5 | 3.87× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.3 | 133.3 | 3.88× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,525.0 | 6,564.6 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,166.5 | 1,583.0 | 3.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,895.5 | 1,000.0 | 3.90× faster |
| round | 1,024 elements | 780.1 | 200.1 | 3.90× faster |
| ravel multi index | 3 elements | 587.5 | 150.2 | 3.91× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,108.3 | 283.3 | 3.91× faster |
| expand dims | 3 elements | 914.2 | 233.5 | 3.92× faster |
| 2D vector addition | indexed row, tuple as left operand | 524.7 | 133.8 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 524.0 | 133.6 | 3.92× faster |
| stack | 3 elements | 1,236.6 | 314.9 | 3.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,229.0 | 1,583.0 | 3.93× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,312.5 | 333.0 | 3.94× faster |
| Array method: sum | 3 elements | 378.9 | 96.0 | 3.95× faster |
| expand dims | 1,024 elements | 917.9 | 232.5 | 3.95× faster |
| around | 1,024 elements | 778.3 | 197.1 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,104.0 | 1,542.0 | 3.96× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,806.2 | 708.3 | 3.96× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,641.7 | 412.5 | 3.98× faster |
| isneginf | 1,024 elements | 1,150.2 | 288.7 | 3.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,166.5 | 1,542.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 333.0 | 4.00× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,254.1 | 812.5 | 4.01× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,225.0 | 804.2 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 456.5 | 113.5 | 4.02× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.3 | 125.6 | 4.02× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 541.5 | 134.5 | 4.03× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,375.0 | 1,333.0 | 4.03× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.4 | 128.7 | 4.04× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,666.7 | 412.5 | 4.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 1,000.0 | 4.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.5 | 1,000.0 | 4.06× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,417.0 | 1,333.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,542.0 | 625.0 | 4.07× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 458.0 | 4.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,562.5 | 625.0 | 4.10× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,375.0 | 333.0 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| broadcast shapes | 3 elements | 774.8 | 187.1 | 4.14× faster |
| argmax | 1,024 elements | 1,290.4 | 310.6 | 4.15× faster |
| integer true divide | 3 elements, int64 | 528.7 | 127.2 | 4.16× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 546.2 | 131.3 | 4.16× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,045.9 | 491.7 | 4.16× faster |
| in-place left shift | 3 elements | 520.5 | 125.0 | 4.16× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.9 | 127.1 | 4.18× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 783.3 | 187.5 | 4.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.0 | 458.5 | 4.18× faster |
| broadcast shapes | 1,024 elements | 783.3 | 187.3 | 4.18× faster |
| Arguments: ones like shape | 8 × 3, float64 | 802.1 | 191.7 | 4.18× faster |
| Output reuse: take | 512 × 3, float64 | 3,908.3 | 933.3 | 4.19× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,395.5 | 333.0 | 4.19× faster |
| 3D vector addition | indexed row, tuple as left operand | 550.0 | 131.2 | 4.19× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,396.0 | 333.0 | 4.19× faster |
| integer divide | 3 elements, int64 | 533.5 | 127.2 | 4.19× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.5 | 125.0 | 4.20× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.6 | 125.0 | 4.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.8 | 504.2 | 4.21× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 512.7 | 121.8 | 4.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,146.0 | 1,459.0 | 4.21× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,387.5 | 329.2 | 4.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,229.5 | 1,000.0 | 4.23× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 543.0 | 128.3 | 4.23× faster |
| cumsum | 1,024 elements | 4,447.7 | 1,049.2 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.5 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,416.0 | 333.5 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.0 | 333.5 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.0 | 333.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 333.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 333.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,154.1 | 270.9 | 4.26× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.5 | 128.7 | 4.26× faster |
| 3D vector addition | indexed row, tuple as right operand | 548.6 | 128.7 | 4.26× faster |
| Arguments: full like shape | 8 × 3, float64 | 800.0 | 187.5 | 4.27× faster |
| interp.unordered | 3 elements | 498.5 | 116.7 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,583.0 | 604.5 | 4.27× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,048.0 | 479.1 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 584.0 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 785.4 | 183.3 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 583.0 | 4.29× faster |
| Arguments: searchsorted right | 8 elements | 679.1 | 158.3 | 4.29× faster |
| in-place floor divide | 1,024 elements | 1,791.0 | 417.0 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 291.0 | 4.30× faster |
| Array method: mean | 1,024 elements | 1,387.1 | 321.9 | 4.31× faster |
| Arguments: take clip | 512 × 3, float64 | 4,466.7 | 1,035.5 | 4.31× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,152.1 | 266.7 | 4.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,520.5 | 583.0 | 4.32× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,521.0 | 583.0 | 4.32× faster |
| ptp | 1,024 elements | 1,499.2 | 346.7 | 4.32× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,152.1 | 958.3 | 4.33× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.7 | 124.1 | 4.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,333.0 | 1,000.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| interp | 3 elements | 498.5 | 114.4 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,541.0 | 583.0 | 4.36× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,270.5 | 291.5 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,542.0 | 583.0 | 4.36× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 137.5 | 4.36× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 334.0 | 4.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,375.0 | 1,000.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,562.5 | 1,041.5 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,020.5 | 917.0 | 4.38× faster |
| identity | 2 × 2 | 916.5 | 208.3 | 4.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| integer operator.true divide | 3 elements, int64 | 540.7 | 122.0 | 4.43× faster |
| array split | 1,024 elements | 3,546.3 | 799.8 | 4.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,437.5 | 1,000.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.5 | 291.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,337.5 | 300.0 | 4.46× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,395.5 | 312.5 | 4.47× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,087.5 | 466.6 | 4.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,520.5 | 562.5 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,062.5 | 459.0 | 4.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,812.5 | 625.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,687.5 | 1,041.0 | 4.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,687.5 | 1,041.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| split | 1,024 elements | 3,857.9 | 856.3 | 4.51× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 416.0 | 4.51× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,883.3 | 1,083.3 | 4.51× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,541.0 | 562.5 | 4.52× faster |
| matmul | 3 elements | 513.8 | 113.7 | 4.52× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 312.5 | 4.53× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,417.0 | 312.5 | 4.53× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,104.1 | 683.3 | 4.54× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,562.5 | 562.5 | 4.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.5 | 375.0 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 958.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,334.0 | 292.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,666.0 | 583.5 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 291.5 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 145.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.0 | 562.5 | 4.59× faster |
| zeros like | 1,024 elements | 803.2 | 174.9 | 4.59× faster |
| broadcast to | 1,024 elements | 1,394.6 | 303.1 | 4.60× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| broadcast to | 3 elements | 1,394.0 | 302.1 | 4.61× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 645.5 | 4.62× faster |
| array split | 3 elements | 3,057.9 | 661.5 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.5 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,106.2 | 454.1 | 4.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 458.0 | 4.64× faster |
| ones like | 1,024 elements | 856.7 | 184.2 | 4.65× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,810.4 | 1,462.5 | 4.66× faster |
| full | 3 elements | 473.3 | 101.5 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.6 | 97.2 | 4.67× faster |
| 2D vector subtraction | existing row, tuple as left operand | 451.9 | 96.8 | 4.67× faster |
| indices | 32 × 32 | 2,071.9 | 443.8 | 4.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,568.8 | 547.9 | 4.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,938.0 | 625.0 | 4.70× faster |
| 2D vector addition | existing row, tuple as left operand | 454.8 | 96.7 | 4.70× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 729.5 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 291.5 | 4.72× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| split | 3 elements | 3,398.8 | 719.2 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,563.0 | 542.0 | 4.73× faster |
| meshgrid | two 3-element vectors | 5,711.0 | 1,207.3 | 4.73× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 167.0 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| zeros like: dtype=float | 512 elements | 812.5 | 170.9 | 4.75× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,566.7 | 329.2 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| zeros like: dtype=int | 512 elements | 814.6 | 170.8 | 4.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 917.0 | 4.77× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,266.6 | 475.0 | 4.77× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 440.8 | 92.3 | 4.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,187.5 | 458.0 | 4.78× faster |
| in-place bitwise or | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 291.5 | 4.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,395.5 | 500.0 | 4.79× faster |
| full like | 3 elements | 576.9 | 120.2 | 4.80× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,691.7 | 6,808.3 | 4.80× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,818.7 | 583.3 | 4.83× faster |
| repeat | 3 elements | 552.9 | 114.4 | 4.83× faster |
| 2D vector subtraction | existing row, tuple as right operand | 450.0 | 93.1 | 4.83× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,021.0 | 625.0 | 4.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 453.6 | 93.8 | 4.84× faster |
| 2D vector addition | existing row, tuple as right operand | 454.1 | 93.9 | 4.84× faster |
| 2D vector cross product | pre-existing rows | 302.2 | 62.4 | 4.84× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,783.3 | 987.5 | 4.84× faster |
| where | 3 elements | 521.0 | 107.5 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,829.2 | 583.3 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 291.5 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,417.0 | 291.5 | 4.86× faster |
| flatnonzero | 1,024 elements | 2,631.5 | 541.3 | 4.86× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 625.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 464.9 | 95.5 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| nonzero | 1,024 elements | 2,379.0 | 488.5 | 4.87× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 442.8 | 90.9 | 4.87× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,010.4 | 6,770.9 | 4.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,645.5 | 542.0 | 4.88× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| sum | 1,024 elements | 1,059.1 | 215.1 | 4.92× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,333.5 | 270.5 | 4.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 541.0 | 4.93× faster |
| std | 1,024 elements | 5,382.9 | 1,088.7 | 4.94× faster |
| 3D vector subtraction | existing row, tuple as left operand | 476.4 | 96.2 | 4.95× faster |
| integer operator.matmul | 3 elements, int64 | 497.7 | 100.5 | 4.95× faster |
| 3D vector subtraction | existing row, tuple as right operand | 473.9 | 95.6 | 4.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,687.5 | 542.0 | 4.96× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,831.2 | 570.8 | 4.96× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,687.5 | 541.0 | 4.97× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 3D vector addition | existing row, tuple as left operand | 478.2 | 95.7 | 5.00× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.9 | 95.6 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 625.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,917.0 | 583.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,733.3 | 345.8 | 5.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 476.6 | 94.9 | 5.02× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,250.0 | 447.9 | 5.02× faster |
| 3D vector addition | existing row, tuple as right operand | 477.4 | 94.9 | 5.03× faster |
| vecdot | 3 elements | 468.8 | 93.1 | 5.04× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 467.7 | 92.8 | 5.04× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,312.5 | 458.0 | 5.05× faster |
| amax | 1,024 elements | 922.5 | 182.4 | 5.06× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,479.0 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,679.1 | 5,850.0 | 5.07× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,733.3 | 537.5 | 5.09× faster |
| Output reuse: logical and | 8 × 3, float64 | 912.5 | 179.1 | 5.09× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,656.3 | 325.0 | 5.10× faster |
| amin | 1,024 elements | 921.5 | 180.7 | 5.10× faster |
| Output reuse: logical xor | 8 × 3, float64 | 897.9 | 175.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,354.5 | 458.0 | 5.14× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,458.4 | 283.4 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| clip | 1,024 elements | 1,874.0 | 363.5 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,291.0 | 250.0 | 5.16× faster |
| rad2deg | 1,024 elements | 1,273.4 | 246.3 | 5.17× faster |
| Array method: all | 3 elements | 648.1 | 125.3 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 459.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 459.0 | 5.17× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.5 | 417.0 | 5.20× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,272.9 | 5,812.5 | 5.21× faster |
| degrees | 1,024 elements | 1,270.3 | 243.6 | 5.21× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,000.0 | 1,917.0 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 375.0 | 5.22× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,460.4 | 279.2 | 5.23× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.0 | 541.0 | 5.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 334.0 | 5.24× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,062.5 | 1,917.0 | 5.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 291.5 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.5 | 5.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 541.0 | 5.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,104.0 | 583.0 | 5.32× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| zeros like: dtype=bool | 512 elements | 756.2 | 141.7 | 5.34× faster |
| zeros like: dtype=int | 8 elements | 712.5 | 133.4 | 5.34× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 133.4 | 5.34× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 133.4 | 5.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,041.5 | 750.0 | 5.39× faster |
| Array method: any | 1,024 elements | 1,114.6 | 205.4 | 5.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,167.0 | 583.5 | 5.43× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,395.5 | 625.0 | 5.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,387.5 | 437.5 | 5.46× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,958.5 | 542.0 | 5.46× faster |
| Output reuse: radians | 512 × 3, float64 | 1,731.3 | 316.6 | 5.47× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,506.3 | 275.0 | 5.48× faster |
| random.randint | 1,024 elements | 8,412.5 | 1,532.1 | 5.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.0 | 625.0 | 5.53× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,608.3 | 1,008.4 | 5.56× faster |
| interp.unordered | 1,024 elements | 52,049.4 | 9,341.9 | 5.57× faster |
| ravel multi index | 1,024 elements | 3,634.2 | 650.2 | 5.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.0 | 417.0 | 5.59× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,562.5 | 458.0 | 5.59× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 833.0 | 5.60× faster |
| Output reuse: logical or | 8 × 3, float64 | 912.5 | 162.5 | 5.62× faster |
| linspace: dtype=float64 | 512 samples | 3,022.9 | 535.4 | 5.65× faster |
| radians | 1,024 elements | 1,274.3 | 225.6 | 5.65× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,187.5 | 916.0 | 5.66× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,417.0 | 250.0 | 5.67× faster |
| deg2rad | 1,024 elements | 1,270.6 | 223.7 | 5.68× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,083.0 | 542.0 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,391.7 | 770.8 | 5.70× faster |
| in-place right shift | 3 elements | 479.5 | 84.0 | 5.71× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,104.2 | 541.7 | 5.73× faster |
| fabs | 1,024 elements | 1,261.0 | 219.0 | 5.76× faster |
| argmin | 3 elements | 610.4 | 106.0 | 5.76× faster |
| argmax | 3 elements | 602.5 | 104.6 | 5.76× faster |
| Output reuse: sum | 8 × 3, float64 | 1,154.1 | 200.0 | 5.77× faster |
| tile | 1,024 elements | 1,872.5 | 324.0 | 5.78× faster |
| Output reuse: amin | 512 × 3, float64 | 6,660.4 | 1,152.0 | 5.78× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,341.7 | 404.2 | 5.79× faster |
| argwhere | 1,024 elements | 3,751.9 | 645.8 | 5.81× faster |
| Array method: mean | 3 elements | 1,173.5 | 201.0 | 5.84× faster |
| searchsorted | 3 elements | 569.6 | 97.1 | 5.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.0 | 417.0 | 5.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 416.5 | 5.90× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,085.4 | 183.3 | 5.92× faster |
| 3D vector squared length | pre-existing rows | 380.5 | 64.1 | 5.94× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,189.5 | 368.7 | 5.94× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,522.9 | 422.9 | 5.97× faster |
| inner | 3 elements | 462.9 | 77.5 | 5.97× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,618.8 | 270.9 | 5.98× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 917.0 | 6.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 812.5 | 135.4 | 6.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 950.0 | 158.3 | 6.00× faster |
| unique: return index | 512 elements | 13,600.0 | 2,258.3 | 6.02× faster |
| squared length | 3 elements | 381.3 | 63.3 | 6.02× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,166.7 | 358.4 | 6.05× faster |
| around | 3 elements | 593.8 | 98.1 | 6.05× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,845.8 | 1,289.5 | 6.08× faster |
| 2D vector squared length | pre-existing rows | 381.3 | 62.6 | 6.09× faster |
| operator.matmul | 3 elements | 507.5 | 83.1 | 6.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 375.0 | 6.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 375.0 | 6.11× faster |
| linspace: dtype=int64 | 512 samples | 3,810.4 | 620.8 | 6.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 229.5 | 6.17× faster |
| hstack | 3 elements | 829.8 | 134.1 | 6.19× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,733.3 | 279.2 | 6.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,729.0 | 917.0 | 6.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,312.5 | 209.0 | 6.28× faster |
| round | 3 elements | 594.4 | 94.3 | 6.30× faster |
| Output reuse: prod | 8 × 3, float64 | 1,131.3 | 179.1 | 6.32× faster |
| Output reuse: amax | 8 × 3, float64 | 1,200.0 | 189.5 | 6.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 229.5 | 6.35× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,916.0 | 458.0 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,916.0 | 458.0 | 6.37× faster |
| argsort | 3 elements, non-monotonic | 735.8 | 115.2 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 417.0 | 6.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 416.5 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 416.0 | 6.41× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,334.0 | 208.0 | 6.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,937.5 | 458.0 | 6.41× faster |
| unique: return index | 8 elements | 2,625.0 | 408.3 | 6.43× faster |
| mean | 1,024 elements | 1,546.0 | 237.9 | 6.50× faster |
| dot | 3 elements | 361.5 | 55.4 | 6.53× faster |
| diagflat | 32 elements | 2,540.8 | 388.1 | 6.55× faster |
| 3D vector dot product | pre-existing rows | 363.0 | 55.4 | 6.55× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,729.5 | 416.0 | 6.56× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 209.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,688.0 | 709.0 | 6.61× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,041.5 | 458.5 | 6.63× faster |
| 2D vector dot product | pre-existing rows | 362.9 | 54.6 | 6.65× faster |
| Output reuse: amin | 8 × 3, float64 | 1,200.0 | 179.2 | 6.70× faster |
| ones | 3 elements | 541.9 | 80.6 | 6.72× faster |
| Output reuse: all | 512 × 3, float64 | 4,429.2 | 658.4 | 6.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 458.0 | 6.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,084.0 | 458.0 | 6.73× faster |
| Output reuse: any | 8 × 3, float64 | 1,181.2 | 175.0 | 6.75× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,354.5 | 792.0 | 6.76× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 209.0 | 6.78× faster |
| Output reuse: all | 8 × 3, float64 | 1,158.3 | 170.8 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.5 | 208.0 | 6.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 292.0 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 292.0 | 6.85× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,145.5 | 459.0 | 6.85× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,437.5 | 208.0 | 6.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,458.5 | 500.0 | 6.92× faster |
| ones like | 3 elements | 691.5 | 99.6 | 6.94× faster |
| Arguments: unique options | 512 elements | 20,147.9 | 2,900.0 | 6.95× faster |
| linspace: dtype=int64 | 8 samples | 2,989.6 | 429.2 | 6.97× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 417.0 | 6.99× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,209.0 | 458.0 | 7.01× faster |
| argmin | 1,024 elements | 1,290.2 | 182.5 | 7.07× faster |
| isclose | 1,024 elements | 9,698.8 | 1,367.1 | 7.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 458.0 | 7.10× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,548.0 | 1,766.6 | 7.10× faster |
| linspace: dtype=bool | 512 samples | 3,406.2 | 479.2 | 7.11× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,431.2 | 341.6 | 7.12× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,462.5 | 343.8 | 7.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,241.7 | 1,700.0 | 7.20× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,252.1 | 1,700.0 | 7.21× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,750.0 | 1,625.0 | 7.23× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,959.0 | 270.5 | 7.24× faster |
| zeros like | 3 elements | 635.4 | 86.9 | 7.31× faster |
| linspace: dtype=float64 | 8 samples | 2,579.2 | 350.0 | 7.37× faster |
| cumsum | 3 elements | 850.0 | 114.8 | 7.40× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,514.5 | 204.1 | 7.42× faster |
| outer | 3 elements | 1,077.7 | 145.2 | 7.42× faster |
| allclose | 1,024 elements | 10,724.4 | 1,425.2 | 7.52× faster |
| ptp | 3 elements | 1,290.0 | 171.0 | 7.54× faster |
| isposinf | 1,024 elements | 1,442.7 | 190.2 | 7.59× faster |
| vector norm: ord=1, axis=0 | 8 elements | 952.0 | 125.0 | 7.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| Array protocol: contains | 1,024 int64 elements | 1,145.6 | 149.1 | 7.68× faster |
| Arguments: interp period | 8 elements | 5,337.5 | 691.7 | 7.72× faster |
| squared distance | 3 elements | 623.9 | 79.5 | 7.85× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,156.2 | 2,695.8 | 7.85× faster |
| nansum | 1,024 elements, finite/NaN | 4,111.9 | 521.5 | 7.88× faster |
| 3D vector squared distance | pre-existing rows | 628.3 | 79.4 | 7.91× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,587.5 | 200.0 | 7.94× faster |
| random.uniform | 3 elements | 1,054.4 | 132.5 | 7.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,587.5 | 198.0 | 8.02× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,204.1 | 150.0 | 8.03× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,106.2 | 137.5 | 8.05× faster |
| outer | 1,024 elements | 8,630.2 | 1,070.6 | 8.06× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 120.8 | 8.07× faster |
| linspace: endpoint=False | 512 samples | 2,650.0 | 327.1 | 8.10× faster |
| linspace: retstep=True | 512 samples | 2,841.7 | 350.0 | 8.12× faster |
| Output reuse: any | 512 × 3, float64 | 4,104.1 | 504.1 | 8.14× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,054.2 | 129.2 | 8.16× faster |
| 2D vector squared distance | pre-existing rows | 624.7 | 76.3 | 8.19× faster |
| cumprod | 3 elements | 814.3 | 99.3 | 8.20× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,095.9 | 133.3 | 8.22× faster |
| isneginf | 3 elements | 784.2 | 95.2 | 8.24× faster |
| prod | 3 elements | 827.3 | 100.4 | 8.24× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,687.5 | 1,416.0 | 8.25× faster |
| cross | 1,024 × 3 | 14,920.0 | 1,805.4 | 8.26× faster |
| linspace: dtype=bool | 8 samples | 2,756.2 | 333.3 | 8.27× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,310.4 | 637.5 | 8.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 375.0 | 8.33× faster |
| indices | 2 × 2 | 1,488.1 | 178.3 | 8.35× faster |
| diagflat | 3 elements | 2,250.0 | 268.1 | 8.39× faster |
| any | 3 elements | 1,066.9 | 125.0 | 8.54× faster |
| linspace: retstep=True | 8 samples | 2,425.0 | 279.2 | 8.69× faster |
| linspace: endpoint=False | 8 samples | 2,231.2 | 254.2 | 8.78× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,191.7 | 133.4 | 8.93× faster |
| 3D vector distance | pre-existing rows | 948.5 | 105.6 | 8.98× faster |
| amax | 3 elements | 825.5 | 91.8 | 8.99× faster |
| amin | 3 elements | 825.1 | 91.7 | 9.00× faster |
| sum | 3 elements | 851.8 | 94.2 | 9.04× faster |
| distance | 3 elements | 946.1 | 104.0 | 9.10× faster |
| clip | 3 elements | 1,147.9 | 123.5 | 9.29× faster |
| interp.periodic | 3 elements | 5,248.1 | 563.7 | 9.31× faster |
| 2D vector distance | pre-existing rows | 946.4 | 101.0 | 9.37× faster |
| linspace | 1,024 elements | 2,937.2 | 312.9 | 9.39× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,179.2 | 225.0 | 9.69× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,187.5 | 225.0 | 9.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,104.0 | 625.0 | 9.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,104.5 | 625.0 | 9.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,104.5 | 625.0 | 9.77× faster |
| roll | 1,024 elements | 3,426.9 | 349.2 | 9.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,666.5 | 167.0 | 9.98× faster |
| 3D vector length (norm) | pre-existing rows | 672.7 | 67.3 | 10.00× faster |
| 2D vector length (norm) | pre-existing rows | 670.5 | 66.4 | 10.10× faster |
| linalg.norm | 3 elements | 680.1 | 67.3 | 10.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,417.0 | 625.0 | 10.27× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,629.2 | 158.3 | 10.29× faster |
| Output reuse: mean | 8 × 3, float64 | 2,037.5 | 195.9 | 10.40× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,220.8 | 691.7 | 10.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,104.0 | 584.0 | 10.45× faster |
| isposinf | 3 elements | 997.1 | 94.6 | 10.54× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,810.4 | 170.9 | 10.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,417.0 | 604.5 | 10.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,500.0 | 583.5 | 11.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 209.0 | 11.16× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,521.0 | 584.0 | 11.17× faster |
| mean | 3 elements | 1,330.4 | 118.7 | 11.21× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 208.5 | 11.39× faster |
| random.randint | 3 elements | 2,164.4 | 186.9 | 11.58× faster |
| interp | 1,024 elements | 4,851.7 | 417.7 | 11.62× faster |
| nansum | 3 elements, finite/NaN | 2,099.2 | 179.2 | 11.71× faster |
| any | 1,024 elements | 1,459.8 | 124.2 | 11.75× faster |
| all | 3 elements | 1,047.0 | 88.9 | 11.78× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,929.2 | 1,254.1 | 11.90× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,491.7 | 125.0 | 11.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,750.0 | 458.0 | 12.55× faster |
| Output reuse: var | 8 × 3, float64 | 4,995.8 | 397.9 | 12.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,770.5 | 458.0 | 12.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,792.0 | 458.0 | 12.65× faster |
| unique: return counts | 8 elements | 4,498.0 | 354.2 | 12.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,833.5 | 458.0 | 12.74× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,495.8 | 195.9 | 12.74× faster |
| determinant | 3 × 3 | 1,423.4 | 111.6 | 12.75× faster |
| linalg.det | 3 × 3 | 1,426.8 | 111.6 | 12.78× faster |
| argwhere | 3 elements | 1,260.1 | 96.8 | 13.02× faster |
| Output reuse: std | 8 × 3, float64 | 5,283.3 | 404.2 | 13.07× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,687.5 | 583.3 | 13.18× faster |
| roll | 3 elements | 3,254.8 | 245.2 | 13.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,125.0 | 458.0 | 13.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,125.0 | 458.0 | 13.37× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,341.7 | 175.0 | 13.38× faster |
| normalize | 3 elements | 1,066.0 | 79.4 | 13.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,166.5 | 458.0 | 13.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,166.5 | 458.0 | 13.46× faster |
| Arguments: unique equal nan | 8 elements | 4,422.9 | 320.8 | 13.79× faster |
| tile | 3 elements | 1,609.6 | 116.5 | 13.82× faster |
| 3D vector normalization | pre-existing rows | 1,099.0 | 79.5 | 13.82× faster |
| linspace | 3 elements | 2,250.7 | 161.5 | 13.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 375.0 | 14.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,870.8 | 133.4 | 14.02× faster |
| 2D vector normalization | pre-existing rows | 1,094.8 | 77.7 | 14.09× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,104.1 | 350.0 | 14.58× faster |
| Arguments: unique options | 8 elements | 7,568.7 | 518.7 | 14.59× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,937.5 | 333.0 | 14.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,333.5 | 354.5 | 15.05× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,104.5 | 333.0 | 15.33× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,543.8 | 816.7 | 15.36× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,791.7 | 441.7 | 15.38× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,983.4 | 316.6 | 15.74× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,420.8 | 341.6 | 15.87× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,266.7 | 1,712.5 | 15.92× faster |
| Arguments: var correction | 8 × 3, float64 | 5,062.5 | 316.7 | 15.99× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,456.3 | 1,712.5 | 16.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,354.0 | 333.0 | 16.08× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,518.7 | 1,687.5 | 16.31× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,458.0 | 334.0 | 16.34× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,239.8 | 1,659.8 | 16.41× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,500.0 | 333.5 | 16.49× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,914.6 | 1,687.5 | 16.54× faster |
| nanmin | 3 elements, finite/NaN | 1,521.9 | 91.7 | 16.60× faster |
| nanmax | 3 elements, finite/NaN | 1,519.4 | 91.2 | 16.66× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,297.9 | 312.5 | 16.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,666.0 | 333.0 | 17.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,687.5 | 334.0 | 17.03× faster |
| random.seed | seed value | 1,511.5 | 87.9 | 17.20× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,614.6 | 1,447.9 | 17.69× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,898.0 | 1,450.0 | 17.86× faster |
| Arguments: std correction | 8 × 3, float64 | 5,554.1 | 300.0 | 18.51× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,508.3 | 1,425.0 | 18.60× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,573.0 | 1,425.0 | 18.65× faster |
| Array protocol: contains | 3 int64 elements | 957.0 | 50.5 | 18.95× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,506.2 | 695.8 | 19.41× faster |
| unique | 3 elements | 4,000.0 | 203.0 | 19.70× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,845.8 | 612.5 | 25.87× faster |
| std | 3 elements | 4,624.6 | 172.7 | 26.78× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,193.5 | 1,302.1 | 28.56× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,022.9 | 625.0 | 28.84× faster |
| unique: axis=0, return index | 8 × 2 | 13,004.1 | 441.7 | 29.44× faster |
| unique: axis=0, return counts | 8 × 2 | 14,706.2 | 454.1 | 32.39× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,972.9 | 5,310.4 | 32.57× faster |
| unique: axis=0, return counts | 512 × 2 | 129,097.9 | 3,954.1 | 32.65× faster |
| isclose | 3 elements | 7,353.8 | 219.2 | 33.55× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 144,708.3 | 4,016.6 | 36.03× faster |
| unique: axis=0, return index | 512 × 2 | 136,968.8 | 3,395.8 | 40.33× faster |
| allclose | 3 elements | 8,347.3 | 123.7 | 67.48× faster |
| 3D vector cross product | pre-existing rows | 9,494.5 | 84.5 | 112.36× faster |
| cross | 3 elements | 9,493.3 | 84.4 | 112.48× faster |
| Array protocol: repr | 3 int64 elements | 9,985.8 | 81.5 | 122.53× faster |
| coplanar | 4 points | 11,771.7 | 49.4 | 238.29× faster |
| coplanar | 1,024 points | 696,207.5 | 1,061.5 | 655.87× faster |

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
