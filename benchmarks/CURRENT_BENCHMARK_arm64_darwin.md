# nvarray full benchmark (arm64, darwin)

**2026-12-16 06:39 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **3.22× faster** · Average nvarray vs NumPy: **4.88× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,750.0 | 2,801.0 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 3,983.3 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: exp | 8 × 3, float64 | 304.2 | 304.2 | same speed |
| asarray | 1,024 elements | 58.3 | 58.3 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.6 | 9,920.8 | 1.01× faster |
| ascontiguousarray | 3 elements | 59.6 | 59.0 | 1.01× faster |
| ascontiguousarray | 1,024 elements | 59.4 | 58.8 | 1.01× faster |
| asarray | 3 elements | 59.0 | 58.3 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,091.7 | 11,845.9 | 1.02× faster |
| Array method: reshape | 1,024 elements | 141.6 | 137.4 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 219.9 | 206.9 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 207.6 | 193.5 | 1.07× faster |
| Array method: tolist | 3 elements | 110.6 | 102.3 | 1.08× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 11,985.0 | 10,824.2 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,543.8 | 46,688.3 | 1.13× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 95.8 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,453.3 | 51,209.8 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,598.3 | 58,201.9 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 93.7 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,250.1 | 1,075.6 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,830.4 | 38,409.8 | 1.17× faster |
| Array method: transpose | 1,024 elements | 152.7 | 129.4 | 1.18× faster |
| Array method: transpose | 3 elements | 152.3 | 128.3 | 1.19× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,266.7 | 5,137.5 | 1.22× faster |
| Array method: reshape | 3 elements | 141.6 | 115.3 | 1.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 333.4 | 1.24× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.8 | 137.3 | 1.24× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,745.9 | 5,279.2 | 1.28× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,666.7 | 8,316.7 | 1.28× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.6 | 104.2 | 1.29× faster |
| arcsinh | 1,024 elements | 7,265.0 | 5,583.7 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 16,937.5 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 937.5 | 709.0 | 1.32× faster |
| Output reuse: sqrt | 512 × 3, float64 | 760.4 | 575.0 | 1.32× faster |
| Array method: ravel | 3 elements | 96.5 | 72.7 | 1.33× faster |
| Array method: ravel | 1,024 elements | 96.5 | 72.7 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,333.5 | 16,750.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| zeros | 1,024 elements | 240.5 | 178.9 | 1.34× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,476.5 | 1,078.7 | 1.37× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,508.4 | 11,325.0 | 1.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,529.2 | 11,300.0 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,720.8 | 11,370.9 | 1.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,375.0 | 5,291.5 | 1.39× faster |
| float64 | scalar 3 | 86.3 | 61.7 | 1.40× faster |
| float64 | scalar 1,024 | 86.5 | 61.7 | 1.40× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| Output reuse: log | 8 × 3, float64 | 316.6 | 216.7 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,166.5 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,068.1 | 1,410.4 | 1.47× faster |
| Output reuse: log2 | 8 × 3, float64 | 312.5 | 212.5 | 1.47× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 5,167.0 | 1.48× faster |
| Output reuse: arctan | 8 × 3, float64 | 329.2 | 220.8 | 1.49× faster |
| nvarray | 1,024 elements | 240.8 | 161.3 | 1.49× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.5 | 5,020.5 | 1.50× faster |
| Output reuse: log10 | 8 × 3, float64 | 329.2 | 218.8 | 1.50× faster |
| sqrt | 1,024 elements | 593.5 | 393.4 | 1.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.5 | 1,125.0 | 1.52× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 354.5 | 1.53× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,145.5 | 750.0 | 1.53× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 204.2 | 1.53× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,341.7 | 875.0 | 1.53× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.9 | 225.0 | 1.54× faster |
| Output reuse: sin | 8 × 3, float64 | 308.3 | 200.0 | 1.54× faster |
| iterable | 3 elements | 95.2 | 61.7 | 1.54× faster |
| Output reuse: sinh | 8 × 3, float64 | 322.9 | 208.4 | 1.55× faster |
| Output reuse: square | 512 × 3, float64 | 439.6 | 283.4 | 1.55× faster |
| iterable | 1,024 elements | 95.6 | 61.5 | 1.55× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.0 | 375.0 | 1.55× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 375.0 | 1.56× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 216.6 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 279.2 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| maximum | 1,024 elements | 497.7 | 314.8 | 1.58× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,791.0 | 4,917.0 | 1.58× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.5 | 6,042.0 | 1.59× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,062.5 | 667.0 | 1.59× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,170.9 | 733.3 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.7 | 2,354.2 | 1.60× faster |
| Output reuse: log | 512 × 3, float64 | 4,704.2 | 2,939.5 | 1.60× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 648.0 | 1.60× faster |
| Output reuse: tan | 8 × 3, float64 | 320.9 | 200.0 | 1.60× faster |
| empty | 1,024 elements | 142.9 | 88.8 | 1.61× faster |
| var | 1,024 elements | 5,114.4 | 3,168.5 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 1,892.3 | 1,171.4 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 334.0 | 1.62× faster |
| log | 1,024 elements | 3,247.1 | 2,000.6 | 1.62× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.5 | 333.5 | 1.62× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 333.0 | 1.63× faster |
| minimum | 1,024 elements | 498.6 | 305.9 | 1.63× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,750.0 | 1.63× faster |
| array | 3 elements | 221.6 | 135.5 | 1.64× faster |
| isnan | 1,024 elements | 382.9 | 234.0 | 1.64× faster |
| isinf | 1,024 elements | 383.3 | 233.3 | 1.64× faster |
| sqrt out | 512 elements | 425.0 | 258.3 | 1.65× faster |
| nvarray | 3 elements | 122.1 | 73.9 | 1.65× faster |
| Array method: flatten | 1,024 elements | 338.3 | 204.7 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,437.5 | 2,667.0 | 1.66× faster |
| Output reuse: arcsin | 8 × 3, float64 | 343.8 | 206.3 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| zeros | 3 elements | 122.8 | 73.6 | 1.67× faster |
| empty | 3 elements | 116.9 | 70.0 | 1.67× faster |
| Output reuse: invert | 512 × 3, int64 | 425.0 | 254.2 | 1.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,752.1 | 2,841.7 | 1.67× faster |
| Output reuse: negative | 512 × 3, float64 | 441.6 | 262.5 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 445.8 | 264.6 | 1.68× faster |
| Array method: copy | 1,024 elements | 338.9 | 200.5 | 1.69× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.8 | 2,229.2 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,521.0 | 2,667.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,521.0 | 2,666.0 | 1.70× faster |
| var | 3 elements | 4,400.2 | 2,587.7 | 1.70× faster |
| log2 | 1,024 elements | 3,301.2 | 1,936.9 | 1.70× faster |
| ndim | 1,024 elements | 120.6 | 70.6 | 1.71× faster |
| ndim | 3 elements | 120.4 | 70.4 | 1.71× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 5,312.5 | 1.72× faster |
| Output reuse: degrees | 8 × 3, float64 | 266.7 | 154.2 | 1.73× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 250.0 | 1.73× faster |
| trunc | 1,024 elements | 408.3 | 234.8 | 1.74× faster |
| frombuffer.writable | 3 elements | 138.8 | 79.8 | 1.74× faster |
| frombuffer.writable | 1,024 elements | 138.8 | 79.6 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,583.0 | 2,625.0 | 1.75× faster |
| logical not | 1,024 elements | 630.5 | 360.2 | 1.75× faster |
| Arguments: empty like shape | 8 × 3, float64 | 277.1 | 158.3 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,019.1 | 1,721.5 | 1.75× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 735.5 | 418.7 | 1.76× faster |
| Output reuse: power | 8 × 3, float64 | 579.2 | 329.2 | 1.76× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,195.8 | 2,941.7 | 1.77× faster |
| trunc | 3 elements | 237.1 | 133.7 | 1.77× faster |
| Array method: flatten | 3 elements | 168.9 | 94.9 | 1.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,334.0 | 5,791.5 | 1.78× faster |
| log10 | 1,024 elements | 3,573.5 | 2,000.2 | 1.79× faster |
| concatenate | 1,024 elements | 688.1 | 384.6 | 1.79× faster |
| cos | 1,024 elements | 2,848.2 | 1,590.9 | 1.79× faster |
| Output reuse: floor | 512 × 3, float64 | 441.7 | 245.9 | 1.80× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.6 | 245.8 | 1.80× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,075.0 | 5,604.2 | 1.80× faster |
| Array method: copy | 3 elements | 167.2 | 93.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 5,625.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 416.5 | 1.80× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 937.5 | 520.5 | 1.80× faster |
| Output reuse: divide | 512 × 3, float64 | 683.3 | 379.2 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 150.0 | 1.81× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 5,167.0 | 1.81× faster |
| add | 1,024 elements | 459.1 | 252.9 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 206.3 | 1.82× faster |
| isfinite | 1,024 elements | 370.6 | 203.8 | 1.82× faster |
| multiply | 1,024 elements | 456.5 | 249.4 | 1.83× faster |
| subtract | 1,024 elements | 456.0 | 249.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 916.0 | 500.0 | 1.83× faster |
| sin | 1,024 elements | 2,768.0 | 1,509.6 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,145.5 | 1,167.0 | 1.84× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,417.0 | 5,104.5 | 1.84× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.8 | 443.8 | 1.85× faster |
| integer subtract | 1,024 elements, int64 | 458.1 | 247.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,167.0 | 1.86× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 595.9 | 320.9 | 1.86× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 441.7 | 1.86× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.9 | 441.7 | 1.86× faster |
| fmin | 1,024 elements | 506.9 | 272.5 | 1.86× faster |
| remainder | 3 elements | 268.7 | 144.3 | 1.86× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 822.9 | 441.7 | 1.86× faster |
| fmax | 1,024 elements | 507.5 | 272.3 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 187.5 | 1.87× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 6,583.0 | 1.87× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,375.0 | 5,542.0 | 1.87× faster |
| square | 1,024 elements | 405.8 | 216.5 | 1.87× faster |
| Output reuse: square | 8 × 3, float64 | 250.0 | 133.3 | 1.88× faster |
| mod | 3 elements | 268.7 | 143.2 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 333.0 | 1.88× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 375.0 | 1.89× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 312.5 | 164.6 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 417.0 | 1.90× faster |
| rint | 1,024 elements | 400.6 | 210.6 | 1.90× faster |
| operator.right shift | 1,024 elements | 504.8 | 265.2 | 1.90× faster |
| right shift | 1,024 elements | 491.9 | 258.2 | 1.91× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,145.5 | 1,125.0 | 1.91× faster |
| true divide | 1,024 elements | 484.9 | 253.8 | 1.91× faster |
| divide | 1,024 elements | 485.6 | 253.7 | 1.91× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 2,354.2 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,125.0 | 1.93× faster |
| fmin.different | 1,024 elements | 482.7 | 250.2 | 1.93× faster |
| integer operator.subtract | 1,024 elements, int64 | 466.2 | 241.3 | 1.93× faster |
| fromiter | 3 elements | 350.2 | 181.0 | 1.93× faster |
| operator.left shift | 1,024 elements | 474.2 | 245.0 | 1.94× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 270.8 | 1.94× faster |
| sin out | 8 elements | 266.6 | 137.5 | 1.94× faster |
| sinh | 1,024 elements | 3,496.5 | 1,802.1 | 1.94× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,709.0 | 6,542.0 | 1.94× faster |
| fabs | 3 elements | 235.8 | 121.3 | 1.94× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,645.5 | 4,958.0 | 1.95× faster |
| bitwise and | 1,024 elements | 450.8 | 231.4 | 1.95× faster |
| size | 3 elements | 144.2 | 74.0 | 1.95× faster |
| left shift | 1,024 elements | 463.2 | 237.4 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,792.0 | 1.95× faster |
| bitwise or | 1,024 elements | 452.6 | 231.7 | 1.95× faster |
| bitwise xor | 1,024 elements | 452.4 | 231.5 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.1 | 2,404.2 | 1.96× faster |
| integer operator.matmul | 1,024 elements, int64 | 844.1 | 431.4 | 1.96× faster |
| size | 1,024 elements | 144.8 | 74.0 | 1.96× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.9 | 291.6 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 979.5 | 500.0 | 1.96× faster |
| integer multiply | 1,024 elements, int64 | 729.3 | 371.9 | 1.96× faster |
| bincount | 3 elements | 235.4 | 120.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,208.5 | 1,125.0 | 1.96× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,437.5 | 1,750.0 | 1.96× faster |
| empty like | 3 elements | 177.3 | 90.2 | 1.97× faster |
| expm1 | 1,024 elements | 3,233.1 | 1,644.2 | 1.97× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 129.2 | 1.97× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,834.0 | 6,000.0 | 1.97× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 312.5 | 158.4 | 1.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,604.5 | 1.97× faster |
| Arguments: fromiter count | 8 Python integers | 445.9 | 225.0 | 1.98× faster |
| Arguments: empty like shape | 512 × 3, float64 | 306.3 | 154.2 | 1.99× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 331.2 | 166.7 | 1.99× faster |
| arccos | 1,024 elements | 4,175.9 | 2,096.9 | 1.99× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,218.8 | 3,116.7 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 458.0 | 229.5 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,042.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.5 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 416.0 | 208.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,583.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 416.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.0 | 291.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 417.0 | 208.0 | 2.00× faster |
| integer negative | 1,024 elements, int64 | 405.8 | 201.8 | 2.01× faster |
| copy | 1,024 elements | 444.6 | 220.8 | 2.01× faster |
| arcsinh | 3 elements | 251.2 | 124.4 | 2.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 1,000.0 | 2.02× faster |
| Output reuse: concatenate | 8 × 3, float64 | 573.0 | 283.3 | 2.02× faster |
| integer operator.multiply | 1,024 elements, int64 | 744.0 | 366.8 | 2.03× faster |
| negative | 1,024 elements | 406.9 | 200.5 | 2.03× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.7 | 266.7 | 2.03× faster |
| fmax | 3 elements | 266.9 | 131.3 | 2.03× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 195.9 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| fmin | 3 elements | 267.7 | 130.8 | 2.05× faster |
| signbit | 1,024 elements | 353.1 | 172.5 | 2.05× faster |
| radians | 3 elements | 224.3 | 109.5 | 2.05× faster |
| operator.xor | 1,024 elements | 466.4 | 227.0 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,621.7 | 789.2 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,621.3 | 788.1 | 2.06× faster |
| integer abs | 1,024 elements, int64 | 405.2 | 196.8 | 2.06× faster |
| integer positive | 1,024 elements, int64 | 403.9 | 196.0 | 2.06× faster |
| Output reuse: isnan | 512 × 3, float64 | 412.5 | 200.0 | 2.06× faster |
| Output reuse: add | 512 × 3, float64 | 602.0 | 291.7 | 2.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,084.0 | 5,854.5 | 2.06× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 687.5 | 333.0 | 2.06× faster |
| arctan | 1,024 elements | 3,981.7 | 1,926.7 | 2.07× faster |
| abs | 1,024 elements | 409.2 | 197.9 | 2.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,845.8 | 2,822.9 | 2.07× faster |
| deg2rad | 3 elements | 226.7 | 109.4 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,475.0 | 2,641.7 | 2.07× faster |
| sqrt out | 8 elements | 241.7 | 116.6 | 2.07× faster |
| sin out | 512 elements | 1,770.8 | 854.2 | 2.07× faster |
| integer less | 1,024 elements, int64 | 430.7 | 207.7 | 2.07× faster |
| integer less equal | 1,024 elements, int64 | 430.8 | 207.7 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 2,819.7 | 1,359.4 | 2.07× faster |
| pow | 1,024 elements | 7,680.3 | 3,702.6 | 2.07× faster |
| divmod | 1,024 elements | 5,219.9 | 2,515.6 | 2.08× faster |
| power | 1,024 elements | 7,679.7 | 3,698.9 | 2.08× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.5 | 6,416.0 | 2.08× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 470.5 | 226.3 | 2.08× faster |
| integer equal | 1,024 elements, int64 | 432.0 | 207.6 | 2.08× faster |
| absolute | 1,024 elements | 411.4 | 197.7 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 471.8 | 226.5 | 2.08× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| floor divide | 3 elements | 267.5 | 128.3 | 2.08× faster |
| integer greater equal | 1,024 elements, int64 | 434.2 | 207.8 | 2.09× faster |
| integer greater | 1,024 elements, int64 | 434.2 | 207.7 | 2.09× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 906.2 | 433.3 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 458.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,708.0 | 2,250.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,625.0 | 2,209.0 | 2.09× faster |
| arcsin | 3 elements | 241.5 | 115.2 | 2.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,270.5 | 1,083.0 | 2.10× faster |
| where(condition): 2d | 512 × 2 | 4,429.2 | 2,112.5 | 2.10× faster |
| frombuffer | 3 elements | 156.5 | 74.6 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| integer maximum | 1,024 elements, int64 | 509.3 | 242.3 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 416.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.0 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 225.8 | 107.3 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 792.0 | 2.10× faster |
| Array method: astype | 3 elements | 211.8 | 100.5 | 2.11× faster |
| frombuffer | 1,024 elements | 156.7 | 74.2 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 375.0 | 2.11× faster |
| arctan2 | 1,024 elements | 6,870.9 | 3,253.2 | 2.11× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 283.3 | 2.12× faster |
| reshape | 1,024 elements | 407.7 | 192.5 | 2.12× faster |
| arange | 1,024 elements | 427.0 | 201.6 | 2.12× faster |
| integer absolute | 1,024 elements, int64 | 402.9 | 190.0 | 2.12× faster |
| Output reuse: sum | 512 × 3, float64 | 4,185.4 | 1,973.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,354.5 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.5 | 2.12× faster |
| integer not equal | 1,024 elements, int64 | 442.1 | 208.2 | 2.12× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,542.0 | 6,375.0 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 16,837.5 | 7,920.9 | 2.13× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 333.0 | 2.13× faster |
| logical xor | 3 elements | 258.5 | 121.5 | 2.13× faster |
| integer minimum | 1,024 elements, int64 | 510.7 | 239.7 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.2 | 283.4 | 2.13× faster |
| invert | 1,024 elements | 399.0 | 186.6 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,291.0 | 4,333.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,667.0 | 4,500.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,667.0 | 4,500.0 | 2.15× faster |
| Output reuse: remainder | 8 × 3, float64 | 537.5 | 250.0 | 2.15× faster |
| bitwise invert | 1,024 elements | 401.1 | 186.5 | 2.15× faster |
| bitwise not | 1,024 elements | 400.9 | 186.4 | 2.15× faster |
| square | 3 elements | 236.9 | 110.0 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 350.0 | 162.5 | 2.15× faster |
| divide | 3 elements | 251.4 | 116.7 | 2.15× faster |
| true divide | 3 elements | 251.7 | 116.8 | 2.15× faster |
| logical or | 3 elements | 261.0 | 121.0 | 2.16× faster |
| log1p | 3 elements | 241.0 | 111.7 | 2.16× faster |
| integer operator.less | 1,024 elements, int64 | 447.4 | 207.3 | 2.16× faster |
| integer operator.less equal | 1,024 elements, int64 | 447.6 | 207.3 | 2.16× faster |
| integer operator.equal | 1,024 elements, int64 | 447.4 | 207.2 | 2.16× faster |
| integer add | 3 elements, int64 | 255.7 | 118.4 | 2.16× faster |
| integer operator.add | 1,024 elements, int64 | 469.0 | 217.1 | 2.16× faster |
| integer add | 1,024 elements, int64 | 454.8 | 210.4 | 2.16× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 152.1 | 2.16× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,291.0 | 4,292.0 | 2.16× faster |
| integer operator.negative | 1,024 elements, int64 | 414.2 | 191.2 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 375.0 | 2.17× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 375.0 | 2.17× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 375.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 375.0 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 450.7 | 207.3 | 2.17× faster |
| Array method: max | 1,024 elements | 461.1 | 211.9 | 2.18× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.1 | 345.9 | 2.18× faster |
| integer operator.greater | 1,024 elements, int64 | 452.0 | 207.3 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,054.1 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,837.5 | 841.7 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| sign | 1,024 elements | 975.4 | 446.4 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 1,333.0 | 2.19× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 278.5 | 127.3 | 2.19× faster |
| rint | 3 elements | 231.9 | 105.8 | 2.19× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,102.1 | 958.3 | 2.19× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 150.0 | 2.19× faster |
| Output reuse: negative | 8 × 3, float64 | 256.2 | 116.7 | 2.20× faster |
| concatenate | 3 elements | 386.0 | 175.8 | 2.20× faster |
| Array method: min | 1,024 elements | 461.6 | 209.9 | 2.20× faster |
| integer operator.positive | 1,024 elements, int64 | 413.2 | 187.7 | 2.20× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 416.0 | 2.20× faster |
| floor | 1,024 elements | 409.5 | 185.9 | 2.20× faster |
| log1p | 1,024 elements | 4,582.5 | 2,077.3 | 2.21× faster |
| integer operator.not equal | 1,024 elements, int64 | 458.9 | 207.7 | 2.21× faster |
| arctan | 3 elements | 242.5 | 109.6 | 2.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 995.8 | 450.0 | 2.21× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| where(condition): 1d | 8 elements | 258.4 | 116.7 | 2.21× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 116.7 | 2.21× faster |
| integer operator.absolute | 1,024 elements, int64 | 414.1 | 186.6 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| ceil | 1,024 elements | 406.5 | 182.9 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 834.0 | 375.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 1,292.0 | 2.23× faster |
| expm1 | 3 elements | 240.6 | 108.1 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,291.0 | 2.23× faster |
| log2 | 3 elements | 239.0 | 107.3 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,020.5 | 458.0 | 2.23× faster |
| log | 3 elements | 240.0 | 107.7 | 2.23× faster |
| log10 | 3 elements | 239.2 | 107.3 | 2.23× faster |
| rad2deg | 3 elements | 224.2 | 100.5 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 201.7 | 90.4 | 2.23× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 179.2 | 2.23× faster |
| tan | 1,024 elements | 3,557.2 | 1,591.5 | 2.24× faster |
| Output reuse: divmod | 8 × 3, float64 | 829.2 | 370.8 | 2.24× faster |
| fmin.different | 3 elements | 243.3 | 108.7 | 2.24× faster |
| random.rand | 1,024 elements | 3,771.7 | 1,683.5 | 2.24× faster |
| sinh | 3 elements | 241.0 | 107.5 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 334.0 | 2.25× faster |
| copysign | 3 elements | 258.3 | 115.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,709.0 | 5,208.0 | 2.25× faster |
| Array method: all | 1,024 elements | 1,052.2 | 467.9 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 562.5 | 250.0 | 2.25× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 116.6 | 2.25× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| degrees | 3 elements | 227.2 | 100.7 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,666.5 | 5,166.0 | 2.26× faster |
| logical and | 1,024 elements | 1,055.7 | 467.3 | 2.26× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 191.7 | 2.26× faster |
| integer subtract | 3 elements, int64 | 256.9 | 113.6 | 2.26× faster |
| exp | 3 elements | 237.5 | 105.0 | 2.26× faster |
| empty like | 1,024 elements | 204.6 | 90.4 | 2.26× faster |
| integer multiply | 3 elements, int64 | 259.5 | 114.6 | 2.26× faster |
| Output reuse: var | 512 × 3, float64 | 12,898.0 | 5,672.9 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 750.0 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,209.0 | 4,917.0 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,750.0 | 5,145.5 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,708.5 | 5,125.0 | 2.28× faster |
| operator.divmod | 3 elements | 613.8 | 268.4 | 2.29× faster |
| shape | 3 elements | 135.0 | 59.0 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.5 | 2.29× faster |
| operator.divmod | 1,024 elements | 2,247.1 | 981.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,291.5 | 1,000.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 291.0 | 2.29× faster |
| integer floor divide | 1,024 elements, int64 | 1,608.4 | 700.5 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,584.0 | 1,125.0 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,292.0 | 4,916.0 | 2.30× faster |
| Arguments: reshape copy | 512 × 3, float64 | 929.1 | 404.2 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,312.5 | 4,916.5 | 2.30× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,791.0 | 2.30× faster |
| integer divide | 1,024 elements, int64 | 1,577.5 | 684.9 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,333.0 | 4,916.0 | 2.31× faster |
| shape | 1,024 elements | 135.0 | 58.5 | 2.31× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 108.3 | 2.31× faster |
| integer true divide | 1,024 elements, int64 | 1,581.7 | 684.9 | 2.31× faster |
| integer operator.invert | 1,024 elements, int64 | 415.4 | 179.8 | 2.31× faster |
| integer divmod | 1,024 elements, int64 | 2,231.2 | 964.4 | 2.31× faster |
| integer maximum | 3 elements, int64 | 256.9 | 110.7 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 1,791.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 125.0 | 2.33× faster |
| atleast 1d | 3 elements | 160.2 | 68.8 | 2.33× faster |
| atleast 1d | 1,024 elements | 160.8 | 69.0 | 2.33× faster |
| signbit | 3 elements | 228.3 | 97.9 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.5 | 125.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 112.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 125.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 292.0 | 125.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 125.0 | 2.34× faster |
| integer divmod | 3 elements, int64 | 600.1 | 256.6 | 2.34× faster |
| integer power | 3 elements, int64 | 257.0 | 109.6 | 2.34× faster |
| integer pow | 3 elements, int64 | 257.3 | 109.7 | 2.35× faster |
| isfinite | 3 elements | 234.6 | 99.6 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,167.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 1,167.0 | 2.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,594.5 | 675.1 | 2.36× faster |
| vstack | 1,024 elements | 1,489.8 | 630.6 | 2.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,039.6 | 5,504.2 | 2.37× faster |
| Output reuse: std | 512 × 3, float64 | 13,395.8 | 5,654.1 | 2.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,770.5 | 1,167.0 | 2.37× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,152.1 | 5,539.6 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.5 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,958.0 | 3,770.5 | 2.38× faster |
| interp.periodic | 1,024 elements | 21,516.9 | 9,051.9 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,917.0 | 3,750.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| operator.floordiv | 1,024 elements | 1,624.0 | 682.6 | 2.38× faster |
| arctan2 | 3 elements | 266.3 | 111.9 | 2.38× faster |
| Arguments: var correction | 512 × 3, float64 | 13,175.0 | 5,529.2 | 2.38× faster |
| Output reuse: vecdot | 8 × 3, float64 | 595.8 | 250.0 | 2.38× faster |
| isnan | 3 elements | 234.4 | 98.3 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 375.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 1,167.0 | 2.39× faster |
| copy | 3 elements | 281.9 | 117.7 | 2.40× faster |
| integer operator.add | 3 elements, int64 | 272.5 | 113.6 | 2.40× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| isinf | 3 elements | 235.4 | 98.1 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,604.5 | 1,916.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,708.0 | 1,959.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 500.0 | 208.0 | 2.40× faster |
| right shift | 3 elements | 254.6 | 105.7 | 2.41× faster |
| left shift | 3 elements | 256.2 | 106.3 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 854.5 | 2.41× faster |
| normalize | 1,024 elements | 1,459.5 | 604.1 | 2.42× faster |
| Output reuse: invert | 8 × 3, int64 | 252.1 | 104.2 | 2.42× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,266.6 | 522.9 | 2.42× faster |
| Arguments: tobytes order | 8 × 3, float64 | 262.5 | 108.3 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 292.0 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 292.0 | 2.42× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,212.5 | 912.5 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 292.0 | 2.43× faster |
| integer minimum | 3 elements, int64 | 258.1 | 106.3 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 292.0 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 292.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,604.5 | 3,542.0 | 2.43× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,397.9 | 575.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 291.0 | 2.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 291.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,437.5 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,625.0 | 3,541.5 | 2.44× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 291.0 | 2.44× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 291.0 | 2.44× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 291.0 | 2.44× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| reshape | 3 elements | 416.5 | 170.6 | 2.44× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,050.0 | 429.1 | 2.45× faster |
| maximum | 3 elements | 260.9 | 106.6 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| arccos | 3 elements | 233.3 | 95.0 | 2.46× faster |
| tan | 3 elements | 230.6 | 93.9 | 2.46× faster |
| Output reuse: floor | 8 × 3, float64 | 256.2 | 104.2 | 2.46× faster |
| transpose | 1 × 3 | 237.3 | 96.3 | 2.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 708.5 | 2.47× faster |
| transpose | 16 × 64 | 237.9 | 96.3 | 2.47× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,600.0 | 5,504.1 | 2.47× faster |
| copysign | 1,024 elements | 702.5 | 284.2 | 2.47× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,647.9 | 5,512.5 | 2.48× faster |
| 2D vector component-wise division | pre-existing rows | 265.9 | 107.3 | 2.48× faster |
| 3D vector component-wise division | pre-existing rows | 267.9 | 108.1 | 2.48× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 958.0 | 2.48× faster |
| Arguments: std correction | 512 × 3, float64 | 13,656.3 | 5,504.2 | 2.48× faster |
| unravel index | 3 elements | 465.2 | 187.3 | 2.48× faster |
| sin | 3 elements | 229.7 | 92.4 | 2.49× faster |
| logical not | 3 elements | 231.7 | 93.2 | 2.49× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,209.0 | 5,312.5 | 2.49× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 162.5 | 2.49× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 162.5 | 2.49× faster |
| integer operator.multiply | 3 elements, int64 | 274.6 | 110.3 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| column stack | 1,024 elements | 1,885.2 | 756.5 | 2.49× faster |
| cos | 3 elements | 232.6 | 93.3 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 333.5 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.5 | 2.50× faster |
| integer operator.subtract | 3 elements, int64 | 269.4 | 107.8 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,542.0 | 1,417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 250.0 | 2.50× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 100.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 333.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 333.0 | 2.50× faster |
| hypot | 3 elements | 257.7 | 102.7 | 2.51× faster |
| Arguments: interp period | 512 elements | 9,495.8 | 3,783.3 | 2.51× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 166.0 | 2.51× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 895.5 | 2.51× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.3 | 162.5 | 2.51× faster |
| count nonzero | 3 elements | 165.2 | 65.6 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,208.5 | 875.0 | 2.52× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,209.0 | 875.0 | 2.52× faster |
| around.decimals | 1,024 elements | 1,969.4 | 780.0 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 2,375.0 | 2.53× faster |
| minimum | 3 elements | 260.4 | 103.0 | 2.53× faster |
| Output reuse: clip | 512 × 3, float64 | 2,220.8 | 877.1 | 2.53× faster |
| round.decimals | 1,024 elements | 1,982.9 | 781.9 | 2.54× faster |
| sign | 3 elements | 231.2 | 91.1 | 2.54× faster |
| Output reuse: right shift | 512 × 3, int64 | 645.8 | 254.2 | 2.54× faster |
| integer floor divide | 3 elements, int64 | 257.9 | 101.5 | 2.54× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,334.0 | 4,458.0 | 2.54× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,462.5 | 575.0 | 2.54× faster |
| squared distance | 1,024 elements | 976.2 | 383.7 | 2.54× faster |
| positive | 3 elements | 228.5 | 89.8 | 2.54× faster |
| logical and | 3 elements | 260.7 | 102.3 | 2.55× faster |
| integer operator.power | 3 elements, int64 | 265.8 | 104.3 | 2.55× faster |
| unique: return counts | 512 elements | 7,583.4 | 2,970.8 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,583.0 | 1,791.5 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 425.0 | 2.56× faster |
| nonzero | 3 elements | 335.2 | 130.6 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| integer positive | 3 elements, int64 | 229.8 | 89.4 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,750.0 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,250.0 | 4,375.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| isscalar | 3 elements | 468.5 | 182.1 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.5 | 2.57× faster |
| integer mod | 3 elements, int64 | 257.6 | 100.1 | 2.57× faster |
| atleast 2d | 3 elements | 302.5 | 117.5 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.0 | 2.58× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.0 | 2.58× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 408.3 | 158.4 | 2.58× faster |
| integer negative | 3 elements, int64 | 229.0 | 88.8 | 2.58× faster |
| integer remainder | 3 elements, int64 | 257.7 | 99.9 | 2.58× faster |
| atleast 2d | 1,024 elements | 304.4 | 117.9 | 2.58× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 645.5 | 250.0 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 250.0 | 2.58× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 645.9 | 250.0 | 2.58× faster |
| bitwise xor | 3 elements | 255.4 | 98.8 | 2.59× faster |
| bitwise not | 3 elements | 228.3 | 88.2 | 2.59× faster |
| isscalar | 1,024 elements | 467.5 | 180.6 | 2.59× faster |
| invert | 3 elements | 229.1 | 88.4 | 2.59× faster |
| linalg.norm | 1,024 elements | 812.3 | 313.4 | 2.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,187.5 | 1,229.5 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,375.0 | 4,000.0 | 2.59× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.5 | 875.0 | 2.59× faster |
| integer abs | 3 elements, int64 | 230.1 | 88.6 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 208.5 | 2.60× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.9 | 104.2 | 2.60× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| Output reuse: left shift | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| bitwise and | 3 elements | 256.6 | 98.6 | 2.60× faster |
| bitwise or | 3 elements | 257.0 | 98.7 | 2.60× faster |
| integer absolute | 3 elements, int64 | 230.5 | 88.5 | 2.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,291.5 | 4,334.0 | 2.61× faster |
| bitwise invert | 3 elements | 229.6 | 88.0 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,333.0 | 4,333.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 875.0 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 270.5 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 667.0 | 2.62× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 5,125.0 | 2.63× faster |
| result type | 1,024 elements | 134.3 | 51.1 | 2.63× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 591.7 | 225.0 | 2.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.5 | 792.0 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,625.0 | 4,416.5 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 917.0 | 2.64× faster |
| result type | 3 elements | 134.7 | 51.1 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 916.0 | 2.64× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 291.5 | 2.64× faster |
| Output reuse: mean | 512 × 3, float64 | 5,241.6 | 1,977.1 | 2.65× faster |
| unravel index | 1,024 elements | 1,875.0 | 707.1 | 2.65× faster |
| operator.left shift | 3 elements | 268.1 | 101.1 | 2.65× faster |
| operator.right shift | 3 elements | 267.0 | 100.5 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,083.0 | 3,792.0 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,979.0 | 3,750.0 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,875.0 | 3,333.5 | 2.66× faster |
| arcsin | 1,024 elements | 4,507.3 | 1,692.1 | 2.66× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,708.0 | 4,375.0 | 2.68× faster |
| searchsorted | 1,024 elements | 8,119.0 | 3,033.3 | 2.68× faster |
| diag | 32 elements | 884.4 | 330.2 | 2.68× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 368.7 | 137.5 | 2.68× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.9 | 91.7 | 2.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 792.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,125.0 | 791.5 | 2.68× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,687.5 | 1,000.0 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,958.0 | 3,333.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,458.0 | 5,000.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,083.5 | 4,854.5 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,625.0 | 4,312.5 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,479.5 | 3,145.5 | 2.70× faster |
| Arguments: reshape copy | 8 × 3, float64 | 708.3 | 262.5 | 2.70× faster |
| count nonzero | 1,024 elements | 518.1 | 191.9 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,395.5 | 4,959.0 | 2.70× faster |
| integer power | 1,024 elements, int64 | 1,819.4 | 672.7 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,604.0 | 3,917.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,792.0 | 4,354.5 | 2.71× faster |
| integer pow | 1,024 elements, int64 | 1,817.1 | 671.0 | 2.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 292.0 | 2.71× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 358.3 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 292.0 | 2.71× faster |
| integer not equal | 3 elements, int64 | 257.3 | 94.9 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.5 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,167.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| integer less | 3 elements, int64 | 257.6 | 94.8 | 2.72× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 291.0 | 2.72× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,700.0 | 625.0 | 2.72× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.2 | 2,479.2 | 2.72× faster |
| integer greater equal | 3 elements, int64 | 258.7 | 94.9 | 2.73× faster |
| integer equal | 3 elements, int64 | 257.7 | 94.5 | 2.73× faster |
| integer mod | 1,024 elements, int64 | 1,838.7 | 674.1 | 2.73× faster |
| integer less equal | 3 elements, int64 | 258.0 | 94.5 | 2.73× faster |
| operator.floordiv | 3 elements | 268.4 | 98.2 | 2.73× faster |
| integer operator.power | 1,024 elements, int64 | 1,826.8 | 668.2 | 2.73× faster |
| Array method: sum | 1,024 elements | 571.2 | 208.9 | 2.73× faster |
| negative | 3 elements | 228.9 | 83.7 | 2.73× faster |
| sqrt | 3 elements | 222.2 | 81.2 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,483.3 | 541.6 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,854.5 | 1,042.0 | 2.74× faster |
| integer greater | 3 elements, int64 | 258.4 | 94.3 | 2.74× faster |
| stack | 1,024 elements | 1,546.0 | 564.1 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| integer remainder | 1,024 elements, int64 | 1,839.0 | 670.5 | 2.74× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 145.8 | 2.74× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 145.8 | 2.74× faster |
| flip | 1,024 elements | 267.5 | 97.5 | 2.74× faster |
| power | 3 elements | 273.7 | 99.7 | 2.75× faster |
| flip | 3 elements | 267.9 | 97.5 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,062.5 | 4,750.0 | 2.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| pow | 3 elements | 274.1 | 99.5 | 2.75× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,718.7 | 623.0 | 2.76× faster |
| Output reuse: minimum | 512 × 3, float64 | 979.1 | 354.2 | 2.76× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 917.0 | 2.77× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 270.5 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,667.0 | 3,125.0 | 2.77× faster |
| greater equal | 3 elements | 263.4 | 94.9 | 2.78× faster |
| 2D vector absolute value | pre-existing rows | 233.6 | 84.0 | 2.78× faster |
| less | 3 elements | 263.1 | 94.6 | 2.78× faster |
| equal | 3 elements | 263.5 | 94.6 | 2.79× faster |
| less equal | 3 elements | 263.6 | 94.6 | 2.79× faster |
| greater | 3 elements | 263.6 | 94.5 | 2.79× faster |
| integer operator.remainder | 3 elements, int64 | 265.7 | 95.2 | 2.79× faster |
| not equal | 3 elements | 263.8 | 94.5 | 2.79× faster |
| Output reuse: divide | 8 × 3, float64 | 395.8 | 141.7 | 2.79× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 917.0 | 2.79× faster |
| around.decimals | 3 elements | 1,446.0 | 516.9 | 2.80× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,848.7 | 660.8 | 2.80× faster |
| Arguments: tobytes order | 512 × 3, float64 | 875.0 | 312.5 | 2.80× faster |
| abs | 3 elements | 232.8 | 83.1 | 2.80× faster |
| 3D vector absolute value | pre-existing rows | 235.7 | 84.1 | 2.80× faster |
| absolute | 3 elements | 233.5 | 83.3 | 2.80× faster |
| arange | 3 elements | 258.5 | 92.1 | 2.81× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.0 | 2.81× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,070.8 | 737.5 | 2.81× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,167.0 | 770.5 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,395.5 | 4,750.0 | 2.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| in-place power | 1,024 elements | 708.0 | 250.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 750.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| column stack | 3 elements | 1,096.7 | 386.0 | 2.84× faster |
| Array method: astype | 1,024 elements | 649.2 | 228.3 | 2.84× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,554.2 | 545.8 | 2.85× faster |
| diagonal | 1 × 3 | 404.8 | 142.1 | 2.85× faster |
| diagonal | 32 × 32 | 405.4 | 142.3 | 2.85× faster |
| Arguments: bincount weights | 512 elements | 1,627.1 | 570.9 | 2.85× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 541.0 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 833.0 | 2.85× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.1 | 141.7 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.5 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 291.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 917.0 | 2.86× faster |
| floor divide | 1,024 elements | 5,138.2 | 1,792.4 | 2.87× faster |
| operator.xor | 3 elements | 270.7 | 94.4 | 2.87× faster |
| ix  | 1,024 elements | 1,307.9 | 456.0 | 2.87× faster |
| vstack | 3 elements | 1,169.8 | 407.3 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,166.5 | 4,583.5 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,395.5 | 833.0 | 2.88× faster |
| 3D vector unary plus | pre-existing rows | 243.1 | 84.5 | 2.88× faster |
| integer operator.not equal | 3 elements, int64 | 272.5 | 94.7 | 2.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 995.8 | 345.9 | 2.88× faster |
| integer operator.less | 3 elements, int64 | 272.4 | 94.6 | 2.88× faster |
| bool | scalar 1,024 | 162.7 | 56.5 | 2.88× faster |
| integer operator.greater equal | 3 elements, int64 | 272.6 | 94.6 | 2.88× faster |
| integer operator.equal | 3 elements, int64 | 271.9 | 94.3 | 2.88× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,418.8 | 491.7 | 2.89× faster |
| bool | scalar 3 | 162.5 | 56.3 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,729.5 | 1,292.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,167.0 | 750.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 750.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,125.0 | 4,542.0 | 2.89× faster |
| round.decimals | 3 elements | 1,452.5 | 502.5 | 2.89× faster |
| integer operator.positive | 3 elements, int64 | 240.7 | 83.2 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 792.0 | 2.89× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.1 | 139.5 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,291.5 | 791.0 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.0 | 2.90× faster |
| integer operator.less equal | 3 elements, int64 | 273.3 | 94.3 | 2.90× faster |
| 2D vector unary plus | pre-existing rows | 243.8 | 84.1 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 833.0 | 2.90× faster |
| integer operator.bitwise or | 3 elements, int64 | 274.5 | 94.6 | 2.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 229.5 | 2.90× faster |
| integer operator.negative | 3 elements, int64 | 238.6 | 82.2 | 2.90× faster |
| take | 1,024 elements | 2,904.4 | 1,000.0 | 2.90× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 917.0 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| integer operator.greater | 3 elements, int64 | 273.6 | 94.0 | 2.91× faster |
| integer operator.bitwise and | 3 elements, int64 | 274.3 | 94.2 | 2.91× faster |
| Arguments: index range | 8 × 3, float64 | 1,250.0 | 429.2 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,750.0 | 4,375.0 | 2.91× faster |
| squeeze | 1 × 3 | 193.1 | 66.2 | 2.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,000.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,188.0 | 750.0 | 2.92× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,033.4 | 354.2 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,770.5 | 4,375.0 | 2.92× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 270.5 | 2.93× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,466.7 | 1,183.4 | 2.93× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,112.5 | 2,766.7 | 2.93× faster |
| matmul | 1,024 elements | 653.7 | 222.3 | 2.94× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 242.7 | 82.5 | 2.94× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,804.1 | 612.5 | 2.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,334.0 | 792.0 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,583.5 | 875.0 | 2.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 937.5 | 316.7 | 2.96× faster |
| diff | 1,024 elements | 1,316.0 | 444.4 | 2.96× faster |
| ceil | 3 elements | 230.7 | 77.9 | 2.96× faster |
| floor | 3 elements | 230.7 | 77.8 | 2.97× faster |
| fliplr | 3 elements | 228.1 | 76.9 | 2.97× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 741.7 | 250.0 | 2.97× faster |
| dot | 1,024 elements | 503.8 | 169.8 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,416.5 | 4,521.0 | 2.97× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 222.9 | 2.97× faster |
| random.uniform | 1,024 elements | 5,114.2 | 1,719.8 | 2.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 770.5 | 2.97× faster |
| Array method: prod | 3 elements | 429.8 | 144.2 | 2.98× faster |
| determinant | 32 × 32 | 4,778.4 | 1,601.0 | 2.98× faster |
| integer operator.invert | 3 elements, int64 | 242.7 | 81.2 | 2.99× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| Array method: max | 3 elements | 367.4 | 122.6 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 792.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 250.0 | 3.00× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 958.0 | 3.00× faster |
| linalg.det | 32 × 32 | 4,803.2 | 1,600.4 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.5 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 166.5 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 208.0 | 3.00× faster |
| fliplr | 1,024 elements | 230.0 | 76.5 | 3.01× faster |
| array | 1,024 elements | 20,037.1 | 6,654.7 | 3.01× faster |
| ix  | 3 elements | 1,302.6 | 432.2 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,062.5 | 4,334.0 | 3.01× faster |
| Output reuse: round | 512 × 3, float64 | 804.2 | 266.7 | 3.02× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,645.8 | 545.8 | 3.02× faster |
| diag | 3 elements | 647.1 | 214.2 | 3.02× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,716.7 | 1,558.4 | 3.03× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 933.3 | 308.3 | 3.03× faster |
| integer operator.absolute | 3 elements, int64 | 242.8 | 80.2 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,062.5 | 4,312.5 | 3.03× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 262.5 | 3.03× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,812.5 | 3.03× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,166.0 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,166.0 | 3.04× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 500.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,562.5 | 1,500.0 | 3.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,054.2 | 3,952.1 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 791.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,459.0 | 1,458.5 | 3.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.3 | 133.4 | 3.06× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,660.4 | 541.7 | 3.07× faster |
| Array method: min | 3 elements | 368.3 | 120.0 | 3.07× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| array equiv | 3 elements | 918.5 | 298.5 | 3.08× faster |
| eye | 32 × 32 | 958.1 | 311.0 | 3.08× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 958.5 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,202.1 | 712.5 | 3.09× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| Output reuse: logical not | 512 × 3, float64 | 800.0 | 258.4 | 3.10× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,229.5 | 3.10× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,158.3 | 695.8 | 3.10× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 645.5 | 208.0 | 3.10× faster |
| add | 3 elements | 260.5 | 83.8 | 3.11× faster |
| broadcast arrays | 1,024 elements | 748.5 | 240.6 | 3.11× faster |
| sort | 3 elements, non-monotonic | 517.1 | 165.8 | 3.12× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,004.2 | 320.8 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.5 | 3.15× faster |
| random.rand | 3 elements | 346.9 | 110.0 | 3.15× faster |
| broadcast arrays | 3 elements | 758.3 | 240.2 | 3.16× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,708.5 | 541.0 | 3.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| Arguments: ones like shape | 512 × 3, float64 | 962.5 | 304.2 | 3.16× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,239.5 | 1,970.9 | 3.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| hypot | 1,024 elements | 2,275.6 | 718.4 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| distance | 1,024 elements | 1,304.5 | 411.4 | 3.17× faster |
| positive | 1,024 elements | 628.3 | 198.1 | 3.17× faster |
| inner | 1,024 elements | 610.8 | 192.5 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.5 | 958.5 | 3.17× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,158.3 | 679.2 | 3.18× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.9 | 352.1 | 3.18× faster |
| frombuffer.offset | 1,024 elements | 315.6 | 99.0 | 3.19× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 875.0 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,167.0 | 4,125.0 | 3.19× faster |
| Arguments: unique equal nan | 512 elements | 7,552.1 | 2,362.5 | 3.20× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.5 | 3.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 625.0 | 3.20× faster |
| frombuffer.offset | 3 elements | 316.0 | 98.7 | 3.20× faster |
| logical xor | 1,024 elements | 968.2 | 302.4 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| not equal | 1,024 elements | 667.1 | 208.0 | 3.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,000.0 | 3.21× faster |
| less | 1,024 elements | 667.4 | 207.9 | 3.21× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,291.7 | 1,025.0 | 3.21× faster |
| 3D vector negation | pre-existing rows | 245.4 | 76.4 | 3.21× faster |
| less equal | 1,024 elements | 668.3 | 208.0 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,125.0 | 4,083.0 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 583.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 583.0 | 3.22× faster |
| greater equal | 1,024 elements | 668.7 | 207.9 | 3.22× faster |
| equal | 1,024 elements | 668.9 | 207.9 | 3.22× faster |
| greater | 1,024 elements | 668.8 | 207.8 | 3.22× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,708.5 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,125.0 | 2,833.0 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,833.0 | 3.22× faster |
| subtract | 3 elements | 256.5 | 79.6 | 3.22× faster |
| 2D vector negation | pre-existing rows | 245.4 | 76.1 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 917.0 | 3.23× faster |
| moveaxis | 1 × 3 | 1,544.0 | 478.5 | 3.23× faster |
| Arguments: full like shape | 512 × 3, float64 | 983.4 | 304.2 | 3.23× faster |
| moveaxis | 16 × 64 | 1,551.2 | 479.6 | 3.23× faster |
| flatnonzero | 3 elements | 583.5 | 180.4 | 3.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 270.5 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| multiply | 3 elements | 258.3 | 79.6 | 3.24× faster |
| hstack | 1,024 elements | 1,157.0 | 356.4 | 3.25× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,666.6 | 820.9 | 3.25× faster |
| Arguments: take clip | 8 × 3, float64 | 731.2 | 225.0 | 3.25× faster |
| squared length | 1,024 elements | 520.9 | 160.2 | 3.25× faster |
| Output reuse: clip | 8 × 3, float64 | 1,206.3 | 370.8 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 541.0 | 166.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 854.5 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 917.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 917.0 | 3.27× faster |
| cumprod | 1,024 elements | 4,479.3 | 1,365.4 | 3.28× faster |
| array equiv | 1,024 elements | 1,373.7 | 416.9 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,917.0 | 3,916.5 | 3.30× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 479.5 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,166.5 | 959.0 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 14,076.3 | 4,260.8 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,164.6 | 1,562.5 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,812.5 | 3,875.0 | 3.31× faster |
| operator.matmul | 1,024 elements | 664.6 | 201.0 | 3.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,792.0 | 541.0 | 3.31× faster |
| all | 1,024 elements | 1,441.3 | 434.3 | 3.32× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,187.5 | 959.0 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 625.0 | 187.5 | 3.33× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 375.0 | 3.33× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,916.5 | 2,667.0 | 3.34× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,202.1 | 658.3 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,209.0 | 958.0 | 3.35× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,175.0 | 350.0 | 3.36× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 2,667.0 | 3.36× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,120.9 | 333.3 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 458.0 | 3.37× faster |
| Output reuse: stack | 8 × 3, float64 | 1,504.2 | 445.9 | 3.37× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,667.0 | 3.37× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 2,667.0 | 3.37× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,712.5 | 1,395.8 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.0 | 541.0 | 3.39× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,833.0 | 541.0 | 3.39× faster |
| 3D vector addition | pre-existing rows | 276.6 | 81.6 | 3.39× faster |
| eye | 2 × 2 | 661.0 | 195.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 958.0 | 3.39× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 708.5 | 208.5 | 3.40× faster |
| int64 | scalar 3 | 188.3 | 55.4 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 208.0 | 3.41× faster |
| array equal | 3 elements | 778.5 | 228.1 | 3.41× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 500.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| rollaxis | 16 × 64 | 390.6 | 114.0 | 3.43× faster |
| 2D vector addition | pre-existing rows | 275.7 | 80.4 | 3.43× faster |
| intp | scalar 1,024 | 188.8 | 55.0 | 3.43× faster |
| rollaxis | 1 × 3 | 389.2 | 113.3 | 3.44× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 958.0 | 3.44× faster |
| intp | scalar 3 | 189.0 | 55.0 | 3.44× faster |
| trace | 32 × 32 | 689.2 | 200.4 | 3.44× faster |
| int64 | scalar 1,024 | 189.2 | 55.0 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,745.8 | 2,541.7 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,166.5 | 1,792.0 | 3.44× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,895.5 | 2,875.0 | 3.44× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 750.0 | 3.44× faster |
| vecdot | 1,024 elements | 625.0 | 180.6 | 3.46× faster |
| logical or | 1,024 elements | 1,055.9 | 305.1 | 3.46× faster |
| full | 1,024 elements | 633.7 | 183.1 | 3.46× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,750.0 | 1,083.5 | 3.46× faster |
| Array method: any | 3 elements | 725.6 | 209.6 | 3.46× faster |
| Arguments: index tuple | 8 × 3, float64 | 952.1 | 275.0 | 3.46× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.8 | 287.5 | 3.46× faster |
| Array method: prod | 1,024 elements | 1,749.2 | 505.0 | 3.46× faster |
| in-place power | 3 elements | 291.0 | 84.0 | 3.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,209.0 | 1,792.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,791.0 | 1,667.0 | 3.47× faster |
| diff | 3 elements | 1,120.4 | 322.5 | 3.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.5 | 875.0 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,084.0 | 1,750.0 | 3.48× faster |
| Arguments: take wrap | 8 × 3, float64 | 754.1 | 216.7 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.0 | 917.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 583.5 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,125.0 | 1,750.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 833.0 | 3.50× faster |
| Array protocol: iter | 3 int64 elements | 425.9 | 121.4 | 3.51× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 937.5 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,708.5 | 1,625.0 | 3.51× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,541.5 | 1,291.0 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,729.0 | 1,625.0 | 3.53× faster |
| 3D vector component-wise multiplication | pre-existing rows | 276.0 | 78.2 | 3.53× faster |
| divmod | 3 elements | 608.4 | 172.2 | 3.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 542.0 | 3.54× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 116.6 | 3.54× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 116.6 | 3.54× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 116.6 | 3.54× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,959.0 | 834.0 | 3.55× faster |
| Output reuse: hypot | 8 × 3, float64 | 443.8 | 125.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 833.0 | 3.55× faster |
| 3D vector subtraction | pre-existing rows | 271.7 | 76.5 | 3.55× faster |
| Arguments: astype dtype | 512 × 3, float64 | 889.6 | 250.0 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,083.0 | 1,708.0 | 3.56× faster |
| Output reuse: greater equal | 8 × 3, float64 | 416.6 | 116.6 | 3.57× faster |
| Output reuse: less equal | 8 × 3, float64 | 416.7 | 116.6 | 3.57× faster |
| 2D vector component-wise multiplication | pre-existing rows | 273.9 | 76.6 | 3.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,979.5 | 833.0 | 3.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,604.5 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,750.0 | 1,604.5 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,792.0 | 500.0 | 3.58× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,792.0 | 500.0 | 3.58× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.5 | 1,209.0 | 3.58× faster |
| meshgrid | two 32-element vectors | 6,379.6 | 1,779.8 | 3.58× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.5 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.5 | 3.60× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.5 | 3.60× faster |
| Arguments: index tuple | 512 × 3, float64 | 945.9 | 262.5 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,104.5 | 584.0 | 3.60× faster |
| array equal | 1,024 elements | 1,247.5 | 346.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D vector subtraction | pre-existing rows | 270.8 | 75.1 | 3.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 958.0 | 3.61× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,820.8 | 504.1 | 3.61× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,520.8 | 420.8 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,731.3 | 1,308.3 | 3.62× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,129.2 | 1,970.8 | 3.62× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,131.3 | 1,970.8 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,166.5 | 875.0 | 3.62× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,889.5 | 6,593.8 | 3.62× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,812.5 | 500.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,000.0 | 3.62× faster |
| full like | 1,024 elements | 735.8 | 202.7 | 3.63× faster |
| Arguments: fromiter count | 512 Python integers | 6,102.1 | 1,679.1 | 3.63× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,916.7 | 6,577.1 | 3.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,791.5 | 1,042.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 584.0 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,770.5 | 1,584.0 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,312.5 | 1,458.0 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 417.0 | 3.65× faster |
| where | 1,024 elements | 1,050.5 | 288.0 | 3.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,667.0 | 2,375.0 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,708.5 | 1,562.5 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,708.5 | 1,562.5 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,208.0 | 3.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,479.5 | 1,770.5 | 3.66× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,416.5 | 1,479.5 | 3.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,708.5 | 2,375.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,833.5 | 500.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,770.5 | 3.67× faster |
| Output reuse: amax | 512 × 3, float64 | 6,610.4 | 1,800.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,437.5 | 1,750.0 | 3.68× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 209.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 417.0 | 3.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,375.1 | 6,583.4 | 3.70× faster |
| Output reuse: greater | 8 × 3, float64 | 416.7 | 112.5 | 3.70× faster |
| Output reuse: argmin | 8 × 3, float64 | 633.3 | 170.9 | 3.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,683.3 | 454.2 | 3.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,854.0 | 500.0 | 3.71× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,000.0 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,417.0 | 1,458.0 | 3.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 750.0 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 145.5 | 3.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 917.0 | 3.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 917.0 | 3.73× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,021.0 | 542.0 | 3.73× faster |
| Output reuse: argmax | 8 × 3, float64 | 637.5 | 170.9 | 3.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,439.6 | 6,545.9 | 3.73× faster |
| identity | 32 × 32 | 1,204.4 | 322.3 | 3.74× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 958.0 | 3.74× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 833.0 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 709.0 | 3.76× faster |
| stack | 3 elements | 1,231.1 | 327.3 | 3.76× faster |
| repeat | 1,024 elements | 1,272.5 | 337.7 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,459.0 | 917.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,459.0 | 917.0 | 3.77× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 750.0 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,458.5 | 1,708.5 | 3.78× faster |
| fromiter | 1,024 elements | 11,810.2 | 3,119.2 | 3.79× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 254.2 | 3.79× faster |
| trace | 1 × 3 | 697.9 | 184.2 | 3.79× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 791.0 | 208.5 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,584.0 | 417.0 | 3.80× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 808.3 | 212.5 | 3.80× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.4 | 132.6 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 416.0 | 3.81× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 791.5 | 208.0 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,395.5 | 1,417.0 | 3.81× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,979.0 | 2,875.0 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 458.0 | 3.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,156.3 | 6,577.0 | 3.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.0 | 500.0 | 3.83× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,445.8 | 1,420.8 | 3.83× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,260.4 | 6,579.1 | 3.84× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 816.7 | 212.5 | 3.84× faster |
| take | 3 elements | 592.9 | 154.0 | 3.85× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,167.0 | 562.5 | 3.85× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,477.0 | 1,420.9 | 3.85× faster |
| Output reuse: prod | 512 × 3, float64 | 3,827.1 | 991.7 | 3.86× faster |
| ones | 1,024 elements | 700.4 | 181.4 | 3.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,447.9 | 6,589.6 | 3.86× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 516.8 | 133.7 | 3.87× faster |
| isneginf | 1,024 elements | 1,148.1 | 296.9 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,125.0 | 1,583.0 | 3.87× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 333.0 | 3.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,729.0 | 2,500.0 | 3.89× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,575.0 | 404.2 | 3.90× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,166.0 | 812.5 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 417.0 | 3.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 525.9 | 134.7 | 3.90× faster |
| expand dims | 1,024 elements | 907.7 | 232.1 | 3.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,708.0 | 1,458.0 | 3.91× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,631.2 | 6,545.8 | 3.92× faster |
| expand dims | 3 elements | 908.1 | 231.9 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 500.0 | 3.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 2,500.0 | 3.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,125.0 | 1,562.5 | 3.92× faster |
| 2D vector addition | indexed row, tuple as left operand | 523.8 | 133.6 | 3.92× faster |
| around | 1,024 elements | 777.7 | 197.7 | 3.93× faster |
| ravel multi index | 3 elements | 598.3 | 151.9 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,458.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 792.0 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.0 | 854.5 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 875.0 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| broadcast shapes | 3 elements | 742.7 | 187.3 | 3.97× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.0 | 875.0 | 3.98× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,479.5 | 875.0 | 3.98× faster |
| round | 1,024 elements | 773.6 | 194.4 | 3.98× faster |
| integer true divide | 3 elements, int64 | 533.5 | 133.9 | 3.98× faster |
| broadcast shapes | 1,024 elements | 749.0 | 187.9 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,167.0 | 1,542.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 750.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,166.5 | 1,541.0 | 4.00× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 542.0 | 135.4 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 333.0 | 4.01× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 520.5 | 129.7 | 4.01× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 525.2 | 130.8 | 4.02× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.1 | 131.9 | 4.02× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,650.0 | 410.4 | 4.02× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 453.3 | 112.4 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 549.5 | 136.2 | 4.03× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.2 | 130.0 | 4.04× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,658.3 | 410.4 | 4.04× faster |
| integer divide | 3 elements, int64 | 542.2 | 134.1 | 4.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.0 | 834.0 | 4.05× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,541.5 | 875.0 | 4.05× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 768.8 | 189.6 | 4.05× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,542.0 | 625.0 | 4.07× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,542.0 | 625.0 | 4.07× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.6 | 237.5 | 4.07× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.3 | 134.7 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,209.0 | 542.0 | 4.08× faster |
| Arguments: searchsorted right | 8 elements | 645.8 | 158.3 | 4.08× faster |
| in-place mod | 1,024 elements | 2,042.0 | 500.0 | 4.08× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 514.9 | 125.9 | 4.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 458.0 | 4.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,562.5 | 625.0 | 4.10× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,145.8 | 279.2 | 4.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.5 | 2,000.0 | 4.10× faster |
| Output reuse: equal | 512 × 3, float64 | 962.5 | 233.4 | 4.12× faster |
| Output reuse: less | 512 × 3, float64 | 962.5 | 233.4 | 4.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,333.5 | 1,292.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 233.4 | 4.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,625.0 | 875.0 | 4.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,542.0 | 854.5 | 4.15× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,241.7 | 781.3 | 4.15× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.4 | 508.3 | 4.15× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.8 | 233.4 | 4.16× faster |
| ptp | 1,024 elements | 1,493.8 | 359.0 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.5 | 250.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,084.0 | 500.0 | 4.17× faster |
| argmax | 1,024 elements | 1,298.3 | 310.6 | 4.18× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: right shift | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.9 | 112.5 | 4.19× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,058.3 | 491.7 | 4.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,666.5 | 875.0 | 4.19× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 545.3 | 129.9 | 4.20× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 550.1 | 130.9 | 4.20× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,000.0 | 4.21× faster |
| Array method: sum | 3 elements | 371.9 | 88.3 | 4.21× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,729.5 | 2,541.0 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,291.5 | 1,250.0 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,867.1 | 4,690.6 | 4.24× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 708.0 | 167.0 | 4.24× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,375.0 | 795.8 | 4.24× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,379.1 | 325.0 | 4.24× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.6 | 126.6 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| interp.unordered | 3 elements | 496.0 | 116.5 | 4.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,208.5 | 1,458.0 | 4.26× faster |
| 3D vector addition | indexed row, tuple as right operand | 550.4 | 129.2 | 4.26× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,154.2 | 270.9 | 4.26× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,137.5 | 266.7 | 4.27× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,235.4 | 758.4 | 4.27× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 625.0 | 4.27× faster |
| cumsum | 1,024 elements | 4,462.3 | 1,045.2 | 4.27× faster |
| identity | 2 × 2 | 888.5 | 207.9 | 4.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 583.5 | 4.28× faster |
| Array method: mean | 1,024 elements | 1,376.7 | 319.2 | 4.31× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,438.0 | 333.0 | 4.32× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,541.5 | 2,208.0 | 4.32× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,054.1 | 475.0 | 4.32× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.5 | 625.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 125.0 | 4.34× faster |
| in-place left shift | 3 elements | 542.0 | 125.0 | 4.34× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.9 | 108.4 | 4.34× faster |
| Array protocol: iter | 1,024 int64 elements | 20,104.2 | 4,627.0 | 4.34× faster |
| interp | 3 elements | 495.4 | 114.0 | 4.35× faster |
| Arguments: full like shape | 8 × 3, float64 | 825.0 | 189.5 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,541.0 | 583.5 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,541.5 | 583.5 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,541.5 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,542.0 | 583.0 | 4.36× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 137.5 | 4.36× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 11,000.5 | 2,520.5 | 4.36× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 729.5 | 167.0 | 4.37× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,156.3 | 950.0 | 4.38× faster |
| integer operator.true divide | 3 elements, int64 | 550.2 | 125.7 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 542.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 542.0 | 4.38× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,020.5 | 917.0 | 4.38× faster |
| bincount | 1,024 elements | 1,549.2 | 353.3 | 4.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,562.5 | 584.0 | 4.39× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,750.0 | 625.0 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.0 | 208.0 | 4.40× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 917.0 | 4.41× faster |
| Arguments: ones like shape | 8 × 3, float64 | 808.3 | 183.4 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| array split | 1,024 elements | 3,498.8 | 793.1 | 4.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 500.0 | 4.42× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,209.0 | 500.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,145.5 | 709.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 291.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,937.5 | 1,106.2 | 4.46× faster |
| meshgrid | two 3-element vectors | 5,840.2 | 1,306.5 | 4.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,166.0 | 708.0 | 4.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 520.5 | 4.48× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,312.5 | 292.0 | 4.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 500.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,187.5 | 708.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.5 | 770.5 | 4.52× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 312.5 | 4.53× faster |
| split | 1,024 elements | 3,849.8 | 847.9 | 4.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,229.5 | 708.0 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.5 | 292.0 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,854.5 | 625.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 292.0 | 4.57× faster |
| 2D vector subtraction | existing row, tuple as left operand | 449.5 | 98.3 | 4.57× faster |
| broadcast to | 3 elements | 1,388.7 | 302.7 | 4.59× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,583.0 | 562.5 | 4.59× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,437.5 | 312.5 | 4.60× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,437.5 | 312.5 | 4.60× faster |
| 2D vector addition | existing row, tuple as left operand | 451.0 | 98.0 | 4.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,129.1 | 462.5 | 4.60× faster |
| prod | 1,024 elements | 2,156.7 | 467.9 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,500.0 | 542.0 | 4.61× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 450.9 | 97.7 | 4.62× faster |
| indices | 32 × 32 | 2,046.9 | 442.9 | 4.62× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 454.1 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.5 | 333.0 | 4.63× faster |
| 2D vector addition | existing row, tuple as right operand | 450.0 | 97.2 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| broadcast to | 1,024 elements | 1,402.1 | 302.7 | 4.63× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,791.6 | 1,460.4 | 4.65× faster |
| array split | 3 elements | 3,065.2 | 657.3 | 4.66× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 500.0 | 4.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.5 | 875.0 | 4.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.5 | 875.0 | 4.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 312.5 | 4.67× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 437.2 | 93.6 | 4.67× faster |
| full | 3 elements | 469.2 | 100.4 | 4.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.0 | 96.2 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,541.5 | 542.0 | 4.69× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,564.6 | 333.3 | 4.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 770.5 | 4.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D vector subtraction | existing row, tuple as right operand | 446.1 | 94.6 | 4.72× faster |
| split | 3 elements | 3,360.6 | 712.5 | 4.72× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 291.5 | 4.72× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,575.0 | 545.8 | 4.72× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 459.0 | 4.72× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,337.5 | 283.3 | 4.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,333.5 | 917.0 | 4.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 625.0 | 4.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,959.0 | 625.0 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,250.0 | 475.0 | 4.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,146.0 | 875.0 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 167.0 | 4.74× faster |
| ones like | 1,024 elements | 855.0 | 180.2 | 4.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,375.0 | 500.0 | 4.75× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.0 | 270.5 | 4.77× faster |
| zeros like | 1,024 elements | 802.0 | 168.0 | 4.77× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,704.2 | 6,849.9 | 4.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 270.5 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,395.5 | 292.0 | 4.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 583.0 | 4.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,395.5 | 917.0 | 4.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,395.5 | 291.0 | 4.80× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 441.5 | 92.0 | 4.80× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,708.0 | 562.5 | 4.81× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,708.5 | 562.5 | 4.82× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,417.0 | 917.0 | 4.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,813.0 | 583.5 | 4.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,646.0 | 2,208.0 | 4.82× faster |
| matmul | 3 elements | 516.9 | 107.2 | 4.82× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 604.5 | 4.83× faster |
| where | 3 elements | 519.6 | 107.6 | 4.83× faster |
| 3D vector subtraction | existing row, tuple as left operand | 472.6 | 97.8 | 4.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,916.5 | 395.5 | 4.85× faster |
| full like | 3 elements | 576.7 | 119.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,870.9 | 1,004.2 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,416.5 | 292.0 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 833.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.5 | 291.0 | 4.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 3D vector addition | existing row, tuple as right operand | 473.5 | 96.7 | 4.90× faster |
| nonzero | 1,024 elements | 2,385.4 | 486.5 | 4.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.1 | 97.3 | 4.90× faster |
| flatnonzero | 1,024 elements | 2,634.0 | 535.4 | 4.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,667.0 | 542.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| zeros like: dtype=float | 512 elements | 820.8 | 166.7 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.0 | 541.0 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.5 | 541.0 | 4.93× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.5 | 270.5 | 4.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 473.8 | 96.1 | 4.93× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 464.1 | 94.1 | 4.93× faster |
| 3D vector addition | existing row, tuple as left operand | 475.2 | 96.0 | 4.95× faster |
| sum | 1,024 elements | 1,044.1 | 210.9 | 4.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,541.0 | 917.0 | 4.95× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,808.4 | 566.6 | 4.96× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,881.3 | 581.3 | 4.96× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,270.5 | 458.0 | 4.96× faster |
| zeros like: dtype=int | 512 elements | 827.1 | 166.7 | 4.96× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,875.0 | 579.2 | 4.96× faster |
| 3D vector subtraction | existing row, tuple as right operand | 470.5 | 94.7 | 4.97× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,354.5 | 875.0 | 4.98× faster |
| std | 1,024 elements | 5,399.6 | 1,084.4 | 4.98× faster |
| remainder | 1,024 elements | 5,189.9 | 1,040.4 | 4.99× faster |
| vecdot | 3 elements | 466.5 | 93.5 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 542.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,459.0 | 291.5 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.6 | 92.9 | 5.02× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 154.2 | 5.03× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,712.5 | 5,910.4 | 5.03× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,635.4 | 325.0 | 5.03× faster |
| mod | 1,024 elements | 5,236.1 | 1,040.4 | 5.03× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,783.3 | 354.1 | 5.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,937.5 | 583.0 | 5.04× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,437.5 | 875.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.5 | 750.0 | 5.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,813.0 | 750.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,458.0 | 875.0 | 5.09× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,979.5 | 1,958.0 | 5.10× faster |
| repeat | 3 elements | 568.8 | 111.5 | 5.10× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,254.1 | 441.6 | 5.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.0 | 375.0 | 5.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 583.0 | 5.11× faster |
| Output reuse: round | 8 × 3, float64 | 618.7 | 120.9 | 5.12× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,354.5 | 458.0 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 875.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 250.0 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,291.5 | 250.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,292.0 | 250.0 | 5.17× faster |
| amax | 1,024 elements | 909.1 | 175.9 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 459.0 | 5.17× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,289.6 | 5,841.7 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,541.5 | 875.0 | 5.19× faster |
| amin | 1,024 elements | 910.9 | 175.4 | 5.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,166.0 | 417.0 | 5.19× faster |
| Arguments: take clip | 512 × 3, float64 | 4,458.3 | 858.3 | 5.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,437.5 | 1,041.0 | 5.22× faster |
| integer operator.matmul | 3 elements, int64 | 496.9 | 95.0 | 5.23× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 270.5 | 5.23× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| 2D vector cross product | pre-existing rows | 299.8 | 57.1 | 5.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 833.0 | 5.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.5 | 562.5 | 5.26× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,104.0 | 1,917.0 | 5.27× faster |
| clip | 1,024 elements | 1,877.9 | 356.1 | 5.27× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 584.0 | 5.28× faster |
| Output reuse: stack | 512 × 3, float64 | 6,116.7 | 1,158.4 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 541.5 | 5.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 541.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,437.5 | 458.0 | 5.32× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,333.0 | 250.0 | 5.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| Array method: any | 1,024 elements | 1,123.1 | 210.2 | 5.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 584.0 | 5.35× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,604.5 | 1,792.0 | 5.36× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,562.5 | 291.5 | 5.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.0 | 542.0 | 5.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,916.0 | 542.0 | 5.38× faster |
| Array method: all | 3 elements | 642.0 | 119.3 | 5.38× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,504.2 | 279.2 | 5.39× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,487.5 | 275.0 | 5.41× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,418.7 | 445.8 | 5.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,729.5 | 500.0 | 5.46× faster |
| zeros like: dtype=int | 8 elements | 708.3 | 129.2 | 5.48× faster |
| zeros like: dtype=float | 8 elements | 708.3 | 129.2 | 5.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,792.0 | 5.49× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 167.0 | 5.49× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,292.0 | 417.0 | 5.50× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,500.0 | 272.9 | 5.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,354.5 | 792.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 625.0 | 5.50× faster |
| zeros like: dtype=bool | 512 elements | 758.4 | 137.5 | 5.52× faster |
| random.randint | 1,024 elements | 8,463.3 | 1,532.3 | 5.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 542.0 | 5.54× faster |
| zeros like: dtype=bool | 8 elements | 716.7 | 129.2 | 5.55× faster |
| interp.unordered | 1,024 elements | 52,142.3 | 9,390.6 | 5.55× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 250.0 | 5.58× faster |
| linspace: dtype=float64 | 512 samples | 3,004.2 | 537.5 | 5.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,958.0 | 708.0 | 5.59× faster |
| radians | 1,024 elements | 1,268.0 | 226.5 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,354.5 | 417.0 | 5.65× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 250.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,417.0 | 250.0 | 5.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,379.1 | 770.9 | 5.68× faster |
| fabs | 1,024 elements | 1,285.4 | 226.0 | 5.69× faster |
| rad2deg | 1,024 elements | 1,268.3 | 222.8 | 5.69× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,729.2 | 654.2 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 416.0 | 5.71× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,795.8 | 489.6 | 5.71× faster |
| deg2rad | 1,024 elements | 1,270.9 | 222.5 | 5.71× faster |
| tile | 1,024 elements | 1,859.4 | 324.0 | 5.74× faster |
| ravel multi index | 1,024 elements | 3,734.4 | 649.6 | 5.75× faster |
| degrees | 1,024 elements | 1,271.4 | 221.1 | 5.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.5 | 1,834.0 | 5.77× faster |
| Output reuse: amin | 512 × 3, float64 | 6,637.5 | 1,150.0 | 5.77× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,125.0 | 541.0 | 5.78× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,008.3 | 1,212.5 | 5.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,166.5 | 542.0 | 5.84× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,437.5 | 417.0 | 5.85× faster |
| argwhere | 1,024 elements | 3,734.9 | 638.6 | 5.85× faster |
| argmax | 3 elements | 610.0 | 104.0 | 5.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,916.0 | 667.0 | 5.87× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 500.0 | 5.88× faster |
| Output reuse: sum | 8 × 3, float64 | 1,175.0 | 200.0 | 5.88× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,375.0 | 404.2 | 5.88× faster |
| argmin | 3 elements | 611.2 | 104.0 | 5.88× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,210.4 | 375.0 | 5.89× faster |
| Array method: mean | 3 elements | 1,177.9 | 199.8 | 5.90× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,459.0 | 417.0 | 5.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.5 | 542.0 | 5.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,209.0 | 541.0 | 5.93× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.5 | 583.0 | 5.93× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place mod | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| searchsorted | 3 elements | 572.3 | 96.0 | 5.96× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.6 | 295.8 | 5.97× faster |
| in-place bitwise and | 3 elements | 500.0 | 83.5 | 5.99× faster |
| in-place bitwise or | 3 elements | 500.0 | 83.5 | 5.99× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,183.3 | 362.5 | 6.02× faster |
| operator.matmul | 3 elements | 510.6 | 84.6 | 6.04× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,020.5 | 500.0 | 6.04× faster |
| unique: return index | 512 elements | 13,656.3 | 2,260.4 | 6.04× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,537.5 | 416.7 | 6.09× faster |
| inner | 3 elements | 467.5 | 76.7 | 6.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,104.5 | 1,000.0 | 6.10× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 943.7 | 154.2 | 6.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,125.0 | 1,000.0 | 6.13× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 287.5 | 6.13× faster |
| around | 3 elements | 604.6 | 97.9 | 6.18× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,241.7 | 200.0 | 6.21× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,292.0 | 208.0 | 6.21× faster |
| hstack | 3 elements | 828.9 | 133.1 | 6.23× faster |
| argsort | 3 elements, non-monotonic | 715.2 | 114.4 | 6.25× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,095.9 | 175.0 | 6.26× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,343.7 | 533.3 | 6.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 458.0 | 6.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 417.0 | 6.29× faster |
| Output reuse: prod | 8 × 3, float64 | 1,141.7 | 181.2 | 6.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,417.0 | 542.0 | 6.30× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,167.0 | 500.0 | 6.33× faster |
| Output reuse: amax | 8 × 3, float64 | 1,216.6 | 191.6 | 6.35× faster |
| Output reuse: take | 8 × 3, float64 | 1,014.6 | 158.3 | 6.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 416.0 | 6.41× faster |
| mean | 1,024 elements | 1,568.3 | 244.0 | 6.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,687.5 | 417.0 | 6.44× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.3 | 1,345.9 | 6.45× faster |
| linspace: dtype=int64 | 512 samples | 3,779.2 | 585.4 | 6.46× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 458.0 | 6.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 500.0 | 6.50× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,654.2 | 254.2 | 6.51× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.5 | 416.0 | 6.51× faster |
| 3D vector dot product | pre-existing rows | 362.2 | 55.2 | 6.56× faster |
| diagflat | 32 elements | 2,440.6 | 371.2 | 6.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,208.0 | 792.0 | 6.58× faster |
| dot | 3 elements | 363.0 | 55.2 | 6.58× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,604.5 | 395.5 | 6.59× faster |
| unique: return index | 8 elements | 2,608.3 | 395.8 | 6.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,598.0 | 845.9 | 6.62× faster |
| 2D vector dot product | pre-existing rows | 362.3 | 54.5 | 6.65× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 783.3 | 6.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,916.5 | 437.5 | 6.67× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,843.8 | 1,175.0 | 6.68× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,395.5 | 209.0 | 6.68× faster |
| Output reuse: all | 8 × 3, float64 | 1,141.7 | 170.8 | 6.68× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,396.0 | 208.5 | 6.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 1,958.0 | 292.0 | 6.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,395.5 | 208.0 | 6.71× faster |
| ones | 3 elements | 539.0 | 80.2 | 6.72× faster |
| Output reuse: logical xor | 8 × 3, float64 | 925.0 | 137.5 | 6.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.0 | 291.0 | 6.73× faster |
| Output reuse: amin | 8 × 3, float64 | 1,208.4 | 179.2 | 6.74× faster |
| Output reuse: logical and | 8 × 3, float64 | 931.2 | 137.5 | 6.77× faster |
| Output reuse: all | 512 × 3, float64 | 4,475.0 | 658.4 | 6.80× faster |
| Output reuse: any | 8 × 3, float64 | 1,147.9 | 168.7 | 6.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 208.0 | 6.81× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,709.0 | 250.0 | 6.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,437.5 | 792.0 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 291.0 | 6.87× faster |
| round | 3 elements | 586.7 | 84.7 | 6.93× faster |
| Arguments: unique options | 512 elements | 20,389.6 | 2,941.7 | 6.93× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,604.2 | 1,816.7 | 6.94× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.6 | 254.2 | 6.95× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,895.5 | 416.0 | 6.96× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 208.5 | 7.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 667.0 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,208.5 | 458.5 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,502.1 | 356.3 | 7.02× faster |
| ones like | 3 elements | 690.6 | 98.3 | 7.03× faster |
| linspace: dtype=bool | 512 samples | 3,383.3 | 479.2 | 7.06× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,391.7 | 1,754.2 | 7.06× faster |
| Output reuse: logical or | 8 × 3, float64 | 929.2 | 131.3 | 7.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 209.0 | 7.08× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,381.3 | 1,747.9 | 7.08× faster |
| squared length | 3 elements | 379.7 | 53.6 | 7.08× faster |
| 3D vector squared length | pre-existing rows | 380.8 | 53.6 | 7.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 375.0 | 7.11× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,166.7 | 304.2 | 7.12× faster |
| isclose | 1,024 elements | 9,687.9 | 1,360.0 | 7.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,646.0 | 792.0 | 7.13× faster |
| 2D vector squared length | pre-existing rows | 379.5 | 53.0 | 7.16× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 500.0 | 7.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,083.0 | 709.0 | 7.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,084.0 | 709.0 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| argmin | 1,024 elements | 1,300.8 | 181.0 | 7.19× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,445.8 | 337.5 | 7.25× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,875.0 | 1,625.0 | 7.31× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,012.5 | 6,783.4 | 7.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,229.5 | 437.5 | 7.38× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,831.2 | 383.3 | 7.39× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,083.0 | 417.0 | 7.39× faster |
| linspace: dtype=float64 | 8 samples | 2,566.7 | 345.8 | 7.42× faster |
| linspace: dtype=int64 | 8 samples | 2,970.8 | 400.0 | 7.43× faster |
| allclose | 1,024 elements | 10,583.1 | 1,423.5 | 7.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,417.0 | 458.0 | 7.46× faster |
| ptp | 3 elements | 1,307.7 | 174.8 | 7.48× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,708.5 | 625.0 | 7.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,458.5 | 458.0 | 7.55× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,834.0 | 375.0 | 7.56× faster |
| outer | 3 elements | 1,085.2 | 143.1 | 7.58× faster |
| vector norm: ord=1, axis=0 | 8 elements | 950.0 | 125.0 | 7.60× faster |
| isposinf | 1,024 elements | 1,474.6 | 193.5 | 7.62× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,498.0 | 195.9 | 7.65× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,542.0 | 458.5 | 7.73× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,541.5 | 458.0 | 7.73× faster |
| cumsum | 3 elements | 854.0 | 110.4 | 7.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,154.2 | 149.1 | 7.74× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,877.1 | 2,683.3 | 7.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 416.0 | 7.81× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,566.6 | 200.0 | 7.83× faster |
| nansum | 1,024 elements, finite/NaN | 4,188.5 | 533.3 | 7.85× faster |
| Arguments: interp period | 8 elements | 5,527.1 | 700.0 | 7.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,625.0 | 458.0 | 7.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,312.5 | 416.0 | 7.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| isneginf | 3 elements | 772.1 | 96.5 | 8.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,667.0 | 208.0 | 8.01× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,688.0 | 708.0 | 8.03× faster |
| outer | 1,024 elements | 8,622.7 | 1,068.5 | 8.07× faster |
| squared distance | 3 elements | 620.8 | 76.9 | 8.07× faster |
| Arguments: index memoryview | 8 × 3, float64 | 979.1 | 120.8 | 8.11× faster |
| 3D vector squared distance | pre-existing rows | 624.6 | 77.0 | 8.11× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,623.0 | 200.0 | 8.12× faster |
| Output reuse: isneginf | 8 × 3, float64 | 812.5 | 100.0 | 8.12× faster |
| random.uniform | 3 elements | 1,070.8 | 131.3 | 8.16× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,122.9 | 137.5 | 8.17× faster |
| prod | 3 elements | 841.3 | 102.7 | 8.19× faster |
| linspace: retstep=True | 512 samples | 2,841.7 | 345.9 | 8.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,083.5 | 375.0 | 8.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,084.0 | 375.0 | 8.22× faster |
| zeros like | 3 elements | 634.3 | 77.1 | 8.23× faster |
| linspace: endpoint=False | 512 samples | 2,647.9 | 320.8 | 8.25× faster |
| diagflat | 3 elements | 2,166.2 | 262.1 | 8.26× faster |
| linspace: dtype=bool | 8 samples | 2,733.3 | 329.2 | 8.30× faster |
| cross | 1,024 × 3 | 14,925.0 | 1,795.4 | 8.31× faster |
| 2D vector squared distance | pre-existing rows | 621.1 | 74.5 | 8.34× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,216.7 | 145.8 | 8.34× faster |
| Output reuse: any | 512 × 3, float64 | 4,158.3 | 498.0 | 8.35× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,635.4 | 195.8 | 8.35× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 209.0 | 8.37× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,435.4 | 645.9 | 8.42× faster |
| indices | 2 × 2 | 1,490.6 | 176.0 | 8.47× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,791.5 | 1,375.0 | 8.58× faster |
| linspace: retstep=True | 8 samples | 2,404.1 | 279.2 | 8.61× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| cumprod | 3 elements | 808.0 | 93.4 | 8.65× faster |
| any | 3 elements | 1,093.1 | 126.0 | 8.68× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,095.8 | 125.0 | 8.77× faster |
| Output reuse: take | 512 × 3, float64 | 3,912.5 | 441.7 | 8.86× faster |
| linspace: endpoint=False | 8 samples | 2,214.6 | 250.0 | 8.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 250.0 | 9.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 458.0 | 9.01× faster |
| interp.periodic | 3 elements | 5,175.0 | 574.0 | 9.02× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 458.0 | 9.10× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,179.1 | 2,210.4 | 9.13× faster |
| 3D vector distance | pre-existing rows | 950.8 | 103.3 | 9.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,312.5 | 250.0 | 9.25× faster |
| distance | 3 elements | 955.3 | 103.2 | 9.26× faster |
| amax | 3 elements | 817.2 | 87.7 | 9.32× faster |
| sum | 3 elements | 844.8 | 90.2 | 9.37× faster |
| linspace | 1,024 elements | 2,956.5 | 314.0 | 9.42× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,341.7 | 354.1 | 9.44× faster |
| 2D vector distance | pre-existing rows | 947.7 | 100.4 | 9.44× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,189.6 | 125.0 | 9.52× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,166.7 | 225.0 | 9.63× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,150.0 | 223.0 | 9.64× faster |
| amin | 3 elements | 823.8 | 85.1 | 9.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,062.5 | 625.0 | 9.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,083.0 | 625.0 | 9.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,104.0 | 625.0 | 9.77× faster |
| clip | 3 elements | 1,148.5 | 117.0 | 9.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,166.0 | 625.0 | 9.87× faster |
| roll | 1,024 elements | 3,457.5 | 350.4 | 9.87× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,041.6 | 104.1 | 10.01× faster |
| Output reuse: mean | 8 × 3, float64 | 2,070.8 | 202.1 | 10.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,417.0 | 625.0 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,458.0 | 625.0 | 10.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 625.0 | 10.40× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 625.0 | 10.40× faster |
| isposinf | 3 elements | 1,010.4 | 96.9 | 10.43× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,820.8 | 170.9 | 10.65× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,689.6 | 158.4 | 10.67× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,270.8 | 670.8 | 10.84× faster |
| linalg.norm | 3 elements | 671.3 | 61.7 | 10.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 209.0 | 10.97× faster |
| 3D vector length (norm) | pre-existing rows | 678.5 | 61.7 | 11.00× faster |
| mean | 3 elements | 1,357.3 | 122.9 | 11.04× faster |
| 2D vector length (norm) | pre-existing rows | 676.6 | 60.7 | 11.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 208.5 | 11.39× faster |
| nansum | 3 elements, finite/NaN | 2,122.5 | 184.2 | 11.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,791.5 | 500.0 | 11.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 208.0 | 11.62× faster |
| any | 1,024 elements | 1,468.8 | 126.3 | 11.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,854.0 | 500.0 | 11.71× faster |
| random.randint | 3 elements | 2,198.1 | 187.3 | 11.74× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,881.2 | 1,262.5 | 11.79× faster |
| interp | 1,024 elements | 4,847.1 | 408.7 | 11.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,833.0 | 479.5 | 12.16× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,479.2 | 120.8 | 12.25× faster |
| Output reuse: var | 8 × 3, float64 | 5,087.4 | 414.5 | 12.27× faster |
| all | 3 elements | 1,038.5 | 84.5 | 12.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,166.0 | 500.0 | 12.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,750.0 | 459.0 | 12.53× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,516.7 | 200.0 | 12.58× faster |
| determinant | 3 × 3 | 1,424.8 | 111.7 | 12.76× faster |
| unique: return counts | 8 elements | 4,420.8 | 345.8 | 12.78× faster |
| linalg.det | 3 × 3 | 1,437.6 | 111.7 | 12.87× faster |
| roll | 3 elements | 3,245.4 | 252.1 | 12.87× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,712.5 | 2,325.0 | 13.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,125.0 | 459.0 | 13.34× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,125.0 | 458.0 | 13.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,125.0 | 458.0 | 13.37× faster |
| Output reuse: std | 8 × 3, float64 | 5,370.8 | 400.0 | 13.43× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,633.3 | 564.5 | 13.52× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,254.1 | 2,304.2 | 13.56× faster |
| argwhere | 3 elements | 1,248.0 | 91.3 | 13.67× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,854.2 | 133.3 | 13.91× faster |
| normalize | 3 elements | 1,070.8 | 76.4 | 14.02× faster |
| linspace | 3 elements | 2,254.2 | 160.8 | 14.02× faster |
| tile | 3 elements | 1,608.7 | 114.4 | 14.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,292.0 | 375.0 | 14.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,292.0 | 375.0 | 14.11× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 208.0 | 14.22× faster |
| Arguments: unique equal nan | 8 elements | 4,387.5 | 308.3 | 14.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,354.5 | 375.0 | 14.28× faster |
| 3D vector normalization | pre-existing rows | 1,110.4 | 77.1 | 14.40× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,708.3 | 2,329.2 | 14.47× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,375.0 | 1,879.1 | 14.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 208.0 | 14.62× faster |
| 2D vector normalization | pre-existing rows | 1,110.3 | 75.7 | 14.67× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,708.3 | 1,879.2 | 14.74× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,958.0 | 333.0 | 14.89× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,691.7 | 1,858.3 | 14.90× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,979.5 | 333.0 | 14.95× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,760.4 | 450.0 | 15.02× faster |
| Arguments: unique options | 8 elements | 7,677.1 | 508.3 | 15.10× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,667.0 | 375.0 | 15.11× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,225.0 | 341.7 | 15.29× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,512.5 | 1,850.0 | 15.41× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,741.7 | 812.5 | 15.68× faster |
| Arguments: var correction | 8 × 3, float64 | 5,150.0 | 327.0 | 15.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,329.2 | 145.9 | 15.96× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,902.1 | 1,610.4 | 16.08× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,981.2 | 433.4 | 16.11× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,416.5 | 334.0 | 16.22× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,120.8 | 1,604.2 | 16.28× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,315.8 | 1,665.4 | 16.40× faster |
| nanmin | 3 elements, finite/NaN | 1,522.5 | 91.5 | 16.64× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,089.6 | 304.1 | 16.74× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,583.5 | 333.0 | 16.77× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,495.8 | 1,579.2 | 16.78× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,672.9 | 1,587.5 | 16.80× faster |
| nanmax | 3 elements, finite/NaN | 1,523.1 | 90.6 | 16.81× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,708.0 | 334.0 | 17.09× faster |
| random.seed | seed value | 1,512.9 | 87.9 | 17.21× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,545.9 | 320.9 | 17.28× faster |
| Arguments: std correction | 8 × 3, float64 | 5,456.3 | 304.2 | 17.94× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,406.3 | 300.0 | 18.02× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,270.8 | 708.3 | 18.74× faster |
| Array protocol: contains | 3 int64 elements | 961.0 | 50.5 | 19.03× faster |
| unique | 3 elements | 3,708.0 | 184.6 | 20.09× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,720.8 | 2,304.1 | 22.45× faster |
| unique | 1,024 elements | 13,546.7 | 526.9 | 25.71× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,887.5 | 600.0 | 26.48× faster |
| std | 3 elements | 4,655.4 | 172.5 | 26.99× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,146.5 | 1,295.6 | 28.67× faster |
| unique: axis=0, return index | 8 × 2 | 12,918.7 | 437.5 | 29.53× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,964.5 | 608.3 | 29.53× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,185.4 | 5,579.2 | 30.86× faster |
| unique: axis=0, return counts | 512 × 2 | 125,679.2 | 3,927.1 | 32.00× faster |
| unique: axis=0, return counts | 8 × 2 | 14,693.8 | 441.6 | 33.27× faster |
| isclose | 3 elements | 7,366.2 | 212.9 | 34.60× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,818.8 | 3,970.8 | 35.72× faster |
| unique: axis=0, return index | 512 × 2 | 134,293.8 | 3,406.3 | 39.43× faster |
| allclose | 3 elements | 8,345.0 | 122.3 | 68.23× faster |
| 3D vector cross product | pre-existing rows | 9,522.0 | 82.0 | 116.12× faster |
| cross | 3 elements | 9,567.7 | 80.9 | 118.27× faster |
| Array protocol: repr | 3 int64 elements | 10,030.2 | 81.5 | 123.07× faster |
| coplanar | 4 points | 11,699.4 | 49.2 | 237.79× faster |
| coplanar | 1,024 points | 694,289.0 | 1,082.5 | 641.38× faster |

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
