# nvarray full benchmark (arm64, darwin)

**2026-12-15 18:19 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1922/1997**
Median nvarray vs NumPy: **2.71× faster** · Average nvarray vs NumPy: **4.36× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,042.0 | 19,458.0 | 2.42× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 8,250.0 | 19,666.0 | 2.38× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 8,920.8 | 2.25× slower |
| exp **NumPy wins** | 1,024 elements | 2,700.2 | 5,986.0 | 2.22× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, contiguous | 2,625.0 | 5,250.0 | 2.00× slower |
| random.randint **NumPy wins** | 1,024 elements | 8,322.1 | 14,506.0 | 1.74× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 833.0 | 1.67× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 3,208.0 | 5,250.0 | 1.64× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, reversed | 3,209.0 | 5,250.0 | 1.64× slower |
| random.rand **NumPy wins** | 1,024 elements | 3,771.7 | 5,872.9 | 1.56× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,291.0 | 11,125.0 | 1.53× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,479.5 | 11,125.0 | 1.49× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 7,416.5 | 10,834.0 | 1.46× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 7,625.0 | 10,834.0 | 1.42× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 300.0 | 404.2 | 1.35× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 3,766.7 | 5,010.5 | 1.33× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 3,695.9 | 4,895.8 | 1.32× slower |
| log **NumPy wins** | 1,024 elements | 3,186.9 | 4,071.2 | 1.28× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,187.5 | 11,687.5 | 1.27× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,417.0 | 11,875.0 | 1.26× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 4,712.5 | 5,941.7 | 1.26× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,000.0 | 11,104.0 | 1.23× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,250.0 | 11,208.0 | 1.21× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,208.0 | 11,083.5 | 1.20× slower |
| sin **NumPy wins** | 1,024 elements | 2,772.3 | 3,331.5 | 1.20× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,458.0 | 11,312.5 | 1.20× slower |
| cos **NumPy wins** | 1,024 elements | 2,848.9 | 3,407.2 | 1.20× slower |
| 2D exp finite-domain **NumPy wins** | 8 × 12, float64, reversed | 708.0 | 833.5 | 1.18× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 9,917.0 | 11,666.5 | 1.18× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 4,750.0 | 5,579.1 | 1.17× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 583.0 | 1.17× slower |
| 2D log2 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 500.0 | 583.0 | 1.17× slower |
| log2 **NumPy wins** | 1,024 elements | 3,240.4 | 3,743.1 | 1.16× slower |
| random.uniform **NumPy wins** | 1,024 elements | 5,028.8 | 5,806.9 | 1.15× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,166.0 | 11,709.0 | 1.15× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,166.5 | 11,667.0 | 1.15× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 5,200.0 | 5,945.8 | 1.14× slower |
| log10 **NumPy wins** | 1,024 elements | 3,506.9 | 3,996.5 | 1.14× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 4,525.0 | 5,008.4 | 1.11× slower |
| Output reuse: arcsinh **NumPy wins** | 8 × 3, float64 | 404.2 | 445.8 | 1.10× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 308.4 | 337.5 | 1.09× slower |
| 2D cos finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 458.5 | 500.0 | 1.09× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 4,702.1 | 5,100.0 | 1.08× slower |
| expm1 **NumPy wins** | 1,024 elements | 3,172.3 | 3,429.8 | 1.08× slower |
| 2D log10 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 542.0 | 583.0 | 1.08× slower |
| Output reuse: log10 **NumPy wins** | 8 × 3, float64 | 316.7 | 337.5 | 1.07× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 21,667.0 | 22,791.5 | 1.05× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 2,584.0 | 2,708.5 | 1.05× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 21,875.0 | 22,917.0 | 1.05× slower |
| sinh **NumPy wins** | 1,024 elements | 3,431.3 | 3,588.3 | 1.05× slower |
| 2D arcsinh finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 917.0 | 958.0 | 1.04× slower |
| Output reuse: divmod **NumPy wins** | 512 × 3, float64 | 7,966.6 | 8,314.5 | 1.04× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 308.4 | 320.8 | 1.04× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,625.0 | 12,084.0 | 1.04× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,083.0 | 12,542.0 | 1.04× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 2,645.5 | 2,729.5 | 1.03× slower |
| arcsinh **NumPy wins** | 1,024 elements | 7,265.0 | 7,404.4 | 1.02× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,875.0 | 12,083.0 | 1.02× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 10,668.8 | 10,852.1 | 1.02× slower |
| Output reuse: expm1 **NumPy wins** | 8 × 3, float64 | 308.3 | 312.5 | 1.01× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 9,820.9 | 9,950.0 | 1.01× slower |
| Output reuse: sinh **NumPy wins** | 8 × 3, float64 | 316.7 | 320.8 | 1.01× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 329.1 | 333.3 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,674.8 | 7,753.2 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,674.8 | 7,752.1 | 1.01× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,500.0 | 12,625.0 | 1.01× slower |
| sin out **NumPy wins** | 512 elements | 1,737.5 | 1,754.2 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 59.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 58.8 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 38.0 | 38.1 | 1.00× slower |
| 2D expm1 finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 541.0 | 542.0 | 1.00× slower |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 542.0 | 542.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 583.0 | 1.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,687.5 | 1.01× faster |
| Output reuse: log1p | 8 × 3, float64 | 337.5 | 333.4 | 1.01× faster |
| asarray | 1,024 elements | 60.0 | 59.2 | 1.01× faster |
| asarray | 3 elements | 60.0 | 59.0 | 1.02× faster |
| Array protocol: reversed | 3 int64 elements | 204.6 | 201.1 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 11,870.8 | 11,645.9 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,481.2 | 5,333.3 | 1.03× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,417.0 | 9,083.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,667.0 | 9,291.0 | 1.04× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,395.8 | 3,262.5 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,084.0 | 12,542.0 | 1.04× faster |
| tan | 1,024 elements | 3,559.5 | 3,407.9 | 1.04× faster |
| Output reuse: arcsin | 8 × 3, float64 | 337.5 | 320.8 | 1.05× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,298.0 | 3,129.1 | 1.05× faster |
| arctan | 1,024 elements | 3,908.7 | 3,705.4 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 222.1 | 210.2 | 1.06× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,845.9 | 5,504.1 | 1.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,334.0 | 12,541.0 | 1.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,604.5 | 1.07× faster |
| arccos | 1,024 elements | 4,171.6 | 3,911.6 | 1.07× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,227.1 | 5,754.1 | 1.08× faster |
| Array method: tobytes | 3 elements | 82.3 | 76.0 | 1.08× faster |
| Output reuse: maximum | 512 × 3, float64 | 954.1 | 879.1 | 1.09× faster |
| Output reuse: minimum | 512 × 3, float64 | 954.2 | 875.0 | 1.09× faster |
| Array method: tolist | 3 elements | 110.3 | 100.7 | 1.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 2,167.0 | 1.10× faster |
| divmod | 1,024 elements | 5,245.9 | 4,745.8 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,773.7 | 10,625.4 | 1.11× faster |
| Array method: transpose | 3 elements | 143.3 | 129.0 | 1.11× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,500.0 | 7,625.0 | 1.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 2,167.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,670.6 | 46,993.1 | 1.12× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,416.0 | 9,292.0 | 1.12× faster |
| Output reuse: sin | 8 × 3, float64 | 304.2 | 270.9 | 1.12× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,562.5 | 7,562.5 | 1.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,083.5 | 1,834.0 | 1.14× faster |
| Output reuse: cos | 8 × 3, float64 | 308.4 | 270.8 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 59,051.5 | 51,796.9 | 1.14× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 584.0 | 1.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,000.0 | 11,375.0 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 67,381.3 | 58,882.5 | 1.14× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,922.9 | 6,920.8 | 1.14× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 8,959.0 | 7,791.0 | 1.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,937.5 | 7,770.5 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| Output reuse: arccos | 8 × 3, float64 | 333.3 | 287.5 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,416.5 | 2,083.0 | 1.16× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,660.5 | 5,737.5 | 1.16× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,208.0 | 11,375.0 | 1.16× faster |
| hypot | 1,024 elements | 2,272.9 | 1,953.5 | 1.16× faster |
| log1p | 1,024 elements | 4,498.1 | 3,859.4 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,932.9 | 38,521.5 | 1.17× faster |
| Output reuse: tan | 8 × 3, float64 | 316.7 | 270.8 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,235.4 | 1,051.6 | 1.17× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,162.5 | 5,218.7 | 1.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 2,042.0 | 1.18× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,504.1 | 1,270.8 | 1.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,312.5 | 2,795.9 | 1.18× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,518.8 | 7,187.5 | 1.19× faster |
| Array method: transpose | 1,024 elements | 151.7 | 127.9 | 1.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 2,417.0 | 1.19× faster |
| Arguments: asarray copy | 8 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| arctan2 | 1,024 elements | 6,870.6 | 5,762.2 | 1.19× faster |
| floor divide | 1,024 elements | 5,135.6 | 4,304.5 | 1.19× faster |
| vecdot | 1,024 elements | 610.2 | 508.7 | 1.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 1,875.0 | 1.20× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,917.0 | 2,417.0 | 1.21× faster |
| random.seed | seed value | 1,482.7 | 1,223.5 | 1.21× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,585.5 | 7,077.1 | 1.21× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,637.5 | 5,447.9 | 1.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,291.0 | 1,875.0 | 1.22× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 750.0 | 1.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,334.0 | 7,625.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 2,416.0 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 917.0 | 1.23× faster |
| Array method: ravel | 3 elements | 96.5 | 78.1 | 1.24× faster |
| Array method: ravel | 1,024 elements | 96.5 | 78.1 | 1.24× faster |
| Output reuse: stack | 512 × 3, float64 | 6,137.5 | 4,962.5 | 1.24× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 87.5 | 1.24× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,416.5 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,730.8 | 1,393.3 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 745.9 | 598.0 | 1.25× faster |
| Output reuse: isnan | 512 × 3, float64 | 414.6 | 331.2 | 1.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,709.0 | 7,750.0 | 1.25× faster |
| arcsin | 1,024 elements | 4,424.6 | 3,520.0 | 1.26× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 329.2 | 1.27× faster |
| fromiter | 1,024 elements | 11,809.2 | 9,314.2 | 1.27× faster |
| Arguments: fromiter count | 512 Python integers | 5,987.5 | 4,687.5 | 1.28× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,341.7 | 1,050.0 | 1.28× faster |
| Arguments: astype copy | 8 × 3, float64 | 112.5 | 87.5 | 1.29× faster |
| Arguments: astype copy | 512 × 3, float64 | 112.5 | 87.5 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 583.0 | 1.29× faster |
| Output reuse: square | 512 × 3, float64 | 435.4 | 337.5 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 171.3 | 132.1 | 1.30× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,083.0 | 833.0 | 1.30× faster |
| Array method: reshape | 1,024 elements | 141.2 | 108.4 | 1.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 7,667.0 | 1.30× faster |
| remainder | 1,024 elements | 5,257.3 | 4,023.3 | 1.31× faster |
| mod | 1,024 elements | 5,191.1 | 3,972.0 | 1.31× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,756.2 | 5,166.7 | 1.31× faster |
| Output reuse: degrees | 8 × 3, float64 | 262.5 | 200.0 | 1.31× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 4,145.5 | 1.33× faster |
| squeeze | 1 × 3 | 189.6 | 142.7 | 1.33× faster |
| concatenate | 3 elements | 383.3 | 287.5 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 500.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,291.0 | 1,709.0 | 1.34× faster |
| zeros | 1,024 elements | 238.2 | 177.0 | 1.35× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,334.0 | 1,729.5 | 1.35× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,479.5 | 7,750.0 | 1.35× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,150.0 | 850.0 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,420.8 | 11,377.1 | 1.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,372.9 | 11,337.5 | 1.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 1,750.0 | 1.36× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 137.9 | 101.2 | 1.36× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 183.3 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,681.3 | 11,437.5 | 1.37× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 802.1 | 583.4 | 1.37× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,875.0 | 2,084.0 | 1.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 1,750.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 542.0 | 1.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.5 | 2,104.5 | 1.39× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 3,125.0 | 1.39× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.9 | 285.4 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,463.5 | 1,054.9 | 1.39× faster |
| concatenate | 1,024 elements | 681.2 | 490.6 | 1.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,709.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,459.0 | 3,208.0 | 1.39× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,959.0 | 2,125.0 | 1.39× faster |
| float64 | scalar 1,024 | 84.6 | 60.6 | 1.40× faster |
| left shift | 1,024 elements | 458.7 | 328.0 | 1.40× faster |
| right shift | 1,024 elements | 488.3 | 347.9 | 1.40× faster |
| float64 | scalar 3 | 84.6 | 60.2 | 1.41× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 808.3 | 575.0 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 504.8 | 356.5 | 1.42× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,792.0 | 6,208.5 | 1.42× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 2,084.0 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,792.0 | 6,187.5 | 1.42× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,770.5 | 6,166.5 | 1.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,750.0 | 3,333.5 | 1.42× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 834.0 | 584.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,916.5 | 2,041.5 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 583.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 2,041.0 | 1.43× faster |
| integer minimum | 1,024 elements, int64 | 507.1 | 354.6 | 1.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,833.0 | 6,166.0 | 1.43× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.9 | 554.1 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,061.8 | 1,431.9 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 3,292.0 | 1.44× faster |
| Output reuse: round | 512 × 3, float64 | 814.6 | 562.5 | 1.45× faster |
| true divide | 1,024 elements | 480.3 | 331.0 | 1.45× faster |
| operator.left shift | 1,024 elements | 473.1 | 324.9 | 1.46× faster |
| divide | 1,024 elements | 482.5 | 331.0 | 1.46× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 300.0 | 1.46× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 300.0 | 1.46× faster |
| Output reuse: ceil | 512 × 3, float64 | 437.5 | 300.0 | 1.46× faster |
| operator.right shift | 1,024 elements | 503.0 | 344.4 | 1.46× faster |
| Output reuse: divmod | 8 × 3, float64 | 804.2 | 550.0 | 1.46× faster |
| nvarray | 1,024 elements | 235.7 | 161.0 | 1.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,604.5 | 3,125.0 | 1.47× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.3 | 175.0 | 1.48× faster |
| atleast 1d | 3 elements | 159.0 | 107.7 | 1.48× faster |
| atleast 1d | 1,024 elements | 159.2 | 107.7 | 1.48× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,375.0 | 2,958.0 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,604.8 | 1,078.2 | 1.49× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,541.0 | 3,042.0 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,575.0 | 1,054.8 | 1.49× faster |
| Output reuse: negative | 512 × 3, float64 | 433.4 | 289.6 | 1.50× faster |
| Array method: reshape | 3 elements | 141.3 | 94.3 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 500.0 | 1.50× faster |
| Arguments: transpose axes | 8 × 3, float64 | 325.0 | 216.6 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 166.0 | 1.51× faster |
| frombuffer.writable | 1,024 elements | 140.4 | 92.9 | 1.51× faster |
| frombuffer.writable | 3 elements | 140.2 | 92.7 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,375.0 | 2,229.5 | 1.51× faster |
| sqrt | 1,024 elements | 594.9 | 392.9 | 1.51× faster |
| logical xor | 1,024 elements | 975.0 | 643.5 | 1.52× faster |
| sqrt out | 512 elements | 416.7 | 275.0 | 1.52× faster |
| flip | 3 elements | 260.8 | 172.1 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,395.5 | 2,229.5 | 1.52× faster |
| flip | 1,024 elements | 262.5 | 172.3 | 1.52× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,646.0 | 3,042.0 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,720.9 | 2,431.3 | 1.53× faster |
| Output reuse: abs | 512 × 3, float64 | 437.5 | 285.4 | 1.53× faster |
| Output reuse: radians | 8 × 3, float64 | 262.5 | 170.8 | 1.54× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 542.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,395.5 | 2,208.0 | 1.54× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 834.0 | 542.0 | 1.54× faster |
| Arguments: transpose axes | 512 × 3, float64 | 327.1 | 212.5 | 1.54× faster |
| operator.divmod | 1,024 elements | 2,243.0 | 1,454.4 | 1.54× faster |
| integer divmod | 1,024 elements, int64 | 2,228.7 | 1,441.2 | 1.55× faster |
| repeat | 1,024 elements | 1,247.7 | 806.0 | 1.55× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,291.0 | 1.55× faster |
| Output reuse: sign | 512 × 3, float64 | 1,033.4 | 666.7 | 1.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,167.0 | 2,042.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,458.0 | 2,229.5 | 1.55× faster |
| Arguments: fromiter count | 8 Python integers | 433.4 | 279.2 | 1.55× faster |
| Output reuse: invert | 512 × 3, int64 | 420.8 | 270.9 | 1.55× faster |
| maximum | 1,024 elements | 495.3 | 318.7 | 1.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 1,417.0 | 1.56× faster |
| prod | 1,024 elements | 2,116.5 | 1,357.1 | 1.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,625.0 | 6,167.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,667.0 | 1,708.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,708.5 | 1,729.5 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,708.5 | 1,729.5 | 1.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,625.0 | 6,125.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,437.5 | 2,812.5 | 1.58× faster |
| minimum | 1,024 elements | 496.1 | 313.7 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 500.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 500.0 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 500.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.5 | 1,709.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,042.0 | 1,917.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,083.5 | 1,312.5 | 1.59× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 1,417.0 | 1.59× faster |
| Output reuse: rint | 512 × 3, float64 | 437.5 | 275.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 1,833.0 | 1.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 2,042.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,062.5 | 1,292.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 372.9 | 233.3 | 1.60× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 417.0 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 417.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 417.0 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 416.5 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 416.5 | 1.60× faster |
| empty | 1,024 elements | 143.2 | 89.4 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,104.0 | 1,937.5 | 1.60× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 416.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 1,792.0 | 1.60× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 3,416.0 | 1.61× faster |
| Output reuse: power | 8 × 3, float64 | 566.6 | 350.0 | 1.62× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 270.5 | 167.0 | 1.62× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 154.1 | 1.62× faster |
| iterable | 1,024 elements | 95.0 | 58.5 | 1.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,167.0 | 1,333.0 | 1.63× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 887.5 | 545.8 | 1.63× faster |
| add | 1,024 elements | 454.1 | 279.0 | 1.63× faster |
| iterable | 3 elements | 95.0 | 57.9 | 1.64× faster |
| pow | 3 elements | 270.5 | 164.8 | 1.64× faster |
| nvarray | 3 elements | 122.9 | 74.8 | 1.64× faster |
| power | 3 elements | 270.4 | 164.3 | 1.65× faster |
| var | 1,024 elements | 5,183.3 | 3,147.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 1,792.0 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,250.0 | 6,208.5 | 1.65× faster |
| isinf | 1,024 elements | 385.0 | 232.3 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,833.0 | 1.66× faster |
| subtract | 1,024 elements | 454.0 | 273.5 | 1.66× faster |
| isnan | 1,024 elements | 384.0 | 231.3 | 1.66× faster |
| Array protocol: unpickle | 3 int64 elements | 1,869.4 | 1,125.7 | 1.66× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,079.2 | 1,252.0 | 1.66× faster |
| zeros | 3 elements | 123.1 | 74.1 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,333.5 | 6,208.0 | 1.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 833.0 | 500.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 375.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 375.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 834.0 | 500.0 | 1.67× faster |
| Array method: flatten | 1,024 elements | 335.0 | 200.8 | 1.67× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,004.1 | 5,995.8 | 1.67× faster |
| empty | 3 elements | 117.3 | 70.3 | 1.67× faster |
| multiply | 1,024 elements | 455.3 | 272.6 | 1.67× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 633.3 | 379.1 | 1.67× faster |
| array | 3 elements | 222.2 | 133.0 | 1.67× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 629.2 | 375.0 | 1.68× faster |
| sin out | 8 elements | 262.5 | 156.3 | 1.68× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 520.5 | 1.68× faster |
| Array method: copy | 1,024 elements | 334.2 | 198.8 | 1.68× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 395.5 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 395.5 | 1.69× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 633.4 | 375.0 | 1.69× faster |
| integer mod | 1,024 elements, int64 | 1,836.6 | 1,086.7 | 1.69× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 1,750.0 | 1.69× faster |
| integer remainder | 1,024 elements, int64 | 1,836.5 | 1,085.8 | 1.69× faster |
| square | 3 elements | 233.1 | 137.3 | 1.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 417.0 | 1.70× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 416.0 | 1.70× faster |
| var | 3 elements | 4,435.2 | 2,605.4 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 679.1 | 398.0 | 1.71× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,917.0 | 1,709.0 | 1.71× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 718.7 | 420.9 | 1.71× faster |
| ndim | 3 elements | 117.7 | 68.8 | 1.71× faster |
| square | 1,024 elements | 400.4 | 233.7 | 1.71× faster |
| ndim | 1,024 elements | 117.9 | 68.8 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,750.0 | 1.71× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,158.4 | 1,258.3 | 1.72× faster |
| frombuffer | 1,024 elements | 157.5 | 91.5 | 1.72× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 375.0 | 1.72× faster |
| frombuffer | 3 elements | 157.3 | 91.3 | 1.72× faster |
| Arguments: take clip | 8 × 3, float64 | 708.4 | 410.4 | 1.73× faster |
| Arguments: empty like shape | 8 × 3, float64 | 266.7 | 154.1 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,250.0 | 5,916.0 | 1.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,916.5 | 5,708.0 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,208.0 | 5,875.0 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,562.5 | 5,500.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,208.0 | 5,292.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,583.0 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,583.5 | 5,500.0 | 1.74× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 167.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,250.0 | 5,291.5 | 1.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 500.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 500.0 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,917.0 | 5,666.5 | 1.75× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,809.7 | 1,032.7 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 166.0 | 1.75× faster |
| fromiter | 3 elements | 347.7 | 198.1 | 1.76× faster |
| Output reuse: floor divide | 8 × 3, float64 | 512.5 | 291.7 | 1.76× faster |
| diagonal | 32 × 32 | 396.5 | 225.6 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,541.0 | 2,583.0 | 1.76× faster |
| round.decimals | 1,024 elements | 1,945.2 | 1,102.3 | 1.76× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 141.6 | 1.77× faster |
| trunc | 3 elements | 233.3 | 131.9 | 1.77× faster |
| diagonal | 1 × 3 | 397.9 | 224.8 | 1.77× faster |
| trunc | 1,024 elements | 400.2 | 226.0 | 1.77× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 325.0 | 183.4 | 1.77× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 375.0 | 1.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 375.0 | 1.78× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 375.0 | 1.78× faster |
| Output reuse: abs | 8 × 3, float64 | 252.0 | 141.7 | 1.78× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 375.0 | 1.78× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 375.0 | 1.78× faster |
| around.decimals | 1,024 elements | 1,942.7 | 1,089.6 | 1.78× faster |
| array split | 1,024 elements | 3,490.0 | 1,956.2 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,166.5 | 6,250.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,250.0 | 6,291.0 | 1.79× faster |
| interp | 1,024 elements | 4,863.1 | 2,719.4 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,625.0 | 6,500.0 | 1.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 633.4 | 354.1 | 1.79× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,160.4 | 16,841.7 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,107.4 | 1,731.5 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,521.0 | 6,417.0 | 1.80× faster |
| linalg.norm | 1,024 elements | 812.9 | 452.6 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 417.0 | 1.80× faster |
| Array method: flatten | 3 elements | 173.3 | 96.3 | 1.80× faster |
| Output reuse: left shift | 512 × 3, int64 | 637.5 | 354.1 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 416.5 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.5 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,229.5 | 1,792.0 | 1.80× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 416.0 | 1.80× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 416.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,166.0 | 1,750.0 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,750.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,750.0 | 1.81× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,237.5 | 683.4 | 1.81× faster |
| sqrt out | 8 elements | 241.6 | 133.3 | 1.81× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 529.2 | 291.7 | 1.81× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,631.3 | 16,795.8 | 1.82× faster |
| logical not | 1,024 elements | 639.5 | 349.8 | 1.83× faster |
| Output reuse: fmax | 512 × 3, float64 | 800.0 | 437.5 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,145.5 | 6,083.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 1,750.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 375.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 375.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 2,250.0 | 1.83× faster |
| fmin | 1,024 elements | 497.9 | 271.3 | 1.84× faster |
| Output reuse: fmin | 512 × 3, float64 | 804.2 | 437.5 | 1.84× faster |
| Arguments: bincount weights | 8 elements | 337.5 | 183.4 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,084.0 | 6,020.5 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,750.0 | 4,750.0 | 1.84× faster |
| Output reuse: sqrt | 8 × 3, float64 | 245.9 | 133.4 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,542.0 | 1,917.0 | 1.85× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 417.0 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 770.5 | 417.0 | 1.85× faster |
| where(condition): 1d | 8 elements | 254.2 | 137.5 | 1.85× faster |
| Output reuse: positive | 8 × 3, float64 | 254.2 | 137.5 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,625.0 | 2,500.0 | 1.85× faster |
| isfinite | 1,024 elements | 372.9 | 201.5 | 1.85× faster |
| Array method: copy | 3 elements | 170.0 | 91.8 | 1.85× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 416.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,417.0 | 4,542.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,167.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 1,166.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,187.5 | 1.86× faster |
| arange | 1,024 elements | 425.7 | 228.9 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,417.0 | 2,375.0 | 1.86× faster |
| where(condition): 2d | 8 × 2 | 441.7 | 237.5 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,458.5 | 4,541.5 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,604.0 | 6,229.5 | 1.86× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 334.0 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 804.1 | 429.2 | 1.87× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 333.5 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,750.0 | 4,667.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,187.5 | 1,166.5 | 1.88× faster |
| fmax | 1,024 elements | 498.3 | 265.6 | 1.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 333.0 | 1.88× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 625.0 | 333.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,459.0 | 2,375.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,583.0 | 6,167.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 258.3 | 137.5 | 1.88× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 806.3 | 429.2 | 1.88× faster |
| Output reuse: take | 8 × 3, float64 | 1,002.1 | 533.3 | 1.88× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 462.5 | 245.8 | 1.88× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 375.0 | 1.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 375.0 | 1.89× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 709.0 | 375.0 | 1.89× faster |
| remainder | 3 elements | 268.1 | 141.7 | 1.89× faster |
| mod | 3 elements | 268.5 | 141.9 | 1.89× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 300.0 | 158.3 | 1.90× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 458.3 | 241.7 | 1.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 395.5 | 1.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 395.5 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 416.5 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,166.5 | 1,667.0 | 1.90× faster |
| Arguments: take wrap | 8 × 3, float64 | 729.1 | 383.4 | 1.90× faster |
| Output reuse: signbit | 8 × 3, float64 | 245.8 | 129.2 | 1.90× faster |
| Output reuse: invert | 8 × 3, int64 | 245.8 | 129.2 | 1.90× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| split | 1,024 elements | 3,838.1 | 2,011.2 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,458.0 | 2,333.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 1,875.0 | 1.91× faster |
| floor | 1,024 elements | 403.1 | 210.9 | 1.91× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,545.9 | 808.4 | 1.91× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 462.5 | 241.7 | 1.91× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 295.9 | 154.1 | 1.92× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 2,333.0 | 1.93× faster |
| ceil | 1,024 elements | 407.7 | 211.2 | 1.93× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 334.0 | 1.93× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 334.0 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 250.0 | 129.2 | 1.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 129.2 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 129.2 | 1.93× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 333.0 | 1.94× faster |
| fmin.different | 1,024 elements | 483.5 | 249.4 | 1.94× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 541.7 | 279.1 | 1.94× faster |
| integer add | 1,024 elements, int64 | 449.4 | 231.5 | 1.94× faster |
| atleast 2d | 1,024 elements | 304.2 | 156.7 | 1.94× faster |
| add | 3 elements | 256.5 | 132.1 | 1.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 825.6 | 424.7 | 1.94× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 308.4 | 1.95× faster |
| Output reuse: remainder | 8 × 3, float64 | 527.0 | 270.8 | 1.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,625.0 | 2,375.0 | 1.95× faster |
| size | 3 elements | 141.7 | 72.7 | 1.95× faster |
| integer subtract | 1,024 elements, int64 | 446.2 | 228.7 | 1.95× faster |
| atleast 2d | 3 elements | 304.0 | 155.8 | 1.95× faster |
| size | 1,024 elements | 141.9 | 72.7 | 1.95× faster |
| rint | 1,024 elements | 396.7 | 203.1 | 1.95× faster |
| bitwise and | 1,024 elements | 446.7 | 228.3 | 1.96× faster |
| bitwise or | 1,024 elements | 446.9 | 228.4 | 1.96× faster |
| subtract | 3 elements | 255.0 | 130.3 | 1.96× faster |
| bincount | 3 elements | 231.9 | 118.3 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,041.5 | 1.96× faster |
| bitwise xor | 1,024 elements | 447.2 | 228.0 | 1.96× faster |
| fmin | 3 elements | 264.0 | 134.4 | 1.96× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,079.1 | 16,835.5 | 1.96× faster |
| normalize | 1,024 elements | 1,466.9 | 746.3 | 1.97× faster |
| Output reuse: isfinite | 8 × 3, float64 | 254.1 | 129.2 | 1.97× faster |
| Output reuse: isnan | 8 × 3, float64 | 254.2 | 129.2 | 1.97× faster |
| empty like | 3 elements | 179.8 | 91.3 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,583.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 1,750.0 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 2,084.0 | 1.98× faster |
| array split | 3 elements | 3,030.6 | 1,530.6 | 1.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 2,083.0 | 1.98× faster |
| multiply | 3 elements | 257.9 | 129.9 | 1.99× faster |
| Output reuse: concatenate | 8 × 3, float64 | 556.2 | 279.1 | 1.99× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 334.0 | 1.99× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 334.0 | 1.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 334.0 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 209.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,333.0 | 1,167.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,584.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,834.0 | 1,917.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,250.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 375.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 187.5 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.0 | 208.0 | 2.00× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,166.5 | 1,583.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,917.0 | 1,958.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,417.0 | 1,708.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,583.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 266.7 | 133.3 | 2.00× faster |
| absolute | 1,024 elements | 406.3 | 203.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| fabs | 3 elements | 232.5 | 115.8 | 2.01× faster |
| interp.periodic | 1,024 elements | 21,712.7 | 10,812.3 | 2.01× faster |
| abs | 1,024 elements | 407.4 | 202.5 | 2.01× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.2 | 300.0 | 2.01× faster |
| integer positive | 1,024 elements, int64 | 397.4 | 196.7 | 2.02× faster |
| arcsinh | 3 elements | 253.5 | 125.4 | 2.02× faster |
| copysign | 3 elements | 259.0 | 128.1 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,375.0 | 2,162.5 | 2.02× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,604.5 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,209.0 | 1,584.0 | 2.03× faster |
| Arguments: empty like shape | 512 × 3, float64 | 312.5 | 154.2 | 2.03× faster |
| integer less equal | 1,024 elements, int64 | 429.4 | 211.6 | 2.03× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,175.0 | 1,070.8 | 2.03× faster |
| integer equal | 1,024 elements, int64 | 429.4 | 211.3 | 2.03× faster |
| bitwise invert | 1,024 elements | 407.1 | 200.3 | 2.03× faster |
| integer less | 1,024 elements, int64 | 429.5 | 211.1 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.5 | 1,084.0 | 2.04× faster |
| negative | 1,024 elements | 406.7 | 199.4 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,000.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| integer negative | 1,024 elements, int64 | 403.6 | 197.2 | 2.05× faster |
| integer multiply | 1,024 elements, int64 | 724.1 | 353.7 | 2.05× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 834.0 | 2.05× faster |
| signbit | 1,024 elements | 353.1 | 172.3 | 2.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 833.0 | 2.05× faster |
| integer greater equal | 1,024 elements, int64 | 433.9 | 211.2 | 2.05× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 770.5 | 375.0 | 2.05× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 375.0 | 2.05× faster |
| integer greater | 1,024 elements, int64 | 433.2 | 210.8 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,541.0 | 2.06× faster |
| fmax | 3 elements | 264.2 | 128.5 | 2.06× faster |
| operator.xor | 1,024 elements | 462.9 | 224.9 | 2.06× faster |
| integer operator.subtract | 1,024 elements, int64 | 462.1 | 223.6 | 2.07× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 463.3 | 223.9 | 2.07× faster |
| nanmax | 1,024 elements, finite/NaN | 1,635.2 | 790.0 | 2.07× faster |
| integer not equal | 1,024 elements, int64 | 438.5 | 211.7 | 2.07× faster |
| copy | 1,024 elements | 438.7 | 211.7 | 2.07× faster |
| bitwise not | 1,024 elements | 399.4 | 192.7 | 2.07× faster |
| nanmin | 1,024 elements, finite/NaN | 1,635.4 | 789.0 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,542.0 | 1,708.5 | 2.07× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 345.8 | 166.7 | 2.07× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 464.5 | 223.9 | 2.07× faster |
| integer operator.add | 1,024 elements, int64 | 468.1 | 225.6 | 2.07× faster |
| invert | 1,024 elements | 407.2 | 196.1 | 2.08× faster |
| integer abs | 1,024 elements, int64 | 404.9 | 194.9 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| rad2deg | 3 elements | 225.6 | 108.4 | 2.08× faster |
| degrees | 3 elements | 229.4 | 110.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 959.0 | 2.09× faster |
| integer operator.multiply | 1,024 elements, int64 | 738.3 | 354.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 979.0 | 2.09× faster |
| Arguments: index range | 512 × 3, float64 | 16,543.8 | 7,931.3 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 958.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.0 | 458.0 | 2.09× faster |
| arange | 3 elements | 259.0 | 123.7 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 458.0 | 2.09× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 595.8 | 283.3 | 2.10× faster |
| Array method: astype | 3 elements | 212.2 | 100.9 | 2.10× faster |
| integer absolute | 1,024 elements, int64 | 407.3 | 193.1 | 2.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 375.0 | 2.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 375.0 | 2.11× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 375.0 | 2.11× faster |
| logical xor | 3 elements | 255.8 | 121.1 | 2.11× faster |
| floor divide | 3 elements | 267.0 | 126.3 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 12,958.5 | 6,125.0 | 2.12× faster |
| Array protocol: pickle | 3 int64 elements | 2,835.5 | 1,338.7 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,334.0 | 6,292.0 | 2.12× faster |
| arcsin | 3 elements | 237.5 | 111.9 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 334.0 | 2.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.0 | 333.0 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 708.5 | 333.0 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 709.0 | 333.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| deg2rad | 3 elements | 229.4 | 107.5 | 2.13× faster |
| radians | 3 elements | 225.6 | 105.7 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,125.0 | 5,208.5 | 2.14× faster |
| split | 3 elements | 3,381.7 | 1,581.7 | 2.14× faster |
| integer operator.less | 1,024 elements, int64 | 447.5 | 208.7 | 2.14× faster |
| integer operator.equal | 1,024 elements, int64 | 447.4 | 208.6 | 2.14× faster |
| logical or | 3 elements | 258.3 | 120.4 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,666.5 | 1,709.0 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.3 | 208.8 | 2.15× faster |
| 3D vector subtraction | pre-existing rows | 264.1 | 123.0 | 2.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,250.0 | 6,166.5 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,583.0 | 5,375.0 | 2.15× faster |
| Output reuse: left shift | 8 × 3, int64 | 458.3 | 212.5 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,333.0 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,250.0 | 5,208.0 | 2.16× faster |
| Output reuse: sum | 512 × 3, float64 | 4,223.0 | 1,950.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,166.0 | 1,000.0 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 452.0 | 208.6 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| integer operator.greater | 1,024 elements, int64 | 453.3 | 208.9 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,667.0 | 5,375.0 | 2.17× faster |
| 2D vector subtraction | pre-existing rows | 262.8 | 120.9 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,625.0 | 1,666.5 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,791.7 | 823.0 | 2.18× faster |
| Output reuse: right shift | 8 × 3, int64 | 458.4 | 210.4 | 2.18× faster |
| log1p | 3 elements | 239.2 | 109.4 | 2.19× faster |
| arctan | 3 elements | 237.3 | 108.5 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 1,333.5 | 2.19× faster |
| 3D vector addition | pre-existing rows | 268.6 | 122.8 | 2.19× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 333.0 | 2.19× faster |
| Array method: min | 1,024 elements | 467.3 | 213.2 | 2.19× faster |
| integer operator.not equal | 1,024 elements, int64 | 458.8 | 209.2 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,979.0 | 5,917.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.0 | 1,291.5 | 2.19× faster |
| 3D vector component-wise multiplication | pre-existing rows | 268.5 | 122.4 | 2.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 454.1 | 2.20× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 280.6 | 127.3 | 2.20× faster |
| fmin.different | 3 elements | 240.0 | 108.8 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 208.0 | 2.21× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 1,208.0 | 2.21× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,208.0 | 1,000.0 | 2.21× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,208.0 | 1,000.0 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,209.0 | 1,000.0 | 2.21× faster |
| rint | 3 elements | 229.8 | 104.0 | 2.21× faster |
| Array method: max | 1,024 elements | 466.3 | 211.0 | 2.21× faster |
| 2D vector addition | pre-existing rows | 267.7 | 120.9 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 770.5 | 2.22× faster |
| 2D vector component-wise multiplication | pre-existing rows | 266.8 | 120.3 | 2.22× faster |
| integer operator.positive | 1,024 elements, int64 | 411.4 | 185.5 | 2.22× faster |
| sign | 1,024 elements | 974.5 | 439.3 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 197.7 | 88.8 | 2.23× faster |
| empty like | 1,024 elements | 204.2 | 91.7 | 2.23× faster |
| integer operator.absolute | 1,024 elements, int64 | 417.8 | 187.6 | 2.23× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 762.5 | 341.7 | 2.23× faster |
| log2 | 3 elements | 235.0 | 105.2 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 354.5 | 2.23× faster |
| log | 3 elements | 235.0 | 105.0 | 2.24× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,333.5 | 1,042.0 | 2.24× faster |
| log10 | 3 elements | 235.4 | 105.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,896.0 | 1,291.5 | 2.24× faster |
| Output reuse: vecdot | 8 × 3, float64 | 579.2 | 258.3 | 2.24× faster |
| Array method: all | 1,024 elements | 1,051.1 | 468.1 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 334.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 750.0 | 334.0 | 2.25× faster |
| true divide | 3 elements | 248.7 | 110.6 | 2.25× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 237.7 | 105.7 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.5 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.5 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,062.5 | 916.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,167.0 | 4,959.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,541.5 | 5,125.0 | 2.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| sinh | 3 elements | 235.4 | 104.4 | 2.25× faster |
| expm1 | 3 elements | 235.6 | 104.4 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,583.0 | 5,125.0 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,208.0 | 4,958.5 | 2.26× faster |
| integer operator.invert | 1,024 elements, int64 | 413.3 | 182.4 | 2.27× faster |
| divide | 3 elements | 248.6 | 109.6 | 2.27× faster |
| shape | 1,024 elements | 131.5 | 57.9 | 2.27× faster |
| unique | 1,024 elements | 13,683.3 | 6,022.2 | 2.27× faster |
| vstack | 1,024 elements | 1,451.3 | 637.9 | 2.28× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,047.9 | 900.0 | 2.28× faster |
| Output reuse: var | 512 × 3, float64 | 12,720.8 | 5,589.6 | 2.28× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 1,208.0 | 2.28× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 1,042.0 | 2.28× faster |
| logical and | 1,024 elements | 1,059.6 | 464.7 | 2.28× faster |
| exp | 3 elements | 234.0 | 102.5 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,291.0 | 1,000.0 | 2.29× faster |
| shape | 3 elements | 132.3 | 57.7 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 416.0 | 2.30× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 479.0 | 208.0 | 2.30× faster |
| squared distance | 1,024 elements | 974.6 | 422.7 | 2.31× faster |
| integer operator.negative | 1,024 elements, int64 | 420.3 | 181.7 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 333.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.5 | 1,167.0 | 2.32× faster |
| sin | 3 elements | 233.6 | 100.5 | 2.32× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| signbit | 3 elements | 228.8 | 98.1 | 2.33× faster |
| Arguments: var correction | 512 × 3, float64 | 12,779.2 | 5,477.1 | 2.33× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,162.5 | 8,639.6 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.0 | 250.0 | 2.34× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,833.4 | 5,491.7 | 2.34× faster |
| integer true divide | 1,024 elements, int64 | 1,591.2 | 678.9 | 2.34× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,104.5 | 1,750.0 | 2.35× faster |
| Arguments: tobytes order | 8 × 3, float64 | 254.2 | 108.3 | 2.35× faster |
| integer divide | 1,024 elements, int64 | 1,595.2 | 678.5 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,041.0 | 5,541.0 | 2.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,167.0 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 541.0 | 229.5 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,084.0 | 1,729.5 | 2.36× faster |
| operator.divmod | 3 elements | 614.2 | 259.6 | 2.37× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,218.8 | 514.5 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 334.0 | 2.37× faster |
| arctan2 | 3 elements | 264.2 | 111.4 | 2.37× faster |
| Output reuse: divide | 8 × 3, float64 | 385.4 | 162.5 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,687.5 | 5,334.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,083.5 | 5,500.0 | 2.38× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,379.2 | 579.2 | 2.38× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,458.0 | 2,292.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,708.0 | 5,333.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,083.0 | 2.39× faster |
| Output reuse: round | 8 × 3, float64 | 616.7 | 258.3 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,687.5 | 1,125.0 | 2.39× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,083.0 | 1,709.0 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,875.0 | 2,459.0 | 2.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,599.8 | 668.8 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 1,167.0 | 2.39× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,964.6 | 5,410.5 | 2.40× faster |
| Output reuse: std | 512 × 3, float64 | 13,391.7 | 5,587.5 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,791.5 | 3,666.5 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 312.5 | 2.40× faster |
| maximum | 3 elements | 258.6 | 107.7 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,812.5 | 3,667.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| copy | 3 elements | 277.9 | 115.6 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,417.0 | 3,500.0 | 2.40× faster |
| integer divmod | 3 elements, int64 | 596.7 | 248.1 | 2.41× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 1,125.0 | 2.41× faster |
| minimum | 3 elements | 258.3 | 107.3 | 2.41× faster |
| Output reuse: subtract | 8 × 3, float64 | 391.7 | 162.5 | 2.41× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 583.3 | 241.7 | 2.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,709.0 | 2.41× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.5 | 1,000.0 | 2.42× faster |
| Output reuse: hypot | 8 × 3, float64 | 433.4 | 179.2 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,520.5 | 1,041.0 | 2.42× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,310.4 | 5,487.5 | 2.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,020.9 | 420.8 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,458.5 | 3,479.5 | 2.43× faster |
| Output reuse: multiply | 8 × 3, float64 | 395.8 | 162.5 | 2.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,429.2 | 5,512.5 | 2.44× faster |
| isinf | 3 elements | 237.1 | 97.1 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,458.0 | 1,416.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 833.0 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| isnan | 3 elements | 235.8 | 96.0 | 2.46× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 162.5 | 2.46× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,875.0 | 1,166.0 | 2.47× faster |
| Arguments: std correction | 512 × 3, float64 | 13,485.4 | 5,466.7 | 2.47× faster |
| integer power | 3 elements, int64 | 255.4 | 103.5 | 2.47× faster |
| Arguments: astype dtype | 8 × 3, float64 | 237.5 | 95.9 | 2.48× faster |
| isfinite | 3 elements | 237.3 | 95.8 | 2.48× faster |
| integer pow | 3 elements, int64 | 255.7 | 103.0 | 2.48× faster |
| Arguments: reshape copy | 512 × 3, float64 | 900.0 | 362.5 | 2.48× faster |
| arccos | 3 elements | 234.1 | 94.2 | 2.49× faster |
| unravel index | 3 elements | 456.2 | 183.5 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| transpose | 16 × 64 | 234.2 | 94.0 | 2.49× faster |
| transpose | 1 × 3 | 235.2 | 94.2 | 2.50× faster |
| column stack | 1,024 elements | 1,839.8 | 736.7 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 395.8 | 158.3 | 2.50× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 395.9 | 158.3 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| tan | 3 elements | 234.4 | 93.7 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 520.5 | 208.0 | 2.50× faster |
| cos | 3 elements | 234.9 | 93.7 | 2.51× faster |
| unique: return counts | 512 elements | 7,345.9 | 2,920.8 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,459.0 | 1,375.0 | 2.52× faster |
| Arguments: interp period | 512 elements | 9,329.1 | 3,704.2 | 2.52× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 312.5 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 312.5 | 2.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.5 | 1,167.0 | 2.54× faster |
| count nonzero | 3 elements | 162.9 | 64.2 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 229.5 | 2.54× faster |
| Output reuse: clip | 512 × 3, float64 | 2,223.0 | 872.9 | 2.55× faster |
| right shift | 3 elements | 247.6 | 97.2 | 2.55× faster |
| logical and | 3 elements | 258.3 | 101.4 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,854.5 | 5,042.0 | 2.55× faster |
| integer abs | 3 elements, int64 | 231.5 | 90.8 | 2.55× faster |
| hypot | 3 elements | 254.8 | 99.9 | 2.55× faster |
| sign | 3 elements | 231.6 | 90.8 | 2.55× faster |
| Output reuse: maximum | 8 × 3, float64 | 404.2 | 158.4 | 2.55× faster |
| Output reuse: minimum | 8 × 3, float64 | 404.1 | 158.3 | 2.55× faster |
| ceil | 3 elements | 232.9 | 91.1 | 2.56× faster |
| floor | 3 elements | 233.2 | 91.2 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,333.0 | 5,209.0 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,066.7 | 416.6 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 395.9 | 154.1 | 2.57× faster |
| Output reuse: fmin | 8 × 3, float64 | 395.9 | 154.1 | 2.57× faster |
| nonzero | 3 elements | 330.8 | 128.7 | 2.57× faster |
| integer floor divide | 3 elements, int64 | 255.3 | 99.3 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,750.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,750.0 | 2.57× faster |
| integer absolute | 3 elements, int64 | 233.4 | 90.7 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.0 | 2.58× faster |
| integer positive | 3 elements, int64 | 230.7 | 89.4 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,229.5 | 5,125.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,584.0 | 1,000.0 | 2.58× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,745.9 | 2,606.3 | 2.59× faster |
| 3D vector component-wise division | pre-existing rows | 259.8 | 100.3 | 2.59× faster |
| bincount | 1,024 elements | 1,520.6 | 586.5 | 2.59× faster |
| integer less | 3 elements, int64 | 256.2 | 98.7 | 2.60× faster |
| bitwise xor | 3 elements | 253.2 | 97.5 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 208.5 | 2.60× faster |
| integer equal | 3 elements, int64 | 255.9 | 98.4 | 2.60× faster |
| positive | 3 elements | 233.1 | 89.6 | 2.60× faster |
| integer remainder | 3 elements, int64 | 255.5 | 98.2 | 2.60× faster |
| integer not equal | 3 elements, int64 | 255.5 | 98.2 | 2.60× faster |
| integer mod | 3 elements, int64 | 255.4 | 98.1 | 2.60× faster |
| left shift | 3 elements | 253.7 | 97.4 | 2.60× faster |
| integer greater equal | 3 elements, int64 | 256.6 | 98.4 | 2.61× faster |
| integer add | 3 elements, int64 | 254.6 | 97.5 | 2.61× faster |
| integer less equal | 3 elements, int64 | 256.3 | 98.1 | 2.61× faster |
| bitwise and | 3 elements | 253.1 | 96.8 | 2.61× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 333.5 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 333.5 | 2.62× faster |
| integer multiply | 3 elements, int64 | 254.5 | 97.0 | 2.62× faster |
| bitwise or | 3 elements | 253.8 | 96.7 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,000.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,000.0 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,000.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,000.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,000.0 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,000.0 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,000.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,000.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 1,000.0 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 1,000.0 | 2.62× faster |
| result type | 1,024 elements | 134.2 | 51.1 | 2.63× faster |
| bitwise not | 3 elements | 231.3 | 88.0 | 2.63× faster |
| integer greater | 3 elements, int64 | 256.3 | 97.5 | 2.63× faster |
| integer negative | 3 elements, int64 | 229.5 | 87.3 | 2.63× faster |
| result type | 3 elements | 134.4 | 51.1 | 2.63× faster |
| bitwise invert | 3 elements | 230.7 | 87.7 | 2.63× faster |
| invert | 3 elements | 231.1 | 87.8 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,958.0 | 4,916.5 | 2.64× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 362.5 | 137.5 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,084.0 | 1,167.0 | 2.64× faster |
| unravel index | 1,024 elements | 1,844.4 | 695.6 | 2.65× faster |
| equal | 3 elements | 260.2 | 98.1 | 2.65× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,084.0 | 2,292.0 | 2.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,083.0 | 2.65× faster |
| integer subtract | 3 elements, int64 | 253.8 | 95.6 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.0 | 250.0 | 2.66× faster |
| count nonzero | 1,024 elements | 510.8 | 191.7 | 2.66× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 312.5 | 2.67× faster |
| isscalar | 1,024 elements | 469.0 | 175.8 | 2.67× faster |
| isscalar | 3 elements | 468.5 | 175.6 | 2.67× faster |
| greater | 3 elements | 263.4 | 98.7 | 2.67× faster |
| greater equal | 3 elements | 263.4 | 98.6 | 2.67× faster |
| less | 3 elements | 263.4 | 98.6 | 2.67× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,504.2 | 562.5 | 2.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 1,042.0 | 2.68× faster |
| logical not | 3 elements | 235.0 | 87.7 | 2.68× faster |
| not equal | 3 elements | 263.5 | 98.2 | 2.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 791.5 | 2.68× faster |
| reshape | 1,024 elements | 399.4 | 148.7 | 2.69× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 381.2 | 141.7 | 2.69× faster |
| absolute | 3 elements | 234.1 | 87.0 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 562.5 | 209.0 | 2.69× faster |
| Output reuse: mean | 512 × 3, float64 | 5,252.1 | 1,950.0 | 2.69× faster |
| abs | 3 elements | 233.1 | 86.5 | 2.69× faster |
| integer maximum | 3 elements, int64 | 252.5 | 93.5 | 2.70× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.5 | 2,250.0 | 2.70× faster |
| 2D vector component-wise division | pre-existing rows | 259.1 | 95.8 | 2.70× faster |
| column stack | 3 elements | 1,046.9 | 386.7 | 2.71× faster |
| diag | 32 elements | 879.4 | 324.8 | 2.71× faster |
| Output reuse: positive | 512 × 3, float64 | 779.2 | 287.5 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| copysign | 1,024 elements | 703.8 | 259.4 | 2.71× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,787.5 | 658.3 | 2.72× faster |
| Array method: sum | 1,024 elements | 569.1 | 209.5 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,833.0 | 1,042.0 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,833.0 | 1,042.0 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,833.5 | 1,041.0 | 2.72× faster |
| less equal | 3 elements | 262.8 | 96.3 | 2.73× faster |
| searchsorted | 1,024 elements | 8,127.5 | 2,976.5 | 2.73× faster |
| integer operator.power | 3 elements, int64 | 262.8 | 96.2 | 2.73× faster |
| 2D vector absolute value | pre-existing rows | 231.3 | 84.6 | 2.73× faster |
| 3D vector absolute value | pre-existing rows | 233.3 | 85.3 | 2.74× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 791.5 | 2.74× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,683.3 | 614.6 | 2.74× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 927.1 | 337.5 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.5 | 333.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.5 | 333.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 333.0 | 2.75× faster |
| integer minimum | 3 elements, int64 | 256.2 | 92.9 | 2.76× faster |
| integer operator.less equal | 3 elements, int64 | 266.3 | 95.9 | 2.78× faster |
| vstack | 3 elements | 1,131.5 | 407.3 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| sqrt | 3 elements | 225.4 | 81.1 | 2.78× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,008.4 | 362.5 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 291.5 | 2.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 792.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 209.0 | 2.79× faster |
| integer pow | 1,024 elements, int64 | 1,814.0 | 649.8 | 2.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,687.5 | 604.2 | 2.79× faster |
| integer power | 1,024 elements, int64 | 1,814.6 | 648.8 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,917.0 | 1,042.0 | 2.80× faster |
| stack | 1,024 elements | 1,561.1 | 557.2 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,366.7 | 487.5 | 2.80× faster |
| integer operator.remainder | 3 elements, int64 | 263.7 | 94.0 | 2.81× faster |
| operator.floordiv | 3 elements | 264.4 | 94.2 | 2.81× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,183.3 | 420.8 | 2.81× faster |
| integer operator.greater | 3 elements, int64 | 269.0 | 95.6 | 2.81× faster |
| Output reuse: stack | 8 × 3, float64 | 1,483.4 | 527.0 | 2.81× faster |
| integer operator.equal | 3 elements, int64 | 270.7 | 95.9 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,708.0 | 958.5 | 2.83× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,709.0 | 958.5 | 2.83× faster |
| integer operator.greater equal | 3 elements, int64 | 271.9 | 96.2 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,708.5 | 958.0 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,708.5 | 958.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,708.5 | 958.0 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 266.4 | 94.1 | 2.83× faster |
| round.decimals | 3 elements | 1,420.0 | 501.5 | 2.83× faster |
| in-place power | 1,024 elements | 708.0 | 250.0 | 2.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 791.0 | 2.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,437.5 | 1,208.0 | 2.85× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.5 | 1,083.0 | 2.85× faster |
| integer operator.less | 3 elements, int64 | 269.3 | 94.5 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| negative | 3 elements | 232.5 | 81.5 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 292.0 | 2.86× faster |
| integer operator.power | 1,024 elements, int64 | 1,790.4 | 626.7 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.0 | 2.86× faster |
| Array method: astype | 1,024 elements | 655.1 | 228.8 | 2.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 834.0 | 291.0 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 959.0 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 958.0 | 2.87× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 167.0 | 2.87× faster |
| Arguments: tobytes order | 512 × 3, float64 | 885.5 | 308.3 | 2.87× faster |
| integer operator.negative | 3 elements, int64 | 235.1 | 81.5 | 2.88× faster |
| operator.right shift | 3 elements | 266.6 | 92.4 | 2.89× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,083.0 | 375.0 | 2.89× faster |
| broadcast arrays | 3 elements | 771.2 | 266.9 | 2.89× faster |
| broadcast arrays | 1,024 elements | 768.7 | 266.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 792.0 | 2.89× faster |
| integer operator.positive | 3 elements, int64 | 241.0 | 83.2 | 2.90× faster |
| bool | scalar 3 | 160.6 | 55.4 | 2.90× faster |
| bool | scalar 1,024 | 160.2 | 55.2 | 2.90× faster |
| Arguments: bincount weights | 512 elements | 1,633.3 | 562.5 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,959.0 | 4,459.0 | 2.91× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| around.decimals | 3 elements | 1,411.5 | 485.2 | 2.91× faster |
| diff | 1,024 elements | 1,318.3 | 452.3 | 2.91× faster |
| integer operator.bitwise and | 3 elements, int64 | 265.3 | 91.0 | 2.92× faster |
| operator.left shift | 3 elements | 268.8 | 92.1 | 2.92× faster |
| 2D vector unary plus | pre-existing rows | 238.0 | 81.5 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,020.5 | 4,458.0 | 2.92× faster |
| 3D vector unary plus | pre-existing rows | 239.0 | 81.7 | 2.93× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,475.0 | 504.1 | 2.93× faster |
| variable-count repeat | 8 elements, int64, reversed | 854.5 | 292.0 | 2.93× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,622.5 | 6,700.0 | 2.93× faster |
| distance | 1,024 elements | 1,312.3 | 447.8 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,583.5 | 4,292.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,583.0 | 4,291.0 | 2.93× faster |
| Output reuse: copysign | 8 × 3, float64 | 391.7 | 133.4 | 2.94× faster |
| Output reuse: not equal | 8 × 3, float64 | 404.1 | 137.5 | 2.94× faster |
| matmul | 1,024 elements | 652.5 | 222.0 | 2.94× faster |
| Output reuse: less equal | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| Output reuse: greater | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| Output reuse: greater equal | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| integer operator.multiply | 3 elements, int64 | 270.2 | 91.9 | 2.94× faster |
| operator.xor | 3 elements | 271.5 | 92.2 | 2.94× faster |
| integer operator.invert | 3 elements, int64 | 241.9 | 82.0 | 2.95× faster |
| integer operator.bitwise or | 3 elements, int64 | 270.6 | 91.6 | 2.95× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,012.5 | 341.7 | 2.96× faster |
| dot | 1,024 elements | 502.6 | 169.6 | 2.96× faster |
| integer operator.subtract | 3 elements, int64 | 268.9 | 90.2 | 2.98× faster |
| Output reuse: equal | 8 × 3, float64 | 404.2 | 135.5 | 2.98× faster |
| Arguments: index range | 8 × 3, float64 | 1,243.8 | 416.7 | 2.98× faster |
| integer operator.add | 3 elements, int64 | 273.6 | 91.5 | 2.99× faster |
| Array method: min | 3 elements | 373.5 | 124.9 | 2.99× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| determinant | 32 × 32 | 4,795.8 | 1,599.7 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| Arguments: reshape copy | 8 × 3, float64 | 662.5 | 220.9 | 3.00× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 725.0 | 241.7 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| Array protocol: iter | 1,024 int64 elements | 19,867.9 | 6,621.7 | 3.00× faster |
| linalg.det | 32 × 32 | 4,803.2 | 1,599.6 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| in-place right shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| take | 1,024 elements | 2,842.1 | 945.6 | 3.01× faster |
| array | 1,024 elements | 20,041.5 | 6,661.7 | 3.01× faster |
| fliplr | 3 elements | 226.9 | 75.4 | 3.01× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,417.0 | 3,125.0 | 3.01× faster |
| reshape | 3 elements | 407.7 | 135.2 | 3.02× faster |
| fliplr | 1,024 elements | 226.9 | 75.2 | 3.02× faster |
| random.rand | 3 elements | 343.8 | 113.7 | 3.02× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,520.5 | 833.0 | 3.03× faster |
| integer operator.absolute | 3 elements, int64 | 242.7 | 80.2 | 3.03× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,618.7 | 533.3 | 3.04× faster |
| Array method: max | 3 elements | 372.7 | 122.6 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,062.5 | 3,956.3 | 3.05× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,416.0 | 792.0 | 3.05× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,377.0 | 16,793.8 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,833.0 | 3,209.0 | 3.06× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.0 | 625.0 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,458.0 | 3,083.5 | 3.07× faster |
| Arguments: searchsorted right | 512 elements | 664.6 | 216.6 | 3.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 479.5 | 3.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,959.0 | 959.0 | 3.09× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,718.8 | 1,529.2 | 3.09× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,791.0 | 3,167.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,416.5 | 458.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| diag | 3 elements | 652.9 | 210.8 | 3.10× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,731.3 | 1,527.1 | 3.10× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 937.5 | 302.1 | 3.10× faster |
| Arguments: full like shape | 512 × 3, float64 | 958.4 | 308.4 | 3.11× faster |
| sort | 3 elements, non-monotonic | 511.9 | 164.6 | 3.11× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 254.8 | 81.9 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,333.5 | 750.0 | 3.11× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 1,042.0 | 3.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,250.0 | 1,042.0 | 3.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,625.0 | 520.8 | 3.12× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 1,041.5 | 3.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,500.0 | 479.5 | 3.13× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 991.6 | 316.7 | 3.13× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 958.0 | 3.13× faster |
| array equiv | 3 elements | 928.5 | 296.3 | 3.13× faster |
| Array method: prod | 3 elements | 433.5 | 138.1 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.5 | 584.0 | 3.14× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 292.0 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,667.0 | 1,166.5 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,542.0 | 1,125.0 | 3.15× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,804.2 | 573.0 | 3.15× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,112.5 | 670.8 | 3.15× faster |
| flatnonzero | 3 elements | 572.5 | 181.7 | 3.15× faster |
| eye | 32 × 32 | 980.6 | 311.2 | 3.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 833.0 | 3.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| less equal | 1,024 elements | 671.2 | 211.9 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| not equal | 1,024 elements | 672.8 | 212.0 | 3.17× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.5 | 958.0 | 3.17× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 958.0 | 3.18× faster |
| less | 1,024 elements | 672.8 | 211.6 | 3.18× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,854.5 | 583.0 | 3.18× faster |
| equal | 1,024 elements | 672.8 | 211.5 | 3.18× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 209.0 | 3.19× faster |
| greater equal | 1,024 elements | 675.1 | 211.6 | 3.19× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,083.4 | 339.5 | 3.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 959.0 | 3.19× faster |
| greater | 1,024 elements | 674.0 | 211.0 | 3.19× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| inner | 1,024 elements | 605.4 | 189.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise or | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,191.7 | 683.3 | 3.21× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,208.0 | 1,000.0 | 3.21× faster |
| Output reuse: clip | 8 × 3, float64 | 1,189.6 | 370.8 | 3.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 958.0 | 3.22× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,262.5 | 1,945.9 | 3.22× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,084.0 | 958.0 | 3.22× faster |
| Arguments: unique equal nan | 512 elements | 7,472.9 | 2,318.8 | 3.22× faster |
| frombuffer.offset | 1,024 elements | 312.3 | 96.9 | 3.22× faster |
| Arguments: ones like shape | 512 × 3, float64 | 962.5 | 298.0 | 3.23× faster |
| 3D vector negation | pre-existing rows | 241.8 | 74.5 | 3.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 250.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,895.5 | 583.0 | 3.25× faster |
| positive | 1,024 elements | 631.4 | 194.0 | 3.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,124.5 | 959.0 | 3.26× faster |
| squared length | 1,024 elements | 521.9 | 160.1 | 3.26× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,222.9 | 681.3 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D vector negation | pre-existing rows | 241.8 | 74.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 459.0 | 3.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,042.0 | 3.28× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 583.0 | 3.29× faster |
| moveaxis | 1 × 3 | 1,530.6 | 463.8 | 3.30× faster |
| frombuffer.offset | 3 elements | 320.0 | 96.9 | 3.30× faster |
| cumprod | 1,024 elements | 4,432.9 | 1,339.8 | 3.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,792.0 | 541.5 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 541.0 | 3.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,792.0 | 541.0 | 3.31× faster |
| moveaxis | 16 × 64 | 1,537.1 | 463.5 | 3.32× faster |
| Output reuse: argmax | 8 × 3, float64 | 608.4 | 183.4 | 3.32× faster |
| hstack | 1,024 elements | 1,168.6 | 352.0 | 3.32× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,633.3 | 791.7 | 3.33× faster |
| Array protocol: repr | 1,024 int64 elements | 14,195.8 | 4,265.5 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,708.0 | 1,708.0 | 3.34× faster |
| nonzero | 1,024 elements | 2,346.3 | 701.5 | 3.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,416.0 | 1,020.5 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,208.0 | 958.0 | 3.35× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,156.3 | 1,539.5 | 3.35× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,095.8 | 327.1 | 3.35× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,154.2 | 343.7 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,542.0 | 459.0 | 3.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 1,000.0 | 3.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 1,000.0 | 3.38× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 1,000.0 | 3.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 1,000.0 | 3.38× faster |
| array equal | 3 elements | 765.2 | 226.7 | 3.38× faster |
| intp | scalar 1,024 | 184.6 | 54.6 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.0 | 542.0 | 3.38× faster |
| intp | scalar 3 | 184.8 | 54.6 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 541.0 | 3.39× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,083.0 | 1,792.0 | 3.39× faster |
| rollaxis | 16 × 64 | 380.6 | 112.1 | 3.40× faster |
| full | 1,024 elements | 625.4 | 184.2 | 3.40× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,395.5 | 1,000.0 | 3.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,395.5 | 1,000.0 | 3.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,396.0 | 1,000.0 | 3.40× faster |
| Array protocol: iter | 3 int64 elements | 424.8 | 125.0 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,542.0 | 1,042.0 | 3.40× faster |
| array equiv | 1,024 elements | 1,377.5 | 405.0 | 3.40× faster |
| flatnonzero | 1,024 elements | 2,579.2 | 758.1 | 3.40× faster |
| rollaxis | 1 × 3 | 382.1 | 112.3 | 3.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,416.5 | 1,000.0 | 3.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 1,000.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,854.5 | 542.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,708.5 | 1,666.0 | 3.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,185.5 | 637.5 | 3.43× faster |
| all | 1,024 elements | 1,466.9 | 427.5 | 3.43× faster |
| operator.matmul | 1,024 elements | 660.8 | 192.5 | 3.43× faster |
| int64 | scalar 3 | 187.1 | 54.4 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,042.0 | 1,750.0 | 3.45× faster |
| ix  | 1,024 elements | 1,295.5 | 374.9 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,979.5 | 1,729.0 | 3.46× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,334.0 | 1,541.0 | 3.46× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.8 | 179.2 | 3.46× faster |
| int64 | scalar 1,024 | 187.5 | 54.0 | 3.47× faster |
| logical or | 1,024 elements | 1,060.2 | 305.1 | 3.47× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 437.5 | 3.48× faster |
| trace | 32 × 32 | 681.2 | 196.0 | 3.48× faster |
| eye | 2 × 2 | 676.7 | 194.6 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,666.0 | 1,625.0 | 3.49× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,218.8 | 1,495.9 | 3.49× faster |
| Array method: any | 3 elements | 709.4 | 203.1 | 3.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,895.5 | 542.0 | 3.50× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 275.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 729.5 | 208.0 | 3.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,167.0 | 1,750.0 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,042.0 | 1,709.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,604.0 | 1,583.0 | 3.54× faster |
| diff | 3 elements | 1,124.4 | 317.5 | 3.54× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 279.2 | 3.55× faster |
| divmod | 3 elements | 606.5 | 170.1 | 3.57× faster |
| meshgrid | two 32-element vectors | 6,360.0 | 1,783.3 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,083.0 | 584.0 | 3.57× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,562.5 | 437.5 | 3.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,791.5 | 500.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,333.0 | 1,209.0 | 3.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,792.0 | 500.0 | 3.58× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,688.0 | 1,583.0 | 3.59× faster |
| Arguments: index tuple | 8 × 3, float64 | 929.2 | 258.3 | 3.60× faster |
| full like | 1,024 elements | 731.7 | 203.3 | 3.60× faster |
| Arguments: index tuple | 512 × 3, float64 | 945.8 | 262.5 | 3.60× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,012.5 | 1,945.8 | 3.60× faster |
| Arguments: astype dtype | 512 × 3, float64 | 870.9 | 241.6 | 3.60× faster |
| ix  | 3 elements | 1,300.5 | 360.5 | 3.61× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,441.7 | 6,498.0 | 3.61× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,035.4 | 1,950.0 | 3.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,041.0 | 1,395.5 | 3.61× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,812.5 | 500.0 | 3.62× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,541.7 | 425.0 | 3.63× faster |
| where | 1,024 elements | 1,043.6 | 287.5 | 3.63× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,452.1 | 6,450.0 | 3.64× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,668.7 | 1,283.4 | 3.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,729.5 | 750.0 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,375.0 | 1,750.0 | 3.64× faster |
| array equal | 1,024 elements | 1,224.8 | 336.0 | 3.65× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 417.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,333.0 | 1,458.0 | 3.66× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,333.0 | 1,458.0 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,791.0 | 1,583.0 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.0 | 500.0 | 3.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,041.5 | 1,375.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,417.0 | 1,750.0 | 3.67× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,793.7 | 487.5 | 3.68× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,375.0 | 1,729.5 | 3.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,687.5 | 1,000.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,708.0 | 1,542.0 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,334.0 | 1,709.0 | 3.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.5 | 1,000.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,729.5 | 1,542.0 | 3.72× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,166.5 | 583.0 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,270.5 | 1,416.0 | 3.72× faster |
| Output reuse: equal | 512 × 3, float64 | 962.5 | 258.4 | 3.72× faster |
| Output reuse: less | 512 × 3, float64 | 962.5 | 258.4 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 145.5 | 3.73× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 145.5 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,083.3 | 6,464.5 | 3.73× faster |
| trace | 1 × 3 | 682.5 | 182.9 | 3.73× faster |
| Output reuse: amax | 512 × 3, float64 | 6,639.6 | 1,779.2 | 3.73× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,877.1 | 1,841.6 | 3.73× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,250.0 | 333.0 | 3.75× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,366.7 | 1,429.1 | 3.76× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,168.8 | 6,424.9 | 3.76× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,729.5 | 459.0 | 3.77× faster |
| Output reuse: less equal | 512 × 3, float64 | 958.3 | 254.2 | 3.77× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,770.5 | 1,000.0 | 3.77× faster |
| take | 3 elements | 579.2 | 153.5 | 3.77× faster |
| identity | 32 × 32 | 1,222.3 | 322.9 | 3.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 962.5 | 254.2 | 3.79× faster |
| Output reuse: greater | 512 × 3, float64 | 966.6 | 254.2 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,104.5 | 1,604.0 | 3.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,674.9 | 6,473.0 | 3.81× faster |
| ones | 1,024 elements | 711.8 | 186.5 | 3.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,666.7 | 435.4 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 500.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 24,816.7 | 6,468.8 | 3.84× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 1,041.0 | 3.84× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,084.0 | 1,583.0 | 3.84× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,497.9 | 1,429.1 | 3.85× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,893.7 | 6,462.5 | 3.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,125.0 | 1,583.5 | 3.87× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 333.0 | 3.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,812.5 | 979.5 | 3.89× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,204.1 | 822.9 | 3.89× faster |
| stack | 3 elements | 1,234.0 | 316.9 | 3.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,687.5 | 1,459.0 | 3.90× faster |
| Output reuse: prod | 512 × 3, float64 | 3,837.5 | 983.3 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 494.9 | 126.7 | 3.91× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,122.9 | 6,431.2 | 3.91× faster |
| expand dims | 3 elements | 896.9 | 229.4 | 3.91× faster |
| in-place floor divide | 1,024 elements | 1,791.0 | 458.0 | 3.91× faster |
| round | 1,024 elements | 762.8 | 195.0 | 3.91× faster |
| isneginf | 1,024 elements | 1,134.0 | 288.1 | 3.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,937.5 | 1,000.0 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,666.0 | 1,437.5 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,084.0 | 1,542.0 | 3.95× faster |
| expand dims | 1,024 elements | 904.2 | 228.3 | 3.96× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 510.9 | 128.6 | 3.97× faster |
| ravel multi index | 3 elements | 588.7 | 148.1 | 3.98× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 334.0 | 3.99× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,589.6 | 398.0 | 3.99× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 833.0 | 208.5 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| around | 1,024 elements | 786.9 | 196.7 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 666.0 | 166.0 | 4.01× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,243.7 | 808.3 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 666.5 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,020.5 | 1,000.0 | 4.02× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,020.5 | 1,000.0 | 4.02× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 504.7 | 125.5 | 4.02× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,610.4 | 400.0 | 4.03× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,129.2 | 279.2 | 4.04× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,764.6 | 683.3 | 4.05× faster |
| Arguments: searchsorted right | 8 elements | 641.7 | 158.4 | 4.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,062.0 | 1,000.0 | 4.06× faster |
| 2D vector addition | indexed row, tuple as left operand | 513.9 | 126.2 | 4.07× faster |
| broadcast shapes | 3 elements | 767.1 | 188.3 | 4.07× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 528.5 | 129.7 | 4.07× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 506.2 | 124.0 | 4.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,375.0 | 334.0 | 4.12× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 333.0 | 4.13× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,584.0 | 625.0 | 4.13× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,654.1 | 400.0 | 4.14× faster |
| 2D vector addition | indexed row, tuple as right operand | 512.1 | 123.8 | 4.14× faster |
| broadcast shapes | 1,024 elements | 778.1 | 188.1 | 4.14× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 511.1 | 123.5 | 4.14× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 516.9 | 124.6 | 4.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 458.7 | 110.4 | 4.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,375.0 | 1,291.0 | 4.16× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 532.9 | 127.9 | 4.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,102.0 | 504.2 | 4.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,068.7 | 495.8 | 4.17× faster |
| 3D vector addition | indexed row, tuple as left operand | 533.9 | 127.8 | 4.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.0 | 458.0 | 4.18× faster |
| argmax | 1,024 elements | 1,268.5 | 302.7 | 4.19× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,395.5 | 333.0 | 4.19× faster |
| Arguments: full like shape | 8 × 3, float64 | 804.2 | 191.6 | 4.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,333.0 | 1,270.5 | 4.20× faster |
| cumsum | 1,024 elements | 4,389.4 | 1,045.2 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| integer true divide | 3 elements, int64 | 529.0 | 125.9 | 4.20× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 503.4 | 119.6 | 4.21× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,368.7 | 325.0 | 4.21× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 530.7 | 126.0 | 4.21× faster |
| Arguments: take clip | 512 × 3, float64 | 4,375.0 | 1,037.5 | 4.22× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 334.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| Array method: mean | 1,024 elements | 1,355.0 | 319.0 | 4.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.0 | 333.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| integer divide | 3 elements, int64 | 537.8 | 125.9 | 4.27× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 181.3 | 4.27× faster |
| Array method: sum | 3 elements | 377.5 | 88.3 | 4.28× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 533.8 | 124.8 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 583.5 | 4.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,166.5 | 1,437.5 | 4.29× faster |
| Arguments: ones like shape | 8 × 3, float64 | 787.5 | 183.3 | 4.30× faster |
| interp.unordered | 3 elements | 497.7 | 115.8 | 4.30× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,129.2 | 262.5 | 4.30× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,437.5 | 333.5 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,520.5 | 584.0 | 4.32× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,958.0 | 917.0 | 4.32× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| Output reuse: take | 512 × 3, float64 | 3,906.3 | 904.2 | 4.32× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 524.5 | 121.3 | 4.32× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 775.0 | 179.2 | 4.32× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 125.0 | 4.34× faster |
| ptp | 1,024 elements | 1,499.6 | 345.8 | 4.34× faster |
| broadcast to | 1,024 elements | 1,390.8 | 320.6 | 4.34× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,027.1 | 466.6 | 4.34× faster |
| identity | 2 × 2 | 908.7 | 209.0 | 4.35× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,141.6 | 262.5 | 4.35× faster |
| 3D vector addition | indexed row, tuple as right operand | 534.5 | 122.7 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 334.0 | 4.37× faster |
| broadcast to | 3 elements | 1,397.7 | 320.0 | 4.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 334.0 | 4.37× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.0 | 333.5 | 4.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,854.1 | 1,108.3 | 4.38× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,562.5 | 583.0 | 4.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,562.5 | 583.0 | 4.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,562.5 | 354.5 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,291.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,292.0 | 292.0 | 4.42× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 608.4 | 137.5 | 4.42× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,583.0 | 583.0 | 4.43× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,102.1 | 925.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.0 | 291.0 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,292.0 | 291.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.0 | 333.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| interp | 3 elements | 501.0 | 112.3 | 4.46× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| integer operator.true divide | 3 elements, int64 | 533.4 | 118.2 | 4.51× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,318.8 | 291.7 | 4.52× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 312.5 | 4.53× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,095.8 | 462.5 | 4.53× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 312.5 | 4.53× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,562.5 | 562.5 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,521.0 | 333.0 | 4.57× faster |
| meshgrid | two 3-element vectors | 5,819.2 | 1,264.8 | 4.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,500.0 | 542.0 | 4.61× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,545.8 | 333.3 | 4.64× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,354.5 | 292.0 | 4.64× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,354.5 | 292.0 | 4.64× faster |
| indices | 32 × 32 | 2,039.2 | 437.9 | 4.66× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,195.8 | 470.8 | 4.66× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,916.0 | 625.0 | 4.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 375.0 | 4.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,291.0 | 917.0 | 4.68× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,291.5 | 917.0 | 4.68× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,834.0 | 604.5 | 4.69× faster |
| ones like | 1,024 elements | 855.4 | 182.3 | 4.69× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,521.0 | 750.0 | 4.69× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,691.7 | 1,425.0 | 4.70× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 427.5 | 91.0 | 4.70× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,542.0 | 541.0 | 4.70× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,375.0 | 292.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 687.5 | 145.5 | 4.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 441.3 | 93.1 | 4.74× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,083.3 | 439.5 | 4.74× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,552.1 | 537.5 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 500.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 500.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,375.0 | 500.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.5 | 333.0 | 4.76× faster |
| full | 3 elements | 472.7 | 99.4 | 4.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 709.0 | 4.76× faster |
| 2D vector addition | existing row, tuple as left operand | 442.3 | 92.9 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,584.0 | 542.0 | 4.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 270.5 | 4.78× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,792.0 | 584.0 | 4.78× faster |
| in-place bitwise and | 3 elements | 500.0 | 104.5 | 4.78× faster |
| in-place bitwise xor | 3 elements | 500.0 | 104.5 | 4.78× faster |
| matmul | 3 elements | 511.6 | 106.9 | 4.79× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,396.0 | 291.0 | 4.80× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,123.0 | 6,695.8 | 4.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| where | 3 elements | 514.8 | 107.2 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 416.0 | 4.81× faster |
| 2D vector subtraction | existing row, tuple as left operand | 438.2 | 91.1 | 4.81× faster |
| 2D vector subtraction | existing row, tuple as right operand | 435.4 | 90.5 | 4.81× faster |
| full like | 3 elements | 575.0 | 119.4 | 4.82× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,358.4 | 1,112.5 | 4.82× faster |
| zeros like | 1,024 elements | 796.0 | 164.5 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,416.5 | 292.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 541.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 625.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 439.3 | 89.9 | 4.89× faster |
| zeros like: dtype=float | 512 elements | 795.9 | 162.5 | 4.90× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 430.6 | 87.9 | 4.90× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,879.2 | 587.5 | 4.90× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,875.0 | 585.5 | 4.91× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 458.0 | 4.91× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 453.7 | 92.2 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| zeros like: dtype=int | 512 elements | 800.0 | 162.5 | 4.92× faster |
| vecdot | 3 elements | 465.8 | 94.6 | 4.92× faster |
| 3D vector subtraction | existing row, tuple as left operand | 462.9 | 94.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D vector addition | existing row, tuple as right operand | 441.7 | 88.4 | 5.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,291.7 | 658.3 | 5.00× faster |
| sum | 1,024 elements | 1,053.4 | 210.5 | 5.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 460.3 | 91.9 | 5.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 465.4 | 92.9 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,459.0 | 291.0 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 455.0 | 90.4 | 5.03× faster |
| std | 1,024 elements | 5,371.7 | 1,065.0 | 5.04× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 463.5 | 91.8 | 5.05× faster |
| 3D vector addition | existing row, tuple as left operand | 466.6 | 92.4 | 5.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,895.5 | 375.0 | 5.05× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,864.6 | 960.4 | 5.07× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 583.5 | 5.07× faster |
| 3D vector addition | existing row, tuple as right operand | 464.8 | 91.5 | 5.08× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,162.5 | 5,737.5 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 417.0 | 5.10× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,760.5 | 541.7 | 5.10× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,334.0 | 458.0 | 5.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,979.5 | 583.0 | 5.11× faster |
| repeat | 3 elements | 565.6 | 110.6 | 5.11× faster |
| integer operator.matmul | 3 elements, int64 | 485.2 | 94.8 | 5.12× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,218.7 | 433.3 | 5.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,146.0 | 417.0 | 5.15× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,708.0 | 1,875.0 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 458.0 | 5.19× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,623.0 | 312.5 | 5.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.0 | 417.0 | 5.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,771.0 | 917.0 | 5.20× faster |
| 2D vector cross product | pre-existing rows | 298.7 | 57.4 | 5.20× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 29,685.4 | 5,695.8 | 5.21× faster |
| amax | 1,024 elements | 922.4 | 176.4 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,395.5 | 458.0 | 5.23× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,833.0 | 1,875.0 | 5.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 333.5 | 5.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 500.0 | 5.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,625.0 | 500.0 | 5.25× faster |
| clip | 1,024 elements | 1,878.7 | 356.5 | 5.27× faster |
| amin | 1,024 elements | 922.7 | 174.6 | 5.28× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 333.4 | 5.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,645.5 | 500.0 | 5.29× faster |
| Output reuse: logical xor | 8 × 3, float64 | 904.1 | 170.8 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| Array method: all | 3 elements | 636.4 | 120.0 | 5.30× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 500.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 125.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 125.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| rad2deg | 1,024 elements | 1,251.2 | 234.2 | 5.34× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,783.3 | 520.9 | 5.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,895.5 | 541.0 | 5.35× faster |
| Output reuse: logical and | 8 × 3, float64 | 914.6 | 170.8 | 5.35× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,125.0 | 583.0 | 5.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 583.0 | 5.36× faster |
| degrees | 1,024 elements | 1,270.8 | 237.0 | 5.36× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,145.5 | 583.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| zeros like: dtype=int | 8 elements | 700.0 | 129.1 | 5.42× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,489.6 | 1,010.4 | 5.43× faster |
| Array method: any | 1,024 elements | 1,101.5 | 202.3 | 5.44× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,502.1 | 275.0 | 5.46× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,504.2 | 275.0 | 5.47× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,393.7 | 435.4 | 5.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 250.0 | 5.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,375.0 | 250.0 | 5.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,583.0 | 833.0 | 5.50× faster |
| zeros like: dtype=bool | 512 elements | 737.5 | 133.3 | 5.53× faster |
| interp.unordered | 1,024 elements | 52,020.8 | 9,391.0 | 5.54× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,479.1 | 266.7 | 5.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,541.5 | 458.0 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,538.3 | 637.5 | 5.55× faster |
| Output reuse: sum | 8 × 3, float64 | 1,162.5 | 208.3 | 5.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,375.0 | 604.5 | 5.58× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,396.0 | 250.0 | 5.58× faster |
| zeros like: dtype=float | 8 elements | 702.0 | 125.0 | 5.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,145.5 | 916.0 | 5.62× faster |
| zeros like: dtype=bool | 8 elements | 704.1 | 125.0 | 5.63× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 458.0 | 5.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 709.0 | 5.64× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,354.5 | 417.0 | 5.65× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,188.0 | 917.0 | 5.66× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| radians | 1,024 elements | 1,247.9 | 218.9 | 5.70× faster |
| linspace: dtype=float64 | 512 samples | 2,952.0 | 516.7 | 5.71× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,166.7 | 379.2 | 5.71× faster |
| fabs | 1,024 elements | 1,262.9 | 218.5 | 5.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,375.0 | 583.0 | 5.79× faster |
| Output reuse: logical or | 8 × 3, float64 | 916.7 | 158.3 | 5.79× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,400.0 | 758.3 | 5.80× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.7 | 304.2 | 5.81× faster |
| Output reuse: amin | 512 × 3, float64 | 6,637.5 | 1,141.6 | 5.81× faster |
| argmin | 3 elements | 611.5 | 105.0 | 5.82× faster |
| searchsorted | 3 elements | 563.3 | 95.8 | 5.88× faster |
| tile | 1,024 elements | 1,855.2 | 315.4 | 5.88× faster |
| deg2rad | 1,024 elements | 1,270.6 | 215.8 | 5.89× faster |
| argwhere | 1,024 elements | 3,764.0 | 638.7 | 5.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.0 | 417.0 | 5.89× faster |
| Output reuse: prod | 8 × 3, float64 | 1,133.3 | 191.6 | 5.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,958.0 | 500.0 | 5.92× faster |
| argmax | 3 elements | 603.1 | 101.9 | 5.92× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,354.1 | 395.8 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 2,979.0 | 500.0 | 5.96× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| operator.matmul | 3 elements | 510.2 | 85.0 | 6.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,120.8 | 350.0 | 6.06× faster |
| Output reuse: isneginf | 8 × 3, float64 | 795.8 | 131.2 | 6.07× faster |
| Output reuse: amax | 8 × 3, float64 | 1,214.5 | 200.0 | 6.07× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,520.5 | 250.0 | 6.08× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 925.0 | 152.0 | 6.09× faster |
| hstack | 3 elements | 823.3 | 135.2 | 6.09× faster |
| Array method: mean | 3 elements | 1,167.9 | 191.5 | 6.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 375.0 | 6.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 375.0 | 6.11× faster |
| unique: return index | 512 elements | 13,656.2 | 2,220.9 | 6.15× faster |
| linspace: dtype=int64 | 512 samples | 3,675.0 | 595.9 | 6.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 229.5 | 6.17× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,518.7 | 404.2 | 6.23× faster |
| inner | 3 elements | 468.8 | 75.2 | 6.23× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.6 | 283.3 | 6.24× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,091.7 | 175.0 | 6.24× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 458.0 | 6.28× faster |
| around | 3 elements | 610.4 | 97.1 | 6.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 416.0 | 6.31× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 416.0 | 6.31× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,167.0 | 500.0 | 6.33× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,272.9 | 516.7 | 6.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,917.0 | 458.0 | 6.37× faster |
| argsort | 3 elements, non-monotonic | 734.0 | 114.8 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.5 | 416.5 | 6.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,334.0 | 208.0 | 6.41× faster |
| mean | 1,024 elements | 1,547.3 | 240.6 | 6.43× faster |
| Output reuse: amin | 8 × 3, float64 | 1,206.3 | 187.5 | 6.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 458.0 | 6.46× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,687.5 | 416.0 | 6.46× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,354.5 | 209.0 | 6.48× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,627.1 | 250.0 | 6.51× faster |
| Output reuse: all | 8 × 3, float64 | 1,168.8 | 179.2 | 6.52× faster |
| Output reuse: any | 8 × 3, float64 | 1,168.8 | 179.2 | 6.52× faster |
| unique: return index | 8 elements | 2,547.9 | 389.6 | 6.54× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 209.0 | 6.58× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.5 | 6.59× faster |
| dot | 3 elements | 362.8 | 54.9 | 6.61× faster |
| round | 3 elements | 586.6 | 87.9 | 6.67× faster |
| 2D vector dot product | pre-existing rows | 355.2 | 53.2 | 6.68× faster |
| ones | 3 elements | 538.6 | 80.5 | 6.69× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,312.5 | 792.0 | 6.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,395.5 | 208.0 | 6.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,395.5 | 208.0 | 6.71× faster |
| diagflat | 32 elements | 2,505.8 | 370.4 | 6.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,104.0 | 458.0 | 6.78× faster |
| 3D vector dot product | pre-existing rows | 369.6 | 54.5 | 6.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,833.0 | 417.0 | 6.79× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,979.5 | 291.0 | 6.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.0 | 416.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 209.0 | 6.88× faster |
| Output reuse: all | 512 × 3, float64 | 4,512.5 | 654.2 | 6.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,187.5 | 458.5 | 6.95× faster |
| Arguments: unique options | 512 elements | 20,008.3 | 2,866.6 | 6.98× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.5 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,041.5 | 291.5 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 208.0 | 7.01× faster |
| ones like | 3 elements | 688.3 | 98.1 | 7.02× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,433.4 | 345.8 | 7.04× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,229.5 | 458.5 | 7.04× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,062.5 | 292.0 | 7.06× faster |
| 3D vector squared length | pre-existing rows | 372.4 | 52.7 | 7.07× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 417.0 | 7.10× faster |
| squared length | 3 elements | 380.5 | 53.6 | 7.10× faster |
| linspace: dtype=int64 | 8 samples | 2,937.5 | 412.5 | 7.12× faster |
| 2D vector squared length | pre-existing rows | 371.6 | 52.1 | 7.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 437.5 | 7.14× faster |
| isclose | 1,024 elements | 9,741.7 | 1,360.4 | 7.16× faster |
| linspace: dtype=bool | 512 samples | 3,337.5 | 462.5 | 7.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,520.5 | 209.0 | 7.28× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,706.2 | 1,729.2 | 7.35× faster |
| allclose | 1,024 elements | 10,555.4 | 1,425.0 | 7.41× faster |
| argmin | 1,024 elements | 1,293.7 | 174.6 | 7.41× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,372.9 | 1,666.7 | 7.42× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,458.5 | 1,542.0 | 7.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,416.7 | 1,670.8 | 7.43× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,416.6 | 325.0 | 7.44× faster |
| outer | 3 elements | 1,055.6 | 141.0 | 7.49× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,100.0 | 6,633.4 | 7.55× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,483.3 | 195.8 | 7.58× faster |
| linspace: dtype=float64 | 8 samples | 2,549.9 | 333.3 | 7.65× faster |
| cumsum | 3 elements | 827.5 | 108.1 | 7.65× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,604.2 | 208.3 | 7.70× faster |
| vector norm: ord=1, axis=0 | 8 elements | 931.2 | 120.8 | 7.71× faster |
| ptp | 3 elements | 1,310.0 | 169.8 | 7.71× faster |
| isposinf | 1,024 elements | 1,456.3 | 188.5 | 7.73× faster |
| Arguments: interp period | 8 elements | 5,320.9 | 687.5 | 7.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,164.4 | 149.1 | 7.81× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,560.4 | 2,622.9 | 7.84× faster |
| random.uniform | 3 elements | 1,074.8 | 137.1 | 7.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,958.0 | 375.0 | 7.89× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,020.9 | 129.1 | 7.91× faster |
| nansum | 1,024 elements, finite/NaN | 4,107.7 | 519.4 | 7.91× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,625.0 | 204.2 | 7.96× faster |
| squared distance | 3 elements | 619.1 | 76.7 | 8.07× faster |
| 3D vector squared distance | pre-existing rows | 607.2 | 75.2 | 8.07× faster |
| outer | 1,024 elements | 8,454.4 | 1,046.5 | 8.08× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,114.6 | 137.5 | 8.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,042.0 | 375.0 | 8.11× faster |
| zeros like | 3 elements | 629.9 | 77.3 | 8.15× faster |
| linspace: endpoint=False | 512 samples | 2,587.5 | 316.7 | 8.17× faster |
| indices | 2 × 2 | 1,454.6 | 176.0 | 8.26× faster |
| Output reuse: any | 512 × 3, float64 | 4,175.0 | 504.2 | 8.28× faster |
| prod | 3 elements | 832.3 | 100.0 | 8.32× faster |
| cross | 1,024 × 3 | 14,885.8 | 1,788.2 | 8.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 375.0 | 8.33× faster |
| 2D vector squared distance | pre-existing rows | 605.1 | 72.6 | 8.33× faster |
| linspace: retstep=True | 512 samples | 2,795.8 | 333.3 | 8.39× faster |
| isneginf | 3 elements | 783.3 | 93.3 | 8.40× faster |
| diagflat | 3 elements | 2,224.4 | 262.3 | 8.48× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,220.8 | 143.8 | 8.49× faster |
| cumprod | 3 elements | 807.8 | 95.0 | 8.50× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,100.0 | 129.1 | 8.52× faster |
| linspace: dtype=bool | 8 samples | 2,727.1 | 318.7 | 8.56× faster |
| any | 3 elements | 1,066.9 | 123.3 | 8.65× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,583.5 | 1,333.0 | 8.69× faster |
| linspace: endpoint=False | 8 samples | 2,183.3 | 250.0 | 8.73× faster |
| Arguments: index memoryview | 8 × 3, float64 | 954.1 | 108.3 | 8.81× faster |
| linspace: retstep=True | 8 samples | 2,375.0 | 266.6 | 8.91× faster |
| interp.periodic | 3 elements | 5,192.7 | 570.8 | 9.10× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.0 | 187.5 | 9.11× faster |
| 3D vector distance | pre-existing rows | 929.5 | 100.8 | 9.22× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,175.0 | 127.0 | 9.25× faster |
| distance | 3 elements | 949.4 | 102.4 | 9.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,334.0 | 250.0 | 9.34× faster |
| amax | 3 elements | 828.9 | 88.3 | 9.39× faster |
| 2D vector distance | pre-existing rows | 929.0 | 97.7 | 9.51× faster |
| sum | 3 elements | 851.8 | 89.3 | 9.54× faster |
| linspace | 1,024 elements | 2,990.7 | 311.7 | 9.59× faster |
| amin | 3 elements | 828.6 | 85.5 | 9.69× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,141.7 | 220.8 | 9.70× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,125.0 | 216.7 | 9.81× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,637.5 | 166.6 | 9.83× faster |
| Output reuse: mean | 8 × 3, float64 | 2,050.0 | 208.3 | 9.84× faster |
| clip | 3 elements | 1,153.5 | 117.2 | 9.84× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,775.0 | 179.2 | 9.91× faster |
| roll | 1,024 elements | 3,443.3 | 345.6 | 9.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,083.0 | 604.5 | 10.06× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,020.5 | 583.0 | 10.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,021.0 | 583.0 | 10.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,062.0 | 583.0 | 10.40× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,175.0 | 679.1 | 10.57× faster |
| random.randint | 3 elements | 2,146.2 | 201.3 | 10.66× faster |
| isposinf | 3 elements | 1,000.8 | 93.1 | 10.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,333.0 | 583.5 | 10.85× faster |
| linalg.norm | 3 elements | 670.4 | 61.7 | 10.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,354.5 | 583.0 | 10.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,375.0 | 583.0 | 10.93× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,395.5 | 583.0 | 10.97× faster |
| mean | 3 elements | 1,355.8 | 122.5 | 11.07× faster |
| 3D vector length (norm) | pre-existing rows | 674.7 | 60.5 | 11.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 208.0 | 11.22× faster |
| 2D vector length (norm) | pre-existing rows | 674.5 | 59.6 | 11.32× faster |
| nansum | 3 elements, finite/NaN | 2,077.3 | 179.0 | 11.61× faster |
| any | 1,024 elements | 1,459.0 | 123.3 | 11.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,591.6 | 1,231.3 | 11.85× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,541.6 | 208.3 | 12.20× faster |
| all | 3 elements | 1,056.7 | 85.4 | 12.37× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,708.5 | 458.0 | 12.46× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,729.5 | 458.0 | 12.51× faster |
| Output reuse: var | 8 × 3, float64 | 4,989.6 | 395.8 | 12.61× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,475.0 | 116.7 | 12.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,791.0 | 458.0 | 12.64× faster |
| determinant | 3 × 3 | 1,415.2 | 110.5 | 12.81× faster |
| linalg.det | 3 × 3 | 1,421.9 | 110.6 | 12.86× faster |
| unique: return counts | 8 elements | 4,368.8 | 337.5 | 12.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,021.0 | 458.0 | 13.15× faster |
| roll | 3 elements | 3,282.9 | 249.6 | 13.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,083.0 | 458.0 | 13.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,083.0 | 458.0 | 13.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,125.0 | 458.0 | 13.37× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,508.4 | 558.3 | 13.45× faster |
| Output reuse: std | 8 × 3, float64 | 5,306.2 | 391.7 | 13.55× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,333.3 | 170.8 | 13.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,708.5 | 417.0 | 13.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,229.5 | 375.0 | 13.95× faster |
| argwhere | 3 elements | 1,276.5 | 91.0 | 14.03× faster |
| tile | 3 elements | 1,619.0 | 115.0 | 14.08× faster |
| normalize | 3 elements | 1,075.4 | 76.1 | 14.13× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,827.1 | 129.1 | 14.15× faster |
| 3D vector normalization | pre-existing rows | 1,083.5 | 76.1 | 14.24× faster |
| linspace | 3 elements | 2,286.1 | 159.9 | 14.30× faster |
| Arguments: unique equal nan | 8 elements | 4,316.7 | 300.0 | 14.39× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,864.6 | 1,850.0 | 14.52× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,800.0 | 1,833.3 | 14.62× faster |
| 2D vector normalization | pre-existing rows | 1,083.5 | 73.1 | 14.82× faster |
| Arguments: unique options | 8 elements | 7,439.6 | 500.0 | 14.88× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,091.6 | 341.7 | 14.90× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,331.2 | 1,818.7 | 15.03× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,433.3 | 1,825.0 | 15.03× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,668.7 | 441.6 | 15.10× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,758.3 | 812.5 | 15.70× faster |
| Arguments: var correction | 8 × 3, float64 | 5,066.7 | 320.9 | 15.79× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,937.0 | 312.5 | 15.80× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,385.4 | 337.5 | 15.96× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,443.8 | 1,591.6 | 15.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,333.0 | 333.0 | 16.02× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,333.5 | 333.0 | 16.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,354.5 | 333.0 | 16.08× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,329.2 | 1,575.0 | 16.08× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,989.6 | 308.4 | 16.18× faster |
| nanmax | 3 elements, finite/NaN | 1,523.3 | 93.1 | 16.36× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,833.0 | 292.0 | 16.55× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,239.2 | 1,636.5 | 16.64× faster |
| nanmin | 3 elements, finite/NaN | 1,527.9 | 91.7 | 16.66× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,127.1 | 1,562.5 | 16.72× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,148.0 | 1,550.0 | 16.87× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,625.0 | 333.0 | 16.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,667.0 | 333.0 | 17.02× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,302.1 | 308.3 | 17.20× faster |
| Arguments: std correction | 8 × 3, float64 | 5,329.2 | 308.3 | 17.29× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,542.0 | 292.0 | 18.98× faster |
| Array protocol: contains | 3 int64 elements | 966.1 | 50.5 | 19.13× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,497.9 | 691.6 | 19.52× faster |
| unique | 3 elements | 3,875.0 | 183.8 | 21.08× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,687.5 | 587.5 | 26.70× faster |
| std | 3 elements | 4,701.9 | 169.4 | 27.76× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,244.2 | 1,292.9 | 28.81× faster |
| unique: axis=0, return index | 8 × 2 | 12,747.9 | 433.3 | 29.42× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,306.3 | 591.7 | 30.94× faster |
| unique: axis=0, return counts | 512 × 2 | 124,460.3 | 4,018.8 | 30.97× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,064.6 | 5,302.0 | 32.45× faster |
| unique: axis=0, return counts | 8 × 2 | 14,558.3 | 437.5 | 33.28× faster |
| isclose | 3 elements | 7,447.7 | 213.7 | 34.85× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 138,922.9 | 3,908.3 | 35.55× faster |
| unique: axis=0, return index | 512 × 2 | 131,489.6 | 3,341.6 | 39.35× faster |
| allclose | 3 elements | 8,177.1 | 121.0 | 67.58× faster |
| 3D vector cross product | pre-existing rows | 9,325.7 | 79.5 | 117.30× faster |
| cross | 3 elements | 9,527.8 | 80.8 | 117.92× faster |
| Array protocol: repr | 3 int64 elements | 10,181.5 | 81.8 | 124.47× faster |
| coplanar | 4 points | 11,550.0 | 48.3 | 239.13× faster |
| coplanar | 1,024 points | 702,100.0 | 1,083.3 | 648.11× faster |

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
