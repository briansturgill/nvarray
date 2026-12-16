# nvarray full benchmark (arm64, darwin)

**2026-12-16 01:18 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.80× faster** · Average nvarray vs NumPy: **4.48× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 300.0 | 325.0 | 1.08× slower |
| exp **NumPy wins** | 1,024 elements | 2,750.8 | 2,820.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 37.3 | 38.0 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,968.8 | 4,033.4 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.3 | 59.2 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 59.2 | 1.02× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,417.0 | 7,500.0 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 8,416.0 | 1.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 7,604.5 | 1.00× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 8,167.0 | 1.01× faster |
| asarray | 3 elements | 59.2 | 58.7 | 1.01× faster |
| asarray | 1,024 elements | 59.8 | 58.8 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 11,873.0 | 11,645.9 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,012.5 | 9,770.8 | 1.02× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 7,291.0 | 1.03× faster |
| Array protocol: reversed | 3 int64 elements | 202.7 | 193.8 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,770.5 | 7,375.0 | 1.05× faster |
| Array method: tolist | 3 elements | 110.6 | 104.9 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 216.7 | 203.3 | 1.07× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 406.3 | 375.0 | 1.08× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 417.0 | 1.10× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.5 | 417.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 833.0 | 1.10× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 1,917.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,969.2 | 10,787.9 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,887.1 | 47,109.8 | 1.12× faster |
| Array method: transpose | 3 elements | 149.4 | 132.7 | 1.13× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,708.0 | 3,291.5 | 1.13× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 19,458.0 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 59,405.6 | 52,090.0 | 1.14× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,270.5 | 19,520.5 | 1.14× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,709.0 | 3,250.0 | 1.14× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,083.5 | 7,917.0 | 1.15× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 67,491.7 | 58,671.9 | 1.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,125.0 | 7,916.0 | 1.15× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,508.4 | 1,300.0 | 1.16× faster |
| hypot | 1,024 elements | 2,275.3 | 1,959.9 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,250.4 | 1,076.6 | 1.16× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,670.8 | 9,185.5 | 1.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.0 | 8,229.5 | 1.16× faster |
| Output reuse: cos | 512 × 3, float64 | 3,695.8 | 3,168.8 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,920.6 | 38,483.5 | 1.17× faster |
| divmod | 1,024 elements | 5,216.9 | 4,450.4 | 1.17× faster |
| arcsinh | 1,024 elements | 7,265.6 | 6,146.5 | 1.18× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.5 | 458.0 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,295.8 | 5,320.8 | 1.18× faster |
| Array method: transpose | 1,024 elements | 150.8 | 127.3 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,516.7 | 7,185.5 | 1.19× faster |
| Arguments: asarray copy | 8 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| Arguments: asarray copy | 512 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 417.0 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 416.0 | 1.20× faster |
| vecdot | 1,024 elements | 616.9 | 512.5 | 1.20× faster |
| Output reuse: sin | 512 × 3, float64 | 3,700.0 | 3,066.7 | 1.21× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,375.0 | 2,793.8 | 1.21× faster |
| floor divide | 1,024 elements | 5,155.4 | 4,261.3 | 1.21× faster |
| Output reuse: log2 | 8 × 3, float64 | 312.5 | 258.3 | 1.21× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 7,541.0 | 1.21× faster |
| Array method: ravel | 3 elements | 97.2 | 80.3 | 1.21× faster |
| Output reuse: stack | 512 × 3, float64 | 6,008.4 | 4,945.9 | 1.21× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.0 | 1,917.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,333.0 | 1,916.0 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,762.5 | 5,547.9 | 1.22× faster |
| Output reuse: log | 8 × 3, float64 | 316.6 | 258.4 | 1.23× faster |
| Output reuse: log10 | 8 × 3, float64 | 316.7 | 258.4 | 1.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,520.5 | 7,750.0 | 1.23× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,334.0 | 7,583.5 | 1.23× faster |
| Array method: ravel | 1,024 elements | 97.2 | 78.8 | 1.23× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,727.3 | 1,393.5 | 1.24× faster |
| zeros | 1,024 elements | 233.2 | 187.9 | 1.24× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 7,542.0 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 167.1 | 134.4 | 1.24× faster |
| Output reuse: arctan | 8 × 3, float64 | 327.0 | 262.5 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 520.5 | 417.0 | 1.25× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 7,709.0 | 1.25× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 937.5 | 750.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 745.9 | 595.8 | 1.25× faster |
| Output reuse: sinh | 8 × 3, float64 | 318.7 | 254.1 | 1.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,729.5 | 1,375.0 | 1.26× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 8,042.0 | 1.26× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,916.0 | 7,875.0 | 1.26× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,354.5 | 8,208.0 | 1.26× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 345.9 | 1.26× faster |
| Output reuse: log1p | 8 × 3, float64 | 337.5 | 266.7 | 1.27× faster |
| Output reuse: cos | 8 × 3, float64 | 306.2 | 241.7 | 1.27× faster |
| fromiter | 1,024 elements | 11,806.3 | 9,314.6 | 1.27× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,362.5 | 1,070.8 | 1.27× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,062.5 | 834.0 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 458.0 | 1.28× faster |
| Arguments: fromiter count | 512 Python integers | 5,983.3 | 4,691.6 | 1.28× faster |
| Output reuse: sin | 8 × 3, float64 | 308.4 | 241.7 | 1.28× faster |
| Output reuse: expm1 | 8 × 3, float64 | 314.6 | 245.9 | 1.28× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 3,670.8 | 1.28× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 875.0 | 1.29× faster |
| Arguments: astype copy | 8 × 3, float64 | 112.5 | 87.5 | 1.29× faster |
| mod | 1,024 elements | 5,129.1 | 3,985.5 | 1.29× faster |
| log | 1,024 elements | 3,187.3 | 2,471.5 | 1.29× faster |
| Output reuse: arccos | 8 × 3, float64 | 333.3 | 258.3 | 1.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,729.5 | 1,334.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.0 | 103.3 | 1.30× faster |
| remainder | 1,024 elements | 5,148.8 | 3,969.0 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.5 | 417.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 7,167.0 | 1.31× faster |
| Output reuse: degrees | 8 × 3, float64 | 262.5 | 200.0 | 1.31× faster |
| Array method: reshape | 1,024 elements | 143.5 | 109.0 | 1.32× faster |
| arctan2 | 1,024 elements | 6,876.1 | 5,222.1 | 1.32× faster |
| concatenate | 3 elements | 386.7 | 293.5 | 1.32× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 4,167.0 | 1.32× faster |
| Output reuse: tan | 8 × 3, float64 | 316.7 | 239.5 | 1.32× faster |
| cos | 1,024 elements | 2,849.9 | 2,151.6 | 1.32× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,320.8 | 11,541.7 | 1.33× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 3,570.8 | 1.33× faster |
| sin | 1,024 elements | 2,770.4 | 2,079.7 | 1.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 1,750.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,402.0 | 11,547.9 | 1.33× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,525.0 | 11,633.4 | 1.33× faster |
| Output reuse: arcsin | 8 × 3, float64 | 337.5 | 250.0 | 1.35× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,179.2 | 866.7 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 459.0 | 1.36× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,624.5 | 7,792.0 | 1.36× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 183.3 | 1.36× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 625.0 | 458.0 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.8 | 1,081.1 | 1.37× faster |
| empty | 1,024 elements | 142.9 | 104.6 | 1.37× faster |
| squeeze | 1 × 3 | 196.3 | 143.5 | 1.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,395.5 | 1,750.0 | 1.37× faster |
| concatenate | 1,024 elements | 679.8 | 495.6 | 1.37× faster |
| zeros | 3 elements | 124.0 | 90.4 | 1.37× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 8,958.0 | 1.37× faster |
| log2 | 1,024 elements | 3,302.3 | 2,403.5 | 1.37× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,312.5 | 3,125.0 | 1.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.5 | 1,750.0 | 1.38× faster |
| left shift | 1,024 elements | 458.3 | 330.8 | 1.39× faster |
| empty | 3 elements | 116.1 | 83.5 | 1.39× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,021.0 | 7,917.0 | 1.39× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.9 | 570.8 | 1.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.5 | 8,458.0 | 1.40× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,709.0 | 9,083.0 | 1.40× faster |
| float64 | scalar 3 | 87.1 | 61.9 | 1.41× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.3 | 183.3 | 1.41× faster |
| float64 | scalar 1,024 | 86.7 | 61.5 | 1.41× faster |
| right shift | 1,024 elements | 493.6 | 349.8 | 1.41× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,333.0 | 1.41× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,959.0 | 6,333.0 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,416.5 | 1,708.0 | 1.41× faster |
| integer minimum | 1,024 elements, int64 | 508.1 | 359.0 | 1.42× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 3,670.8 | 1.42× faster |
| integer maximum | 1,024 elements, int64 | 505.3 | 356.7 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,979.5 | 6,333.0 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 308.4 | 1.42× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 308.3 | 1.42× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 8,542.0 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,916.0 | 6,250.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.5 | 2,042.0 | 1.43× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.1 | 3,162.5 | 1.43× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.2 | 3,279.2 | 1.43× faster |
| Output reuse: ceil | 512 × 3, float64 | 437.5 | 304.2 | 1.44× faster |
| true divide | 1,024 elements | 485.6 | 337.3 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,056.7 | 1,427.9 | 1.44× faster |
| divide | 1,024 elements | 486.7 | 337.5 | 1.44× faster |
| log10 | 1,024 elements | 3,573.5 | 2,471.3 | 1.45× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 7,167.0 | 1.45× faster |
| nvarray | 1,024 elements | 230.1 | 157.9 | 1.46× faster |
| Output reuse: round | 512 × 3, float64 | 804.2 | 550.0 | 1.46× faster |
| operator.left shift | 1,024 elements | 477.4 | 326.1 | 1.46× faster |
| expm1 | 1,024 elements | 3,233.1 | 2,207.3 | 1.46× faster |
| operator.right shift | 1,024 elements | 507.1 | 345.4 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 2,062.5 | 1.47× faster |
| Output reuse: divmod | 8 × 3, float64 | 806.2 | 545.8 | 1.48× faster |
| logical xor | 1,024 elements | 952.3 | 644.5 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,567.3 | 1,059.8 | 1.48× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 8,958.0 | 1.49× faster |
| sinh | 1,024 elements | 3,495.8 | 2,344.0 | 1.49× faster |
| atleast 1d | 1,024 elements | 158.8 | 106.2 | 1.50× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 9,083.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 250.0 | 167.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 167.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 417.0 | 1.50× faster |
| frombuffer.writable | 3 elements | 140.8 | 93.8 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 166.5 | 1.50× faster |
| frombuffer.writable | 1,024 elements | 141.2 | 94.0 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,586.6 | 1,055.4 | 1.50× faster |
| atleast 1d | 3 elements | 160.0 | 106.3 | 1.51× faster |
| Array method: reshape | 3 elements | 143.3 | 95.0 | 1.51× faster |
| flip | 3 elements | 269.6 | 178.3 | 1.51× faster |
| flip | 1,024 elements | 269.6 | 177.9 | 1.52× faster |
| sin out | 512 elements | 1,770.9 | 1,166.7 | 1.52× faster |
| Output reuse: sign | 512 × 3, float64 | 1,035.4 | 677.0 | 1.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 325.0 | 212.5 | 1.53× faster |
| Output reuse: abs | 512 × 3, float64 | 433.4 | 283.3 | 1.53× faster |
| in-place mod | 1,024 elements | 1,979.5 | 1,292.0 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,737.5 | 2,437.5 | 1.53× faster |
| Output reuse: radians | 8 × 3, float64 | 262.5 | 170.9 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,458.0 | 2,250.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.5 | 2,250.0 | 1.54× faster |
| Arguments: fromiter count | 8 Python integers | 429.2 | 279.1 | 1.54× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 6,333.0 | 1.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 6,333.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.5 | 2,083.0 | 1.54× faster |
| Output reuse: negative | 512 × 3, float64 | 431.3 | 279.2 | 1.54× faster |
| sqrt | 1,024 elements | 596.5 | 385.7 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,709.0 | 1,750.0 | 1.55× faster |
| maximum | 1,024 elements | 496.4 | 320.6 | 1.55× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| prod | 1,024 elements | 2,111.9 | 1,359.8 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 2,084.0 | 1.56× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 479.5 | 1.56× faster |
| iterable | 3 elements | 92.7 | 59.2 | 1.57× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 3,975.0 | 1.57× faster |
| Output reuse: invert | 512 × 3, int64 | 437.5 | 279.2 | 1.57× faster |
| Output reuse: rint | 512 × 3, float64 | 437.5 | 279.1 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,750.0 | 1.57× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.2 | 3,483.4 | 1.57× faster |
| minimum | 1,024 elements | 496.8 | 315.7 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,541.0 | 2,250.0 | 1.57× faster |
| repeat | 1,024 elements | 1,292.5 | 820.8 | 1.57× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.9 | 235.4 | 1.58× faster |
| arccos | 1,024 elements | 4,173.3 | 2,648.5 | 1.58× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 887.5 | 562.5 | 1.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,852.1 | 3,708.4 | 1.58× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 158.3 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,479.5 | 3,459.0 | 1.58× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 729.5 | 458.0 | 1.59× faster |
| arctan | 1,024 elements | 3,982.7 | 2,498.8 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 1,958.0 | 1.60× faster |
| iterable | 1,024 elements | 94.6 | 59.2 | 1.60× faster |
| Array protocol: unpickle | 3 int64 elements | 1,903.7 | 1,188.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,709.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,084.0 | 1,292.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 1,833.0 | 1.61× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 437.5 | 1.62× faster |
| Output reuse: power | 8 × 3, float64 | 566.6 | 350.0 | 1.62× faster |
| isnan | 1,024 elements | 379.8 | 234.6 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,312.5 | 1.62× faster |
| isinf | 1,024 elements | 380.2 | 234.4 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,145.5 | 1,937.5 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 500.0 | 1.62× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,041.7 | 1,254.1 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,791.5 | 1,708.5 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,834.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,833.0 | 1.64× faster |
| add | 1,024 elements | 461.1 | 281.7 | 1.64× faster |
| multiply | 1,024 elements | 456.8 | 278.5 | 1.64× faster |
| subtract | 1,024 elements | 456.6 | 277.8 | 1.64× faster |
| nvarray | 3 elements | 121.9 | 74.1 | 1.65× faster |
| var | 1,024 elements | 5,208.1 | 3,159.4 | 1.65× faster |
| square | 1,024 elements | 395.2 | 239.4 | 1.65× faster |
| pow | 3 elements | 274.9 | 166.0 | 1.66× faster |
| tan | 1,024 elements | 3,563.4 | 2,147.8 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 408.4 | 1.66× faster |
| sqrt out | 512 elements | 464.5 | 279.2 | 1.66× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 250.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 250.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 250.0 | 1.67× faster |
| array | 3 elements | 221.7 | 132.8 | 1.67× faster |
| integer mod | 1,024 elements, int64 | 1,787.5 | 1,067.7 | 1.67× faster |
| integer remainder | 1,024 elements, int64 | 1,795.0 | 1,072.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,791.5 | 1.67× faster |
| var | 3 elements | 4,431.7 | 2,645.6 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,645.5 | 6,334.0 | 1.68× faster |
| sin out | 8 elements | 266.6 | 158.3 | 1.68× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,660.4 | 3,950.0 | 1.69× faster |
| square | 3 elements | 232.7 | 137.9 | 1.69× faster |
| power | 3 elements | 275.0 | 162.9 | 1.69× faster |
| Array method: copy | 1,024 elements | 338.9 | 200.0 | 1.69× faster |
| ndim | 3 elements | 120.4 | 71.0 | 1.70× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 383.3 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 1,792.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 417.0 | 1.70× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 417.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.5 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.0 | 1.70× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 416.5 | 1.70× faster |
| Array method: flatten | 1,024 elements | 344.3 | 202.2 | 1.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,791.5 | 6,334.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,125.0 | 1,834.0 | 1.70× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,187.5 | 1,283.3 | 1.70× faster |
| ndim | 1,024 elements | 121.0 | 70.8 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,750.0 | 1.71× faster |
| frombuffer | 3 elements | 159.6 | 92.7 | 1.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.0 | 7,666.5 | 1.72× faster |
| frombuffer | 1,024 elements | 159.8 | 92.7 | 1.72× faster |
| log1p | 1,024 elements | 4,582.3 | 2,657.1 | 1.72× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 654.2 | 379.2 | 1.73× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 654.2 | 379.2 | 1.73× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,479.5 | 7,812.5 | 1.73× faster |
| Arguments: take clip | 8 × 3, float64 | 708.4 | 408.4 | 1.73× faster |
| trunc | 1,024 elements | 406.7 | 234.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,437.5 | 5,416.0 | 1.74× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 327.0 | 187.5 | 1.74× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 720.8 | 412.5 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,060.2 | 1,750.3 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 500.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 166.0 | 1.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,792.0 | 5,583.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,437.5 | 5,375.0 | 1.76× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.9 | 225.0 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,791.5 | 5,562.5 | 1.76× faster |
| fromiter | 3 elements | 350.6 | 199.0 | 1.76× faster |
| Output reuse: right shift | 512 × 3, int64 | 654.2 | 370.8 | 1.76× faster |
| Output reuse: abs | 8 × 3, float64 | 250.0 | 141.6 | 1.77× faster |
| Arguments: empty like shape | 8 × 3, float64 | 287.5 | 162.5 | 1.77× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,810.0 | 1,021.5 | 1.77× faster |
| isfinite | 1,024 elements | 367.7 | 207.3 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,583.0 | 2,583.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,584.0 | 2,583.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 295.9 | 166.7 | 1.78× faster |
| trunc | 3 elements | 238.3 | 134.2 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| around.decimals | 1,024 elements | 1,954.4 | 1,098.7 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,997.9 | 5,610.4 | 1.78× faster |
| round.decimals | 1,024 elements | 1,952.5 | 1,094.4 | 1.78× faster |
| Output reuse: left shift | 512 × 3, int64 | 648.0 | 362.5 | 1.79× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,700.0 | 17,160.5 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 241.7 | 1.79× faster |
| Output reuse: positive | 8 × 3, float64 | 254.2 | 141.7 | 1.79× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,260.4 | 702.1 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 416.5 | 1.80× faster |
| logical not | 1,024 elements | 618.9 | 343.5 | 1.80× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 416.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| linalg.norm | 1,024 elements | 816.0 | 452.2 | 1.80× faster |
| Output reuse: isinf | 512 × 3, float64 | 414.6 | 229.2 | 1.81× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 459.0 | 1.81× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 229.2 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 137.5 | 1.82× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 295.8 | 162.5 | 1.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 354.5 | 1.82× faster |
| Arguments: bincount weights | 8 elements | 341.7 | 187.5 | 1.82× faster |
| Output reuse: fmin | 512 × 3, float64 | 812.5 | 445.8 | 1.82× faster |
| Array method: flatten | 3 elements | 175.6 | 96.3 | 1.82× faster |
| sqrt out | 8 elements | 243.7 | 133.4 | 1.83× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,293.8 | 17,120.8 | 1.83× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 533.3 | 291.7 | 1.83× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 802.0 | 437.5 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 375.0 | 1.83× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 458.4 | 250.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 804.1 | 437.5 | 1.84× faster |
| Output reuse: sign | 8 × 3, float64 | 260.5 | 141.7 | 1.84× faster |
| Array method: copy | 3 elements | 169.2 | 92.0 | 1.84× faster |
| arange | 1,024 elements | 417.3 | 226.5 | 1.84× faster |
| Output reuse: sqrt | 8 × 3, float64 | 245.9 | 133.4 | 1.84× faster |
| Output reuse: rint | 8 × 3, float64 | 245.8 | 133.3 | 1.84× faster |
| fmax | 1,024 elements | 506.2 | 274.0 | 1.85× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 462.5 | 250.0 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 516.7 | 279.2 | 1.85× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 416.0 | 1.85× faster |
| where(condition): 1d | 8 elements | 262.5 | 141.7 | 1.85× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 283.3 | 1.85× faster |
| Output reuse: fmax | 512 × 3, float64 | 818.7 | 441.7 | 1.85× faster |
| fmin | 1,024 elements | 506.7 | 273.1 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,167.0 | 1.86× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 462.5 | 248.0 | 1.86× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 160.5 | 1.87× faster |
| diagonal | 32 × 32 | 404.0 | 215.8 | 1.87× faster |
| Output reuse: take | 8 × 3, float64 | 991.7 | 529.2 | 1.87× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 133.3 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 133.3 | 1.88× faster |
| diagonal | 1 × 3 | 406.9 | 216.5 | 1.88× faster |
| mod | 3 elements | 271.5 | 144.1 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,541.5 | 5,583.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 375.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 375.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,167.0 | 5,375.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,167.0 | 1.89× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 395.5 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,520.5 | 5,541.0 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 416.5 | 1.90× faster |
| Arguments: take wrap | 8 × 3, float64 | 725.0 | 381.3 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 416.0 | 1.90× faster |
| rint | 1,024 elements | 391.9 | 205.8 | 1.90× faster |
| Output reuse: invert | 8 × 3, int64 | 245.9 | 129.1 | 1.90× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.1 | 133.3 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 459.0 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 459.0 | 1.91× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 459.0 | 1.91× faster |
| Output reuse: isnan | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| Output reuse: isfinite | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 458.5 | 1.91× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,543.8 | 808.3 | 1.91× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 458.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,542.0 | 2,375.0 | 1.91× faster |
| floor | 1,024 elements | 405.9 | 212.2 | 1.91× faster |
| integer add | 1,024 elements, int64 | 450.3 | 235.2 | 1.91× faster |
| fmin.different | 1,024 elements | 482.9 | 252.1 | 1.92× faster |
| multiply | 3 elements | 255.5 | 133.3 | 1.92× faster |
| Output reuse: signbit | 8 × 3, float64 | 247.9 | 129.2 | 1.92× faster |
| remainder | 3 elements | 271.1 | 141.1 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 1,125.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,334.0 | 1.93× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 2,333.0 | 1.93× faster |
| subtract | 3 elements | 259.4 | 134.3 | 1.93× faster |
| Output reuse: add | 512 × 3, float64 | 595.9 | 308.4 | 1.93× faster |
| Output reuse: multiply | 512 × 3, float64 | 595.9 | 308.3 | 1.93× faster |
| ceil | 1,024 elements | 410.2 | 212.1 | 1.93× faster |
| add | 3 elements | 262.2 | 135.0 | 1.94× faster |
| bitwise and | 1,024 elements | 447.7 | 230.3 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,458.0 | 5,375.0 | 1.95× faster |
| atleast 2d | 1,024 elements | 303.3 | 155.8 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 1,667.0 | 1.95× faster |
| atleast 2d | 3 elements | 303.8 | 155.6 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 829.7 | 424.8 | 1.95× faster |
| normalize | 1,024 elements | 1,464.2 | 749.1 | 1.95× faster |
| bitwise or | 1,024 elements | 451.3 | 230.2 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,084.0 | 2,083.0 | 1.96× faster |
| size | 3 elements | 147.5 | 75.2 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,270.5 | 1,667.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,125.0 | 1.96× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 556.2 | 283.3 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,695.8 | 17,158.3 | 1.96× faster |
| Output reuse: sum | 512 × 3, float64 | 4,200.0 | 2,137.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,667.0 | 2,375.0 | 1.97× faster |
| Output reuse: subtract | 512 × 3, float64 | 597.9 | 304.2 | 1.97× faster |
| bitwise xor | 1,024 elements | 453.3 | 229.9 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.5 | 1,792.0 | 1.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.5 | 1,791.0 | 1.98× faster |
| integer subtract | 1,024 elements, int64 | 458.0 | 231.4 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,966.7 | 17,118.8 | 1.98× faster |
| bincount | 3 elements | 234.2 | 117.7 | 1.99× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 334.0 | 1.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 334.0 | 1.99× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 334.0 | 1.99× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 334.0 | 1.99× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 334.0 | 1.99× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 334.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 334.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| negative | 1,024 elements | 403.3 | 201.8 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 854.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 416.0 | 208.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 266.7 | 133.3 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 395.5 | 2.00× faster |
| interp.periodic | 1,024 elements | 21,666.9 | 10,818.5 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| copysign | 3 elements | 258.8 | 129.2 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,520.5 | 5,750.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| empty like | 3 elements | 180.8 | 90.0 | 2.01× faster |
| size | 1,024 elements | 150.8 | 75.0 | 2.01× faster |
| arcsin | 1,024 elements | 4,517.9 | 2,239.0 | 2.02× faster |
| integer less | 1,024 elements, int64 | 432.0 | 214.0 | 2.02× faster |
| operator.divmod | 1,024 elements | 2,193.2 | 1,085.1 | 2.02× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 1,917.0 | 2.02× faster |
| fabs | 3 elements | 231.9 | 114.6 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,542.0 | 1,750.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,750.0 | 2.02× faster |
| integer greater equal | 1,024 elements, int64 | 436.0 | 215.4 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,429.2 | 2,187.5 | 2.02× faster |
| fmax | 3 elements | 268.3 | 132.5 | 2.02× faster |
| integer less equal | 1,024 elements, int64 | 432.4 | 213.5 | 2.03× faster |
| integer equal | 1,024 elements, int64 | 433.0 | 213.4 | 2.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,756.3 | 3,327.1 | 2.03× faster |
| copy | 1,024 elements | 441.7 | 217.5 | 2.03× faster |
| integer divmod | 1,024 elements, int64 | 2,184.2 | 1,075.1 | 2.03× faster |
| rad2deg | 3 elements | 224.3 | 110.4 | 2.03× faster |
| degrees | 3 elements | 224.7 | 110.5 | 2.03× faster |
| arcsinh | 3 elements | 253.8 | 124.8 | 2.03× faster |
| fmin | 3 elements | 268.1 | 131.7 | 2.04× faster |
| Output reuse: right shift | 8 × 3, int64 | 458.4 | 225.0 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.4 | 275.0 | 2.04× faster |
| integer positive | 1,024 elements, int64 | 400.1 | 196.3 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,125.0 | 1,042.0 | 2.04× faster |
| abs | 1,024 elements | 407.9 | 199.9 | 2.04× faster |
| integer greater | 1,024 elements, int64 | 435.4 | 213.3 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.0 | 1,937.5 | 2.04× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,233.3 | 1,091.6 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,750.0 | 2.05× faster |
| signbit | 1,024 elements | 351.3 | 171.5 | 2.05× faster |
| absolute | 1,024 elements | 410.2 | 200.1 | 2.05× faster |
| integer operator.subtract | 1,024 elements, int64 | 464.2 | 226.4 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 833.0 | 2.05× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 467.8 | 227.9 | 2.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,020.5 | 1,958.0 | 2.05× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 467.1 | 227.4 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,812.5 | 5,750.0 | 2.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,709.0 | 2,292.0 | 2.05× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.0 | 1,479.5 | 2.06× faster |
| integer operator.add | 1,024 elements, int64 | 468.3 | 227.8 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,458.5 | 2.06× faster |
| Array protocol: pickle | 3 int64 elements | 2,805.5 | 1,363.8 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,917.0 | 5,792.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,458.0 | 2.06× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 354.5 | 2.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,626.0 | 789.2 | 2.06× faster |
| arange | 3 elements | 254.6 | 123.4 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 1,875.0 | 2.07× faster |
| integer not equal | 1,024 elements, int64 | 441.8 | 213.5 | 2.07× faster |
| integer multiply | 1,024 elements, int64 | 725.1 | 350.4 | 2.07× faster |
| nanmax | 1,024 elements, finite/NaN | 1,632.5 | 788.3 | 2.07× faster |
| radians | 3 elements | 224.1 | 108.2 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,020.5 | 1,458.0 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,166.0 | 2.07× faster |
| power | 1,024 elements | 7,674.7 | 3,692.6 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,521.0 | 5,541.5 | 2.08× faster |
| pow | 1,024 elements | 7,673.9 | 3,690.5 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.5 | 1,000.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 979.5 | 2.08× faster |
| operator.xor | 1,024 elements | 470.9 | 225.8 | 2.09× faster |
| deg2rad | 3 elements | 229.0 | 109.8 | 2.09× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 347.9 | 166.7 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,479.5 | 1,667.0 | 2.09× faster |
| Array method: astype | 3 elements | 208.2 | 99.6 | 2.09× faster |
| integer negative | 1,024 elements, int64 | 403.0 | 192.5 | 2.09× faster |
| integer absolute | 1,024 elements, int64 | 407.3 | 194.4 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| floor divide | 3 elements | 262.5 | 124.9 | 2.10× faster |
| arcsin | 3 elements | 241.9 | 115.0 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.4 | 109.4 | 2.11× faster |
| 3D vector subtraction | pre-existing rows | 274.5 | 130.3 | 2.11× faster |
| logical xor | 3 elements | 254.5 | 120.8 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| integer operator.multiply | 1,024 elements, int64 | 741.0 | 350.6 | 2.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,291.5 | 1,084.0 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,291.0 | 1,083.0 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 334.0 | 2.12× faster |
| 2D vector subtraction | pre-existing rows | 272.9 | 128.5 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 16,827.1 | 7,916.7 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 979.5 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,792.0 | 5,542.0 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,792.0 | 5,542.0 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,625.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,625.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| logical or | 3 elements | 257.0 | 120.7 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 958.5 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 312.5 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,708.0 | 2,209.0 | 2.13× faster |
| Output reuse: left shift | 8 × 3, int64 | 462.5 | 216.7 | 2.13× faster |
| integer abs | 1,024 elements, int64 | 402.8 | 188.7 | 2.13× faster |
| integer operator.less | 1,024 elements, int64 | 450.7 | 211.1 | 2.14× faster |
| integer operator.less equal | 1,024 elements, int64 | 451.1 | 211.0 | 2.14× faster |
| integer operator.equal | 1,024 elements, int64 | 451.4 | 211.1 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,459.0 | 5,354.5 | 2.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,750.0 | 2.14× faster |
| bitwise not | 1,024 elements | 402.4 | 187.7 | 2.14× faster |
| 3D vector addition | pre-existing rows | 278.1 | 129.5 | 2.15× faster |
| log1p | 3 elements | 242.5 | 112.9 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,417.0 | 5,312.5 | 2.15× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.6 | 129.6 | 2.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 2,209.0 | 2.15× faster |
| log2 | 3 elements | 240.2 | 111.7 | 2.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 958.0 | 2.15× faster |
| integer operator.greater equal | 1,024 elements, int64 | 454.7 | 211.1 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 792.0 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 1,583.0 | 2.16× faster |
| integer operator.greater | 1,024 elements, int64 | 455.5 | 211.0 | 2.16× faster |
| 2D vector addition | pre-existing rows | 277.0 | 128.1 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 541.0 | 250.0 | 2.16× faster |
| integer operator.negative | 1,024 elements, int64 | 416.4 | 192.3 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.5 | 250.0 | 2.17× faster |
| 2D vector component-wise multiplication | pre-existing rows | 277.0 | 127.8 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 1,333.5 | 2.17× faster |
| sinh | 3 elements | 240.8 | 110.8 | 2.17× faster |
| bitwise invert | 1,024 elements | 407.2 | 187.3 | 2.17× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 752.1 | 345.8 | 2.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,831.3 | 841.7 | 2.18× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 608.3 | 279.2 | 2.18× faster |
| invert | 1,024 elements | 408.4 | 187.3 | 2.18× faster |
| integer operator.not equal | 1,024 elements, int64 | 461.2 | 211.3 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,646.0 | 3,959.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,583.0 | 2.18× faster |
| rint | 3 elements | 228.5 | 104.6 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,562.5 | 5,291.5 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,521.0 | 5,250.0 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 209.0 | 2.20× faster |
| integer operator.absolute | 1,024 elements, int64 | 416.2 | 189.5 | 2.20× faster |
| log | 3 elements | 238.3 | 108.5 | 2.20× faster |
| Output reuse: var | 512 × 3, float64 | 12,975.0 | 5,904.2 | 2.20× faster |
| integer operator.positive | 1,024 elements, int64 | 415.2 | 188.9 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 995.9 | 452.1 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 1,333.5 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 459.0 | 208.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 1,000.0 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,584.0 | 2.21× faster |
| arctan | 3 elements | 242.5 | 109.6 | 2.21× faster |
| expm1 | 3 elements | 242.1 | 109.4 | 2.21× faster |
| Array method: max | 1,024 elements | 466.7 | 210.5 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 200.2 | 90.2 | 2.22× faster |
| Array method: min | 1,024 elements | 467.5 | 210.5 | 2.22× faster |
| unique | 1,024 elements | 13,287.9 | 5,982.8 | 2.22× faster |
| log10 | 3 elements | 241.0 | 108.5 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,922.9 | 5,808.4 | 2.22× faster |
| Arguments: var correction | 512 × 3, float64 | 13,110.4 | 5,891.7 | 2.23× faster |
| sign | 1,024 elements | 978.2 | 439.2 | 2.23× faster |
| logical and | 1,024 elements | 1,037.3 | 465.5 | 2.23× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 354.5 | 2.23× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 284.6 | 127.1 | 2.24× faster |
| random.rand | 1,024 elements | 3,774.8 | 1,685.0 | 2.24× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 1,208.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 1,291.5 | 2.24× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,709.0 | 1,208.0 | 2.24× faster |
| empty like | 1,024 elements | 205.2 | 91.5 | 2.24× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 334.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 334.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| exp | 3 elements | 239.2 | 106.5 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 562.5 | 250.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| fmin.different | 3 elements | 244.0 | 108.3 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,792.0 | 5,229.0 | 2.26× faster |
| divide | 3 elements | 253.0 | 112.1 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,854.5 | 5,250.0 | 2.26× faster |
| true divide | 3 elements | 253.1 | 112.0 | 2.26× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,045.8 | 8,858.3 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,459.0 | 5,062.5 | 2.26× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.5 | 1,000.0 | 2.27× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 292.0 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,500.0 | 5,041.0 | 2.28× faster |
| Output reuse: std | 512 × 3, float64 | 13,512.5 | 5,923.0 | 2.28× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,091.7 | 916.7 | 2.28× faster |
| isfinite | 3 elements | 235.6 | 103.1 | 2.29× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,060.4 | 5,712.5 | 2.29× faster |
| shape | 1,024 elements | 136.5 | 59.6 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 1,000.0 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.5 | 1,291.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,000.0 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,084.0 | 3,958.5 | 2.29× faster |
| vstack | 1,024 elements | 1,434.0 | 624.4 | 2.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 417.0 | 2.30× faster |
| shape | 3 elements | 136.5 | 59.2 | 2.31× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 334.0 | 2.31× faster |
| integer operator.invert | 1,024 elements, int64 | 417.1 | 180.5 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 333.0 | 2.31× faster |
| Arguments: std correction | 512 × 3, float64 | 13,629.1 | 5,879.2 | 2.32× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,416.6 | 5,787.5 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,083.0 | 3,917.0 | 2.32× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 1,042.0 | 2.32× faster |
| Output reuse: vecdot | 8 × 3, float64 | 589.6 | 254.2 | 2.32× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 1,041.0 | 2.32× faster |
| signbit | 3 elements | 227.9 | 97.9 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,812.5 | 1,208.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,334.0 | 1,000.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 958.0 | 2.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 979.5 | 417.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,187.5 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 1,187.5 | 2.35× faster |
| isnan | 3 elements | 235.4 | 100.0 | 2.35× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,750.0 | 1,167.0 | 2.36× faster |
| Array method: all | 1,024 elements | 1,082.3 | 459.0 | 2.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,229.5 | 1,791.0 | 2.36× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,104.2 | 3,431.3 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,812.5 | 3,729.5 | 2.36× faster |
| isinf | 3 elements | 236.0 | 99.8 | 2.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 334.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.0 | 1,917.0 | 2.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 334.0 | 2.37× faster |
| Output reuse: divide | 8 × 3, float64 | 385.5 | 162.5 | 2.37× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 1,000.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| operator.divmod | 3 elements | 614.3 | 258.6 | 2.38× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,341.7 | 564.5 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 333.0 | 2.38× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,581.3 | 5,712.5 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.5 | 1,750.0 | 2.38× faster |
| squared distance | 1,024 elements | 971.4 | 407.9 | 2.38× faster |
| arctan2 | 3 elements | 268.2 | 112.6 | 2.38× faster |
| integer true divide | 1,024 elements, int64 | 1,594.3 | 669.3 | 2.38× faster |
| integer divide | 1,024 elements, int64 | 1,595.4 | 669.4 | 2.38× faster |
| Arguments: tobytes order | 8 × 3, float64 | 258.3 | 108.3 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 1,167.0 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 209.0 | 2.39× faster |
| integer divmod | 3 elements, int64 | 589.2 | 246.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 208.5 | 2.40× faster |
| copy | 3 elements | 283.7 | 118.3 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 312.5 | 2.40× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,270.9 | 529.2 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| maximum | 3 elements | 256.8 | 106.8 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,209.0 | 1,750.0 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 2,250.0 | 2.41× faster |
| Output reuse: subtract | 8 × 3, float64 | 391.7 | 162.5 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,312.5 | 958.5 | 2.41× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,595.9 | 660.9 | 2.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,229.5 | 1,750.0 | 2.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,000.0 | 2.42× faster |
| Output reuse: hypot | 8 × 3, float64 | 433.3 | 179.2 | 2.42× faster |
| integer power | 3 elements, int64 | 251.7 | 104.0 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,625.0 | 1,083.5 | 2.42× faster |
| Output reuse: add | 8 × 3, float64 | 393.8 | 162.5 | 2.42× faster |
| Output reuse: multiply | 8 × 3, float64 | 393.8 | 162.5 | 2.42× faster |
| tan | 3 elements | 231.0 | 95.2 | 2.43× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 583.3 | 239.5 | 2.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 395.8 | 162.5 | 2.44× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,045.9 | 429.2 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 333.0 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 333.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,584.0 | 1,875.0 | 2.44× faster |
| sin | 3 elements | 229.7 | 93.9 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 833.0 | 2.45× faster |
| integer pow | 3 elements, int64 | 251.6 | 102.5 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,125.0 | 3,708.0 | 2.46× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| in-place power | 1,024 elements | 666.0 | 270.5 | 2.46× faster |
| Output reuse: mean | 512 × 3, float64 | 5,268.8 | 2,137.5 | 2.46× faster |
| Output reuse: round | 8 × 3, float64 | 606.3 | 245.9 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 270.5 | 2.47× faster |
| minimum | 3 elements | 262.1 | 106.2 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,709.0 | 3,520.5 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 833.5 | 2.47× faster |
| transpose | 16 × 64 | 239.4 | 96.7 | 2.48× faster |
| Arguments: astype dtype | 8 × 3, float64 | 237.5 | 95.9 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,083.5 | 3,667.0 | 2.48× faster |
| Arguments: interp period | 512 elements | 9,216.6 | 3,716.7 | 2.48× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,041.5 | 2.48× faster |
| unravel index | 3 elements | 460.0 | 185.0 | 2.49× faster |
| integer floor divide | 3 elements, int64 | 249.8 | 100.4 | 2.49× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 160.4 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 334.0 | 2.49× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.5 | 417.0 | 2.50× faster |
| arccos | 3 elements | 235.8 | 94.4 | 2.50× faster |
| positive | 3 elements | 230.1 | 92.1 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,750.0 | 3,500.0 | 2.50× faster |
| ceil | 3 elements | 229.5 | 91.8 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 333.0 | 2.50× faster |
| floor | 3 elements | 233.1 | 92.8 | 2.51× faster |
| hypot | 3 elements | 253.0 | 100.7 | 2.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,375.0 | 2.51× faster |
| column stack | 1,024 elements | 1,849.2 | 735.2 | 2.52× faster |
| transpose | 1 × 3 | 241.5 | 96.0 | 2.52× faster |
| integer add | 3 elements, int64 | 252.1 | 100.2 | 2.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,042.0 | 1,209.0 | 2.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 1,042.0 | 2.52× faster |
| unique: return counts | 512 elements | 7,497.9 | 2,975.0 | 2.52× faster |
| integer greater equal | 3 elements, int64 | 253.4 | 100.5 | 2.52× faster |
| integer equal | 3 elements, int64 | 252.4 | 100.1 | 2.52× faster |
| integer mod | 3 elements, int64 | 250.8 | 99.4 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,959.0 | 2,354.5 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,020.5 | 2.53× faster |
| cos | 3 elements | 236.0 | 93.2 | 2.53× faster |
| Arguments: reshape copy | 512 × 3, float64 | 908.3 | 358.4 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 312.5 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,167.0 | 2.53× faster |
| logical and | 3 elements | 261.9 | 103.2 | 2.54× faster |
| sign | 3 elements | 233.4 | 91.9 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 229.5 | 2.54× faster |
| right shift | 3 elements | 251.4 | 98.9 | 2.54× faster |
| Output reuse: clip | 512 × 3, float64 | 2,233.3 | 875.0 | 2.55× faster |
| left shift | 3 elements | 254.1 | 99.5 | 2.55× faster |
| where(condition): 1d | 512 elements | 1,085.4 | 425.0 | 2.55× faster |
| Output reuse: maximum | 512 × 3, float64 | 968.8 | 379.1 | 2.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 854.5 | 334.0 | 2.56× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,450.0 | 566.6 | 2.56× faster |
| invert | 3 elements | 230.6 | 90.1 | 2.56× faster |
| integer less | 3 elements, int64 | 258.0 | 100.7 | 2.56× faster |
| integer negative | 3 elements, int64 | 228.0 | 88.9 | 2.56× faster |
| integer less equal | 3 elements, int64 | 256.9 | 100.1 | 2.57× faster |
| bitwise not | 3 elements | 228.7 | 89.1 | 2.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| integer remainder | 3 elements, int64 | 250.8 | 97.6 | 2.57× faster |
| integer abs | 3 elements, int64 | 226.4 | 88.1 | 2.57× faster |
| integer not equal | 3 elements, int64 | 257.9 | 100.3 | 2.57× faster |
| bitwise xor | 3 elements | 255.4 | 99.2 | 2.57× faster |
| bitwise invert | 3 elements | 229.7 | 89.2 | 2.58× faster |
| integer greater | 3 elements, int64 | 258.1 | 100.2 | 2.58× faster |
| bitwise and | 3 elements | 251.8 | 97.7 | 2.58× faster |
| Output reuse: minimum | 512 × 3, float64 | 966.7 | 375.0 | 2.58× faster |
| integer positive | 3 elements, int64 | 233.3 | 90.4 | 2.58× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,000.0 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 1,000.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,584.0 | 1,000.0 | 2.58× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,584.0 | 1,000.0 | 2.58× faster |
| nonzero | 3 elements | 342.3 | 132.3 | 2.59× faster |
| count nonzero | 3 elements | 170.4 | 65.8 | 2.59× faster |
| 3D vector component-wise division | pre-existing rows | 269.5 | 104.0 | 2.59× faster |
| result type | 3 elements | 132.2 | 51.0 | 2.59× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,843.8 | 2,639.5 | 2.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,333.0 | 2.59× faster |
| bitwise or | 3 elements | 251.3 | 96.8 | 2.60× faster |
| integer multiply | 3 elements, int64 | 256.5 | 98.7 | 2.60× faster |
| equal | 3 elements | 259.5 | 99.7 | 2.60× faster |
| bincount | 1,024 elements | 1,524.0 | 584.6 | 2.61× faster |
| integer absolute | 3 elements, int64 | 230.6 | 88.3 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,625.0 | 1,770.5 | 2.61× faster |
| logical not | 3 elements | 230.0 | 88.0 | 2.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,291.0 | 875.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,583.5 | 1,750.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 334.0 | 2.62× faster |
| less equal | 3 elements | 260.2 | 99.3 | 2.62× faster |
| isscalar | 1,024 elements | 471.7 | 179.8 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,791.5 | 5,250.0 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,687.5 | 5,209.0 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,271.0 | 5,042.0 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,395.5 | 5,083.5 | 2.64× faster |
| result type | 1,024 elements | 134.5 | 51.0 | 2.64× faster |
| isscalar | 3 elements | 474.2 | 179.8 | 2.64× faster |
| greater equal | 3 elements | 259.1 | 98.2 | 2.64× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 770.5 | 292.0 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 770.5 | 292.0 | 2.64× faster |
| integer subtract | 3 elements, int64 | 256.4 | 97.1 | 2.64× faster |
| integer maximum | 3 elements, int64 | 250.4 | 94.7 | 2.64× faster |
| less | 3 elements | 264.5 | 100.0 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,645.5 | 1,000.0 | 2.65× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 375.0 | 141.6 | 2.65× faster |
| 2D vector component-wise division | pre-existing rows | 269.1 | 101.4 | 2.65× faster |
| unravel index | 1,024 elements | 1,851.2 | 697.5 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 2,291.0 | 2.66× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,208.0 | 1,208.0 | 2.66× faster |
| greater | 3 elements | 259.9 | 97.6 | 2.66× faster |
| not equal | 3 elements | 264.5 | 99.3 | 2.66× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 1,000.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 1,000.0 | 2.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.6 | 137.5 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 1,000.0 | 2.67× faster |
| in-place mod | 3 elements | 500.0 | 187.5 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| integer operator.power | 3 elements, int64 | 264.1 | 98.9 | 2.67× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,816.7 | 679.2 | 2.67× faster |
| searchsorted | 1,024 elements | 7,967.5 | 2,977.5 | 2.68× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,084.0 | 2,270.5 | 2.68× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,710.4 | 635.4 | 2.69× faster |
| copysign | 1,024 elements | 702.7 | 261.0 | 2.69× faster |
| count nonzero | 1,024 elements | 515.6 | 191.5 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,583.5 | 958.5 | 2.70× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,145.5 | 792.0 | 2.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,937.5 | 1,084.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 291.0 | 2.72× faster |
| Array method: sum | 1,024 elements | 573.3 | 210.8 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 1,042.0 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| integer minimum | 3 elements, int64 | 256.2 | 94.1 | 2.72× faster |
| Output reuse: copysign | 8 × 3, float64 | 391.7 | 143.8 | 2.72× faster |
| diag | 32 elements | 905.2 | 332.3 | 2.72× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,716.6 | 629.2 | 2.73× faster |
| negative | 3 elements | 230.6 | 84.4 | 2.73× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,741.7 | 3,197.9 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,042.0 | 4,770.5 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,854.5 | 1,042.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,645.5 | 4,979.5 | 2.74× faster |
| reshape | 1,024 elements | 414.4 | 151.2 | 2.74× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 167.0 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,917.0 | 4,333.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 333.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 333.0 | 2.75× faster |
| sqrt | 3 elements | 226.1 | 82.1 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,916.5 | 4,312.5 | 2.76× faster |
| operator.floordiv | 3 elements | 268.9 | 97.2 | 2.77× faster |
| absolute | 3 elements | 236.4 | 85.3 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,750.0 | 4,959.0 | 2.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| integer operator.less | 3 elements, int64 | 274.1 | 98.6 | 2.78× faster |
| vstack | 3 elements | 1,127.1 | 405.2 | 2.78× faster |
| integer operator.greater equal | 3 elements, int64 | 274.6 | 98.7 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 292.0 | 2.78× faster |
| integer operator.greater | 3 elements, int64 | 273.4 | 98.2 | 2.78× faster |
| abs | 3 elements | 231.4 | 83.1 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,458.0 | 4,833.0 | 2.78× faster |
| integer operator.less equal | 3 elements, int64 | 273.7 | 98.2 | 2.79× faster |
| 2D vector absolute value | pre-existing rows | 237.0 | 85.0 | 2.79× faster |
| integer operator.equal | 3 elements, int64 | 274.1 | 98.3 | 2.79× faster |
| column stack | 3 elements | 1,056.5 | 378.8 | 2.79× faster |
| integer operator.not equal | 3 elements, int64 | 274.6 | 98.4 | 2.79× faster |
| Output reuse: positive | 512 × 3, float64 | 779.2 | 279.2 | 2.79× faster |
| integer operator.remainder | 3 elements, int64 | 261.7 | 93.7 | 2.79× faster |
| integer power | 1,024 elements, int64 | 1,780.7 | 637.3 | 2.79× faster |
| integer pow | 1,024 elements, int64 | 1,781.2 | 637.2 | 2.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,271.0 | 1,167.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,375.0 | 4,770.5 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,458.0 | 4,792.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,375.0 | 4,750.0 | 2.82× faster |
| stack | 1,024 elements | 1,571.1 | 557.6 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,229.5 | 791.0 | 2.82× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 954.1 | 337.5 | 2.83× faster |
| around.decimals | 3 elements | 1,411.9 | 498.1 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,063.0 | 375.0 | 2.83× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.8 | 94.6 | 2.84× faster |
| diff | 1,024 elements | 1,330.6 | 467.5 | 2.85× faster |
| Arguments: bincount weights | 512 elements | 1,602.1 | 562.5 | 2.85× faster |
| 3D vector absolute value | pre-existing rows | 239.8 | 84.1 | 2.85× faster |
| Arguments: tobytes order | 512 × 3, float64 | 879.1 | 308.3 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,379.2 | 483.4 | 2.85× faster |
| integer operator.negative | 3 elements, int64 | 236.4 | 82.8 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,125.0 | 4,584.0 | 2.86× faster |
| Array method: astype | 1,024 elements | 645.7 | 225.5 | 2.86× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,358.3 | 1,870.8 | 2.86× faster |
| integer operator.positive | 3 elements, int64 | 240.4 | 83.8 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| round.decimals | 3 elements | 1,413.5 | 492.3 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 812.5 | 2.87× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,042.0 | 2.88× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,439.6 | 500.0 | 2.88× faster |
| Output reuse: equal | 8 × 3, float64 | 402.1 | 139.5 | 2.88× faster |
| Output reuse: less equal | 8 × 3, float64 | 402.1 | 139.5 | 2.88× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 237.1 | 82.1 | 2.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,125.0 | 2.89× faster |
| integer operator.power | 1,024 elements, int64 | 1,793.9 | 620.4 | 2.89× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 958.0 | 2.89× faster |
| Output reuse: stack | 8 × 3, float64 | 1,470.9 | 508.3 | 2.89× faster |
| integer operator.subtract | 3 elements, int64 | 269.2 | 93.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 833.0 | 2.90× faster |
| operator.right shift | 3 elements | 272.2 | 93.7 | 2.91× faster |
| matmul | 1,024 elements | 655.1 | 225.5 | 2.91× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 959.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.5 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.5 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.0 | 2.91× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.0 | 2.91× faster |
| operator.xor | 3 elements | 272.0 | 93.3 | 2.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,000.0 | 2.92× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,033.4 | 354.2 | 2.92× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 770.5 | 2.92× faster |
| Output reuse: less | 8 × 3, float64 | 402.1 | 137.5 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 270.5 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 833.0 | 2.93× faster |
| integer operator.multiply | 3 elements, int64 | 274.5 | 93.7 | 2.93× faster |
| operator.left shift | 3 elements | 274.3 | 93.5 | 2.93× faster |
| integer operator.bitwise or | 3 elements, int64 | 275.5 | 93.9 | 2.93× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,400.0 | 1,158.4 | 2.94× faster |
| integer operator.add | 3 elements, int64 | 273.9 | 93.3 | 2.94× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,004.1 | 341.7 | 2.94× faster |
| Output reuse: greater equal | 8 × 3, float64 | 404.1 | 137.5 | 2.94× faster |
| Output reuse: greater | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 750.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.5 | 750.0 | 2.94× faster |
| distance | 1,024 elements | 1,315.2 | 446.5 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 792.0 | 2.95× faster |
| 2D vector unary plus | pre-existing rows | 247.2 | 83.8 | 2.95× faster |
| 3D vector unary plus | pre-existing rows | 248.4 | 84.2 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.5 | 959.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,437.5 | 4,542.0 | 2.96× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 937.5 | 316.7 | 2.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,458.5 | 1,167.0 | 2.96× faster |
| bool | scalar 1,024 | 168.3 | 56.7 | 2.97× faster |
| fliplr | 1,024 elements | 230.8 | 77.7 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,500.0 | 4,541.5 | 2.97× faster |
| random.uniform | 1,024 elements | 5,121.2 | 1,721.9 | 2.97× faster |
| bool | scalar 3 | 168.1 | 56.5 | 2.98× faster |
| fliplr | 3 elements | 230.2 | 77.3 | 2.98× faster |
| integer operator.invert | 3 elements, int64 | 244.4 | 81.8 | 2.99× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,062.5 | 4,029.2 | 2.99× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 792.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,167.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 250.0 | 3.00× faster |
| Arguments: searchsorted right | 512 elements | 650.0 | 216.6 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.5 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 791.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place right shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| Arguments: ones like shape | 512 × 3, float64 | 958.3 | 318.8 | 3.01× faster |
| take | 1,024 elements | 2,856.0 | 949.2 | 3.01× faster |
| integer operator.absolute | 3 elements, int64 | 243.2 | 80.8 | 3.01× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 500.0 | 166.0 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,062.5 | 4,333.0 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,104.5 | 4,334.0 | 3.02× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,292.0 | 3.02× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 733.3 | 241.7 | 3.03× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,167.0 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,166.0 | 3.04× faster |
| dot | 1,024 elements | 505.9 | 166.4 | 3.04× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,625.0 | 533.3 | 3.05× faster |
| Array method: max | 3 elements | 374.0 | 122.7 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.5 | 792.0 | 3.05× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,917.0 | 3,250.0 | 3.05× faster |
| Arguments: index range | 8 × 3, float64 | 1,233.3 | 404.1 | 3.05× faster |
| determinant | 32 × 32 | 4,800.2 | 1,569.0 | 3.06× faster |
| array | 1,024 elements | 20,029.4 | 6,529.9 | 3.07× faster |
| reshape | 3 elements | 424.4 | 138.1 | 3.07× faster |
| Array method: min | 3 elements | 372.9 | 121.3 | 3.07× faster |
| linalg.det | 32 × 32 | 4,825.8 | 1,569.5 | 3.07× faster |
| Arguments: full like shape | 512 × 3, float64 | 962.5 | 312.5 | 3.08× faster |
| variable-count repeat | 8 elements, int64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 500.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 770.5 | 250.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| array equiv | 3 elements | 926.7 | 300.4 | 3.08× faster |
| Arguments: reshape copy | 8 × 3, float64 | 681.3 | 220.8 | 3.09× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,745.8 | 1,537.5 | 3.09× faster |
| flatnonzero | 3 elements | 585.4 | 189.6 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 833.0 | 3.10× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 604.5 | 3.10× faster |
| in-place left shift | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,812.5 | 583.3 | 3.11× faster |
| Array method: prod | 3 elements | 439.6 | 141.0 | 3.12× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,158.3 | 691.7 | 3.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 1,041.5 | 3.12× faster |
| positive | 1,024 elements | 618.1 | 198.0 | 3.12× faster |
| diag | 3 elements | 665.6 | 213.1 | 3.12× faster |
| equal | 1,024 elements | 664.4 | 212.2 | 3.13× faster |
| not equal | 1,024 elements | 666.6 | 212.9 | 3.13× faster |
| random.rand | 3 elements | 350.2 | 111.7 | 3.14× faster |
| greater | 1,024 elements | 666.4 | 212.5 | 3.14× faster |
| greater equal | 1,024 elements | 666.3 | 212.3 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 292.0 | 3.14× faster |
| inner | 1,024 elements | 604.0 | 192.3 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.0 | 1,167.0 | 3.14× faster |
| broadcast arrays | 1,024 elements | 766.5 | 244.0 | 3.14× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,650.0 | 525.0 | 3.14× faster |
| sort | 3 elements, non-monotonic | 520.6 | 165.4 | 3.15× faster |
| less | 1,024 elements | 668.5 | 212.1 | 3.15× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,233.3 | 708.3 | 3.15× faster |
| less equal | 1,024 elements | 669.6 | 212.3 | 3.15× faster |
| Output reuse: clip | 8 × 3, float64 | 1,183.4 | 375.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 500.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| frombuffer.offset | 3 elements | 312.1 | 98.3 | 3.17× faster |
| broadcast arrays | 3 elements | 776.2 | 244.2 | 3.18× faster |
| eye | 32 × 32 | 992.3 | 311.5 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 209.0 | 3.19× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,185.4 | 683.4 | 3.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 833.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.5 | 959.0 | 3.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,166.0 | 3.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.0 | 1,042.0 | 3.22× faster |
| Arguments: unique equal nan | 512 elements | 7,504.1 | 2,325.0 | 3.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 542.0 | 3.23× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,116.7 | 345.8 | 3.23× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,256.2 | 1,933.4 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 541.0 | 167.0 | 3.24× faster |
| frombuffer.offset | 1,024 elements | 319.4 | 98.5 | 3.24× faster |
| 3D vector negation | pre-existing rows | 248.7 | 76.6 | 3.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 500.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,895.5 | 583.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 562.5 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 541.0 | 166.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 541.0 | 166.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 541.0 | 166.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 541.0 | 166.0 | 3.26× faster |
| 2D vector negation | pre-existing rows | 248.5 | 76.2 | 3.26× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,293.7 | 1,008.3 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 13,702.1 | 4,181.2 | 3.28× faster |
| squared length | 1,024 elements | 525.2 | 160.1 | 3.28× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 998.0 | 304.2 | 3.28× faster |
| hstack | 1,024 elements | 1,166.6 | 354.8 | 3.29× faster |
| cumprod | 1,024 elements | 4,409.1 | 1,339.9 | 3.29× faster |
| moveaxis | 1 × 3 | 1,565.0 | 475.4 | 3.29× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,675.0 | 812.5 | 3.29× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,145.9 | 348.0 | 3.29× faster |
| moveaxis | 16 × 64 | 1,565.8 | 475.4 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 1,041.0 | 3.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,041.5 | 3.32× faster |
| array equiv | 1,024 elements | 1,374.4 | 413.5 | 3.32× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,083.0 | 625.0 | 3.33× faster |
| array equal | 3 elements | 775.6 | 232.5 | 3.34× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,158.4 | 1,541.7 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,209.0 | 959.0 | 3.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,042.0 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 542.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,834.0 | 542.0 | 3.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,020.5 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 959.0 | 3.39× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,225.0 | 656.3 | 3.39× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 283.3 | 3.40× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,133.4 | 333.3 | 3.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,833.0 | 1,125.0 | 3.41× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,714.6 | 1,383.3 | 3.41× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,000.0 | 3.42× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,000.0 | 3.42× faster |
| intp | scalar 1,024 | 189.0 | 55.2 | 3.42× faster |
| full | 1,024 elements | 636.9 | 186.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| ones | 1,024 elements | 684.9 | 199.9 | 3.43× faster |
| int64 | scalar 3 | 189.2 | 55.2 | 3.43× faster |
| intp | scalar 3 | 189.2 | 55.2 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 583.0 | 3.43× faster |
| rollaxis | 16 × 64 | 394.0 | 114.6 | 3.44× faster |
| ix  | 1,024 elements | 1,285.5 | 373.9 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.5 | 1,042.0 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,166.5 | 1,791.0 | 3.44× faster |
| int64 | scalar 1,024 | 189.4 | 55.0 | 3.44× faster |
| Arguments: index tuple | 512 × 3, float64 | 947.9 | 275.0 | 3.45× faster |
| rollaxis | 1 × 3 | 395.2 | 114.6 | 3.45× faster |
| all | 1,024 elements | 1,472.0 | 426.6 | 3.45× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 229.5 | 3.45× faster |
| operator.matmul | 1,024 elements | 653.3 | 189.2 | 3.45× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 1,000.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| logical or | 1,024 elements | 1,037.8 | 299.7 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,166.0 | 625.0 | 3.47× faster |
| diff | 3 elements | 1,131.7 | 326.3 | 3.47× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,212.5 | 1,500.0 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,792.0 | 1,666.0 | 3.48× faster |
| trace | 32 × 32 | 702.7 | 201.7 | 3.48× faster |
| in-place power | 3 elements | 291.0 | 83.5 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,812.5 | 1,667.0 | 3.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,895.5 | 542.0 | 3.50× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 283.4 | 3.50× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 787.5 | 225.0 | 3.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,354.5 | 958.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 729.5 | 208.0 | 3.51× faster |
| ix  | 3 elements | 1,288.5 | 366.3 | 3.52× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.0 | 959.0 | 3.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,312.5 | 1,792.0 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,167.0 | 1,750.0 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,729.5 | 1,625.0 | 3.53× faster |
| eye | 2 × 2 | 689.8 | 195.6 | 3.53× faster |
| Array protocol: iter | 3 int64 elements | 419.0 | 118.6 | 3.53× faster |
| array equal | 1,024 elements | 1,226.9 | 347.1 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,187.5 | 1,750.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 541.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 541.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 833.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 833.0 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,708.5 | 1,604.5 | 3.56× faster |
| Output reuse: argmin | 8 × 3, float64 | 608.3 | 170.9 | 3.56× faster |
| full like | 1,024 elements | 741.9 | 208.3 | 3.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,854.0 | 520.5 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,167.0 | 1,729.5 | 3.57× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,416.5 | 958.0 | 3.57× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,937.5 | 542.0 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,375.0 | 1,500.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,083.0 | 1,417.0 | 3.59× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.5 | 958.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| Array method: any | 3 elements | 718.7 | 200.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,395.5 | 1,500.0 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,633.3 | 1,283.3 | 3.61× faster |
| Arguments: index tuple | 8 × 3, float64 | 933.3 | 258.4 | 3.61× faster |
| where | 1,024 elements | 1,043.9 | 288.9 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 541.0 | 3.62× faster |
| divmod | 3 elements | 611.3 | 168.7 | 3.62× faster |
| Output reuse: argmax | 8 × 3, float64 | 620.8 | 170.9 | 3.63× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,941.6 | 6,585.4 | 3.64× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 810.4 | 222.9 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,395.5 | 1,208.0 | 3.64× faster |
| Output reuse: equal | 512 × 3, float64 | 970.8 | 266.7 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,771.0 | 1,583.5 | 3.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 833.5 | 3.65× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,841.7 | 504.2 | 3.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,537.5 | 420.8 | 3.65× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,985.4 | 6,562.5 | 3.65× faster |
| trace | 1 × 3 | 692.7 | 189.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 1,395.5 | 3.67× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 542.0 | 3.69× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,162.5 | 1,937.5 | 3.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.5 | 2,354.5 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,479.5 | 1,750.0 | 3.70× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,168.7 | 1,933.4 | 3.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,666.0 | 2,334.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,750.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,729.5 | 1,542.0 | 3.72× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,474.9 | 6,585.4 | 3.72× faster |
| meshgrid | two 32-element vectors | 6,438.5 | 1,730.8 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,437.5 | 1,729.5 | 3.72× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 258.4 | 3.72× faster |
| Output reuse: greater | 512 × 3, float64 | 962.5 | 258.4 | 3.72× faster |
| Output reuse: greater equal | 512 × 3, float64 | 962.5 | 258.4 | 3.72× faster |
| Output reuse: less | 512 × 3, float64 | 962.5 | 258.3 | 3.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 625.0 | 3.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,695.9 | 454.2 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,375.0 | 1,437.5 | 3.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,771.0 | 1,542.0 | 3.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,522.9 | 6,545.8 | 3.75× faster |
| Output reuse: amax | 512 × 3, float64 | 6,637.5 | 1,770.8 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,562.5 | 416.0 | 3.76× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,645.5 | 437.5 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,437.5 | 1,709.0 | 3.77× faster |
| Arguments: astype dtype | 512 × 3, float64 | 881.3 | 233.4 | 3.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,624.5 | 959.0 | 3.78× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,179.2 | 837.5 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,854.0 | 1,542.0 | 3.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,079.1 | 6,604.2 | 3.80× faster |
| take | 3 elements | 582.5 | 153.3 | 3.80× faster |
| identity | 32 × 32 | 1,231.9 | 324.2 | 3.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,645.5 | 959.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,237.4 | 6,595.9 | 3.83× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,048.0 | 1,841.6 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,437.5 | 1,416.5 | 3.84× faster |
| isneginf | 1,024 elements | 1,127.7 | 293.7 | 3.84× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,604.5 | 417.0 | 3.85× faster |
| Arguments: full like shape | 8 × 3, float64 | 802.1 | 208.4 | 3.85× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 521.2 | 135.1 | 3.86× faster |
| stack | 3 elements | 1,247.2 | 323.2 | 3.86× faster |
| Output reuse: prod | 512 × 3, float64 | 3,827.1 | 991.7 | 3.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,437.5 | 6,577.0 | 3.87× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 783.3 | 202.1 | 3.88× faster |
| 2D vector addition | indexed row, tuple as left operand | 524.8 | 135.2 | 3.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.5 | 1,041.0 | 3.88× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,187.5 | 820.9 | 3.88× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,408.3 | 1,391.7 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,166.5 | 1,583.0 | 3.90× faster |
| round | 1,024 elements | 762.9 | 195.8 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 416.5 | 3.90× faster |
| around | 1,024 elements | 777.9 | 199.2 | 3.91× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 529.2 | 135.5 | 3.91× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,608.4 | 6,554.2 | 3.91× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,075.0 | 275.0 | 3.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,729.0 | 1,458.0 | 3.93× faster |
| Arguments: ones like shape | 8 × 3, float64 | 787.5 | 200.0 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 709.0 | 3.94× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,662.5 | 420.8 | 3.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,770.5 | 1,458.5 | 3.96× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 454.3 | 114.8 | 3.96× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,791.5 | 958.0 | 3.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,104.5 | 1,542.0 | 3.96× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.8 | 127.3 | 3.97× faster |
| expand dims | 1,024 elements | 925.4 | 233.3 | 3.97× faster |
| expand dims | 3 elements | 921.9 | 232.3 | 3.97× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,579.2 | 397.9 | 3.97× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 542.1 | 136.3 | 3.98× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,979.0 | 1,000.0 | 3.98× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 334.0 | 3.99× faster |
| ravel multi index | 3 elements | 595.6 | 149.2 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,166.5 | 1,542.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,166.5 | 1,541.5 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,833.5 | 458.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,334.0 | 333.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.5 | 4.01× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,825.0 | 704.2 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 525.1 | 130.6 | 4.02× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,108.4 | 275.0 | 4.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 1,000.0 | 4.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 1,000.0 | 4.04× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,120.8 | 275.0 | 4.08× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 529.5 | 129.9 | 4.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,652.1 | 404.1 | 4.09× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 547.4 | 133.3 | 4.11× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.1 | 133.4 | 4.11× faster |
| broadcast shapes | 1,024 elements | 775.6 | 188.3 | 4.12× faster |
| Arguments: searchsorted right | 8 elements | 635.5 | 154.1 | 4.12× faster |
| broadcast shapes | 3 elements | 777.9 | 188.5 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.5 | 510.4 | 4.13× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 523.6 | 126.6 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,354.5 | 1,292.0 | 4.14× faster |
| integer true divide | 3 elements, int64 | 519.3 | 125.1 | 4.15× faster |
| 2D vector addition | indexed row, tuple as right operand | 524.7 | 126.4 | 4.15× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,604.5 | 625.0 | 4.17× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.8 | 123.1 | 4.17× faster |
| Output reuse: take | 512 × 3, float64 | 3,812.5 | 912.5 | 4.18× faster |
| argmax | 1,024 elements | 1,276.3 | 305.4 | 4.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,072.9 | 495.8 | 4.18× faster |
| cumsum | 1,024 elements | 4,381.0 | 1,045.4 | 4.19× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 543.9 | 129.7 | 4.19× faster |
| 3D vector addition | indexed row, tuple as right operand | 547.5 | 130.5 | 4.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,437.5 | 1,292.0 | 4.21× faster |
| Arguments: take clip | 512 × 3, float64 | 4,379.2 | 1,039.6 | 4.21× faster |
| integer divide | 3 elements, int64 | 528.9 | 125.2 | 4.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,852.9 | 4,682.4 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 554.1 | 130.5 | 4.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,333.5 | 1,020.5 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.2 | 125.7 | 4.27× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 785.5 | 183.3 | 4.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,250.0 | 1,458.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 583.0 | 4.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,291.5 | 1,000.0 | 4.29× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| Array method: sum | 3 elements | 380.8 | 88.6 | 4.30× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,418.7 | 329.2 | 4.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,066.6 | 479.2 | 4.31× faster |
| identity | 2 × 2 | 909.2 | 210.8 | 4.31× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| Array method: mean | 1,024 elements | 1,409.0 | 325.6 | 4.33× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 595.8 | 137.5 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| ptp | 1,024 elements | 1,492.3 | 344.0 | 4.34× faster |
| interp.unordered | 3 elements | 500.8 | 115.2 | 4.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,438.0 | 1,020.5 | 4.35× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,354.5 | 1,000.0 | 4.35× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,354.5 | 1,000.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| Array protocol: iter | 1,024 int64 elements | 20,122.9 | 4,610.1 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 334.0 | 4.37× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.5 | 4.37× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,062.5 | 929.1 | 4.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 333.5 | 4.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.5 | 437.5 | 4.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.0 | 1,000.0 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.0 | 917.0 | 4.41× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.5 | 584.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| array split | 1,024 elements | 3,572.9 | 807.3 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,479.5 | 334.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 334.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,583.0 | 583.0 | 4.43× faster |
| interp | 3 elements | 506.0 | 114.2 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,584.0 | 583.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 291.5 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 291.0 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 291.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 458.0 | 4.46× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,229.5 | 500.0 | 4.46× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,322.9 | 295.8 | 4.47× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| integer operator.true divide | 3 elements, int64 | 538.4 | 119.4 | 4.51× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,312.5 | 291.0 | 4.51× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,881.3 | 1,079.2 | 4.52× faster |
| split | 1,024 elements | 3,913.7 | 861.0 | 4.55× faster |
| broadcast to | 1,024 elements | 1,385.0 | 304.4 | 4.55× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,584.0 | 2,104.5 | 4.55× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 583.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 583.0 | 4.57× faster |
| broadcast to | 3 elements | 1,392.9 | 304.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.5 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,334.0 | 291.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,334.0 | 291.0 | 4.58× faster |
| in-place right shift | 3 elements | 479.5 | 104.5 | 4.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 625.0 | 4.60× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,125.0 | 679.2 | 4.60× faster |
| 2D vector subtraction | existing row, tuple as left operand | 450.8 | 97.7 | 4.61× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,116.7 | 458.3 | 4.62× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.1 | 98.0 | 4.62× faster |
| 2D vector addition | existing row, tuple as left operand | 453.7 | 98.1 | 4.62× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,834.0 | 2,125.0 | 4.63× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,354.5 | 292.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 520.5 | 4.64× faster |
| ones like | 1,024 elements | 870.6 | 186.9 | 4.66× faster |
| array split | 3 elements | 3,096.3 | 663.8 | 4.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,112.5 | 452.1 | 4.67× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,183.4 | 466.7 | 4.68× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,706.2 | 1,433.3 | 4.68× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.1 | 93.7 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,541.5 | 542.0 | 4.69× faster |
| matmul | 3 elements | 506.0 | 107.9 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 541.5 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,542.0 | 541.0 | 4.70× faster |
| 2D vector addition | existing row, tuple as right operand | 452.0 | 96.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D vector subtraction | existing row, tuple as right operand | 447.5 | 95.0 | 4.71× faster |
| where | 3 elements | 510.0 | 108.2 | 4.71× faster |
| meshgrid | two 3-element vectors | 5,814.4 | 1,231.9 | 4.72× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 451.0 | 95.5 | 4.72× faster |
| indices | 32 × 32 | 2,096.9 | 444.0 | 4.72× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,562.5 | 542.0 | 4.73× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,958.0 | 625.0 | 4.73× faster |
| full | 3 elements | 480.4 | 101.5 | 4.73× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 167.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 500.0 | 4.75× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,543.8 | 325.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.5 | 333.0 | 4.76× faster |
| split | 3 elements | 3,420.6 | 718.5 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 441.9 | 92.7 | 4.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 917.0 | 4.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 917.0 | 4.77× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,395.5 | 292.0 | 4.78× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,579.2 | 539.6 | 4.78× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 416.0 | 4.81× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,604.5 | 333.0 | 4.82× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,716.7 | 6,766.7 | 4.83× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,858.4 | 1,004.2 | 4.84× faster |
| flatnonzero | 1,024 elements | 2,632.7 | 543.1 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 463.3 | 95.5 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.5 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| full like | 3 elements | 587.3 | 120.6 | 4.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 709.0 | 4.88× faster |
| 3D vector subtraction | existing row, tuple as right operand | 472.2 | 96.6 | 4.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,958.5 | 604.5 | 4.89× faster |
| zeros like: dtype=int | 512 elements | 816.7 | 166.7 | 4.90× faster |
| nonzero | 1,024 elements | 2,385.0 | 486.7 | 4.90× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,018.8 | 6,731.2 | 4.91× faster |
| 3D vector subtraction | existing row, tuple as left operand | 475.5 | 96.7 | 4.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| zeros like | 1,024 elements | 802.3 | 162.9 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.5 | 625.0 | 4.93× faster |
| 3D vector addition | existing row, tuple as left operand | 477.9 | 96.8 | 4.94× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 291.0 | 4.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.4 | 96.6 | 4.94× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,542.0 | 917.0 | 4.95× faster |
| 3D vector addition | existing row, tuple as right operand | 476.1 | 96.0 | 4.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 475.7 | 95.8 | 4.97× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,687.5 | 541.0 | 4.97× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.2 | 93.8 | 4.97× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.5 | 750.0 | 4.97× faster |
| zeros like: dtype=float | 512 elements | 829.2 | 166.7 | 4.97× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 2,125.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,395.5 | 479.5 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 542.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| vecdot | 3 elements | 466.3 | 93.3 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,125.0 | 625.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 291.5 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 291.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 291.5 | 5.01× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,709.0 | 541.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| sum | 1,024 elements | 1,060.7 | 211.5 | 5.02× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,841.6 | 566.6 | 5.02× faster |
| std | 1,024 elements | 5,406.9 | 1,074.8 | 5.03× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,233.4 | 441.7 | 5.06× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,904.1 | 573.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,584.0 | 312.5 | 5.07× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,895.8 | 570.8 | 5.07× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,691.7 | 5,833.3 | 5.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,229.5 | 437.5 | 5.10× faster |
| repeat | 3 elements | 575.8 | 112.7 | 5.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,708.0 | 334.0 | 5.11× faster |
| Output reuse: logical xor | 8 × 3, float64 | 916.7 | 179.2 | 5.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 520.5 | 5.12× faster |
| rad2deg | 1,024 elements | 1,245.5 | 243.0 | 5.13× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,354.5 | 458.0 | 5.14× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,720.8 | 529.2 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 875.0 | 5.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,145.5 | 417.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,764.5 | 341.7 | 5.16× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 250.0 | 5.17× faster |
| clip | 1,024 elements | 1,851.2 | 357.5 | 5.18× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,662.5 | 320.8 | 5.18× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.0 | 417.0 | 5.19× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,520.5 | 291.5 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 375.0 | 5.22× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,791.5 | 1,875.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,395.5 | 458.5 | 5.22× faster |
| integer operator.matmul | 3 elements, int64 | 496.4 | 95.0 | 5.23× faster |
| degrees | 1,024 elements | 1,272.6 | 243.5 | 5.23× faster |
| Output reuse: logical and | 8 × 3, float64 | 914.6 | 175.0 | 5.23× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,306.3 | 5,797.9 | 5.23× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,462.5 | 279.1 | 5.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,063.0 | 584.0 | 5.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 333.5 | 5.25× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,958.0 | 1,895.5 | 5.25× faster |
| 2D vector cross product | pre-existing rows | 300.7 | 57.2 | 5.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,604.5 | 875.0 | 5.26× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| zeros like: dtype=int | 8 elements | 704.1 | 133.3 | 5.28× faster |
| zeros like: dtype=bool | 512 elements | 750.0 | 141.7 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,504.2 | 283.4 | 5.31× faster |
| amax | 1,024 elements | 924.3 | 174.1 | 5.31× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,195.8 | 225.0 | 5.31× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,125.0 | 583.0 | 5.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,125.0 | 583.0 | 5.36× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,562.5 | 291.0 | 5.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 541.0 | 5.39× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 270.5 | 5.39× faster |
| Array method: all | 3 elements | 638.4 | 118.0 | 5.41× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,584.0 | 292.0 | 5.42× faster |
| amin | 1,024 elements | 943.3 | 173.7 | 5.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,542.0 | 834.0 | 5.45× faster |
| zeros like: dtype=float | 8 elements | 704.2 | 129.2 | 5.45× faster |
| random.randint | 1,024 elements | 8,437.5 | 1,536.7 | 5.49× faster |
| ravel multi index | 1,024 elements | 3,585.8 | 652.7 | 5.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,437.5 | 625.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.0 | 583.0 | 5.50× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,600.0 | 1,016.7 | 5.51× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 129.2 | 5.51× faster |
| Array method: any | 1,024 elements | 1,130.0 | 204.2 | 5.53× faster |
| linspace: dtype=float64 | 512 samples | 3,008.3 | 541.7 | 5.55× faster |
| fabs | 1,024 elements | 1,262.3 | 227.1 | 5.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 520.5 | 5.56× faster |
| interp.unordered | 1,024 elements | 52,071.7 | 9,339.6 | 5.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,395.5 | 250.0 | 5.58× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,420.8 | 433.3 | 5.59× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 917.0 | 5.59× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,041.5 | 541.0 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,584.0 | 459.0 | 5.63× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 312.5 | 5.64× faster |
| ones | 3 elements | 538.9 | 95.3 | 5.65× faster |
| deg2rad | 1,024 elements | 1,271.6 | 224.7 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| Output reuse: logical or | 8 × 3, float64 | 925.0 | 162.5 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 417.0 | 5.70× faster |
| radians | 1,024 elements | 1,268.9 | 221.5 | 5.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 458.0 | 5.73× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,110.4 | 541.7 | 5.74× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| Output reuse: sum | 8 × 3, float64 | 1,152.1 | 200.0 | 5.76× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,393.8 | 762.5 | 5.76× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,335.4 | 404.2 | 5.78× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.0 | 250.0 | 5.83× faster |
| tile | 1,024 elements | 1,895.4 | 323.3 | 5.86× faster |
| Output reuse: amin | 512 × 3, float64 | 6,637.5 | 1,129.2 | 5.88× faster |
| inner | 3 elements | 464.8 | 79.0 | 5.88× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 792.0 | 5.89× faster |
| argwhere | 1,024 elements | 3,688.6 | 625.4 | 5.90× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,187.5 | 709.0 | 5.91× faster |
| argmax | 3 elements | 603.1 | 101.9 | 5.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,458.0 | 584.0 | 5.92× faster |
| Array method: mean | 3 elements | 1,209.6 | 204.0 | 5.93× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,814.6 | 1,314.6 | 5.94× faster |
| around | 3 elements | 595.2 | 100.0 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| argmin | 3 elements | 617.5 | 103.7 | 5.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,479.0 | 917.0 | 5.97× faster |
| in-place bitwise xor | 3 elements | 500.0 | 83.5 | 5.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 417.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| searchsorted | 3 elements | 569.0 | 94.6 | 6.01× faster |
| linspace: dtype=int64 | 512 samples | 3,762.5 | 625.0 | 6.02× faster |
| in-place left shift | 3 elements | 500.0 | 83.0 | 6.02× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,172.9 | 360.4 | 6.03× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,520.5 | 417.0 | 6.04× faster |
| hstack | 3 elements | 820.8 | 135.1 | 6.08× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,222.9 | 364.6 | 6.10× faster |
| operator.matmul | 3 elements | 506.2 | 82.9 | 6.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 375.0 | 6.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 375.0 | 6.11× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,535.4 | 414.5 | 6.12× faster |
| unique: return index | 512 elements | 13,820.8 | 2,258.3 | 6.12× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 948.0 | 154.2 | 6.15× faster |
| Output reuse: isneginf | 8 × 3, float64 | 795.8 | 129.2 | 6.16× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 250.0 | 6.16× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 229.5 | 6.17× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,083.4 | 175.0 | 6.19× faster |
| Output reuse: prod | 8 × 3, float64 | 1,112.5 | 179.1 | 6.21× faster |
| argsort | 3 elements, non-monotonic | 739.4 | 117.1 | 6.31× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,791.5 | 917.0 | 6.32× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 279.1 | 6.33× faster |
| Output reuse: amax | 8 × 3, float64 | 1,193.7 | 187.5 | 6.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,917.0 | 458.0 | 6.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 209.0 | 6.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,334.0 | 208.0 | 6.41× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,635.5 | 254.2 | 6.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,687.5 | 416.0 | 6.46× faster |
| mean | 1,024 elements | 1,569.6 | 242.7 | 6.47× faster |
| unique: return index | 8 elements | 2,604.2 | 400.0 | 6.51× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 229.5 | 6.54× faster |
| dot | 3 elements | 362.7 | 55.2 | 6.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 209.0 | 6.58× faster |
| 3D vector dot product | pre-existing rows | 364.0 | 55.0 | 6.62× faster |
| diagflat | 32 elements | 2,541.2 | 383.8 | 6.62× faster |
| Output reuse: all | 8 × 3, float64 | 1,133.3 | 170.8 | 6.64× faster |
| Output reuse: any | 8 × 3, float64 | 1,133.4 | 170.8 | 6.64× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,041.5 | 458.0 | 6.64× faster |
| Output reuse: amin | 8 × 3, float64 | 1,191.6 | 179.2 | 6.65× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,504.2 | 225.0 | 6.69× faster |
| 2D vector dot product | pre-existing rows | 363.2 | 54.3 | 6.69× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 395.5 | 6.74× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,709.0 | 395.5 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 291.5 | 6.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,146.0 | 458.5 | 6.86× faster |
| Arguments: unique options | 512 elements | 19,829.2 | 2,885.4 | 6.87× faster |
| round | 3 elements | 586.6 | 85.2 | 6.88× faster |
| linspace: dtype=int64 | 8 samples | 2,987.5 | 433.4 | 6.89× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,437.5 | 208.5 | 6.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,458.0 | 500.0 | 6.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 209.0 | 6.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 209.0 | 6.98× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 209.0 | 6.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,041.0 | 292.0 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,042.0 | 292.0 | 6.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 416.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,554.1 | 1,770.8 | 7.09× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,666.0 | 1,645.5 | 7.09× faster |
| linspace: dtype=bool | 512 samples | 3,429.2 | 483.4 | 7.09× faster |
| squared length | 3 elements | 380.5 | 53.6 | 7.10× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,625.0 | 792.0 | 7.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,959.0 | 416.0 | 7.11× faster |
| ones like | 3 elements | 704.4 | 99.0 | 7.12× faster |
| 3D vector squared length | pre-existing rows | 382.5 | 53.7 | 7.12× faster |
| Output reuse: all | 512 × 3, float64 | 4,612.5 | 645.9 | 7.14× faster |
| 2D vector squared length | pre-existing rows | 380.8 | 53.2 | 7.16× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,229.2 | 1,704.1 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,292.0 | 458.5 | 7.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,312.5 | 459.0 | 7.22× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,314.6 | 1,700.0 | 7.24× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,333.0 | 459.0 | 7.26× faster |
| linspace: dtype=float64 | 8 samples | 2,577.0 | 354.2 | 7.28× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,491.7 | 341.7 | 7.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.5 | 417.0 | 7.29× faster |
| isclose | 1,024 elements | 9,757.1 | 1,336.5 | 7.30× faster |
| argmin | 1,024 elements | 1,295.2 | 176.9 | 7.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,770.5 | 375.0 | 7.39× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,485.4 | 333.3 | 7.46× faster |
| allclose | 1,024 elements | 10,655.4 | 1,426.5 | 7.47× faster |
| outer | 3 elements | 1,065.6 | 141.7 | 7.52× faster |
| isposinf | 1,024 elements | 1,448.8 | 191.7 | 7.56× faster |
| vector norm: ord=1, axis=0 | 8 elements | 945.8 | 125.0 | 7.57× faster |
| cumsum | 3 elements | 829.4 | 109.0 | 7.61× faster |
| ptp | 3 elements | 1,297.7 | 170.4 | 7.62× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,495.8 | 195.9 | 7.64× faster |
| Arguments: interp period | 8 elements | 5,283.4 | 687.5 | 7.68× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,208.0 | 416.0 | 7.71× faster |
| nansum | 1,024 elements, finite/NaN | 4,082.3 | 527.7 | 7.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,132.0 | 146.2 | 7.74× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,029.1 | 2,691.7 | 7.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,271.0 | 417.0 | 7.84× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,025.0 | 129.1 | 7.94× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| zeros like | 3 elements | 622.8 | 77.7 | 8.02× faster |
| isneginf | 3 elements | 784.4 | 97.7 | 8.03× faster |
| prod | 3 elements | 823.3 | 102.5 | 8.03× faster |
| linspace: dtype=bool | 8 samples | 2,750.0 | 341.7 | 8.05× faster |
| outer | 1,024 elements | 8,459.0 | 1,050.4 | 8.05× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,591.7 | 195.9 | 8.13× faster |
| squared distance | 3 elements | 626.7 | 76.9 | 8.15× faster |
| random.uniform | 3 elements | 1,083.8 | 132.9 | 8.16× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,087.5 | 133.3 | 8.16× faster |
| linspace: retstep=True | 512 samples | 2,825.0 | 345.8 | 8.17× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,600.0 | 195.8 | 8.17× faster |
| 3D vector squared distance | pre-existing rows | 627.7 | 76.8 | 8.17× faster |
| Arguments: index memoryview | 8 × 3, float64 | 954.1 | 116.7 | 8.18× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 167.0 | 8.23× faster |
| linspace: endpoint=False | 512 samples | 2,629.2 | 316.7 | 8.30× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| diagflat | 3 elements | 2,237.7 | 268.1 | 8.35× faster |
| cross | 1,024 × 3 | 15,039.4 | 1,796.2 | 8.37× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,372.9 | 637.5 | 8.43× faster |
| 2D vector squared distance | pre-existing rows | 625.6 | 74.1 | 8.44× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,625.0 | 1,375.0 | 8.45× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,235.4 | 145.9 | 8.47× faster |
| cumprod | 3 elements | 801.4 | 94.1 | 8.52× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,104.2 | 129.2 | 8.55× faster |
| indices | 2 × 2 | 1,535.2 | 176.9 | 8.68× faster |
| Output reuse: any | 512 × 3, float64 | 4,287.5 | 491.7 | 8.72× faster |
| linspace: retstep=True | 8 samples | 2,433.3 | 277.1 | 8.78× faster |
| any | 3 elements | 1,083.5 | 122.9 | 8.82× faster |
| linspace: endpoint=False | 8 samples | 2,229.1 | 252.1 | 8.84× faster |
| interp.periodic | 3 elements | 5,229.8 | 586.5 | 8.92× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.0 | 187.5 | 9.11× faster |
| 3D vector distance | pre-existing rows | 955.2 | 102.5 | 9.32× faster |
| distance | 3 elements | 957.9 | 102.6 | 9.34× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,168.8 | 125.0 | 9.35× faster |
| linspace | 1,024 elements | 2,969.7 | 314.6 | 9.44× faster |
| amax | 3 elements | 826.9 | 86.4 | 9.57× faster |
| sum | 3 elements | 853.7 | 89.2 | 9.57× faster |
| 2D vector distance | pre-existing rows | 955.5 | 99.6 | 9.59× faster |
| clip | 3 elements | 1,137.4 | 118.5 | 9.60× faster |
| amin | 3 elements | 821.6 | 85.1 | 9.65× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,179.2 | 225.0 | 9.69× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,187.5 | 225.0 | 9.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,083.0 | 625.0 | 9.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,145.5 | 625.0 | 9.83× faster |
| Output reuse: mean | 8 × 3, float64 | 2,020.9 | 200.0 | 10.10× faster |
| roll | 1,024 elements | 3,516.7 | 345.8 | 10.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,417.0 | 625.0 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,458.0 | 625.0 | 10.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 229.5 | 10.35× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,042.0 | 583.5 | 10.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,479.5 | 625.0 | 10.37× faster |
| isposinf | 3 elements | 1,001.0 | 96.3 | 10.39× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,652.1 | 158.3 | 10.44× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,800.0 | 170.9 | 10.53× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,302.1 | 691.6 | 10.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,208.0 | 583.0 | 10.65× faster |
| 3D vector length (norm) | pre-existing rows | 678.7 | 61.7 | 11.00× faster |
| linalg.norm | 3 elements | 667.8 | 60.5 | 11.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,479.5 | 584.0 | 11.10× faster |
| mean | 3 elements | 1,375.2 | 123.5 | 11.14× faster |
| 2D vector length (norm) | pre-existing rows | 677.9 | 60.7 | 11.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,354.5 | 208.0 | 11.32× faster |
| random.randint | 3 elements | 2,183.3 | 190.0 | 11.49× faster |
| nansum | 3 elements, finite/NaN | 2,099.4 | 182.3 | 11.52× faster |
| interp | 1,024 elements | 4,866.9 | 417.5 | 11.66× faster |
| any | 1,024 elements | 1,473.3 | 122.9 | 11.99× faster |
| all | 3 elements | 1,040.0 | 84.7 | 12.28× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,491.7 | 120.9 | 12.34× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,504.2 | 200.0 | 12.52× faster |
| Output reuse: var | 8 × 3, float64 | 4,956.2 | 395.8 | 12.52× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,693.8 | 1,245.9 | 12.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,770.5 | 458.0 | 12.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,771.0 | 458.0 | 12.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,792.0 | 458.5 | 12.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,791.0 | 458.0 | 12.64× faster |
| unique: return counts | 8 elements | 4,460.5 | 350.0 | 12.74× faster |
| determinant | 3 × 3 | 1,394.4 | 108.0 | 12.91× faster |
| linalg.det | 3 × 3 | 1,426.1 | 110.1 | 12.95× faster |
| Output reuse: std | 8 × 3, float64 | 5,250.0 | 404.2 | 12.99× faster |
| roll | 3 elements | 3,249.2 | 246.3 | 13.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,125.0 | 458.0 | 13.37× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,345.8 | 175.0 | 13.40× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,637.6 | 568.7 | 13.43× faster |
| argwhere | 3 elements | 1,237.2 | 91.9 | 13.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,166.5 | 458.0 | 13.46× faster |
| Arguments: unique equal nan | 8 elements | 4,299.9 | 312.5 | 13.76× faster |
| tile | 3 elements | 1,626.7 | 116.7 | 13.94× faster |
| normalize | 3 elements | 1,072.2 | 76.7 | 13.98× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,870.8 | 133.3 | 14.03× faster |
| linspace | 3 elements | 2,279.5 | 162.2 | 14.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,292.0 | 375.0 | 14.11× faster |
| 3D vector normalization | pre-existing rows | 1,122.3 | 77.2 | 14.54× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,104.5 | 417.0 | 14.64× faster |
| Arguments: unique options | 8 elements | 7,341.7 | 500.0 | 14.68× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,112.5 | 345.8 | 14.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,188.0 | 417.0 | 14.84× faster |
| 2D vector normalization | pre-existing rows | 1,122.9 | 75.4 | 14.89× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,020.5 | 333.0 | 15.08× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,042.0 | 333.0 | 15.14× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,879.1 | 445.8 | 15.43× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,797.9 | 800.0 | 16.00× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,410.4 | 1,712.5 | 16.01× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,429.1 | 337.5 | 16.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,375.0 | 333.5 | 16.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,375.0 | 333.0 | 16.14× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,618.7 | 1,708.4 | 16.17× faster |
| Arguments: var correction | 8 × 3, float64 | 5,056.2 | 312.5 | 16.18× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,338.1 | 1,668.8 | 16.38× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,459.0 | 333.0 | 16.39× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,718.8 | 1,687.5 | 16.43× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,875.0 | 1,683.3 | 16.56× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,979.2 | 300.0 | 16.60× faster |
| nanmax | 3 elements, finite/NaN | 1,534.8 | 91.7 | 16.74× faster |
| nanmin | 3 elements, finite/NaN | 1,528.7 | 91.0 | 16.80× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,604.5 | 333.0 | 16.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,729.0 | 334.0 | 17.15× faster |
| random.seed | seed value | 1,512.5 | 88.1 | 17.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 333.0 | 17.27× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,310.4 | 300.0 | 17.70× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,766.7 | 1,445.8 | 17.82× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,929.2 | 1,445.8 | 17.93× faster |
| Arguments: std correction | 8 × 3, float64 | 5,464.5 | 304.2 | 17.96× faster |
| Array protocol: contains | 3 int64 elements | 942.5 | 50.8 | 18.55× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,508.4 | 1,420.9 | 18.66× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,806.3 | 1,414.5 | 18.95× faster |
| unique | 3 elements | 3,625.0 | 181.6 | 19.96× faster |
| linspace: array endpoints, axis=1 | 512 samples | 14,131.3 | 704.2 | 20.07× faster |
| std | 3 elements | 4,686.7 | 174.2 | 26.90× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,650.0 | 579.1 | 27.02× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,194.2 | 1,296.0 | 28.70× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,095.8 | 612.5 | 29.54× faster |
| unique: axis=0, return index | 8 × 2 | 13,075.0 | 441.7 | 29.60× faster |
| unique: axis=0, return counts | 512 × 2 | 125,174.9 | 3,929.2 | 31.86× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,908.4 | 5,308.3 | 32.38× faster |
| unique: axis=0, return counts | 8 × 2 | 14,800.0 | 450.0 | 32.89× faster |
| isclose | 3 elements | 7,403.8 | 214.4 | 34.53× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 140,431.2 | 3,993.8 | 35.16× faster |
| unique: axis=0, return index | 512 × 2 | 133,291.6 | 3,399.9 | 39.20× faster |
| allclose | 3 elements | 8,176.3 | 121.7 | 67.18× faster |
| cross | 3 elements | 9,532.9 | 81.1 | 117.55× faster |
| 3D vector cross product | pre-existing rows | 9,595.5 | 81.6 | 117.59× faster |
| Array protocol: repr | 3 int64 elements | 9,776.1 | 80.0 | 122.20× faster |
| coplanar | 4 points | 11,542.5 | 49.4 | 233.65× faster |
| coplanar | 1,024 points | 702,687.3 | 1,082.9 | 648.89× faster |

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
