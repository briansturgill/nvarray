# nvarray full benchmark (arm64, darwin)

**2026-12-16 00:26 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1977/1997**
Median nvarray vs NumPy: **2.75× faster** · Average nvarray vs NumPy: **4.43× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 709.0 | 1.42× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 308.3 | 387.5 | 1.26× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, reversed | 708.0 | 750.0 | 1.06× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 2,625.0 | 2,750.0 | 1.05× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 8,108.3 | 8,470.8 | 1.04× slower |
| Output reuse: arcsinh **NumPy wins** | 8 × 3, float64 | 410.4 | 425.0 | 1.04× slower |
| exp **NumPy wins** | 1,024 elements | 2,749.6 | 2,840.2 | 1.03× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 2,625.0 | 2,708.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.1 | 59.4 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,968.8 | 4,054.2 | 1.02× slower |
| pow **NumPy wins** | 1,024 elements | 7,678.8 | 7,775.2 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,680.5 | 7,774.2 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 59.2 | 1.01× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,416.0 | 7,500.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 58.5 | 59.0 | 1.01× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 1,708.0 | 1,708.5 | 1.00× slower |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 7,625.0 | same speed |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,750.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,209.0 | 8,208.0 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.6 | 9,958.3 | 1.01× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,437.5 | 8,375.0 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 210.5 | 208.8 | 1.01× faster |
| asarray | 3 elements | 59.0 | 58.3 | 1.01× faster |
| Output reuse: log2 | 8 × 3, float64 | 312.5 | 308.4 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,095.8 | 11,870.8 | 1.02× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 308.3 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.0 | 7,291.5 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,583.5 | 9,229.5 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 9,458.0 | 1.04× faster |
| Output reuse: log10 | 8 × 3, float64 | 320.8 | 308.4 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 207.0 | 197.4 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 7,375.0 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 8,292.0 | 1.06× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 8,250.0 | 1.06× faster |
| Output reuse: sinh | 8 × 3, float64 | 320.8 | 300.0 | 1.07× faster |
| Output reuse: expm1 | 8 × 3, float64 | 316.6 | 295.8 | 1.07× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.3 | 308.4 | 1.08× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,295.8 | 3,041.6 | 1.08× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 895.8 | 1.08× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.8 | 895.8 | 1.08× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 458.0 | 1.09× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,468.7 | 3,172.9 | 1.09× faster |
| Array method: tolist | 3 elements | 110.6 | 101.1 | 1.09× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 958.0 | 875.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| divmod | 1,024 elements | 5,253.4 | 4,771.7 | 1.10× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 416.0 | 1.10× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.8 | 312.5 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,099.6 | 10,905.0 | 1.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,841.6 | 7,054.2 | 1.11× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 9,437.5 | 1.12× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,791.0 | 3,375.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,687.5 | 46,739.0 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,354.5 | 2,083.0 | 1.13× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,104.5 | 19,500.0 | 1.13× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 520.5 | 459.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,728.5 | 58,801.7 | 1.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 8,333.5 | 1.14× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,292.0 | 19,542.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,754.4 | 51,480.6 | 1.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,145.5 | 1,875.0 | 1.14× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,791.5 | 3,313.0 | 1.14× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 7,917.0 | 1.15× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,666.7 | 9,225.0 | 1.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 7,917.0 | 1.16× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 395.5 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 2,104.5 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 2,084.0 | 1.16× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,512.5 | 1,304.1 | 1.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.5 | 8,250.0 | 1.16× faster |
| hypot | 1,024 elements | 2,276.5 | 1,955.4 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 45,060.6 | 38,599.2 | 1.17× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.7 | 3,225.0 | 1.17× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 295.9 | 1.17× faster |
| arcsinh | 1,024 elements | 7,264.0 | 6,190.4 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 2,084.0 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 458.0 | 1.18× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 458.0 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Array method: transpose | 1,024 elements | 148.1 | 125.2 | 1.18× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 458.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,270.5 | 1,073.3 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,300.0 | 5,320.8 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,679.2 | 7,329.2 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.1 | 2,850.0 | 1.19× faster |
| floor divide | 1,024 elements | 5,157.8 | 4,312.4 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 416.5 | 1.20× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.8 | 3,116.6 | 1.21× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 89.5 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,747.9 | 7,212.5 | 1.21× faster |
| Array method: transpose | 3 elements | 155.4 | 128.1 | 1.21× faster |
| vecdot | 1,024 elements | 619.6 | 510.4 | 1.21× faster |
| Output reuse: stack | 512 × 3, float64 | 6,125.0 | 5,035.4 | 1.22× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,166.5 | 7,500.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,292.0 | 1,875.0 | 1.22× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,793.8 | 5,545.8 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,722.1 | 1,399.0 | 1.23× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 7,604.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,312.5 | 1,875.0 | 1.23× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.6 | 337.5 | 1.23× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.6 | 337.5 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,395.5 | 7,584.0 | 1.24× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 7,708.0 | 1.25× faster |
| Array method: ravel | 3 elements | 97.2 | 77.8 | 1.25× faster |
| Array method: ravel | 1,024 elements | 97.2 | 77.8 | 1.25× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 350.0 | 1.25× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 833.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 608.3 | 1.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,875.0 | 7,875.0 | 1.25× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 8,041.5 | 1.26× faster |
| fromiter | 1,024 elements | 11,806.5 | 9,312.7 | 1.27× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 3,712.5 | 1.27× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,375.0 | 8,167.0 | 1.27× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 245.9 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 459.0 | 1.27× faster |
| Arguments: fromiter count | 512 Python integers | 6,106.2 | 4,791.7 | 1.27× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 458.0 | 1.28× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 750.0 | 1.28× faster |
| arctan2 | 1,024 elements | 6,827.5 | 5,324.4 | 1.28× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,370.9 | 1,066.7 | 1.29× faster |
| remainder | 1,024 elements | 5,197.0 | 4,034.4 | 1.29× faster |
| log | 1,024 elements | 3,247.1 | 2,512.3 | 1.29× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 241.7 | 1.29× faster |
| mod | 1,024 elements | 5,220.8 | 4,034.6 | 1.29× faster |
| Array method: reshape | 1,024 elements | 143.1 | 110.3 | 1.30× faster |
| Array method: tolist.rows | 3 × 3 float64 | 171.7 | 132.3 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.7 | 101.3 | 1.30× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 7,209.0 | 1.30× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.7 | 262.5 | 1.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,812.0 | 8,292.0 | 1.30× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,206.3 | 11,629.1 | 1.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,233.3 | 11,608.4 | 1.31× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 3,612.5 | 1.31× faster |
| concatenate | 3 elements | 385.6 | 293.1 | 1.32× faster |
| Output reuse: degrees | 8 × 3, float64 | 268.7 | 204.2 | 1.32× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 4,166.0 | 1.32× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 245.8 | 1.32× faster |
| cos | 1,024 elements | 2,850.8 | 2,155.2 | 1.32× faster |
| Output reuse: square | 8 × 3, float64 | 254.1 | 191.7 | 1.33× faster |
| sin | 1,024 elements | 2,772.4 | 2,083.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 500.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,520.8 | 11,618.8 | 1.34× faster |
| Output reuse: isfinite | 512 × 3, float64 | 398.0 | 295.8 | 1.35× faster |
| log2 | 1,024 elements | 3,302.9 | 2,443.3 | 1.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,750.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 1,750.0 | 1.36× faster |
| zeros | 1,024 elements | 240.3 | 176.9 | 1.36× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 458.5 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.5 | 1,708.0 | 1.37× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 820.8 | 600.0 | 1.37× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 812.5 | 593.7 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.1 | 1,076.6 | 1.37× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,333.0 | 8,958.5 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 1,750.0 | 1.38× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,200.0 | 866.6 | 1.38× faster |
| concatenate | 1,024 elements | 687.7 | 494.2 | 1.39× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 8,500.0 | 1.39× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 2,125.0 | 1.39× faster |
| integer maximum | 1,024 elements, int64 | 507.0 | 363.8 | 1.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 2,104.5 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 834.0 | 1.40× faster |
| float64 | scalar 1,024 | 86.3 | 61.7 | 1.40× faster |
| integer minimum | 1,024 elements, int64 | 508.2 | 363.1 | 1.40× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,197.9 | 3,710.4 | 1.40× faster |
| float64 | scalar 3 | 86.5 | 61.7 | 1.40× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 2,167.0 | 1.40× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.8 | 566.7 | 1.40× faster |
| squeeze | 1 × 3 | 195.0 | 138.8 | 1.40× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 3,084.0 | 1.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,083.5 | 8,583.0 | 1.41× faster |
| Output reuse: tan | 512 × 3, float64 | 4,525.0 | 3,212.5 | 1.41× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.7 | 312.5 | 1.41× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,333.0 | 1.41× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.2 | 3,325.0 | 1.41× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,875.0 | 9,083.0 | 1.42× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,270.5 | 7,917.0 | 1.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.5 | 6,291.5 | 1.42× faster |
| log10 | 1,024 elements | 3,575.4 | 2,510.8 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,312.5 | 1.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,312.5 | 1.43× faster |
| left shift | 1,024 elements | 470.1 | 329.1 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 2,042.0 | 1.43× faster |
| right shift | 1,024 elements | 501.1 | 350.5 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 183.4 | 1.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 2,125.0 | 1.43× faster |
| Output reuse: floor | 512 × 3, float64 | 441.7 | 308.3 | 1.43× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,333.0 | 7,208.0 | 1.43× faster |
| expm1 | 1,024 elements | 3,234.8 | 2,251.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,937.5 | 2,042.0 | 1.44× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.6 | 306.3 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,010.2 | 1,391.9 | 1.44× faster |
| atleast 1d | 3 elements | 159.0 | 109.6 | 1.45× faster |
| true divide | 1,024 elements | 483.4 | 333.1 | 1.45× faster |
| Output reuse: divmod | 8 × 3, float64 | 820.8 | 564.6 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,591.5 | 1,093.0 | 1.46× faster |
| divide | 1,024 elements | 485.2 | 332.9 | 1.46× faster |
| sinh | 1,024 elements | 3,498.1 | 2,388.1 | 1.46× faster |
| Output reuse: round | 512 × 3, float64 | 812.5 | 554.2 | 1.47× faster |
| atleast 1d | 1,024 elements | 159.0 | 108.1 | 1.47× faster |
| frombuffer.writable | 1,024 elements | 139.6 | 94.8 | 1.47× faster |
| frombuffer.writable | 3 elements | 140.4 | 94.8 | 1.48× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,354.5 | 9,000.0 | 1.48× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,542.0 | 9,083.5 | 1.49× faster |
| operator.right shift | 1,024 elements | 516.1 | 345.5 | 1.49× faster |
| nvarray | 1,024 elements | 241.5 | 161.4 | 1.50× faster |
| Array method: reshape | 3 elements | 143.2 | 95.6 | 1.50× faster |
| Arguments: fromiter count | 8 Python integers | 437.5 | 291.7 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,613.7 | 1,075.5 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 250.0 | 166.5 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,720.9 | 2,468.8 | 1.51× faster |
| flip | 1,024 elements | 271.3 | 180.0 | 1.51× faster |
| Output reuse: abs | 512 × 3, float64 | 441.6 | 291.7 | 1.51× faster |
| Output reuse: negative | 512 × 3, float64 | 441.6 | 291.7 | 1.51× faster |
| flip | 3 elements | 271.7 | 179.2 | 1.52× faster |
| logical xor | 1,024 elements | 975.5 | 642.9 | 1.52× faster |
| operator.left shift | 1,024 elements | 494.8 | 325.6 | 1.52× faster |
| Output reuse: sign | 512 × 3, float64 | 1,033.4 | 679.2 | 1.52× faster |
| sqrt | 1,024 elements | 598.3 | 393.1 | 1.52× faster |
| integer divmod | 1,024 elements, int64 | 2,182.7 | 1,434.0 | 1.52× faster |
| sqrt out | 512 elements | 425.0 | 279.2 | 1.52× faster |
| sin out | 512 elements | 1,770.9 | 1,162.5 | 1.52× faster |
| Output reuse: radians | 8 × 3, float64 | 266.7 | 175.0 | 1.52× faster |
| operator.divmod | 1,024 elements | 2,235.0 | 1,461.4 | 1.53× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 283.3 | 1.53× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.9 | 241.6 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 2,250.0 | 1.54× faster |
| Arguments: transpose axes | 512 × 3, float64 | 333.3 | 216.6 | 1.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 6,333.0 | 1.54× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 541.0 | 1.54× faster |
| Output reuse: invert | 512 × 3, int64 | 437.5 | 283.3 | 1.54× faster |
| repeat | 1,024 elements | 1,271.7 | 821.9 | 1.55× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,770.5 | 6,312.5 | 1.55× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,292.0 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| maximum | 1,024 elements | 498.4 | 321.5 | 1.55× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.1 | 3,529.2 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,839.6 | 3,743.8 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,520.5 | 2,250.0 | 1.56× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,223.0 | 3,970.8 | 1.57× faster |
| prod | 1,024 elements | 2,132.9 | 1,359.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,750.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,750.0 | 1.57× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 3,500.0 | 1.57× faster |
| arctan | 1,024 elements | 3,983.1 | 2,534.0 | 1.57× faster |
| add | 1,024 elements | 457.4 | 290.8 | 1.57× faster |
| arccos | 1,024 elements | 4,177.7 | 2,650.7 | 1.58× faster |
| minimum | 1,024 elements | 498.4 | 315.9 | 1.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,291.5 | 2,083.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,229.5 | 2,042.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.5 | 500.0 | 1.58× faster |
| subtract | 1,024 elements | 454.8 | 287.3 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,770.5 | 1,750.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 729.5 | 458.0 | 1.59× faster |
| multiply | 1,024 elements | 457.3 | 287.0 | 1.59× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 416.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 416.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 416.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 416.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 416.0 | 1.60× faster |
| Output reuse: power | 8 × 3, float64 | 575.0 | 358.3 | 1.60× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 158.3 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.0 | 1,917.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,709.0 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 1,888.2 | 1,171.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,084.0 | 1,292.0 | 1.61× faster |
| iterable | 3 elements | 95.4 | 59.0 | 1.62× faster |
| iterable | 1,024 elements | 95.4 | 59.0 | 1.62× faster |
| var | 1,024 elements | 5,117.7 | 3,164.6 | 1.62× faster |
| zeros | 3 elements | 126.5 | 78.0 | 1.62× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 270.5 | 166.5 | 1.62× faster |
| empty | 1,024 elements | 145.6 | 89.5 | 1.63× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 908.3 | 558.3 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.0 | 2,812.5 | 1.63× faster |
| power | 3 elements | 271.6 | 166.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,833.0 | 1.64× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 458.0 | 1.64× faster |
| pow | 3 elements | 271.6 | 165.7 | 1.64× faster |
| isinf | 1,024 elements | 389.6 | 237.1 | 1.64× faster |
| isnan | 1,024 elements | 385.4 | 234.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,020.5 | 1,833.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.5 | 1,312.5 | 1.65× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,108.4 | 1,275.0 | 1.65× faster |
| tan | 1,024 elements | 3,563.1 | 2,149.0 | 1.66× faster |
| var | 3 elements | 4,367.1 | 2,633.1 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,562.5 | 2,750.0 | 1.66× faster |
| square | 1,024 elements | 406.0 | 243.8 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.3 | 3,995.9 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 250.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 250.0 | 1.67× faster |
| square | 3 elements | 235.6 | 141.2 | 1.67× faster |
| nvarray | 3 elements | 126.5 | 75.6 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 683.3 | 408.3 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,792.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,791.0 | 1.68× faster |
| Array method: flatten | 1,024 elements | 340.2 | 203.0 | 1.68× faster |
| frombuffer | 3 elements | 156.7 | 93.3 | 1.68× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 658.3 | 391.6 | 1.68× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 520.5 | 1.68× faster |
| frombuffer | 1,024 elements | 156.9 | 93.3 | 1.68× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,158.3 | 1,283.3 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.0 | 1,833.0 | 1.68× faster |
| sin out | 8 elements | 266.7 | 158.3 | 1.68× faster |
| array | 3 elements | 224.4 | 133.1 | 1.69× faster |
| log1p | 1,024 elements | 4,581.7 | 2,701.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 1,792.0 | 1.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 417.0 | 1.70× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 417.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 416.0 | 1.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 1,750.0 | 1.70× faster |
| empty | 3 elements | 120.3 | 70.6 | 1.70× faster |
| integer remainder | 1,024 elements, int64 | 1,833.5 | 1,075.3 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 854.5 | 500.0 | 1.71× faster |
| Array method: copy | 1,024 elements | 341.3 | 199.7 | 1.71× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 662.5 | 387.5 | 1.71× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 662.5 | 387.5 | 1.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,209.0 | 7,708.0 | 1.71× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,437.5 | 7,833.5 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,291.5 | 1,917.0 | 1.72× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 145.5 | 1.72× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 375.0 | 1.72× faster |
| fromiter | 3 elements | 344.0 | 199.6 | 1.72× faster |
| integer mod | 1,024 elements, int64 | 1,797.2 | 1,039.5 | 1.73× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 158.3 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,583.0 | 2,625.0 | 1.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 11,021.5 | 6,312.5 | 1.75× faster |
| Arguments: take clip | 8 × 3, float64 | 720.8 | 412.5 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 291.0 | 166.5 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 167.0 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 500.0 | 1.75× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 729.5 | 416.5 | 1.75× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,842.0 | 1,051.1 | 1.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 11,104.5 | 6,333.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,604.5 | 2,625.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,459.0 | 2,542.0 | 1.75× faster |
| ndim | 1,024 elements | 124.6 | 71.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,541.5 | 2,583.5 | 1.76× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 292.0 | 166.0 | 1.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,458.5 | 5,375.0 | 1.76× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 354.5 | 1.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,500.0 | 5,375.0 | 1.77× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 145.8 | 1.77× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 731.3 | 412.5 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,833.0 | 5,542.0 | 1.77× faster |
| ndim | 3 elements | 124.6 | 70.2 | 1.77× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| trunc | 3 elements | 238.7 | 134.4 | 1.78× faster |
| round.decimals | 1,024 elements | 1,966.2 | 1,106.9 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,770.5 | 5,500.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 375.0 | 1.78× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| where(condition): 2d | 8 × 2 | 437.5 | 245.9 | 1.78× faster |
| interp | 1,024 elements | 4,857.1 | 2,723.3 | 1.78× faster |
| trunc | 1,024 elements | 411.9 | 230.8 | 1.78× faster |
| Output reuse: positive | 8 × 3, float64 | 260.4 | 145.9 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 335.4 | 187.5 | 1.79× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 395.5 | 1.79× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,014.6 | 5,591.6 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 537.5 | 300.0 | 1.79× faster |
| around.decimals | 1,024 elements | 1,956.2 | 1,089.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,266.6 | 704.2 | 1.80× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 145.9 | 1.80× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,833.3 | 17,129.2 | 1.80× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 291.6 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 416.5 | 1.80× faster |
| linalg.norm | 1,024 elements | 815.4 | 452.5 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 416.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 208.0 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,044.2 | 1,683.1 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 137.5 | 1.82× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 137.5 | 1.82× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 834.0 | 458.0 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 141.7 | 1.82× faster |
| Array method: flatten | 3 elements | 174.5 | 95.6 | 1.83× faster |
| logical not | 1,024 elements | 640.4 | 350.6 | 1.83× faster |
| Output reuse: left shift | 512 × 3, int64 | 662.5 | 362.5 | 1.83× faster |
| isfinite | 1,024 elements | 376.0 | 205.4 | 1.83× faster |
| Array method: copy | 3 elements | 169.4 | 92.5 | 1.83× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,541.0 | 2,479.5 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,145.5 | 1,167.0 | 1.84× faster |
| Output reuse: right shift | 512 × 3, int64 | 666.7 | 362.5 | 1.84× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,408.3 | 17,072.9 | 1.84× faster |
| diagonal | 1 × 3 | 401.0 | 217.7 | 1.84× faster |
| sqrt out | 8 elements | 245.8 | 133.3 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,459.0 | 5,666.5 | 1.85× faster |
| fmin | 1,024 elements | 506.9 | 274.6 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,542.0 | 5,708.5 | 1.85× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.1 | 137.5 | 1.85× faster |
| Output reuse: signbit | 8 × 3, float64 | 254.1 | 137.5 | 1.85× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 137.5 | 1.85× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.2 | 137.5 | 1.85× faster |
| diagonal | 32 × 32 | 402.3 | 217.3 | 1.85× faster |
| arange | 1,024 elements | 425.7 | 229.8 | 1.85× faster |
| fmax | 1,024 elements | 506.2 | 272.7 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,167.0 | 5,458.0 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 187.5 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 816.7 | 437.5 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 439.6 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 439.6 | 1.87× faster |
| where(condition): 1d | 8 elements | 264.6 | 141.7 | 1.87× faster |
| rint | 1,024 elements | 399.6 | 213.7 | 1.87× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,543.7 | 825.0 | 1.87× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 334.0 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 258.3 | 137.5 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 137.5 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 137.5 | 1.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 354.5 | 1.88× faster |
| remainder | 3 elements | 271.3 | 144.1 | 1.88× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 306.2 | 162.5 | 1.88× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| mod | 3 elements | 272.0 | 144.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 375.0 | 1.89× faster |
| Output reuse: take | 8 × 3, float64 | 1,016.7 | 537.5 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,167.0 | 1.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 395.5 | 1.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 417.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,167.0 | 5,354.5 | 1.90× faster |
| subtract | 3 elements | 257.2 | 135.4 | 1.90× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 475.0 | 250.0 | 1.90× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 250.0 | 1.90× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 475.0 | 250.0 | 1.90× faster |
| atleast 2d | 3 elements | 304.8 | 160.4 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 416.0 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 416.0 | 1.90× faster |
| Output reuse: remainder | 8 × 3, float64 | 522.9 | 275.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,520.5 | 2,375.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 459.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,145.5 | 1,125.0 | 1.91× faster |
| ceil | 1,024 elements | 406.6 | 213.2 | 1.91× faster |
| floor | 1,024 elements | 405.7 | 212.5 | 1.91× faster |
| integer add | 1,024 elements, int64 | 449.8 | 235.5 | 1.91× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 458.0 | 1.91× faster |
| atleast 2d | 1,024 elements | 305.8 | 160.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,542.0 | 2,375.0 | 1.91× faster |
| multiply | 3 elements | 259.3 | 135.1 | 1.92× faster |
| Output reuse: subtract | 512 × 3, float64 | 595.8 | 310.4 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 158.3 | 1.92× faster |
| fmin.different | 1,024 elements | 482.3 | 250.4 | 1.93× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 334.0 | 1.93× faster |
| integer subtract | 1,024 elements, int64 | 448.3 | 231.6 | 1.94× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 333.0 | 1.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 839.3 | 432.3 | 1.94× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 375.0 | 1.95× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 308.4 | 1.95× faster |
| Output reuse: multiply | 512 × 3, float64 | 600.0 | 308.3 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,667.0 | 2,395.5 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,667.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,333.0 | 1,708.0 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,792.0 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 1,791.5 | 1.95× faster |
| normalize | 1,024 elements | 1,462.3 | 747.8 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,645.5 | 2,375.0 | 1.96× faster |
| Arguments: take wrap | 8 × 3, float64 | 754.2 | 385.5 | 1.96× faster |
| bitwise and | 1,024 elements | 451.4 | 230.7 | 1.96× faster |
| copysign | 3 elements | 257.1 | 131.3 | 1.96× faster |
| size | 1,024 elements | 146.0 | 74.4 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,125.0 | 1.96× faster |
| empty like | 3 elements | 176.9 | 90.0 | 1.97× faster |
| bitwise or | 1,024 elements | 454.1 | 230.9 | 1.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,812.5 | 1,938.0 | 1.97× faster |
| integer less equal | 1,024 elements, int64 | 428.0 | 217.5 | 1.97× faster |
| add | 3 elements | 259.5 | 131.8 | 1.97× faster |
| bincount | 3 elements | 236.0 | 119.8 | 1.97× faster |
| integer equal | 1,024 elements, int64 | 425.9 | 216.1 | 1.97× faster |
| fabs | 3 elements | 234.6 | 119.0 | 1.97× faster |
| fmax | 3 elements | 265.8 | 134.6 | 1.97× faster |
| arcsin | 1,024 elements | 4,511.3 | 2,283.3 | 1.98× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,858.4 | 17,129.2 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,084.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,084.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| size | 3 elements | 146.3 | 73.8 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,854.0 | 5,979.5 | 1.98× faster |
| arcsinh | 3 elements | 251.5 | 126.7 | 1.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,479.0 | 1,750.0 | 1.99× faster |
| integer greater | 1,024 elements, int64 | 434.2 | 218.1 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,875.0 | 5,958.0 | 1.99× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 334.0 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,479.5 | 5,750.0 | 2.00× faster |
| interp.periodic | 1,024 elements | 21,630.6 | 10,833.7 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.5 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 334.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 316.7 | 158.4 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.5 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 333.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.5 | 2.00× faster |
| in-place power | 3 elements | 250.0 | 125.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 137.5 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,041.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,834.0 | 1,916.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 333.0 | 2.00× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,216.6 | 17,091.6 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.2 | 3,370.8 | 2.00× faster |
| fmin | 3 elements | 266.7 | 133.1 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| where(condition): 2d | 512 × 2 | 4,433.3 | 2,208.4 | 2.01× faster |
| bitwise xor | 1,024 elements | 461.1 | 229.6 | 2.01× faster |
| bitwise not | 1,024 elements | 404.5 | 200.8 | 2.01× faster |
| integer multiply | 1,024 elements, int64 | 724.4 | 359.4 | 2.02× faster |
| integer greater equal | 1,024 elements, int64 | 435.3 | 215.5 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 1,000.0 | 2.02× faster |
| integer not equal | 1,024 elements, int64 | 440.8 | 218.1 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,541.5 | 1,750.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,750.0 | 2.02× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.5 | 1,500.0 | 2.03× faster |
| integer less | 1,024 elements, int64 | 434.2 | 213.8 | 2.03× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,979.5 | 1,959.0 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,167.0 | 2.04× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 577.1 | 283.4 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.0 | 1,084.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,209.0 | 1,083.0 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 833.0 | 2.05× faster |
| arcsin | 3 elements | 240.2 | 117.1 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,622.7 | 790.6 | 2.05× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,241.7 | 1,091.7 | 2.05× faster |
| integer operator.add | 1,024 elements, int64 | 468.1 | 227.9 | 2.05× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| copy | 1,024 elements | 453.3 | 220.4 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,458.0 | 2.06× faster |
| integer operator.subtract | 1,024 elements, int64 | 464.6 | 225.6 | 2.06× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.7 | 275.0 | 2.06× faster |
| bitwise invert | 1,024 elements | 412.7 | 200.2 | 2.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,334.0 | 2.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,625.2 | 788.3 | 2.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,958.5 | 1,917.0 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,458.5 | 5,541.0 | 2.07× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,020.5 | 1,459.0 | 2.07× faster |
| arange | 3 elements | 259.1 | 125.1 | 2.07× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 470.8 | 227.3 | 2.07× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 469.3 | 226.3 | 2.07× faster |
| signbit | 1,024 elements | 355.2 | 171.2 | 2.07× faster |
| 3D vector subtraction | pre-existing rows | 271.8 | 131.0 | 2.07× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.8 | 275.0 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 2,802.3 | 1,349.6 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,812.5 | 5,667.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,458.5 | 2.09× faster |
| rad2deg | 3 elements | 230.3 | 110.4 | 2.09× faster |
| absolute | 1,024 elements | 416.7 | 199.7 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 958.0 | 2.09× faster |
| invert | 1,024 elements | 409.1 | 195.8 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,541.5 | 5,520.5 | 2.09× faster |
| degrees | 3 elements | 230.9 | 110.3 | 2.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,729.5 | 2.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 833.0 | 2.10× faster |
| log1p | 3 elements | 240.4 | 114.4 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 416.0 | 2.10× faster |
| negative | 1,024 elements | 410.5 | 195.1 | 2.10× faster |
| rint | 3 elements | 230.4 | 109.4 | 2.11× faster |
| 2D vector subtraction | pre-existing rows | 271.9 | 129.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| integer absolute | 1,024 elements, int64 | 408.8 | 193.7 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| deg2rad | 3 elements | 229.5 | 108.6 | 2.11× faster |
| integer operator.multiply | 1,024 elements, int64 | 743.5 | 351.8 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 354.5 | 2.12× faster |
| integer positive | 1,024 elements, int64 | 411.3 | 194.3 | 2.12× faster |
| Array method: astype | 3 elements | 211.8 | 100.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,750.0 | 2.12× faster |
| 3D vector component-wise multiplication | pre-existing rows | 277.5 | 130.9 | 2.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.5 | 1,041.0 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 334.0 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,770.5 | 5,541.5 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 709.0 | 333.5 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.5 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.5 | 333.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 959.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,459.0 | 1,625.0 | 2.13× faster |
| 3D vector addition | pre-existing rows | 278.5 | 130.8 | 2.13× faster |
| integer abs | 1,024 elements, int64 | 410.2 | 192.6 | 2.13× faster |
| radians | 3 elements | 231.4 | 108.6 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| 2D vector addition | pre-existing rows | 277.4 | 130.1 | 2.13× faster |
| floor divide | 3 elements | 267.3 | 125.3 | 2.13× faster |
| integer operator.less equal | 1,024 elements, int64 | 452.3 | 212.0 | 2.13× faster |
| operator.xor | 1,024 elements | 482.4 | 226.1 | 2.13× faster |
| integer operator.less | 1,024 elements, int64 | 452.5 | 212.0 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 231.2 | 108.2 | 2.14× faster |
| logical xor | 3 elements | 258.8 | 121.1 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,083.0 | 4,250.0 | 2.14× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 356.3 | 166.7 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,479.5 | 1,625.0 | 2.14× faster |
| abs | 1,024 elements | 425.5 | 198.6 | 2.14× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 750.0 | 350.0 | 2.14× faster |
| integer operator.equal | 1,024 elements, int64 | 454.6 | 211.9 | 2.15× faster |
| integer negative | 1,024 elements, int64 | 411.3 | 191.3 | 2.15× faster |
| 2D vector component-wise multiplication | pre-existing rows | 276.1 | 128.4 | 2.15× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 959.0 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,792.0 | 5,479.0 | 2.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,625.0 | 2.15× faster |
| Output reuse: sum | 512 × 3, float64 | 4,245.8 | 1,970.9 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,979.5 | 4,167.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,334.0 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,604.5 | 2.16× faster |
| integer operator.greater | 1,024 elements, int64 | 456.8 | 211.9 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,458.5 | 5,312.5 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 1,584.0 | 2.16× faster |
| arctan | 3 elements | 240.8 | 111.5 | 2.16× faster |
| integer operator.greater equal | 1,024 elements, int64 | 457.8 | 211.9 | 2.16× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,771.0 | 2,208.0 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,708.0 | 4,020.5 | 2.17× faster |
| logical or | 3 elements | 262.3 | 121.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 542.0 | 250.0 | 2.17× faster |
| true divide | 3 elements | 252.2 | 116.1 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,875.0 | 5,458.0 | 2.18× faster |
| fmin.different | 3 elements | 242.1 | 111.2 | 2.18× faster |
| integer operator.not equal | 1,024 elements, int64 | 462.6 | 212.4 | 2.18× faster |
| Output reuse: right shift | 8 × 3, int64 | 472.9 | 216.7 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,729.5 | 2,167.0 | 2.18× faster |
| Output reuse: left shift | 8 × 3, int64 | 472.9 | 216.6 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| log2 | 3 elements | 238.1 | 109.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,583.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,583.0 | 2.19× faster |
| log10 | 3 elements | 240.0 | 109.8 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 1,334.0 | 2.19× faster |
| sign | 1,024 elements | 981.2 | 448.4 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,833.3 | 837.5 | 2.19× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 333.0 | 2.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 729.5 | 333.0 | 2.19× faster |
| exp | 3 elements | 236.0 | 107.7 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,563.0 | 5,270.5 | 2.19× faster |
| sinh | 3 elements | 240.6 | 109.6 | 2.20× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 209.0 | 2.20× faster |
| log | 3 elements | 237.9 | 108.3 | 2.20× faster |
| expm1 | 3 elements | 237.9 | 108.3 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,541.5 | 5,250.0 | 2.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 417.0 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.5 | 208.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.5 | 1,000.0 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,209.0 | 1,000.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,854.5 | 1,291.5 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 791.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,792.0 | 3,958.5 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 201.9 | 90.8 | 2.22× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 282.9 | 127.1 | 2.23× faster |
| Array method: all | 1,024 elements | 1,058.5 | 475.5 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,229.5 | 1,000.0 | 2.23× faster |
| integer operator.positive | 1,024 elements, int64 | 418.6 | 187.6 | 2.23× faster |
| unique | 1,024 elements | 13,628.3 | 6,105.1 | 2.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 447.9 | 2.23× faster |
| Array method: min | 1,024 elements | 469.3 | 209.9 | 2.24× faster |
| Array method: max | 1,024 elements | 468.5 | 209.2 | 2.24× faster |
| random.rand | 1,024 elements | 3,777.3 | 1,684.8 | 2.24× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| empty like | 1,024 elements | 205.2 | 91.3 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 562.5 | 250.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| Output reuse: vecdot | 8 × 3, float64 | 591.6 | 262.5 | 2.25× faster |
| divide | 3 elements | 252.5 | 112.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,417.0 | 5,062.5 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 1,292.0 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,770.5 | 5,209.0 | 2.26× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,083.4 | 918.7 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.5 | 1,000.0 | 2.27× faster |
| integer operator.absolute | 1,024 elements, int64 | 416.0 | 183.2 | 2.27× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,145.8 | 8,870.8 | 2.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 916.5 | 2.27× faster |
| integer operator.invert | 1,024 elements, int64 | 420.6 | 184.8 | 2.28× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,208.0 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,208.0 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,479.5 | 5,042.0 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 750.0 | 2.28× faster |
| operator.divmod | 3 elements | 607.7 | 266.7 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,042.0 | 2.28× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,042.0 | 2.28× faster |
| integer operator.negative | 1,024 elements, int64 | 422.7 | 185.4 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,875.0 | 5,208.0 | 2.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 292.0 | 2.28× faster |
| logical and | 1,024 elements | 1,062.9 | 465.8 | 2.28× faster |
| shape | 3 elements | 135.6 | 59.4 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 1,167.0 | 2.29× faster |
| shape | 1,024 elements | 135.0 | 59.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.5 | 291.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 1,000.0 | 2.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 1,000.0 | 2.29× faster |
| in-place power | 1,024 elements | 667.0 | 291.0 | 2.29× faster |
| squared distance | 1,024 elements | 970.2 | 421.7 | 2.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 959.0 | 2.30× faster |
| copy | 3 elements | 281.2 | 122.1 | 2.30× faster |
| vstack | 1,024 elements | 1,451.9 | 629.2 | 2.31× faster |
| signbit | 3 elements | 226.0 | 97.7 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 770.5 | 333.0 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 770.5 | 333.0 | 2.31× faster |
| Output reuse: var | 512 × 3, float64 | 13,106.2 | 5,658.3 | 2.32× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 1,042.0 | 2.32× faster |
| integer divmod | 3 elements, int64 | 593.3 | 255.8 | 2.32× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,709.0 | 1,167.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,562.5 | 1,958.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| isinf | 3 elements | 233.5 | 100.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.0 | 250.0 | 2.34× faster |
| integer true divide | 1,024 elements, int64 | 1,594.8 | 680.9 | 2.34× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,542.0 | 1,937.5 | 2.34× faster |
| integer divide | 1,024 elements, int64 | 1,596.9 | 680.8 | 2.35× faster |
| Output reuse: divide | 8 × 3, float64 | 391.7 | 166.7 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 354.5 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.0 | 1,187.5 | 2.35× faster |
| Output reuse: hypot | 8 × 3, float64 | 441.6 | 187.5 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 541.0 | 229.5 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 229.5 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,250.0 | 1,375.0 | 2.36× faster |
| Arguments: var correction | 512 × 3, float64 | 13,200.0 | 5,579.2 | 2.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 334.0 | 2.37× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 334.0 | 2.37× faster |
| arctan2 | 3 elements | 267.2 | 112.7 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 334.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 333.5 | 2.37× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,256.2 | 5,587.5 | 2.37× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,375.0 | 1,000.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.5 | 333.0 | 2.38× faster |
| Output reuse: std | 512 × 3, float64 | 13,570.9 | 5,708.3 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| isnan | 3 elements | 233.5 | 98.1 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,084.0 | 2.38× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,141.7 | 5,508.3 | 2.39× faster |
| Output reuse: multiply | 8 × 3, float64 | 397.9 | 166.6 | 2.39× faster |
| maximum | 3 elements | 260.6 | 109.1 | 2.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,605.0 | 671.6 | 2.39× faster |
| isfinite | 3 elements | 234.6 | 98.1 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 1,167.0 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 209.0 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 209.0 | 2.39× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 209.0 | 2.39× faster |
| in-place mod | 3 elements | 500.0 | 209.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 1,167.0 | 2.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| minimum | 3 elements | 260.5 | 108.6 | 2.40× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 166.7 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.0 | 1,750.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,750.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,209.0 | 1,750.0 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 2,250.0 | 2.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,229.0 | 1,750.0 | 2.42× faster |
| Output reuse: maximum | 8 × 3, float64 | 404.1 | 166.7 | 2.42× faster |
| Output reuse: minimum | 8 × 3, float64 | 404.2 | 166.7 | 2.42× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 333.0 | 2.44× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 589.6 | 241.6 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,062.5 | 3,708.0 | 2.44× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,272.9 | 520.8 | 2.44× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,050.0 | 429.2 | 2.45× faster |
| integer power | 3 elements, int64 | 255.1 | 104.1 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,391.7 | 566.7 | 2.46× faster |
| nonzero | 3 elements | 335.8 | 136.7 | 2.46× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 100.0 | 2.46× faster |
| Arguments: std correction | 512 × 3, float64 | 13,664.5 | 5,554.1 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,125.0 | 3,708.0 | 2.46× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 1,041.0 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 266.6 | 108.3 | 2.46× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,725.0 | 5,570.8 | 2.46× faster |
| transpose | 1 × 3 | 238.1 | 96.5 | 2.47× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 979.5 | 2.47× faster |
| cos | 3 elements | 236.1 | 95.6 | 2.47× faster |
| count nonzero | 3 elements | 168.3 | 68.1 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,416.0 | 2.47× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,623.0 | 5,508.3 | 2.47× faster |
| transpose | 16 × 64 | 238.3 | 96.3 | 2.47× faster |
| arccos | 3 elements | 236.1 | 95.4 | 2.47× faster |
| unravel index | 3 elements | 465.6 | 187.7 | 2.48× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,041.0 | 2.48× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,437.5 | 579.1 | 2.48× faster |
| 3D vector component-wise division | pre-existing rows | 268.6 | 108.2 | 2.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,208.0 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,729.5 | 3,500.0 | 2.49× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,604.5 | 1,042.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,542.0 | 1,417.0 | 2.50× faster |
| Arguments: reshape copy | 512 × 3, float64 | 916.7 | 366.7 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| column stack | 1,024 elements | 1,830.0 | 731.3 | 2.50× faster |
| tan | 3 elements | 237.2 | 94.7 | 2.50× faster |
| Output reuse: round | 8 × 3, float64 | 616.7 | 245.8 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,792.0 | 3,500.0 | 2.51× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.3 | 162.5 | 2.51× faster |
| sin | 3 elements | 237.1 | 94.2 | 2.52× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 160.4 | 2.52× faster |
| logical and | 3 elements | 260.9 | 103.5 | 2.52× faster |
| Arguments: interp period | 512 elements | 9,560.4 | 3,787.5 | 2.52× faster |
| ceil | 3 elements | 233.1 | 92.1 | 2.53× faster |
| integer pow | 3 elements, int64 | 260.8 | 103.0 | 2.53× faster |
| unique: return counts | 512 elements | 7,543.7 | 2,979.2 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,770.5 | 5,437.5 | 2.53× faster |
| Output reuse: clip | 512 × 3, float64 | 2,237.5 | 883.4 | 2.53× faster |
| integer equal | 3 elements, int64 | 253.6 | 100.1 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 312.5 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 1,166.5 | 2.54× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,933.4 | 2,731.3 | 2.54× faster |
| floor | 3 elements | 234.0 | 92.1 | 2.54× faster |
| 2D vector component-wise division | pre-existing rows | 267.4 | 105.2 | 2.54× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 1,000.0 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,354.5 | 5,250.0 | 2.54× faster |
| integer mod | 3 elements, int64 | 251.1 | 98.6 | 2.55× faster |
| integer remainder | 3 elements, int64 | 251.9 | 98.7 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,062.5 | 2,375.0 | 2.55× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 158.3 | 2.55× faster |
| integer floor divide | 3 elements, int64 | 255.5 | 99.9 | 2.56× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,041.0 | 2.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| where(condition): 1d | 512 elements | 1,091.7 | 425.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.5 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 291.0 | 2.58× faster |
| hypot | 3 elements | 256.2 | 99.4 | 2.58× faster |
| integer less equal | 3 elements, int64 | 252.9 | 98.1 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,000.0 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 1,000.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,688.0 | 5,291.5 | 2.59× faster |
| integer negative | 3 elements, int64 | 232.3 | 89.7 | 2.59× faster |
| sign | 3 elements | 237.3 | 91.6 | 2.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,125.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| Output reuse: fmin | 8 × 3, float64 | 400.0 | 154.2 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,542.0 | 1,750.0 | 2.60× faster |
| integer not equal | 3 elements, int64 | 252.1 | 97.0 | 2.60× faster |
| bincount | 1,024 elements | 1,551.2 | 596.5 | 2.60× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 368.7 | 141.6 | 2.60× faster |
| integer positive | 3 elements, int64 | 236.2 | 90.7 | 2.60× faster |
| result type | 1,024 elements | 134.5 | 51.6 | 2.61× faster |
| right shift | 3 elements | 263.2 | 100.9 | 2.61× faster |
| result type | 3 elements | 134.8 | 51.6 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,020.5 | 2.61× faster |
| bitwise invert | 3 elements | 232.7 | 89.0 | 2.61× faster |
| integer add | 3 elements, int64 | 255.0 | 97.5 | 2.62× faster |
| integer less | 3 elements, int64 | 257.1 | 98.3 | 2.62× faster |
| invert | 3 elements | 231.8 | 88.6 | 2.62× faster |
| integer greater equal | 3 elements, int64 | 258.3 | 98.7 | 2.62× faster |
| positive | 3 elements | 236.2 | 90.1 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 1,000.0 | 2.62× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 333.0 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| integer greater | 3 elements, int64 | 257.3 | 97.8 | 2.63× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 1,020.5 | 2.63× faster |
| integer multiply | 3 elements, int64 | 256.6 | 97.4 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,395.5 | 5,083.0 | 2.64× faster |
| unravel index | 1,024 elements | 1,884.6 | 714.4 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,625.0 | 1,750.0 | 2.64× faster |
| isscalar | 3 elements | 471.2 | 178.1 | 2.65× faster |
| count nonzero | 1,024 elements | 512.9 | 193.8 | 2.65× faster |
| bitwise not | 3 elements | 234.3 | 88.5 | 2.65× faster |
| integer abs | 3 elements, int64 | 232.8 | 87.9 | 2.65× faster |
| isscalar | 1,024 elements | 471.9 | 178.1 | 2.65× faster |
| integer absolute | 3 elements, int64 | 232.5 | 87.6 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 2,291.5 | 2.65× faster |
| bitwise or | 3 elements | 256.4 | 96.5 | 2.66× faster |
| copysign | 1,024 elements | 704.8 | 264.8 | 2.66× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 1,000.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 1,000.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,458.0 | 5,042.0 | 2.67× faster |
| greater equal | 3 elements | 263.4 | 98.6 | 2.67× faster |
| integer subtract | 3 elements, int64 | 255.8 | 95.7 | 2.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,125.0 | 2,291.0 | 2.67× faster |
| searchsorted | 1,024 elements | 8,113.3 | 3,034.6 | 2.67× faster |
| bitwise and | 3 elements | 258.3 | 96.5 | 2.68× faster |
| integer maximum | 3 elements, int64 | 255.4 | 95.4 | 2.68× faster |
| less equal | 3 elements | 263.6 | 98.2 | 2.68× faster |
| greater | 3 elements | 262.6 | 97.8 | 2.69× faster |
| reshape | 1,024 elements | 409.2 | 152.3 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,437.5 | 5,000.0 | 2.69× faster |
| equal | 3 elements | 263.4 | 98.0 | 2.69× faster |
| Output reuse: mean | 512 × 3, float64 | 5,312.5 | 1,975.0 | 2.69× faster |
| less | 3 elements | 264.5 | 98.3 | 2.69× faster |
| not equal | 3 elements | 263.7 | 98.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,146.0 | 4,875.0 | 2.70× faster |
| integer minimum | 3 elements, int64 | 255.0 | 94.5 | 2.70× faster |
| logical not | 3 elements | 238.6 | 88.2 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,808.3 | 666.7 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| diag | 32 elements | 908.3 | 334.6 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 291.5 | 2.72× faster |
| integer operator.power | 3 elements, int64 | 269.1 | 99.0 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 1,042.0 | 2.72× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,020.5 | 375.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 3D vector absolute value | pre-existing rows | 235.0 | 86.3 | 2.72× faster |
| bitwise xor | 3 elements | 262.9 | 96.5 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,166.5 | 792.0 | 2.74× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 1,125.0 | 2.74× faster |
| Array method: sum | 1,024 elements | 573.7 | 209.2 | 2.74× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 916.5 | 334.0 | 2.74× faster |
| Output reuse: positive | 512 × 3, float64 | 802.0 | 291.7 | 2.75× faster |
| left shift | 3 elements | 264.5 | 96.2 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,209.0 | 1,167.0 | 2.75× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,191.7 | 433.3 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 333.0 | 2.75× faster |
| 2D vector absolute value | pre-existing rows | 237.2 | 86.1 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 166.5 | 2.76× faster |
| diff | 1,024 elements | 1,325.8 | 480.8 | 2.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 1,042.0 | 2.76× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 943.7 | 341.7 | 2.76× faster |
| vstack | 3 elements | 1,136.2 | 410.8 | 2.77× faster |
| column stack | 3 elements | 1,052.7 | 380.2 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,750.0 | 4,958.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,770.5 | 4,958.5 | 2.78× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 393.7 | 141.7 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.0 | 1,250.0 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 209.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 209.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,375.0 | 4,792.0 | 2.79× faster |
| 3D vector unary plus | pre-existing rows | 245.6 | 87.9 | 2.79× faster |
| negative | 3 elements | 236.4 | 84.6 | 2.79× faster |
| sqrt | 3 elements | 229.1 | 81.9 | 2.80× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.0 | 1,042.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,416.5 | 4,792.0 | 2.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,250.0 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.5 | 208.0 | 2.81× faster |
| 2D vector unary plus | pre-existing rows | 244.2 | 86.9 | 2.81× faster |
| Arguments: index range | 512 × 3, float64 | 22,337.4 | 7,948.0 | 2.81× faster |
| Array method: astype | 1,024 elements | 648.5 | 230.7 | 2.81× faster |
| integer power | 1,024 elements, int64 | 1,815.9 | 645.7 | 2.81× faster |
| integer operator.less | 3 elements, int64 | 274.2 | 97.5 | 2.81× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 770.5 | 2.81× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 937.5 | 333.0 | 2.82× faster |
| operator.floordiv | 3 elements | 272.6 | 96.8 | 2.82× faster |
| integer operator.greater equal | 3 elements, int64 | 274.7 | 97.5 | 2.82× faster |
| integer pow | 1,024 elements, int64 | 1,789.7 | 634.9 | 2.82× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 354.5 | 2.82× faster |
| absolute | 3 elements | 235.5 | 83.4 | 2.82× faster |
| integer operator.not equal | 3 elements, int64 | 274.7 | 97.2 | 2.83× faster |
| integer operator.less equal | 3 elements, int64 | 275.0 | 97.2 | 2.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,145.5 | 2.84× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 993.8 | 350.0 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,042.0 | 2.84× faster |
| integer operator.equal | 3 elements, int64 | 276.1 | 97.2 | 2.84× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,741.7 | 612.5 | 2.84× faster |
| integer operator.greater | 3 elements, int64 | 275.6 | 96.9 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,166.0 | 4,625.0 | 2.85× faster |
| Arguments: bincount weights | 512 elements | 1,631.3 | 573.0 | 2.85× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,758.3 | 616.7 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 292.0 | 2.86× faster |
| round.decimals | 3 elements | 1,446.5 | 506.0 | 2.86× faster |
| bool | scalar 3 | 162.1 | 56.7 | 2.86× faster |
| stack | 1,024 elements | 1,577.2 | 551.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| integer operator.power | 1,024 elements, int64 | 1,830.3 | 638.9 | 2.86× faster |
| abs | 3 elements | 235.5 | 82.2 | 2.86× faster |
| distance | 1,024 elements | 1,307.5 | 456.1 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| integer operator.remainder | 3 elements, int64 | 267.7 | 93.0 | 2.88× faster |
| Output reuse: greater | 8 × 3, float64 | 408.3 | 141.7 | 2.88× faster |
| Output reuse: greater equal | 8 × 3, float64 | 408.4 | 141.7 | 2.88× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.4 | 141.6 | 2.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 750.0 | 2.89× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 958.0 | 2.89× faster |
| Output reuse: equal | 8 × 3, float64 | 410.4 | 141.7 | 2.90× faster |
| around.decimals | 3 elements | 1,434.0 | 494.8 | 2.90× faster |
| matmul | 1,024 elements | 654.3 | 225.2 | 2.91× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 141.7 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 958.5 | 2.91× faster |
| bool | scalar 1,024 | 163.1 | 56.0 | 2.91× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,408.3 | 483.4 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 958.0 | 2.91× faster |
| Output reuse: stack | 8 × 3, float64 | 1,500.0 | 514.5 | 2.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,312.5 | 792.0 | 2.92× faster |
| Output reuse: not equal | 8 × 3, float64 | 414.5 | 141.7 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 270.5 | 2.93× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,037.5 | 354.2 | 2.93× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 625.0 | 2.93× faster |
| Arguments: tobytes order | 512 × 3, float64 | 916.7 | 312.5 | 2.93× faster |
| integer operator.positive | 3 elements, int64 | 246.0 | 83.8 | 2.94× faster |
| integer operator.bitwise and | 3 elements, int64 | 276.3 | 93.9 | 2.94× faster |
| Arguments: index range | 8 × 3, float64 | 1,287.5 | 437.5 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 750.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.5 | 750.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,333.5 | 792.0 | 2.95× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 241.7 | 81.9 | 2.95× faster |
| random.uniform | 1,024 elements | 5,100.6 | 1,724.4 | 2.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,958.0 | 1,000.0 | 2.96× faster |
| operator.right shift | 3 elements | 278.0 | 93.9 | 2.96× faster |
| fliplr | 3 elements | 229.0 | 77.3 | 2.96× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,856.7 | 6,702.0 | 2.96× faster |
| integer operator.negative | 3 elements, int64 | 243.6 | 82.2 | 2.96× faster |
| fliplr | 1,024 elements | 228.5 | 77.1 | 2.96× faster |
| dot | 1,024 elements | 505.7 | 170.6 | 2.96× faster |
| integer operator.invert | 3 elements, int64 | 245.1 | 82.6 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,479.5 | 4,542.0 | 2.97× faster |
| integer operator.subtract | 3 elements, int64 | 271.0 | 91.2 | 2.97× faster |
| integer operator.multiply | 3 elements, int64 | 275.7 | 92.5 | 2.98× faster |
| integer operator.add | 3 elements, int64 | 274.2 | 91.9 | 2.98× faster |
| integer operator.bitwise or | 3 elements, int64 | 277.2 | 92.7 | 2.99× faster |
| integer operator.absolute | 3 elements, int64 | 243.1 | 81.2 | 2.99× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,479.5 | 4,500.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,167.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,167.0 | 3.00× faster |
| reshape | 3 elements | 414.2 | 138.1 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| take | 1,024 elements | 2,904.2 | 967.9 | 3.00× faster |
| operator.left shift | 3 elements | 280.7 | 93.5 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| determinant | 32 × 32 | 4,796.2 | 1,593.6 | 3.01× faster |
| array | 1,024 elements | 20,030.2 | 6,653.4 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,487.5 | 493.8 | 3.01× faster |
| broadcast arrays | 1,024 elements | 767.1 | 254.4 | 3.02× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 741.7 | 245.9 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,083.5 | 4,334.0 | 3.02× faster |
| operator.xor | 3 elements | 282.8 | 93.5 | 3.02× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,291.5 | 3.03× faster |
| Array protocol: iter | 1,024 int64 elements | 20,103.7 | 6,638.5 | 3.03× faster |
| linalg.det | 32 × 32 | 4,817.3 | 1,588.8 | 3.03× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,604.5 | 3,167.0 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,145.5 | 4,333.5 | 3.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,731.3 | 1,558.3 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,167.0 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,035.4 | 3,958.3 | 3.04× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 500.0 | 3.04× faster |
| Arguments: searchsorted right | 512 elements | 666.6 | 218.8 | 3.05× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,917.0 | 3,250.0 | 3.05× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,808.4 | 591.6 | 3.06× faster |
| diag | 3 elements | 666.2 | 217.7 | 3.06× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 625.0 | 3.07× faster |
| inner | 1,024 elements | 609.2 | 198.5 | 3.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,583.5 | 1,167.0 | 3.07× faster |
| Array method: prod | 3 elements | 438.5 | 142.7 | 3.07× faster |
| random.rand | 3 elements | 342.5 | 111.2 | 3.08× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 950.0 | 308.4 | 3.08× faster |
| flatnonzero | 3 elements | 587.5 | 190.6 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 500.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,542.0 | 500.0 | 3.08× faster |
| Array method: max | 3 elements | 374.4 | 121.3 | 3.09× faster |
| array equiv | 3 elements | 923.8 | 298.8 | 3.09× faster |
| Arguments: reshape copy | 8 × 3, float64 | 695.8 | 225.0 | 3.09× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,650.0 | 533.3 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 833.0 | 3.10× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,812.0 | 583.0 | 3.11× faster |
| 3D vector negation | pre-existing rows | 246.3 | 79.1 | 3.11× faster |
| not equal | 1,024 elements | 673.0 | 216.1 | 3.11× faster |
| 2D vector negation | pre-existing rows | 246.0 | 78.9 | 3.12× faster |
| Array method: min | 3 elements | 375.4 | 120.1 | 3.13× faster |
| broadcast arrays | 3 elements | 773.1 | 247.3 | 3.13× faster |
| sort | 3 elements, non-monotonic | 520.4 | 166.2 | 3.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,437.5 | 458.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.5 | 292.0 | 3.14× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,666.6 | 529.2 | 3.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 542.0 | 3.15× faster |
| Arguments: unique equal nan | 512 elements | 7,450.0 | 2,362.5 | 3.15× faster |
| greater | 1,024 elements | 673.0 | 213.2 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,042.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 1,041.5 | 3.16× faster |
| Arguments: ones like shape | 512 × 3, float64 | 975.0 | 308.4 | 3.16× faster |
| equal | 1,024 elements | 674.1 | 213.2 | 3.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| less | 1,024 elements | 674.3 | 212.7 | 3.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.5 | 959.0 | 3.17× faster |
| less equal | 1,024 elements | 675.0 | 212.8 | 3.17× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 958.5 | 3.17× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 985.4 | 310.4 | 3.17× faster |
| greater equal | 1,024 elements | 674.7 | 212.4 | 3.18× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,708.0 | 1,167.0 | 3.18× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,264.6 | 1,970.9 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,458.0 | 458.0 | 3.18× faster |
| frombuffer.offset | 3 elements | 314.6 | 98.8 | 3.18× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.5 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 833.5 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,208.0 | 1,000.0 | 3.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,179.2 | 679.2 | 3.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,241.7 | 697.9 | 3.21× faster |
| eye | 32 × 32 | 979.8 | 304.8 | 3.21× faster |
| Arguments: full like shape | 512 × 3, float64 | 979.1 | 304.2 | 3.22× faster |
| Output reuse: clip | 8 × 3, float64 | 1,195.8 | 370.8 | 3.22× faster |
| array equal | 3 elements | 776.2 | 240.6 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.5 | 1,062.5 | 3.24× faster |
| frombuffer.offset | 1,024 elements | 319.6 | 98.7 | 3.24× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.8 | 345.8 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 167.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 250.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.5 | 3.26× faster |
| positive | 1,024 elements | 635.3 | 195.0 | 3.26× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,834.0 | 562.5 | 3.26× faster |
| squared length | 1,024 elements | 522.6 | 160.1 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,654.2 | 812.5 | 3.27× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.8 | 664.5 | 3.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,042.0 | 3.28× faster |
| Array protocol: repr | 1,024 int64 elements | 13,995.4 | 4,261.1 | 3.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.0 | 583.0 | 3.29× faster |
| hstack | 1,024 elements | 1,145.0 | 347.9 | 3.29× faster |
| moveaxis | 1 × 3 | 1,555.6 | 472.5 | 3.29× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,062.5 | 3.29× faster |
| cumprod | 1,024 elements | 4,509.9 | 1,365.5 | 3.30× faster |
| ix  | 1,024 elements | 1,291.3 | 390.9 | 3.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 542.0 | 3.31× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,166.7 | 1,562.5 | 3.31× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 1,083.0 | 3.31× faster |
| moveaxis | 16 × 64 | 1,563.5 | 471.9 | 3.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| all | 1,024 elements | 1,461.4 | 437.8 | 3.34× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,020.5 | 3.35× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,708.4 | 1,400.0 | 3.36× faster |
| full | 1,024 elements | 625.6 | 186.0 | 3.36× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,179.1 | 350.0 | 3.37× faster |
| array equiv | 1,024 elements | 1,381.5 | 409.2 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,833.0 | 542.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,834.0 | 542.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 541.5 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 959.0 | 3.39× faster |
| trace | 32 × 32 | 689.4 | 203.1 | 3.39× faster |
| Array protocol: iter | 3 int64 elements | 427.7 | 125.6 | 3.41× faster |
| int64 | scalar 3 | 188.3 | 55.2 | 3.41× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,152.1 | 337.5 | 3.41× faster |
| intp | scalar 3 | 188.5 | 55.2 | 3.41× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,214.6 | 1,527.0 | 3.41× faster |
| eye | 2 × 2 | 679.6 | 199.0 | 3.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,000.0 | 3.42× faster |
| rollaxis | 16 × 64 | 389.2 | 113.8 | 3.42× faster |
| rollaxis | 1 × 3 | 390.4 | 114.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,854.5 | 541.5 | 3.42× faster |
| int64 | scalar 1,024 | 188.5 | 55.0 | 3.43× faster |
| intp | scalar 1,024 | 189.2 | 55.2 | 3.43× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 1,000.0 | 3.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,216.6 | 643.7 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,750.0 | 1,667.0 | 3.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 1,000.0 | 3.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| Output reuse: not equal | 512 × 3, float64 | 966.7 | 279.1 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 625.0 | 3.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,083.0 | 1,750.0 | 3.48× faster |
| ix  | 3 elements | 1,287.6 | 370.0 | 3.48× faster |
| diff | 3 elements | 1,137.3 | 326.7 | 3.48× faster |
| Arguments: index tuple | 512 × 3, float64 | 943.8 | 270.8 | 3.49× faster |
| logical or | 1,024 elements | 1,062.7 | 304.7 | 3.49× faster |
| operator.matmul | 1,024 elements | 672.9 | 192.9 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,125.0 | 1,750.0 | 3.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 583.0 | 166.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,708.0 | 1,625.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,750.0 | 1,625.0 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 541.0 | 3.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,354.0 | 1,792.0 | 3.55× faster |
| array equal | 1,024 elements | 1,224.2 | 345.2 | 3.55× faster |
| Arguments: index tuple | 8 × 3, float64 | 945.9 | 266.7 | 3.55× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.6 | 279.2 | 3.55× faster |
| Array method: any | 3 elements | 704.0 | 197.9 | 3.56× faster |
| divmod | 3 elements | 608.7 | 170.7 | 3.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,125.0 | 1,708.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,083.0 | 1,417.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,083.0 | 1,417.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,459.0 | 958.0 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,167.0 | 1,708.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,416.5 | 1,500.0 | 3.61× faster |
| Output reuse: greater | 512 × 3, float64 | 966.6 | 266.7 | 3.62× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 266.7 | 3.62× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,812.5 | 500.0 | 3.62× faster |
| full like | 1,024 elements | 734.4 | 202.5 | 3.63× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,168.8 | 1,970.8 | 3.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,170.9 | 1,970.9 | 3.64× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,745.9 | 1,304.2 | 3.64× faster |
| where | 1,024 elements | 1,048.5 | 288.0 | 3.64× faster |
| Output reuse: argmax | 8 × 3, float64 | 623.0 | 170.9 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,771.0 | 1,583.0 | 3.65× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,195.9 | 6,602.1 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,416.5 | 1,750.0 | 3.67× faster |
| Output reuse: equal | 512 × 3, float64 | 962.5 | 262.5 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,417.0 | 1,750.0 | 3.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,177.0 | 6,587.5 | 3.67× faster |
| trace | 1 × 3 | 687.7 | 187.3 | 3.67× faster |
| Arguments: astype dtype | 512 × 3, float64 | 889.6 | 241.7 | 3.68× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.6 | 262.5 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,643.7 | 1,804.1 | 3.68× faster |
| Output reuse: argmin | 8 × 3, float64 | 629.1 | 170.8 | 3.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,550.0 | 420.8 | 3.68× faster |
| take | 3 elements | 587.3 | 159.2 | 3.69× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,829.1 | 495.8 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 542.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 417.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 417.0 | 3.70× faster |
| Output reuse: less | 512 × 3, float64 | 970.8 | 262.5 | 3.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,854.5 | 500.0 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.5 | 1,187.5 | 3.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 750.0 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,771.0 | 1,542.0 | 3.74× faster |
| identity | 32 × 32 | 1,223.5 | 326.9 | 3.74× faster |
| meshgrid | two 32-element vectors | 6,395.4 | 1,706.9 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,791.0 | 1,542.0 | 3.76× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,604.0 | 959.0 | 3.76× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,604.0 | 959.0 | 3.76× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,750.0 | 6,577.1 | 3.76× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,781.2 | 6,583.3 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,334.0 | 1,417.0 | 3.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,064.6 | 1,875.0 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,812.5 | 1,542.0 | 3.77× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,770.5 | 1,000.0 | 3.77× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,729.5 | 458.0 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,459.0 | 1,708.0 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,520.5 | 1,458.5 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,771.0 | 1,520.5 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,584.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 416.0 | 3.81× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,714.6 | 450.0 | 3.81× faster |
| round | 1,024 elements | 773.5 | 202.6 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 458.0 | 3.82× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,218.8 | 841.6 | 3.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,312.5 | 604.5 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,417.0 | 1,416.0 | 3.83× faster |
| stack | 3 elements | 1,218.8 | 318.3 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,542.0 | 1,708.0 | 3.83× faster |
| isneginf | 1,024 elements | 1,154.4 | 300.4 | 3.84× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,387.5 | 6,606.3 | 3.84× faster |
| expand dims | 3 elements | 916.0 | 237.7 | 3.85× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,237.5 | 839.5 | 3.86× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,020.5 | 1,042.0 | 3.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,709.0 | 1,479.5 | 3.86× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,112.5 | 287.5 | 3.87× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,504.2 | 1,420.9 | 3.87× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,875.0 | 1,000.0 | 3.88× faster |
| Output reuse: prod | 512 × 3, float64 | 3,845.8 | 991.7 | 3.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,533.4 | 6,583.3 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 333.0 | 3.88× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,535.4 | 1,425.0 | 3.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,670.8 | 6,572.9 | 3.91× faster |
| around | 1,024 elements | 773.1 | 197.9 | 3.91× faster |
| ones | 1,024 elements | 708.7 | 181.3 | 3.91× faster |
| in-place floor divide | 1,024 elements | 1,791.0 | 458.0 | 3.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,020.5 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,208.0 | 1,583.0 | 3.92× faster |
| ravel multi index | 3 elements | 600.0 | 152.7 | 3.93× faster |
| expand dims | 1,024 elements | 915.2 | 232.9 | 3.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.0 | 958.0 | 3.94× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,858.4 | 6,568.7 | 3.94× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,312.5 | 333.0 | 3.94× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.0 | 127.6 | 3.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,104.5 | 1,541.5 | 3.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,125.0 | 1,542.0 | 3.97× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,593.8 | 400.0 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 542.0 | 135.5 | 4.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,000.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 666.0 | 166.0 | 4.01× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.7 | 129.0 | 4.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,771.0 | 1,437.5 | 4.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.7 | 113.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 666.5 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,812.5 | 695.8 | 4.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,229.5 | 1,041.0 | 4.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,125.0 | 1,500.0 | 4.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.0 | 1,000.0 | 4.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,312.5 | 1,292.0 | 4.11× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.5 | 129.0 | 4.11× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.7 | 126.3 | 4.11× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 524.7 | 127.4 | 4.12× faster |
| 2D vector addition | indexed row, tuple as left operand | 525.3 | 127.5 | 4.12× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 526.0 | 127.3 | 4.13× faster |
| 2D vector addition | indexed row, tuple as right operand | 526.2 | 127.3 | 4.13× faster |
| broadcast shapes | 3 elements | 778.1 | 187.1 | 4.16× faster |
| argmax | 1,024 elements | 1,301.5 | 312.7 | 4.16× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 543.8 | 130.2 | 4.18× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 547.0 | 130.7 | 4.19× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,691.7 | 404.2 | 4.19× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,416.0 | 1,291.0 | 4.20× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.9 | 130.8 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| interp.unordered | 3 elements | 496.5 | 118.1 | 4.20× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 595.8 | 141.6 | 4.21× faster |
| Arguments: searchsorted right | 8 elements | 650.0 | 154.2 | 4.22× faster |
| Output reuse: take | 512 × 3, float64 | 3,891.7 | 923.0 | 4.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.0 | 958.0 | 4.22× faster |
| Arguments: ones like shape | 8 × 3, float64 | 808.4 | 191.6 | 4.22× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 791.6 | 187.5 | 4.22× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.0 | 1,041.0 | 4.22× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.9 | 121.6 | 4.23× faster |
| 3D vector addition | indexed row, tuple as right operand | 548.4 | 129.7 | 4.23× faster |
| cumsum | 1,024 elements | 4,427.9 | 1,047.1 | 4.23× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,691.7 | 400.0 | 4.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,229.5 | 1,000.0 | 4.23× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 549.0 | 129.8 | 4.23× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,145.8 | 270.9 | 4.23× faster |
| broadcast shapes | 1,024 elements | 787.7 | 186.2 | 4.23× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 777.1 | 183.4 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 166.5 | 4.25× faster |
| Array method: mean | 1,024 elements | 1,348.5 | 317.1 | 4.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| ptp | 1,024 elements | 1,467.3 | 344.8 | 4.26× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,135.5 | 266.7 | 4.26× faster |
| Arguments: take clip | 512 × 3, float64 | 4,475.0 | 1,050.0 | 4.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,437.5 | 1,041.0 | 4.26× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,114.6 | 495.8 | 4.27× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 708.0 | 166.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,584.0 | 604.5 | 4.27× faster |
| Array method: sum | 3 elements | 379.0 | 88.6 | 4.28× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 479.2 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,250.0 | 1,458.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 291.5 | 4.29× faster |
| identity | 2 × 2 | 905.2 | 210.8 | 4.29× faster |
| integer divide | 3 elements, int64 | 541.5 | 126.1 | 4.29× faster |
| integer true divide | 3 elements, int64 | 541.5 | 126.1 | 4.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 291.0 | 4.30× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.3 | 124.5 | 4.32× faster |
| Arguments: full like shape | 8 × 3, float64 | 820.8 | 189.6 | 4.33× faster |
| array split | 1,024 elements | 3,515.0 | 811.9 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,412.5 | 325.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,542.0 | 583.5 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,542.0 | 583.0 | 4.36× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| interp | 3 elements | 497.5 | 113.1 | 4.40× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,209.0 | 500.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 291.5 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 291.5 | 4.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,052.0 | 462.5 | 4.44× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,437.5 | 1,000.0 | 4.44× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,216.6 | 950.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| split | 1,024 elements | 3,852.7 | 865.8 | 4.45× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| array split | 3 elements | 3,026.5 | 673.5 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,312.5 | 292.0 | 4.49× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| broadcast to | 1,024 elements | 1,388.3 | 307.9 | 4.51× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.5 | 312.5 | 4.53× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,834.0 | 625.0 | 4.53× faster |
| broadcast to | 3 elements | 1,395.4 | 307.7 | 4.53× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,991.7 | 1,091.7 | 4.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,095.9 | 458.3 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,334.0 | 291.5 | 4.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 666.5 | 145.5 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 291.0 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.0 | 562.5 | 4.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.0 | 625.0 | 4.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,500.0 | 542.0 | 4.61× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,104.2 | 672.9 | 4.61× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,364.6 | 295.8 | 4.61× faster |
| meshgrid | two 3-element vectors | 5,739.2 | 1,241.0 | 4.62× faster |
| integer operator.true divide | 3 elements, int64 | 551.0 | 119.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,896.0 | 625.0 | 4.63× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,550.0 | 550.0 | 4.64× faster |
| split | 3 elements | 3,381.5 | 729.2 | 4.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 458.0 | 4.64× faster |
| indices | 32 × 32 | 2,069.0 | 445.8 | 4.64× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,243.8 | 483.3 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,520.5 | 542.0 | 4.65× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,520.5 | 542.0 | 4.65× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,354.0 | 291.0 | 4.65× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,521.0 | 541.0 | 4.66× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 1,000.0 | 4.67× faster |
| ones like | 1,024 elements | 858.3 | 183.5 | 4.68× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 441.0 | 94.2 | 4.68× faster |
| full | 3 elements | 472.1 | 100.8 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,312.5 | 917.0 | 4.70× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,822.9 | 1,450.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.0 | 917.0 | 4.73× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.5 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,584.0 | 542.0 | 4.77× faster |
| matmul | 3 elements | 513.3 | 107.2 | 4.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 583.0 | 4.79× faster |
| vecdot | 3 elements | 467.7 | 97.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 625.0 | 4.80× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.9 | 441.7 | 4.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,416.5 | 708.5 | 4.82× faster |
| full like | 3 elements | 574.0 | 119.0 | 4.82× faster |
| zeros like | 1,024 elements | 805.2 | 166.7 | 4.83× faster |
| 2D vector subtraction | existing row, tuple as left operand | 451.9 | 93.5 | 4.83× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,572.9 | 325.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| zeros like: dtype=float | 512 elements | 808.3 | 166.7 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.5 | 584.0 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 541.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| flatnonzero | 1,024 elements | 2,637.9 | 543.1 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 291.5 | 4.86× faster |
| nonzero | 1,024 elements | 2,384.2 | 490.6 | 4.86× faster |
| where | 3 elements | 523.2 | 107.6 | 4.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 454.6 | 93.3 | 4.87× faster |
| zeros like: dtype=int | 512 elements | 812.5 | 166.7 | 4.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,437.5 | 500.0 | 4.88× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 33,110.4 | 6,787.5 | 4.88× faster |
| 2D vector addition | existing row, tuple as left operand | 455.1 | 93.0 | 4.89× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 465.5 | 95.0 | 4.90× faster |
| 2D vector subtraction | existing row, tuple as right operand | 449.7 | 91.7 | 4.90× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.5 | 542.0 | 4.92× faster |
| repeat | 3 elements | 557.5 | 113.3 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,437.5 | 292.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 453.7 | 91.8 | 4.94× faster |
| std | 1,024 elements | 5,374.8 | 1,084.2 | 4.96× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,891.7 | 583.3 | 4.96× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,464.6 | 6,750.0 | 4.96× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,104.0 | 625.0 | 4.97× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 444.1 | 89.3 | 4.97× faster |
| 2D vector addition | existing row, tuple as right operand | 455.4 | 91.3 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| sum | 1,024 elements | 1,046.8 | 209.6 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,893.7 | 579.2 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.5 | 417.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 3D vector subtraction | existing row, tuple as left operand | 476.7 | 94.9 | 5.02× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 478.7 | 94.9 | 5.04× faster |
| 3D vector addition | existing row, tuple as left operand | 479.3 | 94.7 | 5.06× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.0 | 292.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 542.0 | 5.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,825.0 | 556.2 | 5.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 270.5 | 5.08× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,125.0 | 417.0 | 5.10× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,254.1 | 441.6 | 5.10× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 345.8 | 5.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 375.0 | 5.11× faster |
| Output reuse: logical xor | 8 × 3, float64 | 916.6 | 179.1 | 5.12× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,812.5 | 1,917.0 | 5.12× faster |
| 3D vector subtraction | existing row, tuple as right operand | 474.5 | 92.4 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 468.7 | 91.2 | 5.14× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,937.5 | 5,820.8 | 5.14× faster |
| degrees | 1,024 elements | 1,274.5 | 247.6 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| rad2deg | 1,024 elements | 1,274.0 | 246.8 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,291.5 | 250.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 250.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 250.0 | 5.17× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,658.3 | 320.8 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 459.0 | 5.17× faster |
| in-place left shift | 3 elements | 541.0 | 104.5 | 5.18× faster |
| integer operator.matmul | 3 elements, int64 | 494.4 | 95.4 | 5.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 477.3 | 92.0 | 5.19× faster |
| Output reuse: logical and | 8 × 3, float64 | 931.2 | 179.2 | 5.20× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| clip | 1,024 elements | 1,876.8 | 360.4 | 5.21× faster |
| 3D vector addition | existing row, tuple as right operand | 479.0 | 91.8 | 5.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 375.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,395.5 | 458.0 | 5.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 270.5 | 5.23× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 270.5 | 5.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 270.5 | 5.24× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 334.0 | 5.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 333.0 | 5.26× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,084.0 | 1,917.0 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,416.0 | 458.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,795.8 | 529.2 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.5 | 5.29× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,650.0 | 5,791.7 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| amin | 1,024 elements | 928.7 | 174.8 | 5.31× faster |
| zeros like: dtype=bool | 8 elements | 708.3 | 133.3 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 541.0 | 5.31× faster |
| amax | 1,024 elements | 930.4 | 174.8 | 5.32× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 750.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 125.0 | 5.34× faster |
| 2D vector cross product | pre-existing rows | 305.6 | 57.1 | 5.35× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,125.0 | 583.5 | 5.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 541.0 | 5.39× faster |
| zeros like: dtype=int | 8 elements | 708.3 | 131.3 | 5.39× faster |
| Array method: all | 3 elements | 644.1 | 119.3 | 5.40× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,512.5 | 279.2 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,583.0 | 292.0 | 5.42× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,504.2 | 277.0 | 5.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,167.0 | 583.0 | 5.43× faster |
| zeros like: dtype=bool | 512 elements | 750.0 | 137.5 | 5.45× faster |
| Array method: any | 1,024 elements | 1,087.7 | 199.4 | 5.45× faster |
| random.randint | 1,024 elements | 8,376.7 | 1,535.2 | 5.46× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,616.6 | 1,029.2 | 5.46× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 500.0 | 5.46× faster |
| linspace: dtype=float64 | 512 samples | 3,029.2 | 552.1 | 5.49× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,533.3 | 279.2 | 5.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,383.4 | 433.3 | 5.50× faster |
| Output reuse: radians | 512 × 3, float64 | 1,764.6 | 320.8 | 5.50× faster |
| zeros like: dtype=float | 8 elements | 712.5 | 129.2 | 5.51× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,083.5 | 917.0 | 5.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 541.0 | 5.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,313.0 | 417.0 | 5.55× faster |
| interp.unordered | 1,024 elements | 51,989.4 | 9,311.9 | 5.58× faster |
| ravel multi index | 1,024 elements | 3,637.1 | 650.8 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.5 | 417.0 | 5.60× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.5 | 417.0 | 5.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 625.0 | 5.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,042.0 | 542.0 | 5.61× faster |
| inner | 3 elements | 468.8 | 83.1 | 5.64× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,417.0 | 250.0 | 5.67× faster |
| argmax | 3 elements | 605.6 | 106.7 | 5.68× faster |
| unique: return index | 512 elements | 13,745.8 | 2,420.9 | 5.68× faster |
| Output reuse: logical or | 8 × 3, float64 | 925.0 | 162.5 | 5.69× faster |
| radians | 1,024 elements | 1,274.2 | 223.5 | 5.70× faster |
| argmin | 3 elements | 607.9 | 106.5 | 5.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 459.0 | 5.72× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 458.0 | 5.73× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,418.8 | 770.8 | 5.73× faster |
| deg2rad | 1,024 elements | 1,274.0 | 221.5 | 5.75× faster |
| fabs | 1,024 elements | 1,286.7 | 223.1 | 5.77× faster |
| Output reuse: amin | 512 × 3, float64 | 6,650.0 | 1,150.0 | 5.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,417.0 | 417.0 | 5.80× faster |
| tile | 1,024 elements | 1,865.0 | 321.5 | 5.80× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 250.0 | 5.83× faster |
| Array method: mean | 3 elements | 1,151.7 | 197.1 | 5.84× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,417.0 | 583.0 | 5.86× faster |
| argwhere | 1,024 elements | 3,776.9 | 641.0 | 5.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.5 | 417.0 | 5.90× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,131.2 | 529.2 | 5.92× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,479.0 | 917.0 | 5.97× faster |
| searchsorted | 3 elements | 571.7 | 95.6 | 5.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,179.2 | 195.9 | 6.02× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,162.5 | 358.3 | 6.04× faster |
| Output reuse: isneginf | 8 × 3, float64 | 806.3 | 133.4 | 6.04× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,191.7 | 362.5 | 6.05× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,395.9 | 395.8 | 6.05× faster |
| linspace: dtype=int64 | 512 samples | 3,764.6 | 620.9 | 6.06× faster |
| around | 3 elements | 600.6 | 99.0 | 6.07× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,508.3 | 412.5 | 6.08× faster |
| hstack | 3 elements | 824.8 | 135.5 | 6.09× faster |
| operator.matmul | 3 elements | 515.0 | 84.6 | 6.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,583.5 | 750.0 | 6.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,292.0 | 375.0 | 6.11× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 229.5 | 6.17× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,650.0 | 266.7 | 6.19× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 954.2 | 154.2 | 6.19× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,087.5 | 175.0 | 6.21× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,333.0 | 375.0 | 6.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,895.5 | 458.0 | 6.32× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,770.8 | 279.2 | 6.34× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,104.0 | 959.0 | 6.36× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,334.0 | 209.0 | 6.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,854.0 | 916.5 | 6.39× faster |
| argsort | 3 elements, non-monotonic | 735.8 | 115.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.0 | 416.0 | 6.41× faster |
| Output reuse: amax | 8 × 3, float64 | 1,229.2 | 191.7 | 6.41× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,334.0 | 208.0 | 6.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,937.5 | 458.0 | 6.41× faster |
| Output reuse: prod | 8 × 3, float64 | 1,152.1 | 179.2 | 6.43× faster |
| mean | 1,024 elements | 1,539.4 | 238.3 | 6.46× faster |
| unique: return index | 8 elements | 2,625.0 | 400.0 | 6.56× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 3D vector dot product | pre-existing rows | 365.7 | 55.2 | 6.62× faster |
| dot | 3 elements | 366.3 | 55.2 | 6.64× faster |
| diagflat | 32 elements | 2,530.0 | 380.6 | 6.65× faster |
| ones | 3 elements | 540.3 | 80.8 | 6.69× faster |
| 2D vector dot product | pre-existing rows | 364.7 | 54.5 | 6.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 208.5 | 6.69× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 458.0 | 6.73× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| Output reuse: all | 8 × 3, float64 | 1,158.3 | 170.8 | 6.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,834.0 | 417.0 | 6.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 208.0 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: any | 8 × 3, float64 | 1,170.8 | 170.8 | 6.85× faster |
| Output reuse: all | 512 × 3, float64 | 4,500.0 | 654.2 | 6.88× faster |
| Arguments: unique options | 512 elements | 20,304.2 | 2,937.5 | 6.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,459.0 | 500.0 | 6.92× faster |
| Output reuse: amin | 8 × 3, float64 | 1,245.8 | 179.2 | 6.95× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 395.5 | 6.95× faster |
| round | 3 elements | 588.5 | 84.6 | 6.96× faster |
| linspace: dtype=int64 | 8 samples | 2,989.6 | 429.2 | 6.97× faster |
| ones like | 3 elements | 690.8 | 99.0 | 6.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.5 | 6.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,041.0 | 291.0 | 7.01× faster |
| linspace: dtype=bool | 512 samples | 3,408.4 | 483.4 | 7.05× faster |
| isclose | 1,024 elements | 9,649.4 | 1,366.2 | 7.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,062.5 | 291.0 | 7.09× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 417.0 | 7.09× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 375.0 | 7.11× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,522.9 | 1,758.3 | 7.12× faster |
| argmin | 1,024 elements | 1,297.7 | 181.9 | 7.13× faster |
| 3D vector squared length | pre-existing rows | 383.4 | 53.6 | 7.15× faster |
| squared length | 3 elements | 384.0 | 53.6 | 7.16× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,462.5 | 341.6 | 7.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 375.0 | 7.22× faster |
| 2D vector squared length | pre-existing rows | 383.1 | 53.0 | 7.23× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,312.5 | 458.0 | 7.23× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,237.5 | 1,691.6 | 7.23× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,266.7 | 1,687.5 | 7.27× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,425.0 | 333.3 | 7.28× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,041.5 | 417.0 | 7.29× faster |
| cumsum | 3 elements | 820.6 | 111.2 | 7.38× faster |
| linspace: dtype=float64 | 8 samples | 2,587.5 | 350.0 | 7.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.5 | 417.0 | 7.39× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,812.5 | 1,583.5 | 7.46× faster |
| allclose | 1,024 elements | 10,668.1 | 1,424.6 | 7.49× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,500.0 | 200.0 | 7.50× faster |
| outer | 3 elements | 1,072.5 | 142.5 | 7.53× faster |
| vector norm: ord=1, axis=0 | 8 elements | 943.7 | 125.0 | 7.55× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,041.7 | 137.5 | 7.58× faster |
| isposinf | 1,024 elements | 1,483.8 | 195.8 | 7.58× faster |
| ptp | 3 elements | 1,285.4 | 168.8 | 7.61× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 375.0 | 7.67× faster |
| random.uniform | 3 elements | 1,060.8 | 137.5 | 7.71× faster |
| Array protocol: contains | 1,024 int64 elements | 1,168.8 | 149.1 | 7.84× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,125.0 | 2,693.8 | 7.84× faster |
| Arguments: interp period | 8 elements | 5,508.3 | 702.0 | 7.85× faster |
| nansum | 1,024 elements, finite/NaN | 4,086.0 | 520.6 | 7.85× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,291.5 | 417.0 | 7.89× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| linspace: retstep=True | 512 samples | 2,841.6 | 354.1 | 8.02× faster |
| isneginf | 3 elements | 785.0 | 97.5 | 8.05× faster |
| outer | 1,024 elements | 8,623.3 | 1,069.0 | 8.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,020.5 | 250.0 | 8.08× faster |
| 3D vector squared distance | pre-existing rows | 625.9 | 77.1 | 8.12× faster |
| squared distance | 3 elements | 625.6 | 77.0 | 8.12× faster |
| zeros like | 3 elements | 634.2 | 78.0 | 8.13× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,641.6 | 200.0 | 8.21× faster |
| linspace: dtype=bool | 8 samples | 2,772.9 | 337.5 | 8.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,083.0 | 375.0 | 8.22× faster |
| prod | 3 elements | 842.9 | 102.5 | 8.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 167.0 | 8.23× faster |
| diagflat | 3 elements | 2,239.0 | 270.4 | 8.28× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,220.8 | 145.9 | 8.37× faster |
| Output reuse: any | 512 × 3, float64 | 4,189.6 | 500.0 | 8.38× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,012.5 | 120.8 | 8.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,146.0 | 375.0 | 8.39× faster |
| 2D vector squared distance | pre-existing rows | 625.4 | 74.5 | 8.39× faster |
| cross | 1,024 × 3 | 15,031.3 | 1,789.2 | 8.40× faster |
| indices | 2 × 2 | 1,491.9 | 177.5 | 8.41× faster |
| linspace: endpoint=False | 512 samples | 2,662.5 | 316.7 | 8.41× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,120.9 | 133.3 | 8.41× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,647.9 | 195.9 | 8.41× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,491.7 | 645.8 | 8.50× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,709.0 | 1,375.0 | 8.52× faster |
| any | 3 elements | 1,082.9 | 126.3 | 8.57× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,114.6 | 129.2 | 8.63× faster |
| cumprod | 3 elements | 828.5 | 94.7 | 8.75× faster |
| linspace: retstep=True | 8 samples | 2,414.6 | 275.0 | 8.78× faster |
| linspace: endpoint=False | 8 samples | 2,250.0 | 252.1 | 8.93× faster |
| 3D vector distance | pre-existing rows | 947.3 | 105.1 | 9.01× faster |
| distance | 3 elements | 946.9 | 105.0 | 9.02× faster |
| interp.periodic | 3 elements | 5,193.8 | 575.4 | 9.03× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,187.5 | 129.2 | 9.19× faster |
| 2D vector distance | pre-existing rows | 946.3 | 102.3 | 9.25× faster |
| linspace | 1,024 elements | 2,952.6 | 312.8 | 9.44× faster |
| sum | 3 elements | 845.8 | 89.0 | 9.50× faster |
| amax | 3 elements | 824.0 | 86.4 | 9.54× faster |
| amin | 3 elements | 819.3 | 85.1 | 9.63× faster |
| clip | 3 elements | 1,148.3 | 118.5 | 9.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,083.5 | 625.0 | 9.73× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,200.0 | 225.0 | 9.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,125.0 | 625.0 | 9.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,166.5 | 625.0 | 9.87× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,187.5 | 220.9 | 9.90× faster |
| roll | 1,024 elements | 3,442.3 | 344.2 | 10.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,062.5 | 604.5 | 10.03× faster |
| isposinf | 3 elements | 1,009.0 | 99.0 | 10.19× faster |
| Output reuse: mean | 8 × 3, float64 | 2,054.2 | 200.0 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,479.0 | 625.0 | 10.37× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 625.0 | 10.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,750.0 | 167.0 | 10.48× faster |
| Arguments: index memoryview | 512 × 3, float64 | 10,570.8 | 1,006.3 | 10.50× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,800.0 | 170.9 | 10.53× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,677.1 | 158.4 | 10.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,458.0 | 604.0 | 10.69× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,377.0 | 683.3 | 10.80× faster |
| linalg.norm | 3 elements | 671.9 | 61.7 | 10.89× faster |
| 3D vector length (norm) | pre-existing rows | 672.4 | 61.7 | 10.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,458.0 | 583.0 | 11.08× faster |
| 2D vector length (norm) | pre-existing rows | 672.5 | 60.7 | 11.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 209.0 | 11.16× faster |
| random.randint | 3 elements | 2,138.7 | 189.8 | 11.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,354.5 | 208.0 | 11.32× faster |
| mean | 3 elements | 1,356.7 | 119.8 | 11.32× faster |
| any | 1,024 elements | 1,451.2 | 127.1 | 11.42× faster |
| nansum | 3 elements, finite/NaN | 2,087.3 | 180.8 | 11.54× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,927.1 | 1,241.7 | 12.02× faster |
| all | 3 elements | 1,036.6 | 85.5 | 12.12× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,487.5 | 120.8 | 12.31× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,729.0 | 458.0 | 12.51× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,750.0 | 458.5 | 12.54× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,792.0 | 459.0 | 12.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,792.0 | 458.0 | 12.65× faster |
| unique: return counts | 8 elements | 4,429.1 | 350.0 | 12.65× faster |
| Output reuse: var | 8 × 3, float64 | 5,054.1 | 395.8 | 12.77× faster |
| determinant | 3 × 3 | 1,424.8 | 111.2 | 12.81× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,533.3 | 195.9 | 12.93× faster |
| linalg.det | 3 × 3 | 1,441.2 | 111.1 | 12.97× faster |
| roll | 3 elements | 3,237.5 | 248.8 | 13.01× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,308.4 | 177.1 | 13.03× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,662.4 | 575.0 | 13.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,145.5 | 458.0 | 13.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,145.5 | 458.0 | 13.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,167.0 | 458.0 | 13.47× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,854.2 | 137.5 | 13.49× faster |
| Output reuse: std | 8 × 3, float64 | 5,347.9 | 395.8 | 13.51× faster |
| 3D vector normalization | pre-existing rows | 1,099.1 | 81.1 | 13.55× faster |
| argwhere | 3 elements | 1,262.7 | 92.2 | 13.70× faster |
| 2D vector normalization | pre-existing rows | 1,098.1 | 79.8 | 13.76× faster |
| tile | 3 elements | 1,611.0 | 116.9 | 13.78× faster |
| Arguments: unique equal nan | 8 elements | 4,387.5 | 316.7 | 13.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,062.5 | 437.5 | 13.86× faster |
| normalize | 3 elements | 1,072.0 | 77.0 | 13.92× faster |
| linspace | 3 elements | 2,259.7 | 161.1 | 14.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,375.0 | 375.0 | 14.33× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,768.8 | 1,870.9 | 14.84× faster |
| Arguments: unique options | 8 elements | 7,633.3 | 512.5 | 14.89× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,641.6 | 1,845.9 | 14.97× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,102.1 | 1,870.8 | 15.02× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,904.2 | 1,843.7 | 15.13× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,042.0 | 333.0 | 15.14× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,083.0 | 333.0 | 15.26× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,202.1 | 339.6 | 15.32× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,856.3 | 445.8 | 15.38× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,787.5 | 812.5 | 15.74× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,625.0 | 354.5 | 15.87× faster |
| nanmax | 3 elements, finite/NaN | 1,518.3 | 95.0 | 15.98× faster |
| Arguments: var correction | 8 × 3, float64 | 5,145.9 | 320.8 | 16.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,354.0 | 333.5 | 16.05× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,989.5 | 1,612.5 | 16.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,396.0 | 334.0 | 16.16× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,950.0 | 1,604.2 | 16.18× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,175.0 | 1,583.3 | 16.53× faster |
| nanmin | 3 elements, finite/NaN | 1,516.7 | 91.7 | 16.54× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,077.1 | 306.3 | 16.58× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,343.3 | 1,637.1 | 16.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,584.0 | 333.5 | 16.74× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,518.8 | 1,579.1 | 16.79× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,687.5 | 333.0 | 17.08× faster |
| random.seed | seed value | 1,512.7 | 87.9 | 17.21× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,791.5 | 333.0 | 17.39× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,533.3 | 316.7 | 17.47× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,402.1 | 308.3 | 17.52× faster |
| Arguments: std correction | 8 × 3, float64 | 5,445.9 | 304.2 | 17.90× faster |
| Array protocol: contains | 3 int64 elements | 960.5 | 50.4 | 19.06× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,618.8 | 693.7 | 19.63× faster |
| unique | 3 elements | 3,750.0 | 186.2 | 20.14× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,864.6 | 600.0 | 26.44× faster |
| std | 3 elements | 4,661.9 | 173.8 | 26.82× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,172.9 | 1,298.5 | 28.63× faster |
| unique: axis=0, return index | 8 × 2 | 13,027.1 | 439.6 | 29.63× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,970.8 | 600.0 | 29.95× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,587.5 | 5,402.1 | 31.95× faster |
| unique: axis=0, return counts | 512 × 2 | 125,904.1 | 3,895.9 | 32.32× faster |
| isclose | 3 elements | 7,330.6 | 221.5 | 33.10× faster |
| unique: axis=0, return counts | 8 × 2 | 14,637.5 | 441.7 | 33.14× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,981.2 | 3,966.7 | 35.79× faster |
| unique: axis=0, return index | 512 × 2 | 134,554.1 | 3,358.3 | 40.07× faster |
| allclose | 3 elements | 8,268.8 | 122.7 | 67.39× faster |
| 3D vector cross product | pre-existing rows | 9,554.6 | 84.0 | 113.75× faster |
| cross | 3 elements | 9,594.0 | 81.5 | 117.72× faster |
| Array protocol: repr | 3 int64 elements | 9,919.4 | 81.5 | 121.71× faster |
| coplanar | 4 points | 11,709.4 | 49.2 | 238.00× faster |
| coplanar | 1,024 points | 696,639.8 | 1,081.7 | 644.02× faster |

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
