# nvarray full benchmark (arm64, darwin)

**2026-12-16 03:38 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **3.11× faster** · Average nvarray vs NumPy: **4.77× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,752.1 | 2,834.8 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 295.9 | 304.2 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.3 | 59.4 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.7 | 59.4 | 1.01× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 9,829.2 | 9,929.2 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Array method: tobytes | 1,024 elements | 208.2 | 208.1 | 1.00× faster |
| Output reuse: power | 512 × 3, float64 | 11,872.9 | 11,837.5 | 1.00× faster |
| asarray | 3 elements | 59.0 | 58.8 | 1.00× faster |
| Output reuse: exp | 512 × 3, float64 | 3,966.6 | 3,950.0 | 1.00× faster |
| asarray | 1,024 elements | 58.8 | 58.3 | 1.01× faster |
| Array method: reshape | 1,024 elements | 144.3 | 136.1 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 212.5 | 193.4 | 1.10× faster |
| Array method: tobytes | 3 elements | 82.0 | 74.6 | 1.10× faster |
| Array method: tolist | 3 elements | 109.4 | 99.2 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 6,875.0 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,931.7 | 10,737.9 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,417.0 | 6,667.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,479.0 | 46,577.7 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 65,933.1 | 58,242.7 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,721.2 | 51,450.8 | 1.14× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,500.0 | 6,541.5 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 916.0 | 791.5 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,249.9 | 1,076.6 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,777.7 | 38,359.8 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,625.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 150.4 | 128.5 | 1.17× faster |
| Array method: transpose | 3 elements | 148.1 | 125.8 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,084.0 | 18,625.0 | 1.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,292.0 | 18,792.0 | 1.19× faster |
| Arguments: asarray copy | 8 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| Arguments: asarray copy | 512 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 400.0 | 333.4 | 1.20× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,270.8 | 5,137.5 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,666.7 | 8,731.3 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 375.0 | 1.22× faster |
| Array method: ravel | 3 elements | 95.4 | 77.2 | 1.24× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 167.5 | 135.0 | 1.24× faster |
| arcsinh | 1,024 elements | 7,266.5 | 5,854.6 | 1.24× faster |
| Array method: reshape | 3 elements | 141.7 | 112.8 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,745.8 | 5,362.5 | 1.26× faster |
| Array method: ravel | 1,024 elements | 97.2 | 75.7 | 1.28× faster |
| Arguments: astype copy | 8 × 3, float64 | 112.5 | 87.5 | 1.29× faster |
| Arguments: astype copy | 512 × 3, float64 | 112.5 | 87.5 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.6 | 104.4 | 1.29× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,584.0 | 7,417.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 741.7 | 566.6 | 1.31× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 541.0 | 1.31× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Output reuse: cos | 512 × 3, float64 | 3,695.9 | 2,720.9 | 1.36× faster |
| zeros | 1,024 elements | 235.7 | 172.9 | 1.36× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 6,875.0 | 1.36× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,187.5 | 870.8 | 1.36× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 395.5 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,483.1 | 1,081.5 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,145.5 | 6,666.5 | 1.37× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,604.5 | 7,000.0 | 1.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,558.3 | 11,300.1 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,791.0 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,668.8 | 11,325.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,125.0 | 812.5 | 1.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.5 | 7,458.0 | 1.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,708.0 | 1.39× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 314.6 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,084.0 | 7,250.0 | 1.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,837.5 | 11,366.7 | 1.39× faster |
| float64 | scalar 1,024 | 85.2 | 60.6 | 1.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 791.7 | 562.5 | 1.41× faster |
| float64 | scalar 3 | 85.6 | 60.8 | 1.41× faster |
| Output reuse: sin | 512 × 3, float64 | 3,697.9 | 2,616.7 | 1.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,416.0 | 1,708.5 | 1.41× faster |
| integer minimum | 1,024 elements, int64 | 505.7 | 357.6 | 1.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 1,708.5 | 1.41× faster |
| integer maximum | 1,024 elements, int64 | 505.1 | 356.0 | 1.42× faster |
| Output reuse: degrees | 8 × 3, float64 | 266.6 | 187.5 | 1.42× faster |
| Output reuse: log | 8 × 3, float64 | 308.3 | 216.7 | 1.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,437.5 | 1,708.0 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 256.2 | 179.1 | 1.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 6,208.0 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.5 | 375.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| divide | 1,024 elements | 483.0 | 334.0 | 1.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,959.0 | 6,166.5 | 1.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,959.0 | 6,166.0 | 1.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,145.5 | 1.46× faster |
| true divide | 1,024 elements | 487.8 | 334.0 | 1.46× faster |
| frombuffer.writable | 3 elements | 138.5 | 94.4 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,560.3 | 1,060.5 | 1.47× faster |
| nvarray | 1,024 elements | 233.6 | 158.4 | 1.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,354.5 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,062.1 | 1,396.7 | 1.48× faster |
| Output reuse: round | 512 × 3, float64 | 804.2 | 543.8 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,570.5 | 1,055.5 | 1.49× faster |
| log | 1,024 elements | 3,186.0 | 2,141.0 | 1.49× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.7 | 212.5 | 1.49× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 3,147.9 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 417.0 | 1.50× faster |
| Output reuse: log10 | 8 × 3, float64 | 325.0 | 216.7 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 625.0 | 416.0 | 1.50× faster |
| frombuffer.writable | 1,024 elements | 141.7 | 94.2 | 1.50× faster |
| logical xor | 1,024 elements | 970.9 | 643.3 | 1.51× faster |
| Output reuse: expm1 | 8 × 3, float64 | 308.3 | 204.2 | 1.51× faster |
| Output reuse: sin | 8 × 3, float64 | 302.1 | 200.0 | 1.51× faster |
| Output reuse: divmod | 8 × 3, float64 | 812.5 | 537.5 | 1.51× faster |
| atleast 1d | 3 elements | 161.0 | 106.5 | 1.51× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,395.5 | 8,167.0 | 1.52× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,354.2 | 891.7 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,125.0 | 1.52× faster |
| atleast 1d | 1,024 elements | 161.2 | 106.0 | 1.52× faster |
| Output reuse: cos | 8 × 3, float64 | 304.2 | 200.0 | 1.52× faster |
| sqrt | 1,024 elements | 596.6 | 392.2 | 1.52× faster |
| cos | 1,024 elements | 2,851.6 | 1,872.1 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.0 | 8,333.5 | 1.52× faster |
| Output reuse: log1p | 8 × 3, float64 | 337.5 | 220.8 | 1.53× faster |
| Output reuse: arctan | 8 × 3, float64 | 325.0 | 212.5 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,737.5 | 2,441.7 | 1.53× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,083.0 | 7,833.0 | 1.54× faster |
| sin | 1,024 elements | 2,773.4 | 1,797.6 | 1.54× faster |
| repeat | 1,024 elements | 1,250.4 | 806.0 | 1.55× faster |
| Output reuse: square | 8 × 3, float64 | 245.9 | 158.4 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,854.5 | 7,625.0 | 1.55× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 3,054.2 | 1.56× faster |
| flip | 3 elements | 275.8 | 176.9 | 1.56× faster |
| flip | 1,024 elements | 275.8 | 176.9 | 1.56× faster |
| Arguments: transpose axes | 512 × 3, float64 | 325.0 | 208.4 | 1.56× faster |
| log2 | 1,024 elements | 3,301.7 | 2,115.8 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,041.0 | 666.0 | 1.56× faster |
| maximum | 1,024 elements | 501.0 | 320.1 | 1.57× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 6,208.0 | 1.57× faster |
| Output reuse: sinh | 8 × 3, float64 | 320.8 | 204.2 | 1.57× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.7 | 216.7 | 1.58× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 208.4 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,104.5 | 1.58× faster |
| Output reuse: sign | 512 × 3, float64 | 1,033.4 | 652.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,709.0 | 1,708.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.5 | 1,312.5 | 1.59× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 275.0 | 1.59× faster |
| minimum | 1,024 elements | 501.4 | 314.8 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,333.0 | 1.59× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 417.0 | 1.60× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,125.0 | 1.60× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,250.0 | 1.60× faster |
| Output reuse: tan | 8 × 3, float64 | 320.8 | 200.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,709.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 1,708.0 | 1.61× faster |
| isinf | 1,024 elements | 381.0 | 236.5 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 1,937.5 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 1,937.5 | 1.61× faster |
| isnan | 1,024 elements | 380.0 | 235.0 | 1.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,354.5 | 6,375.0 | 1.62× faster |
| iterable | 3 elements | 95.2 | 58.3 | 1.63× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 891.7 | 545.8 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.5 | 8,312.5 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 1,708.0 | 1.63× faster |
| log10 | 1,024 elements | 3,572.3 | 2,182.9 | 1.64× faster |
| iterable | 1,024 elements | 94.8 | 57.9 | 1.64× faster |
| power | 3 elements | 269.7 | 164.6 | 1.64× faster |
| Output reuse: tan | 512 × 3, float64 | 4,441.6 | 2,708.3 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 8,125.0 | 1.64× faster |
| empty | 1,024 elements | 143.7 | 87.5 | 1.64× faster |
| sqrt out | 512 elements | 425.0 | 258.4 | 1.64× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,195.8 | 3,154.2 | 1.65× faster |
| pow | 3 elements | 275.1 | 167.0 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 337.5 | 204.2 | 1.65× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,702.1 | 2,841.7 | 1.65× faster |
| var | 1,024 elements | 5,099.2 | 3,080.4 | 1.66× faster |
| Array method: flatten | 1,024 elements | 335.9 | 202.3 | 1.66× faster |
| expm1 | 1,024 elements | 3,234.4 | 1,932.9 | 1.67× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,087.5 | 1,245.9 | 1.68× faster |
| sinh | 1,024 elements | 3,498.7 | 2,085.0 | 1.68× faster |
| square | 1,024 elements | 395.0 | 235.2 | 1.68× faster |
| Output reuse: radians | 8 × 3, float64 | 262.5 | 156.3 | 1.68× faster |
| var | 3 elements | 4,334.8 | 2,579.6 | 1.68× faster |
| nvarray | 3 elements | 123.5 | 73.3 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 1,949.1 | 1,156.2 | 1.69× faster |
| square | 3 elements | 232.1 | 137.5 | 1.69× faster |
| frombuffer | 1,024 elements | 157.1 | 92.9 | 1.69× faster |
| empty | 3 elements | 120.9 | 71.3 | 1.70× faster |
| frombuffer | 3 elements | 157.3 | 92.7 | 1.70× faster |
| Output reuse: abs | 512 × 3, float64 | 435.5 | 256.2 | 1.70× faster |
| Output reuse: negative | 512 × 3, float64 | 433.3 | 254.2 | 1.70× faster |
| array | 3 elements | 227.2 | 132.6 | 1.71× faster |
| Output reuse: invert | 512 × 3, int64 | 425.0 | 248.0 | 1.71× faster |
| Array method: copy | 1,024 elements | 340.4 | 198.5 | 1.71× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 645.5 | 375.0 | 1.72× faster |
| zeros | 3 elements | 125.2 | 72.7 | 1.72× faster |
| ndim | 1,024 elements | 121.2 | 69.6 | 1.74× faster |
| Output reuse: rint | 512 × 3, float64 | 435.5 | 250.0 | 1.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 979.0 | 1.74× faster |
| ndim | 3 elements | 121.0 | 69.2 | 1.75× faster |
| arccos | 1,024 elements | 4,174.3 | 2,386.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 1,000.0 | 1.75× faster |
| trunc | 3 elements | 236.9 | 135.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,542.0 | 2,583.0 | 1.76× faster |
| trunc | 1,024 elements | 407.7 | 231.7 | 1.76× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 645.8 | 366.6 | 1.76× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 520.5 | 1.76× faster |
| round.decimals | 1,024 elements | 1,913.5 | 1,083.7 | 1.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,875.0 | 6,145.5 | 1.77× faster |
| sin out | 512 elements | 1,766.7 | 997.9 | 1.77× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 366.6 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,583.0 | 2,583.5 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,806.2 | 5,527.0 | 1.77× faster |
| Output reuse: divide | 512 × 3, float64 | 666.6 | 375.0 | 1.78× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 245.8 | 1.78× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 645.9 | 362.5 | 1.78× faster |
| Array method: flatten | 3 elements | 170.3 | 95.5 | 1.78× faster |
| where(condition): 2d | 8 × 2 | 431.3 | 241.7 | 1.78× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,222.9 | 3,483.3 | 1.79× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.1 | 3,066.6 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 11,104.0 | 6,209.0 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,096.9 | 1,731.2 | 1.79× faster |
| Output reuse: power | 8 × 3, float64 | 566.7 | 316.7 | 1.79× faster |
| Arguments: empty like shape | 8 × 3, float64 | 268.7 | 150.0 | 1.79× faster |
| around.decimals | 1,024 elements | 1,931.5 | 1,075.0 | 1.80× faster |
| Output reuse: signbit | 512 × 3, float64 | 370.9 | 206.3 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 416.5 | 1.80× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,841.6 | 3,235.4 | 1.81× faster |
| logical not | 1,024 elements | 633.0 | 349.9 | 1.81× faster |
| arctan | 1,024 elements | 3,907.5 | 2,155.8 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 718.8 | 395.9 | 1.82× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 458.0 | 1.82× faster |
| Output reuse: fmax | 512 × 3, float64 | 804.2 | 441.6 | 1.82× faster |
| where(condition): 1d | 8 elements | 258.4 | 141.7 | 1.82× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.6 | 241.7 | 1.83× faster |
| sin out | 8 elements | 266.6 | 145.8 | 1.83× faster |
| isfinite | 1,024 elements | 372.3 | 203.5 | 1.83× faster |
| add | 1,024 elements | 460.2 | 250.8 | 1.83× faster |
| concatenate | 1,024 elements | 684.8 | 373.1 | 1.84× faster |
| Output reuse: fmin | 512 × 3, float64 | 804.2 | 437.5 | 1.84× faster |
| Array method: copy | 3 elements | 167.7 | 90.9 | 1.84× faster |
| remainder | 3 elements | 264.1 | 142.6 | 1.85× faster |
| fmin | 1,024 elements | 497.5 | 268.5 | 1.85× faster |
| fmax | 1,024 elements | 496.0 | 267.5 | 1.85× faster |
| subtract | 1,024 elements | 458.3 | 246.9 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,166.0 | 1.86× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 591.7 | 316.6 | 1.87× faster |
| arange | 1,024 elements | 419.8 | 224.6 | 1.87× faster |
| integer subtract | 1,024 elements, int64 | 450.0 | 240.6 | 1.87× faster |
| multiply | 1,024 elements | 459.5 | 245.3 | 1.87× faster |
| diagonal | 32 × 32 | 393.1 | 209.6 | 1.88× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 806.2 | 429.2 | 1.88× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 808.3 | 429.2 | 1.88× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| mod | 3 elements | 271.5 | 143.8 | 1.89× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 314.6 | 166.6 | 1.89× faster |
| right shift | 1,024 elements | 487.0 | 257.6 | 1.89× faster |
| diagonal | 1 × 3 | 396.7 | 209.6 | 1.89× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,437.5 | 7,084.0 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,583.5 | 2,416.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 308.3 | 162.5 | 1.90× faster |
| operator.right shift | 1,024 elements | 503.9 | 265.4 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 417.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,520.5 | 2,375.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 416.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 416.0 | 1.90× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,209.0 | 6,937.5 | 1.90× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 183.4 | 1.91× faster |
| rint | 1,024 elements | 390.8 | 204.6 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 458.0 | 1.91× faster |
| tan | 1,024 elements | 3,565.8 | 1,862.2 | 1.91× faster |
| fmin.different | 1,024 elements | 472.5 | 245.2 | 1.93× faster |
| Output reuse: trunc | 8 × 3, float64 | 250.0 | 129.2 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 1,042.0 | 1.94× faster |
| fromiter | 3 elements | 354.0 | 182.5 | 1.94× faster |
| operator.left shift | 1,024 elements | 475.9 | 245.3 | 1.94× faster |
| bincount | 3 elements | 230.0 | 118.5 | 1.94× faster |
| log1p | 1,024 elements | 4,581.5 | 2,358.3 | 1.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,667.0 | 1.95× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.4 | 3,414.6 | 1.95× faster |
| bitwise or | 1,024 elements | 451.8 | 231.5 | 1.95× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 416.0 | 1.95× faster |
| bitwise xor | 1,024 elements | 452.1 | 231.3 | 1.95× faster |
| atleast 2d | 3 elements | 305.4 | 156.2 | 1.96× faster |
| bitwise and | 1,024 elements | 453.0 | 231.4 | 1.96× faster |
| left shift | 1,024 elements | 465.6 | 237.4 | 1.96× faster |
| Arguments: fromiter count | 8 Python integers | 433.3 | 220.9 | 1.96× faster |
| empty like | 3 elements | 179.2 | 91.3 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,291.0 | 1,166.5 | 1.96× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 458.4 | 233.3 | 1.96× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 466.7 | 237.5 | 1.97× faster |
| atleast 2d | 1,024 elements | 307.7 | 156.5 | 1.97× faster |
| size | 1,024 elements | 144.8 | 73.5 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 154.1 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 1,667.0 | 1.97× faster |
| integer operator.subtract | 1,024 elements, int64 | 466.4 | 236.1 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,791.0 | 1.98× faster |
| integer operator.matmul | 1,024 elements, int64 | 842.6 | 425.3 | 1.98× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,229.5 | 1,125.0 | 1.98× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 462.5 | 233.3 | 1.98× faster |
| integer multiply | 1,024 elements, int64 | 713.8 | 359.3 | 1.99× faster |
| copysign | 3 elements | 253.8 | 127.7 | 1.99× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,558.3 | 783.3 | 1.99× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 417.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,042.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 500.0 | 250.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 709.0 | 354.5 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 416.0 | 208.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.5 | 208.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| arcsinh | 3 elements | 251.3 | 125.4 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| fmax | 3 elements | 261.9 | 130.6 | 2.01× faster |
| size | 3 elements | 145.4 | 72.5 | 2.01× faster |
| fmin | 3 elements | 262.5 | 130.6 | 2.01× faster |
| fabs | 3 elements | 230.8 | 114.8 | 2.01× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,520.5 | 1,750.0 | 2.01× faster |
| negative | 1,024 elements | 401.3 | 199.3 | 2.01× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 529.2 | 262.5 | 2.02× faster |
| add | 3 elements | 261.2 | 129.2 | 2.02× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,770.5 | 2.02× faster |
| operator.divmod | 1,024 elements | 2,200.9 | 1,085.8 | 2.03× faster |
| operator.xor | 1,024 elements | 461.9 | 227.8 | 2.03× faster |
| integer abs | 1,024 elements, int64 | 406.4 | 200.4 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,437.5 | 2,187.5 | 2.03× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 558.3 | 275.0 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 558.3 | 275.0 | 2.03× faster |
| integer divmod | 1,024 elements, int64 | 2,183.6 | 1,075.3 | 2.03× faster |
| copy | 1,024 elements | 435.6 | 214.4 | 2.03× faster |
| Output reuse: isfinite | 512 × 3, float64 | 397.9 | 195.8 | 2.03× faster |
| deg2rad | 3 elements | 229.0 | 112.6 | 2.03× faster |
| sqrt out | 8 elements | 237.5 | 116.7 | 2.04× faster |
| integer negative | 1,024 elements, int64 | 407.4 | 199.9 | 2.04× faster |
| nanmax | 1,024 elements, finite/NaN | 1,607.3 | 788.3 | 2.04× faster |
| degrees | 3 elements | 230.0 | 112.8 | 2.04× faster |
| rad2deg | 3 elements | 229.5 | 112.4 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| nanmin | 1,024 elements, finite/NaN | 1,611.0 | 788.5 | 2.04× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 466.8 | 228.4 | 2.04× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 854.0 | 417.0 | 2.05× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 162.5 | 2.05× faster |
| integer greater | 1,024 elements, int64 | 426.6 | 207.8 | 2.05× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 468.5 | 227.9 | 2.06× faster |
| integer positive | 1,024 elements, int64 | 404.4 | 196.7 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,459.0 | 2.06× faster |
| integer absolute | 1,024 elements, int64 | 405.9 | 197.3 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,458.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,458.0 | 2.06× faster |
| Output reuse: floor divide | 8 × 3, float64 | 514.6 | 250.0 | 2.06× faster |
| integer operator.multiply | 1,024 elements, int64 | 744.4 | 361.3 | 2.06× faster |
| subtract | 3 elements | 253.5 | 123.0 | 2.06× faster |
| Output reuse: isinf | 512 × 3, float64 | 412.5 | 200.0 | 2.06× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 333.0 | 2.06× faster |
| radians | 3 elements | 230.5 | 111.5 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| integer less equal | 1,024 elements, int64 | 430.8 | 207.8 | 2.07× faster |
| Output reuse: add | 512 × 3, float64 | 587.5 | 283.3 | 2.07× faster |
| Output reuse: subtract | 512 × 3, float64 | 587.5 | 283.3 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,084.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| arange | 3 elements | 254.8 | 122.6 | 2.08× faster |
| integer less | 1,024 elements, int64 | 431.7 | 207.7 | 2.08× faster |
| abs | 1,024 elements | 409.9 | 197.2 | 2.08× faster |
| signbit | 1,024 elements | 354.2 | 170.4 | 2.08× faster |
| divmod | 1,024 elements | 5,248.7 | 2,523.3 | 2.08× faster |
| integer equal | 1,024 elements, int64 | 432.3 | 207.7 | 2.08× faster |
| power | 1,024 elements | 7,676.2 | 3,685.5 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| absolute | 1,024 elements | 407.9 | 195.7 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.0 | 459.0 | 2.09× faster |
| floor divide | 3 elements | 269.3 | 128.9 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 458.0 | 2.09× faster |
| arctan2 | 1,024 elements | 6,827.8 | 3,256.6 | 2.10× faster |
| integer greater equal | 1,024 elements, int64 | 435.9 | 207.8 | 2.10× faster |
| arcsin | 3 elements | 239.6 | 114.2 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.5 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.0 | 2.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 416.0 | 2.10× faster |
| Output reuse: abs | 8 × 3, float64 | 250.0 | 118.8 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 958.5 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.0 | 1,459.0 | 2.11× faster |
| integer operator.negative | 1,024 elements, int64 | 416.3 | 196.3 | 2.12× faster |
| reshape | 1,024 elements | 400.0 | 188.5 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 709.0 | 334.0 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 334.0 | 2.12× faster |
| integer not equal | 1,024 elements, int64 | 442.0 | 208.2 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.5 | 108.1 | 2.12× faster |
| pow | 1,024 elements | 7,681.9 | 3,616.4 | 2.12× faster |
| Array protocol: pickle | 3 int64 elements | 2,868.4 | 1,348.6 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,625.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,625.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| multiply | 3 elements | 261.1 | 122.6 | 2.13× faster |
| bitwise invert | 1,024 elements | 399.8 | 187.7 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 2,229.5 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.5 | 958.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,708.0 | 2,208.0 | 2.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 312.5 | 2.13× faster |
| Output reuse: multiply | 512 × 3, float64 | 587.5 | 275.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,938.0 | 1,375.0 | 2.14× faster |
| Output reuse: sum | 512 × 3, float64 | 4,216.7 | 1,973.0 | 2.14× faster |
| Array method: astype | 3 elements | 209.3 | 97.8 | 2.14× faster |
| Output reuse: negative | 8 × 3, float64 | 250.0 | 116.7 | 2.14× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 416.5 | 2.15× faster |
| integer operator.absolute | 1,024 elements, int64 | 415.4 | 193.1 | 2.15× faster |
| bitwise not | 1,024 elements | 403.3 | 187.3 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 350.0 | 162.5 | 2.15× faster |
| integer add | 1,024 elements, int64 | 451.4 | 209.5 | 2.15× faster |
| integer operator.less | 1,024 elements, int64 | 446.7 | 207.3 | 2.15× faster |
| integer operator.equal | 1,024 elements, int64 | 446.8 | 207.3 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,333.0 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 1,584.0 | 2.16× faster |
| Output reuse: remainder | 8 × 3, float64 | 516.7 | 239.5 | 2.16× faster |
| integer operator.add | 1,024 elements, int64 | 467.7 | 216.6 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 791.0 | 2.16× faster |
| invert | 1,024 elements | 404.5 | 187.2 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 541.5 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 542.0 | 250.0 | 2.17× faster |
| log1p | 3 elements | 242.3 | 111.7 | 2.17× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 737.5 | 339.6 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 959.0 | 2.17× faster |
| log2 | 3 elements | 238.1 | 109.6 | 2.17× faster |
| rint | 3 elements | 229.0 | 105.4 | 2.17× faster |
| logical xor | 3 elements | 260.6 | 119.9 | 2.17× faster |
| integer operator.less equal | 1,024 elements, int64 | 450.6 | 207.3 | 2.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,812.5 | 833.4 | 2.17× faster |
| log10 | 3 elements | 240.4 | 110.4 | 2.18× faster |
| Output reuse: positive | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 381.2 | 175.0 | 2.18× faster |
| integer operator.positive | 1,024 elements, int64 | 409.7 | 187.8 | 2.18× faster |
| Array method: min | 1,024 elements | 457.8 | 209.7 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,583.0 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,479.0 | 5,250.0 | 2.19× faster |
| floor | 1,024 elements | 415.8 | 190.1 | 2.19× faster |
| fmin.different | 3 elements | 238.1 | 108.8 | 2.19× faster |
| integer operator.greater | 1,024 elements, int64 | 453.7 | 207.3 | 2.19× faster |
| arctan | 3 elements | 243.1 | 111.0 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 5,250.0 | 2.19× faster |
| integer operator.greater equal | 1,024 elements, int64 | 454.4 | 207.3 | 2.19× faster |
| sinh | 3 elements | 238.3 | 108.7 | 2.19× faster |
| sign | 1,024 elements | 981.3 | 447.4 | 2.19× faster |
| log | 3 elements | 236.0 | 107.3 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| concatenate | 3 elements | 384.6 | 174.6 | 2.20× faster |
| ceil | 1,024 elements | 408.3 | 185.3 | 2.20× faster |
| expm1 | 3 elements | 238.3 | 108.1 | 2.20× faster |
| integer add | 3 elements, int64 | 249.8 | 113.3 | 2.20× faster |
| Arguments: index range | 512 × 3, float64 | 17,152.1 | 7,766.7 | 2.21× faster |
| logical or | 3 elements | 264.8 | 119.7 | 2.21× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 395.5 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,875.0 | 4,458.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,520.5 | 4,291.5 | 2.22× faster |
| integer operator.not equal | 1,024 elements, int64 | 460.7 | 207.6 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,896.0 | 4,459.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| exp | 3 elements | 237.1 | 106.5 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,083.0 | 2.23× faster |
| Array method: max | 1,024 elements | 465.9 | 207.8 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 201.9 | 90.0 | 2.24× faster |
| random.rand | 1,024 elements | 3,779.4 | 1,684.6 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,541.5 | 4,250.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,416.0 | 5,083.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,791.5 | 5,250.0 | 2.25× faster |
| true divide | 3 elements | 249.4 | 110.9 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 562.5 | 250.0 | 2.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.2 | 445.9 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 258.3 | 114.6 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 5,208.0 | 2.26× faster |
| Array method: all | 1,024 elements | 1,054.4 | 466.9 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 1,291.0 | 2.26× faster |
| logical and | 1,024 elements | 1,059.0 | 468.0 | 2.26× faster |
| 3D vector addition | pre-existing rows | 277.9 | 122.6 | 2.27× faster |
| Output reuse: sqrt | 8 × 3, float64 | 245.8 | 108.3 | 2.27× faster |
| empty like | 1,024 elements | 206.0 | 90.6 | 2.27× faster |
| Output reuse: var | 512 × 3, float64 | 12,725.0 | 5,595.9 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,479.0 | 5,041.0 | 2.28× faster |
| 2D vector addition | pre-existing rows | 277.5 | 121.6 | 2.28× faster |
| 3D vector subtraction | pre-existing rows | 272.6 | 119.4 | 2.28× faster |
| divide | 3 elements | 253.9 | 111.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.5 | 2.29× faster |
| Arguments: reshape copy | 512 × 3, float64 | 906.2 | 395.9 | 2.29× faster |
| integer operator.invert | 1,024 elements, int64 | 414.2 | 180.9 | 2.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,291.0 | 2.29× faster |
| isinf | 3 elements | 234.6 | 102.3 | 2.29× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,079.2 | 8,754.1 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,125.0 | 2.30× faster |
| 2D vector subtraction | pre-existing rows | 272.6 | 118.3 | 2.30× faster |
| signbit | 3 elements | 227.1 | 98.5 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,979.0 | 1,292.0 | 2.31× faster |
| shape | 1,024 elements | 134.8 | 58.3 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 333.0 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 333.0 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 333.0 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 770.5 | 333.0 | 2.31× faster |
| Output reuse: rint | 8 × 3, float64 | 241.7 | 104.2 | 2.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,042.0 | 2.32× faster |
| arcsin | 1,024 elements | 4,480.4 | 1,931.0 | 2.32× faster |
| 2D vector component-wise multiplication | pre-existing rows | 275.7 | 118.5 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 291.0 | 125.0 | 2.33× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 296.5 | 127.3 | 2.33× faster |
| integer true divide | 1,024 elements, int64 | 1,559.8 | 669.1 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| shape | 3 elements | 136.0 | 58.3 | 2.33× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,756.2 | 2,895.8 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.5 | 1,000.0 | 2.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,875.0 | 5,083.5 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 125.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 125.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 292.0 | 125.0 | 2.34× faster |
| isnan | 3 elements | 236.0 | 100.8 | 2.34× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.0 | 118.7 | 2.34× faster |
| vstack | 1,024 elements | 1,462.1 | 622.3 | 2.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,893.7 | 5,487.5 | 2.35× faster |
| Output reuse: std | 512 × 3, float64 | 13,212.5 | 5,616.7 | 2.35× faster |
| integer divide | 1,024 elements, int64 | 1,575.8 | 669.4 | 2.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,479.5 | 4,875.0 | 2.35× faster |
| arctan2 | 3 elements | 268.3 | 113.9 | 2.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,062.5 | 875.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,166.0 | 2.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,896.0 | 5,041.0 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 229.5 | 2.36× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 291.0 | 2.36× faster |
| operator.divmod | 3 elements | 595.4 | 251.5 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 334.0 | 2.37× faster |
| copy | 3 elements | 277.1 | 116.9 | 2.37× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,795.8 | 5,397.9 | 2.37× faster |
| integer subtract | 3 elements, int64 | 251.5 | 106.0 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.5 | 2.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 333.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 333.0 | 2.38× faster |
| Output reuse: vecdot | 8 × 3, float64 | 579.1 | 243.7 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,396.0 | 4,792.0 | 2.38× faster |
| isfinite | 3 elements | 238.3 | 100.2 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| Arguments: var correction | 512 × 3, float64 | 13,031.3 | 5,472.9 | 2.38× faster |
| Output reuse: floor | 8 × 3, float64 | 248.0 | 104.1 | 2.38× faster |
| right shift | 3 elements | 252.3 | 105.9 | 2.38× faster |
| interp.periodic | 1,024 elements | 21,576.5 | 9,044.4 | 2.39× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 895.5 | 375.0 | 2.39× faster |
| integer multiply | 3 elements, int64 | 255.6 | 107.0 | 2.39× faster |
| in-place floor divide | 3 elements | 500.0 | 209.0 | 2.39× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,187.5 | 1,750.0 | 2.39× faster |
| Output reuse: ceil | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| Output reuse: isnan | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,035.5 | 431.3 | 2.40× faster |
| Output reuse: isinf | 8 × 3, float64 | 250.0 | 104.1 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.0 | 1,750.0 | 2.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.5 | 1,750.0 | 2.40× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,593.5 | 662.0 | 2.41× faster |
| maximum | 3 elements | 263.1 | 109.2 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,812.5 | 1,167.0 | 2.41× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,366.7 | 566.7 | 2.41× faster |
| normalize | 1,024 elements | 1,460.6 | 605.0 | 2.41× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,229.5 | 1,750.0 | 2.42× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,833.5 | 4,895.5 | 2.42× faster |
| left shift | 3 elements | 257.8 | 106.6 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 292.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,958.0 | 2.43× faster |
| minimum | 3 elements | 263.8 | 108.7 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 1,167.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.5 | 2.43× faster |
| integer pow | 3 elements, int64 | 251.7 | 103.6 | 2.43× faster |
| arccos | 3 elements | 233.1 | 95.9 | 2.43× faster |
| sin | 3 elements | 236.1 | 97.1 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,667.0 | 1,917.0 | 2.43× faster |
| integer divmod | 3 elements, int64 | 592.6 | 243.2 | 2.44× faster |
| Output reuse: signbit | 8 × 3, float64 | 243.7 | 100.0 | 2.44× faster |
| reshape | 3 elements | 409.2 | 167.9 | 2.44× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,270.8 | 520.9 | 2.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 333.0 | 2.44× faster |
| Output reuse: isfinite | 8 × 3, float64 | 254.1 | 104.1 | 2.44× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,391.6 | 5,479.1 | 2.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,854.5 | 1,167.0 | 2.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,416.5 | 4,666.0 | 2.45× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,233.3 | 912.5 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 834.0 | 2.45× faster |
| integer power | 3 elements, int64 | 251.6 | 102.7 | 2.45× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,791.5 | 4,812.5 | 2.45× faster |
| Output reuse: invert | 8 × 3, int64 | 245.8 | 100.0 | 2.46× faster |
| integer operator.add | 3 elements, int64 | 267.8 | 108.9 | 2.46× faster |
| unravel index | 3 elements | 458.8 | 186.5 | 2.46× faster |
| integer floor divide | 3 elements, int64 | 250.7 | 101.8 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.5 | 270.5 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 354.5 | 2.47× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,417.0 | 4,625.0 | 2.47× faster |
| cos | 3 elements | 236.7 | 95.8 | 2.47× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 587.5 | 237.5 | 2.47× faster |
| Output reuse: round | 8 × 3, float64 | 608.3 | 245.8 | 2.47× faster |
| Arguments: std correction | 512 × 3, float64 | 13,522.9 | 5,462.5 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,084.0 | 3,667.0 | 2.48× faster |
| transpose | 1 × 3 | 237.5 | 95.8 | 2.48× faster |
| integer remainder | 3 elements, int64 | 251.4 | 101.2 | 2.48× faster |
| hypot | 3 elements | 258.9 | 104.1 | 2.49× faster |
| tan | 3 elements | 236.4 | 95.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| squared distance | 1,024 elements | 961.6 | 386.0 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 334.0 | 2.49× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,818.7 | 2,731.3 | 2.50× faster |
| transpose | 16 × 64 | 238.7 | 95.6 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.5 | 417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 260.5 | 104.2 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,510.4 | 5,398.0 | 2.50× faster |
| integer negative | 3 elements, int64 | 223.0 | 89.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,187.5 | 3,666.0 | 2.51× faster |
| integer absolute | 3 elements, int64 | 224.2 | 89.4 | 2.51× faster |
| Output reuse: clip | 512 × 3, float64 | 2,216.7 | 883.3 | 2.51× faster |
| integer positive | 3 elements, int64 | 224.0 | 89.0 | 2.52× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,042.0 | 1,208.0 | 2.52× faster |
| column stack | 1,024 elements | 1,839.2 | 729.4 | 2.52× faster |
| Arguments: astype dtype | 8 × 3, float64 | 241.7 | 95.8 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,833.5 | 3,500.0 | 2.52× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.0 | 158.4 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 2,375.0 | 2.53× faster |
| integer mod | 3 elements, int64 | 251.5 | 99.5 | 2.53× faster |
| unique: return counts | 512 elements | 7,535.4 | 2,979.2 | 2.53× faster |
| Output reuse: fmax | 8 × 3, float64 | 395.8 | 156.2 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 312.5 | 2.53× faster |
| integer abs | 3 elements, int64 | 224.4 | 88.1 | 2.55× faster |
| count nonzero | 3 elements | 164.6 | 64.6 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,229.5 | 875.0 | 2.55× faster |
| where(condition): 1d | 512 elements | 1,083.4 | 425.0 | 2.55× faster |
| Arguments: interp period | 512 elements | 9,508.3 | 3,722.9 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,833.0 | 3,458.0 | 2.55× faster |
| Output reuse: fabs | 8 × 3, float64 | 266.7 | 104.2 | 2.56× faster |
| result type | 3 elements | 131.8 | 51.4 | 2.56× faster |
| logical and | 3 elements | 264.4 | 103.1 | 2.56× faster |
| bitwise xor | 3 elements | 256.7 | 100.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| result type | 1,024 elements | 132.2 | 51.4 | 2.57× faster |
| invert | 3 elements | 230.7 | 89.6 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,541.0 | 1,375.0 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,541.0 | 1,375.0 | 2.58× faster |
| bitwise and | 3 elements | 258.0 | 99.9 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.0 | 209.0 | 2.59× faster |
| sign | 3 elements | 237.2 | 91.6 | 2.59× faster |
| positive | 3 elements | 234.9 | 90.7 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| bitwise not | 3 elements | 231.7 | 89.2 | 2.60× faster |
| bitwise or | 3 elements | 256.9 | 98.9 | 2.60× faster |
| bitwise invert | 3 elements | 231.5 | 89.1 | 2.60× faster |
| nonzero | 3 elements | 335.2 | 129.0 | 2.60× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 395.9 | 152.1 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,562.5 | 1,750.0 | 2.61× faster |
| integer operator.multiply | 3 elements, int64 | 272.8 | 104.6 | 2.61× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,395.5 | 917.0 | 2.61× faster |
| 3D vector component-wise division | pre-existing rows | 268.0 | 102.5 | 2.61× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.9 | 562.5 | 2.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 1,083.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 875.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 270.5 | 2.62× faster |
| linalg.norm | 1,024 elements | 816.3 | 311.1 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,604.5 | 1,750.0 | 2.63× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 362.5 | 137.5 | 2.64× faster |
| Output reuse: fmin | 8 × 3, float64 | 395.9 | 150.0 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,833.5 | 4,478.5 | 2.64× faster |
| isscalar | 1,024 elements | 468.8 | 177.3 | 2.64× faster |
| isscalar | 3 elements | 469.2 | 176.9 | 2.65× faster |
| integer operator.subtract | 3 elements, int64 | 269.4 | 101.5 | 2.65× faster |
| 2D vector component-wise division | pre-existing rows | 266.5 | 100.4 | 2.65× faster |
| unravel index | 1,024 elements | 1,849.8 | 696.7 | 2.66× faster |
| operator.right shift | 3 elements | 265.4 | 99.9 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,583.0 | 3,979.0 | 2.66× faster |
| integer operator.power | 3 elements, int64 | 261.7 | 98.2 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| logical not | 3 elements | 237.4 | 88.9 | 2.67× faster |
| Output reuse: right shift | 512 × 3, int64 | 645.8 | 241.7 | 2.67× faster |
| searchsorted | 1,024 elements | 7,964.0 | 2,977.5 | 2.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,291.6 | 1,977.1 | 2.68× faster |
| copysign | 1,024 elements | 702.9 | 262.5 | 2.68× faster |
| integer less equal | 3 elements, int64 | 254.0 | 94.8 | 2.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 950.0 | 354.1 | 2.68× faster |
| count nonzero | 1,024 elements | 503.1 | 187.3 | 2.69× faster |
| integer less | 3 elements, int64 | 255.5 | 95.1 | 2.69× faster |
| Output reuse: left shift | 512 × 3, int64 | 650.0 | 241.7 | 2.69× faster |
| integer greater equal | 3 elements, int64 | 252.9 | 93.9 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,584.0 | 959.0 | 2.69× faster |
| operator.left shift | 3 elements | 267.4 | 99.2 | 2.70× faster |
| Arguments: reshape copy | 8 × 3, float64 | 685.4 | 254.2 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,208.0 | 3,770.5 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.5 | 292.0 | 2.71× faster |
| integer operator.remainder | 3 elements, int64 | 261.7 | 96.5 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 291.5 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| integer equal | 3 elements, int64 | 253.0 | 93.1 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.0 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.0 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.0 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 291.0 | 2.72× faster |
| Output reuse: minimum | 512 × 3, float64 | 952.0 | 350.0 | 2.72× faster |
| integer not equal | 3 elements, int64 | 253.0 | 93.0 | 2.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 291.0 | 2.72× faster |
| integer mod | 1,024 elements, int64 | 1,792.3 | 658.3 | 2.72× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,666.5 | 3,917.0 | 2.72× faster |
| integer maximum | 3 elements, int64 | 250.5 | 91.9 | 2.73× faster |
| integer greater | 3 elements, int64 | 253.3 | 92.9 | 2.73× faster |
| integer remainder | 1,024 elements, int64 | 1,792.5 | 656.7 | 2.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,083.0 | 2.73× faster |
| Array method: sum | 1,024 elements | 571.6 | 209.2 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 791.0 | 2.74× faster |
| integer minimum | 3 elements, int64 | 251.2 | 91.6 | 2.74× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,716.6 | 625.0 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,666.5 | 4,958.0 | 2.76× faster |
| less | 3 elements | 265.5 | 96.3 | 2.76× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,660.4 | 1,687.5 | 2.76× faster |
| integer operator.positive | 3 elements, int64 | 235.4 | 85.1 | 2.77× faster |
| greater equal | 3 elements | 265.5 | 95.9 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,270.5 | 3,708.5 | 2.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,708.3 | 616.7 | 2.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 917.0 | 2.77× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 270.5 | 2.77× faster |
| less equal | 3 elements | 265.8 | 95.8 | 2.77× faster |
| integer power | 1,024 elements, int64 | 1,780.6 | 641.5 | 2.78× faster |
| integer pow | 1,024 elements, int64 | 1,781.6 | 641.4 | 2.78× faster |
| not equal | 3 elements | 265.8 | 95.6 | 2.78× faster |
| sqrt | 3 elements | 226.6 | 81.5 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,667.0 | 959.0 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| greater | 3 elements | 265.2 | 95.3 | 2.78× faster |
| Arguments: tobytes order | 512 × 3, float64 | 858.3 | 308.3 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,833.0 | 4,250.0 | 2.78× faster |
| equal | 3 elements | 265.9 | 95.5 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,750.0 | 4,937.5 | 2.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,807.7 | 649.1 | 2.78× faster |
| abs | 3 elements | 233.0 | 83.6 | 2.79× faster |
| absolute | 3 elements | 232.9 | 83.5 | 2.79× faster |
| vstack | 3 elements | 1,124.4 | 402.9 | 2.79× faster |
| integer operator.negative | 3 elements, int64 | 235.0 | 84.2 | 2.79× faster |
| 2D vector absolute value | pre-existing rows | 233.1 | 83.5 | 2.79× faster |
| column stack | 3 elements | 1,052.3 | 376.7 | 2.79× faster |
| around.decimals | 3 elements | 1,384.8 | 494.4 | 2.80× faster |
| negative | 3 elements | 234.5 | 83.7 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| bool | scalar 3 | 157.1 | 56.0 | 2.81× faster |
| operator.floordiv | 3 elements | 268.0 | 95.5 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 917.0 | 2.82× faster |
| integer operator.equal | 3 elements, int64 | 267.1 | 94.8 | 2.82× faster |
| Output reuse: divide | 8 × 3, float64 | 387.5 | 137.5 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.5 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.5 | 2.82× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,166.0 | 3,250.0 | 2.82× faster |
| integer operator.power | 1,024 elements, int64 | 1,794.1 | 636.0 | 2.82× faster |
| bool | scalar 1,024 | 156.9 | 55.6 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,354.5 | 4,729.0 | 2.82× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.8 | 94.6 | 2.83× faster |
| 3D vector absolute value | pre-existing rows | 237.8 | 84.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,333.0 | 4,708.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| diag | 32 elements | 908.5 | 320.6 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| in-place power | 1,024 elements | 708.5 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| stack | 1,024 elements | 1,547.5 | 545.2 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,187.5 | 770.5 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 791.5 | 2.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,250.0 | 791.0 | 2.84× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.4 | 94.0 | 2.84× faster |
| Output reuse: add | 8 × 3, float64 | 391.7 | 137.5 | 2.85× faster |
| Output reuse: multiply | 8 × 3, float64 | 391.7 | 137.5 | 2.85× faster |
| Output reuse: copysign | 8 × 3, float64 | 391.7 | 137.5 | 2.85× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,146.0 | 3,208.0 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 975.0 | 341.6 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.5 | 2.86× faster |
| Arguments: bincount weights | 512 elements | 1,595.9 | 558.4 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,917.0 | 1,020.5 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 291.5 | 2.86× faster |
| integer operator.not equal | 3 elements, int64 | 270.2 | 94.4 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.0 | 1,208.0 | 2.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,208.0 | 2.86× faster |
| Array method: astype | 1,024 elements | 649.8 | 226.9 | 2.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 834.0 | 291.0 | 2.87× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 479.5 | 167.0 | 2.87× faster |
| integer operator.less | 3 elements, int64 | 273.1 | 95.1 | 2.87× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,106.3 | 733.4 | 2.87× faster |
| 2D vector unary plus | pre-existing rows | 245.4 | 85.4 | 2.87× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,750.0 | 3,042.0 | 2.88× faster |
| integer operator.less equal | 3 elements, int64 | 272.4 | 94.7 | 2.88× faster |
| 3D vector unary plus | pre-existing rows | 246.7 | 85.7 | 2.88× faster |
| operator.xor | 3 elements | 270.4 | 93.9 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,041.0 | 708.5 | 2.88× faster |
| floor divide | 1,024 elements | 5,181.7 | 1,794.2 | 2.89× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,106.3 | 2,806.2 | 2.89× faster |
| matmul | 1,024 elements | 653.5 | 225.9 | 2.89× faster |
| Output reuse: subtract | 8 × 3, float64 | 391.7 | 135.4 | 2.89× faster |
| ix  | 1,024 elements | 1,294.9 | 447.5 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 792.0 | 2.89× faster |
| integer operator.absolute | 3 elements, int64 | 237.0 | 81.8 | 2.90× faster |
| take | 1,024 elements | 2,840.2 | 979.8 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 833.0 | 2.90× faster |
| integer operator.invert | 3 elements, int64 | 241.7 | 83.3 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,292.0 | 2.90× faster |
| squeeze | 1 × 3 | 193.1 | 66.5 | 2.90× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,291.0 | 2.90× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 229.5 | 2.91× faster |
| integer operator.greater equal | 3 elements, int64 | 273.5 | 94.1 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 917.0 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,458.5 | 1,187.5 | 2.91× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,292.0 | 2.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.0 | 1,250.0 | 2.93× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,529.2 | 520.8 | 2.94× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,029.2 | 350.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 750.0 | 2.94× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,833.0 | 3,000.0 | 2.94× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 241.2 | 81.9 | 2.95× faster |
| integer operator.greater | 3 elements, int64 | 273.4 | 92.8 | 2.95× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.0 | 3,375.0 | 2.95× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,402.1 | 475.0 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,459.0 | 833.0 | 2.95× faster |
| floor | 3 elements | 232.8 | 78.8 | 2.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,167.0 | 2.96× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,408.3 | 1,150.0 | 2.96× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,292.0 | 770.5 | 2.97× faster |
| dot | 1,024 elements | 503.4 | 169.2 | 2.98× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 931.2 | 312.5 | 2.98× faster |
| random.uniform | 1,024 elements | 5,135.8 | 1,722.1 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,437.0 | 4,500.0 | 2.99× faster |
| ceil | 3 elements | 234.5 | 78.5 | 2.99× faster |
| fliplr | 3 elements | 229.8 | 76.9 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 167.0 | 2.99× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 792.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,834.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 875.0 | 3.00× faster |
| Output reuse: minimum | 8 × 3, float64 | 400.0 | 133.3 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 833.0 | 3.00× faster |
| ix  | 3 elements | 1,279.4 | 426.1 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place left shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place right shift | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| fliplr | 1,024 elements | 232.1 | 77.1 | 3.01× faster |
| Array method: max | 3 elements | 366.1 | 121.6 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| in-place power | 3 elements | 250.0 | 83.0 | 3.01× faster |
| round.decimals | 3 elements | 1,421.3 | 471.5 | 3.01× faster |
| determinant | 32 × 32 | 4,716.4 | 1,564.0 | 3.02× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 729.2 | 241.7 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,458.0 | 4,459.0 | 3.02× faster |
| Arguments: index range | 8 × 3, float64 | 1,258.3 | 416.7 | 3.02× faster |
| linalg.det | 32 × 32 | 4,728.2 | 1,564.3 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,042.0 | 4,312.5 | 3.02× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,462.5 | 483.3 | 3.03× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,783.3 | 587.5 | 3.04× faster |
| diff | 1,024 elements | 1,301.7 | 428.5 | 3.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 1,042.0 | 3.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.5 | 791.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,291.5 | 750.0 | 3.06× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,675.0 | 1,529.1 | 3.06× faster |
| array | 1,024 elements | 20,038.8 | 6,551.5 | 3.06× faster |
| sort | 3 elements, non-monotonic | 507.3 | 165.6 | 3.06× faster |
| Output reuse: positive | 512 × 3, float64 | 779.2 | 254.2 | 3.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 875.0 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,125.0 | 4,270.5 | 3.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,708.0 | 4,458.5 | 3.07× faster |
| Arguments: searchsorted right | 512 elements | 666.6 | 216.7 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,333.5 | 4,333.5 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 270.5 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| Array method: prod | 3 elements | 424.2 | 137.7 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 270.5 | 3.08× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 500.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 500.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,750.0 | 4,459.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 500.0 | 3.08× faster |
| random.rand | 3 elements | 347.9 | 112.7 | 3.09× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,608.4 | 520.9 | 3.09× faster |
| Arguments: take clip | 8 × 3, float64 | 720.8 | 233.3 | 3.09× faster |
| distance | 1,024 elements | 1,280.1 | 413.8 | 3.09× faster |
| Output reuse: maximum | 8 × 3, float64 | 400.0 | 129.2 | 3.10× faster |
| Array method: min | 3 elements | 366.8 | 118.4 | 3.10× faster |
| broadcast arrays | 1,024 elements | 747.3 | 240.8 | 3.10× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.0 | 3,208.0 | 3.10× faster |
| broadcast arrays | 3 elements | 749.4 | 241.3 | 3.11× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,050.0 | 3,879.1 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.0 | 750.0 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,666.5 | 1,500.0 | 3.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,416.5 | 4,292.0 | 3.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,437.5 | 459.0 | 3.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,437.5 | 459.0 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| variable-count repeat | 8 elements, int64, reversed | 916.0 | 292.0 | 3.14× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,237.5 | 712.5 | 3.14× faster |
| variable-count repeat | 8 elements, float64, reversed | 917.0 | 292.0 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,750.0 | 3.14× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,650.0 | 525.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,583.0 | 1,458.0 | 3.14× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,187.5 | 695.9 | 3.14× faster |
| positive | 1,024 elements | 630.9 | 200.5 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 834.0 | 3.15× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,084.0 | 2,875.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| hypot | 1,024 elements | 2,274.8 | 718.5 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.5 | 500.0 | 3.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| Arguments: unique equal nan | 512 elements | 7,360.5 | 2,318.8 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,979.5 | 937.5 | 3.18× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,270.8 | 1,972.9 | 3.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.0 | 917.0 | 3.18× faster |
| inner | 1,024 elements | 604.2 | 190.0 | 3.18× faster |
| flatnonzero | 3 elements | 575.0 | 180.6 | 3.18× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 968.8 | 304.2 | 3.18× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 875.0 | 3.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 875.0 | 3.19× faster |
| hstack | 1,024 elements | 1,147.4 | 359.7 | 3.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 209.0 | 3.19× faster |
| greater | 1,024 elements | 665.9 | 208.0 | 3.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,175.0 | 679.2 | 3.20× faster |
| greater equal | 1,024 elements | 666.1 | 208.0 | 3.20× faster |
| equal | 1,024 elements | 666.4 | 207.9 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 584.0 | 3.21× faster |
| less equal | 1,024 elements | 670.8 | 208.9 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,854.5 | 3.21× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,633.3 | 1,441.7 | 3.21× faster |
| array equiv | 3 elements | 932.9 | 290.2 | 3.21× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 583.0 | 3.22× faster |
| frombuffer.offset | 3 elements | 316.9 | 98.5 | 3.22× faster |
| not equal | 1,024 elements | 670.6 | 208.3 | 3.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 993.7 | 308.4 | 3.22× faster |
| less | 1,024 elements | 669.9 | 207.9 | 3.22× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 966.7 | 300.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,959.0 | 917.0 | 3.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 542.0 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,083.0 | 3.23× faster |
| diag | 3 elements | 674.2 | 208.5 | 3.23× faster |
| frombuffer.offset | 1,024 elements | 317.9 | 98.3 | 3.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 541.0 | 3.23× faster |
| 3D vector negation | pre-existing rows | 247.2 | 76.2 | 3.24× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,042.0 | 937.5 | 3.24× faster |
| squared length | 1,024 elements | 519.8 | 160.0 | 3.25× faster |
| eye | 32 × 32 | 979.4 | 301.3 | 3.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,895.5 | 3,041.0 | 3.25× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,248.0 | 995.9 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D vector negation | pre-existing rows | 246.9 | 75.6 | 3.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,629.1 | 804.1 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 917.0 | 3.27× faster |
| intp | scalar 3 | 180.0 | 55.0 | 3.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,395.5 | 4,083.0 | 3.28× faster |
| cumprod | 1,024 elements | 4,399.5 | 1,340.1 | 3.28× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,187.5 | 666.0 | 3.28× faster |
| Arguments: ones like shape | 512 × 3, float64 | 985.4 | 300.0 | 3.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 583.0 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,292.0 | 1,000.0 | 3.29× faster |
| Output reuse: clip | 8 × 3, float64 | 1,193.7 | 362.5 | 3.29× faster |
| int64 | scalar 3 | 179.2 | 54.4 | 3.29× faster |
| moveaxis | 1 × 3 | 1,555.2 | 472.1 | 3.29× faster |
| Array protocol: repr | 1,024 int64 elements | 14,047.1 | 4,262.6 | 3.30× faster |
| intp | scalar 1,024 | 180.2 | 54.6 | 3.30× faster |
| all | 1,024 elements | 1,431.5 | 433.6 | 3.30× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,114.6 | 337.5 | 3.30× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 1,083.0 | 3.31× faster |
| moveaxis | 16 × 64 | 1,564.6 | 472.9 | 3.31× faster |
| int64 | scalar 1,024 | 179.0 | 54.0 | 3.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,417.0 | 4,042.0 | 3.32× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 562.5 | 3.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 833.5 | 3.35× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,256.2 | 375.0 | 3.35× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 979.5 | 292.0 | 3.35× faster |
| Arguments: take wrap | 8 × 3, float64 | 741.6 | 220.9 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 583.0 | 3.36× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,166.7 | 1,535.4 | 3.37× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,139.6 | 337.5 | 3.38× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,587.5 | 2,541.6 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,834.0 | 542.0 | 3.38× faster |
| full | 1,024 elements | 626.0 | 184.8 | 3.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 708.0 | 209.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 958.0 | 3.39× faster |
| vecdot | 1,024 elements | 603.1 | 177.3 | 3.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 562.5 | 3.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 208.0 | 3.41× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,168.8 | 341.6 | 3.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,125.0 | 3,834.0 | 3.42× faster |
| rollaxis | 16 × 64 | 391.0 | 114.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 583.0 | 3.43× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 1,250.0 | 3.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,041.5 | 3,792.0 | 3.44× faster |
| rollaxis | 1 × 3 | 392.1 | 114.0 | 3.44× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 750.0 | 3.44× faster |
| Array method: prod | 1,024 elements | 1,706.5 | 495.0 | 3.45× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 1,512.5 | 3.45× faster |
| trace | 32 × 32 | 679.2 | 196.7 | 3.45× faster |
| Output reuse: stack | 8 × 3, float64 | 1,475.0 | 427.0 | 3.45× faster |
| operator.matmul | 1,024 elements | 657.5 | 190.2 | 3.46× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 650.0 | 3.46× faster |
| array equiv | 1,024 elements | 1,386.5 | 400.4 | 3.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.5 | 875.0 | 3.48× faster |
| logical or | 1,024 elements | 1,059.1 | 304.4 | 3.48× faster |
| eye | 2 × 2 | 677.7 | 194.0 | 3.49× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,895.5 | 542.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,791.5 | 1,083.0 | 3.50× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,020.5 | 291.0 | 3.51× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 729.5 | 208.0 | 3.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,292.0 | 1,792.0 | 3.51× faster |
| array equal | 3 elements | 774.2 | 219.8 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,167.0 | 1,750.0 | 3.52× faster |
| Arguments: index tuple | 8 × 3, float64 | 941.7 | 266.7 | 3.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,916.5 | 542.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.0 | 541.5 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 917.0 | 3.54× faster |
| Output reuse: copysign | 512 × 3, float64 | 975.0 | 275.0 | 3.55× faster |
| Array method: any | 3 elements | 712.9 | 200.8 | 3.55× faster |
| Array protocol: iter | 3 int64 elements | 431.0 | 121.3 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 608.3 | 170.9 | 3.56× faster |
| Output reuse: argmax | 8 × 3, float64 | 608.3 | 170.8 | 3.56× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 833.0 | 3.58× faster |
| diff | 3 elements | 1,108.8 | 309.8 | 3.58× faster |
| where | 1,024 elements | 1,037.8 | 289.5 | 3.58× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.0 | 917.0 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,292.0 | 917.0 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,145.5 | 875.0 | 3.59× faster |
| meshgrid | two 32-element vectors | 6,281.3 | 1,747.3 | 3.59× faster |
| Output reuse: hypot | 8 × 3, float64 | 435.4 | 120.8 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,104.0 | 1,416.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| divmod | 3 elements | 606.7 | 168.1 | 3.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 958.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,875.0 | 1,625.0 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 1,416.0 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,188.0 | 1,708.0 | 3.62× faster |
| full like | 1,024 elements | 732.5 | 202.1 | 3.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,021.0 | 833.0 | 3.63× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,929.1 | 6,593.8 | 3.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,625.0 | 2,375.0 | 3.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,104.5 | 854.5 | 3.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,208.5 | 1,708.5 | 3.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.5 | 2,395.5 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,979.2 | 6,589.5 | 3.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,052.1 | 1,937.5 | 3.64× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 812.5 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 583.5 | 3.64× faster |
| Arguments: astype dtype | 512 × 3, float64 | 858.4 | 235.4 | 3.65× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,054.1 | 1,933.4 | 3.65× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 959.0 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 833.0 | 3.65× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,689.6 | 462.5 | 3.65× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 416.0 | 3.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.0 | 1,208.0 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 375.0 | 3.67× faster |
| Arguments: index tuple | 512 × 3, float64 | 962.5 | 262.5 | 3.67× faster |
| take | 3 elements | 583.1 | 159.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,812.5 | 1,584.0 | 3.67× faster |
| Output reuse: amax | 512 × 3, float64 | 6,645.8 | 1,804.1 | 3.68× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,829.2 | 495.9 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| Output reuse: not equal | 8 × 3, float64 | 400.0 | 108.3 | 3.69× faster |
| Output reuse: less | 8 × 3, float64 | 400.0 | 108.3 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 416.5 | 3.70× faster |
| trace | 1 × 3 | 672.1 | 181.5 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,250.0 | 1,687.5 | 3.70× faster |
| array equal | 1,024 elements | 1,227.1 | 331.0 | 3.71× faster |
| Output reuse: equal | 8 × 3, float64 | 402.1 | 108.3 | 3.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,562.5 | 420.8 | 3.71× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 145.5 | 3.73× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 791.7 | 212.5 | 3.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 917.0 | 3.73× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 458.0 | 3.73× faster |
| Output reuse: less equal | 8 × 3, float64 | 404.1 | 108.3 | 3.73× faster |
| Output reuse: greater | 8 × 3, float64 | 404.1 | 108.3 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,520.8 | 6,541.7 | 3.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 917.0 | 3.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 917.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,554.2 | 6,545.8 | 3.75× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,333.5 | 3,020.5 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,562.5 | 416.0 | 3.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,791.0 | 1,541.5 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 709.0 | 3.76× faster |
| Output reuse: greater equal | 8 × 3, float64 | 408.3 | 108.4 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.5 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 709.0 | 187.5 | 3.78× faster |
| identity | 32 × 32 | 1,212.3 | 320.6 | 3.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,312.5 | 875.0 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,854.0 | 1,541.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 791.5 | 208.0 | 3.81× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,200.1 | 6,616.7 | 3.81× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,983.4 | 1,833.3 | 3.81× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 916.5 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 916.0 | 3.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,896.0 | 1,542.0 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,895.5 | 1,541.5 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,417.0 | 1,416.0 | 3.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 729.5 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,542.0 | 1,708.0 | 3.83× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,320.9 | 6,606.2 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,916.5 | 500.0 | 3.83× faster |
| isneginf | 1,024 elements | 1,117.9 | 291.0 | 3.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,771.0 | 1,500.0 | 3.85× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,604.5 | 417.0 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,458.0 | 1,417.0 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,458.0 | 1,416.0 | 3.85× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,167.0 | 3.86× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 820.9 | 212.5 | 3.86× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,541.5 | 916.0 | 3.87× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,370.8 | 1,387.5 | 3.87× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,372.9 | 1,387.5 | 3.87× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,937.5 | 500.0 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,812.5 | 1,500.0 | 3.88× faster |
| expand dims | 1,024 elements | 914.0 | 235.6 | 3.88× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 333.0 | 3.88× faster |
| Output reuse: prod | 512 × 3, float64 | 3,847.9 | 991.7 | 3.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,539.6 | 6,581.3 | 3.88× faster |
| expand dims | 3 elements | 911.2 | 234.8 | 3.88× faster |
| stack | 3 elements | 1,232.8 | 316.8 | 3.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 417.0 | 3.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,583.0 | 1,687.5 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 523.4 | 134.1 | 3.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,570.9 | 6,550.0 | 3.90× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,416.5 | 875.0 | 3.90× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 875.0 | 3.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,521.0 | 1,667.0 | 3.91× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 245.8 | 3.92× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,575.0 | 402.0 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,396.0 | 1,375.0 | 3.92× faster |
| ones | 1,024 elements | 695.4 | 177.1 | 3.93× faster |
| around | 1,024 elements | 776.3 | 197.1 | 3.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,104.5 | 1,042.0 | 3.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 529.5 | 134.3 | 3.94× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,583.0 | 1,667.0 | 3.95× faster |
| ravel multi index | 3 elements | 586.7 | 148.5 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D vector addition | indexed row, tuple as left operand | 531.7 | 134.2 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,041.0 | 3.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,000.0 | 1,510.4 | 3.97× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,145.5 | 1,042.0 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 666.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 875.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| Arguments: searchsorted right | 8 elements | 633.3 | 158.3 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 333.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 666.0 | 166.0 | 4.01× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,842.9 | 4,941.3 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 510.3 | 126.9 | 4.02× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,102.1 | 273.0 | 4.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,229.5 | 1,541.5 | 4.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 455.9 | 112.8 | 4.04× faster |
| round | 1,024 elements | 789.9 | 195.4 | 4.04× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 547.7 | 135.3 | 4.05× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,654.1 | 408.4 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,250.0 | 1,541.0 | 4.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,250.0 | 1,541.0 | 4.06× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 2,020.5 | 4.06× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,179.2 | 533.3 | 4.09× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 552.7 | 135.2 | 4.09× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,658.3 | 404.2 | 4.10× faster |
| 3D vector addition | indexed row, tuple as left operand | 554.8 | 135.2 | 4.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,833.5 | 1,416.0 | 4.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,229.5 | 541.0 | 4.12× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 233.4 | 4.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,437.5 | 2,042.0 | 4.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,896.0 | 458.0 | 4.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 542.0 | 4.15× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,312.5 | 797.9 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,229.0 | 1,500.0 | 4.15× faster |
| broadcast shapes | 3 elements | 759.0 | 182.7 | 4.15× faster |
| integer divide | 3 elements, int64 | 522.9 | 125.8 | 4.16× faster |
| broadcast shapes | 1,024 elements | 761.0 | 182.9 | 4.16× faster |
| fromiter | 1,024 elements | 11,805.6 | 2,836.0 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 525.5 | 126.0 | 4.17× faster |
| Output reuse: greater | 512 × 3, float64 | 964.5 | 231.2 | 4.17× faster |
| argmax | 1,024 elements | 1,276.7 | 306.0 | 4.17× faster |
| cumsum | 1,024 elements | 4,375.4 | 1,048.5 | 4.17× faster |
| Array protocol: iter | 1,024 int64 elements | 20,307.9 | 4,865.8 | 4.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 708.0 | 4.18× faster |
| integer true divide | 3 elements, int64 | 526.2 | 125.8 | 4.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 458.0 | 4.19× faster |
| Output reuse: equal | 512 × 3, float64 | 960.4 | 229.2 | 4.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,114.6 | 504.2 | 4.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 536.1 | 127.6 | 4.20× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 530.4 | 126.1 | 4.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,054.2 | 487.5 | 4.21× faster |
| Output reuse: less | 512 × 3, float64 | 966.6 | 229.2 | 4.22× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| 2D vector addition | indexed row, tuple as right operand | 532.2 | 125.9 | 4.23× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 775.0 | 183.3 | 4.23× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,645.5 | 625.0 | 4.23× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,141.7 | 268.7 | 4.25× faster |
| Array method: mean | 1,024 elements | 1,361.2 | 320.2 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,208.5 | 1,459.0 | 4.26× faster |
| interp.unordered | 3 elements | 499.4 | 117.3 | 4.26× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,854.5 | 1,375.0 | 4.26× faster |
| Array method: sum | 3 elements | 370.3 | 86.9 | 4.26× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 875.0 | 4.26× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.5 | 875.0 | 4.26× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,137.5 | 266.7 | 4.27× faster |
| Output reuse: left shift | 8 × 3, int64 | 462.5 | 108.3 | 4.27× faster |
| Output reuse: right shift | 8 × 3, int64 | 462.5 | 108.3 | 4.27× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 519.3 | 121.6 | 4.27× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 587.5 | 137.5 | 4.27× faster |
| ptp | 1,024 elements | 1,476.7 | 345.0 | 4.28× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,164.6 | 737.5 | 4.29× faster |
| Arguments: full like shape | 8 × 3, float64 | 822.9 | 191.7 | 4.29× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 417.0 | 4.30× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 548.8 | 127.6 | 4.30× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,214.6 | 743.7 | 4.32× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,425.0 | 329.2 | 4.33× faster |
| 3D vector addition | indexed row, tuple as right operand | 554.7 | 128.0 | 4.33× faster |
| bincount | 1,024 elements | 1,523.5 | 351.5 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 125.0 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 604.5 | 4.34× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,458.0 | 1,250.0 | 4.37× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 554.6 | 126.9 | 4.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.5 | 4.37× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,645.5 | 604.5 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,833.5 | 875.0 | 4.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,833.5 | 875.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| identity | 2 × 2 | 910.4 | 207.7 | 4.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 2,167.0 | 4.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,020.5 | 917.0 | 4.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,054.2 | 466.7 | 4.40× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 544.2 | 123.6 | 4.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,854.0 | 875.0 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.5 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| Arguments: ones like shape | 8 × 3, float64 | 808.3 | 183.3 | 4.41× faster |
| meshgrid | two 3-element vectors | 5,732.9 | 1,297.7 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.0 | 583.0 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 291.5 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 291.5 | 4.43× faster |
| array split | 1,024 elements | 3,490.6 | 787.5 | 4.43× faster |
| interp | 3 elements | 504.6 | 113.7 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 291.0 | 4.44× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,162.5 | 937.5 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 917.0 | 4.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,229.5 | 500.0 | 4.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.5 | 917.0 | 4.48× faster |
| integer operator.true divide | 3 elements, int64 | 534.1 | 119.0 | 4.49× faster |
| broadcast to | 3 elements | 1,346.5 | 300.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,212.5 | 491.7 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| broadcast to | 1,024 elements | 1,349.6 | 299.2 | 4.51× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,458.0 | 1,208.0 | 4.52× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,879.1 | 1,075.0 | 4.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,270.5 | 500.0 | 4.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,750.0 | 604.5 | 4.55× faster |
| split | 1,024 elements | 3,817.5 | 838.8 | 4.55× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,520.5 | 334.0 | 4.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 1,042.0 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,854.0 | 625.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.5 | 292.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,521.0 | 333.0 | 4.57× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,813.0 | 834.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,666.0 | 583.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,666.0 | 583.0 | 4.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 666.0 | 145.5 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.0 | 291.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.5 | 291.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.5 | 500.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 291.0 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,583.0 | 562.5 | 4.59× faster |
| prod | 1,024 elements | 2,112.7 | 458.8 | 4.60× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,687.5 | 583.0 | 4.61× faster |
| array split | 3 elements | 2,986.7 | 645.8 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| full | 3 elements | 471.7 | 101.9 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,141.7 | 462.5 | 4.63× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 583.0 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,708.0 | 583.0 | 4.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,292.0 | 708.0 | 4.65× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,600.0 | 558.3 | 4.66× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| matmul | 3 elements | 504.0 | 108.0 | 4.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 625.0 | 4.67× faster |
| 2D vector subtraction | existing row, tuple as left operand | 457.4 | 97.9 | 4.67× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,325.0 | 283.4 | 4.68× faster |
| 3D vector subtraction | existing row, tuple as left operand | 481.4 | 102.9 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| indices | 32 × 32 | 2,049.0 | 436.0 | 4.70× faster |
| ones like | 1,024 elements | 857.7 | 182.5 | 4.70× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,729.2 | 1,429.2 | 4.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 416.0 | 4.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.0 | 875.0 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 687.5 | 145.5 | 4.73× faster |
| where | 3 elements | 507.7 | 107.4 | 4.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,562.5 | 542.0 | 4.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 460.9 | 97.4 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D vector addition | existing row, tuple as left operand | 461.3 | 97.2 | 4.75× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,116.6 | 445.8 | 4.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,354.0 | 916.5 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.5 | 333.0 | 4.76× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.0 | 166.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.5 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,583.5 | 542.0 | 4.77× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,808.4 | 6,879.2 | 4.77× faster |
| full like | 3 elements | 579.0 | 121.3 | 4.77× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,187.5 | 458.0 | 4.78× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 485.3 | 101.6 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,396.0 | 292.0 | 4.78× faster |
| split | 3 elements | 3,340.8 | 698.7 | 4.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,583.0 | 958.0 | 4.78× faster |
| 2D vector addition | existing row, tuple as right operand | 458.7 | 95.8 | 4.79× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,604.0 | 542.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,604.5 | 542.0 | 4.81× faster |
| 3D vector addition | existing row, tuple as left operand | 484.9 | 100.9 | 4.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,604.5 | 541.5 | 4.81× faster |
| 2D vector subtraction | existing row, tuple as right operand | 453.2 | 94.1 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,604.5 | 333.0 | 4.82× faster |
| zeros like | 1,024 elements | 790.0 | 163.9 | 4.82× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,062.5 | 6,841.7 | 4.83× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 445.6 | 92.1 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 833.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 3D vector addition | existing row, tuple as right operand | 481.7 | 99.0 | 4.87× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,521.0 | 312.5 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,625.0 | 333.5 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,625.0 | 333.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 666.0 | 4.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 457.0 | 93.5 | 4.89× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,666.5 | 750.0 | 4.89× faster |
| zeros like: dtype=float | 512 elements | 816.7 | 166.6 | 4.90× faster |
| flatnonzero | 1,024 elements | 2,587.7 | 527.7 | 4.90× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,533.3 | 312.5 | 4.91× faster |
| nonzero | 1,024 elements | 2,344.8 | 477.7 | 4.91× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,250.0 | 458.0 | 4.91× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| vecdot | 3 elements | 459.4 | 93.3 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 541.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 312.5 | 4.93× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 312.5 | 4.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.5 | 312.5 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.5 | 312.5 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,083.5 | 625.0 | 4.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,896.0 | 2,208.0 | 4.93× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| 3D vector subtraction | existing row, tuple as right operand | 478.9 | 96.7 | 4.95× faster |
| clip | 1,024 elements | 1,853.7 | 374.0 | 4.96× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,875.0 | 983.4 | 4.96× faster |
| sum | 1,024 elements | 1,042.0 | 209.9 | 4.96× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,104.5 | 625.0 | 4.97× faster |
| zeros like: dtype=int | 512 elements | 829.2 | 166.7 | 4.97× faster |
| degrees | 1,024 elements | 1,275.4 | 256.1 | 4.98× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,562.5 | 916.0 | 4.98× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,562.5 | 916.0 | 4.98× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 470.3 | 94.3 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 449.2 | 89.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 291.5 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,709.0 | 541.0 | 5.01× faster |
| mod | 1,024 elements | 5,200.8 | 1,038.4 | 5.01× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| rad2deg | 1,024 elements | 1,270.1 | 253.4 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 481.6 | 95.9 | 5.02× faster |
| repeat | 3 elements | 556.5 | 110.8 | 5.02× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,395.5 | 875.0 | 5.02× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,889.6 | 575.0 | 5.03× faster |
| remainder | 1,024 elements | 5,130.7 | 1,018.9 | 5.04× faster |
| std | 1,024 elements | 5,369.0 | 1,066.0 | 5.04× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 473.2 | 93.9 | 5.04× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,883.3 | 570.9 | 5.05× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,166.5 | 625.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,479.5 | 292.0 | 5.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,852.1 | 560.4 | 5.09× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 417.0 | 5.10× faster |
| integer operator.matmul | 3 elements, int64 | 487.7 | 95.6 | 5.10× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,725.0 | 5,818.7 | 5.11× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 745.9 | 145.9 | 5.11× faster |
| Output reuse: stack | 512 × 3, float64 | 6,135.4 | 1,197.9 | 5.12× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 584.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 875.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,729.0 | 917.0 | 5.16× faster |
| amax | 1,024 elements | 905.7 | 175.4 | 5.16× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.0 | 250.0 | 5.16× faster |
| Arguments: take clip | 512 × 3, float64 | 4,391.7 | 850.0 | 5.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 250.0 | 5.17× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,283.3 | 441.7 | 5.17× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,637.5 | 316.6 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,272.9 | 5,800.0 | 5.22× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,020.5 | 1,916.5 | 5.23× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 270.5 | 5.24× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 270.5 | 5.24× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 270.5 | 5.24× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,062.5 | 1,917.0 | 5.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 833.0 | 5.25× faster |
| amin | 1,024 elements | 921.8 | 175.2 | 5.26× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,820.9 | 345.8 | 5.27× faster |
| 2D vector cross product | pre-existing rows | 301.4 | 57.2 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 458.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,979.5 | 562.5 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 541.0 | 5.31× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,333.0 | 250.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 250.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.5 | 250.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 125.0 | 5.34× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,354.5 | 812.5 | 5.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.0 | 542.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 270.5 | 5.39× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 270.5 | 5.39× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,584.0 | 1,770.5 | 5.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 500.0 | 5.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| Array method: all | 3 elements | 648.5 | 119.7 | 5.42× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,354.5 | 250.0 | 5.42× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.5 | 292.0 | 5.42× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,834.0 | 1,812.5 | 5.43× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.6 | 325.0 | 5.44× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.5 | 291.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,500.0 | 459.0 | 5.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 542.0 | 5.46× faster |
| deg2rad | 1,024 elements | 1,274.9 | 232.7 | 5.48× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,831.3 | 516.7 | 5.48× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.5 | 584.0 | 5.49× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,208.0 | 583.0 | 5.50× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,485.5 | 268.7 | 5.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| radians | 1,024 elements | 1,269.2 | 229.2 | 5.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,770.5 | 500.0 | 5.54× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 270.5 | 5.55× faster |
| Array method: any | 1,024 elements | 1,114.4 | 200.8 | 5.55× faster |
| interp.unordered | 1,024 elements | 52,061.5 | 9,376.5 | 5.55× faster |
| zeros like: dtype=bool | 512 elements | 764.5 | 137.5 | 5.56× faster |
| zeros like: dtype=float | 8 elements | 718.8 | 129.2 | 5.56× faster |
| zeros like: dtype=int | 8 elements | 720.8 | 129.2 | 5.58× faster |
| zeros like: dtype=bool | 8 elements | 720.8 | 129.2 | 5.58× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.5 | 417.0 | 5.60× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,493.7 | 266.7 | 5.60× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,666.0 | 833.0 | 5.60× faster |
| ravel multi index | 1,024 elements | 3,569.0 | 636.3 | 5.61× faster |
| random.randint | 1,024 elements | 8,454.6 | 1,506.0 | 5.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,042.0 | 541.5 | 5.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 458.0 | 5.64× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 708.5 | 5.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,541.0 | 625.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| linspace: dtype=float64 | 512 samples | 3,004.1 | 529.2 | 5.68× faster |
| argmax | 3 elements | 597.5 | 105.0 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 416.0 | 5.71× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,454.2 | 429.2 | 5.72× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 458.0 | 5.73× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,318.7 | 752.1 | 5.74× faster |
| Output reuse: amin | 512 × 3, float64 | 6,654.2 | 1,154.2 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,833.5 | 5.77× faster |
| tile | 1,024 elements | 1,841.3 | 319.0 | 5.77× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,110.4 | 537.5 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,416.5 | 417.0 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.0 | 417.0 | 5.80× faster |
| argmin | 3 elements | 597.7 | 103.1 | 5.80× faster |
| Array method: mean | 3 elements | 1,162.7 | 200.0 | 5.81× faster |
| fabs | 1,024 elements | 1,261.0 | 216.5 | 5.82× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 250.0 | 5.83× faster |
| argwhere | 1,024 elements | 3,669.2 | 626.2 | 5.86× faster |
| Output reuse: sum | 8 × 3, float64 | 1,160.5 | 198.0 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,458.5 | 417.0 | 5.90× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,479.5 | 584.0 | 5.96× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 500.0 | 5.96× faster |
| in-place bitwise and | 3 elements | 500.0 | 83.5 | 5.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 250.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,000.0 | 666.0 | 6.01× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 541.0 | 6.01× faster |
| searchsorted | 3 elements | 560.8 | 93.3 | 6.01× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,556.3 | 425.0 | 6.01× faster |
| in-place bitwise or | 3 elements | 500.0 | 83.0 | 6.02× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,020.5 | 500.0 | 6.04× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 291.7 | 6.04× faster |
| unique: return index | 512 elements | 13,633.4 | 2,256.2 | 6.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,520.5 | 417.0 | 6.04× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,062.5 | 1,000.0 | 6.06× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,191.7 | 195.9 | 6.08× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,181.2 | 358.3 | 6.09× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,208.3 | 362.5 | 6.09× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,541.0 | 417.0 | 6.09× faster |
| inner | 3 elements | 461.5 | 75.6 | 6.10× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,104.5 | 1,000.0 | 6.10× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,783.3 | 1,275.0 | 6.10× faster |
| operator.matmul | 3 elements | 506.7 | 82.9 | 6.11× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 945.8 | 154.2 | 6.13× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,087.5 | 175.0 | 6.21× faster |
| around | 3 elements | 613.3 | 98.5 | 6.23× faster |
| Output reuse: prod | 8 × 3, float64 | 1,116.7 | 179.2 | 6.23× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,389.6 | 383.4 | 6.23× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 459.0 | 6.26× faster |
| Output reuse: amax | 8 × 3, float64 | 1,206.3 | 191.7 | 6.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 417.0 | 6.29× faster |
| hstack | 3 elements | 836.3 | 132.2 | 6.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,583.0 | 250.0 | 6.33× faster |
| mean | 1,024 elements | 1,542.7 | 243.5 | 6.34× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,516.7 | 1,341.7 | 6.35× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,614.6 | 254.2 | 6.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,917.0 | 458.0 | 6.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 209.0 | 6.38× faster |
| argsort | 3 elements, non-monotonic | 739.0 | 115.6 | 6.39× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,334.0 | 208.0 | 6.41× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.5 | 625.0 | 6.47× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.5 | 417.0 | 6.50× faster |
| linspace: dtype=int64 | 512 samples | 3,745.8 | 575.0 | 6.51× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,708.5 | 875.0 | 6.52× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,508.4 | 843.7 | 6.53× faster |
| dot | 3 elements | 354.4 | 53.9 | 6.58× faster |
| isclose | 1,024 elements | 9,473.3 | 1,439.6 | 6.58× faster |
| 3D vector dot product | pre-existing rows | 361.3 | 54.9 | 6.58× faster |
| Output reuse: take | 8 × 3, float64 | 1,016.6 | 154.2 | 6.59× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,229.0 | 792.0 | 6.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| diagflat | 32 elements | 2,479.4 | 374.4 | 6.62× faster |
| 2D vector dot product | pre-existing rows | 360.5 | 54.2 | 6.65× faster |
| unique: return index | 8 elements | 2,618.8 | 391.7 | 6.69× faster |
| ones | 3 elements | 532.5 | 79.6 | 6.69× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.5 | 416.5 | 6.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,395.5 | 208.0 | 6.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 520.5 | 6.72× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.5 | 291.0 | 6.73× faster |
| Output reuse: amin | 8 × 3, float64 | 1,216.7 | 179.2 | 6.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 208.5 | 6.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: all | 8 × 3, float64 | 1,164.6 | 170.9 | 6.81× faster |
| Output reuse: any | 8 × 3, float64 | 1,164.6 | 170.9 | 6.81× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,125.0 | 458.0 | 6.82× faster |
| Output reuse: logical xor | 8 × 3, float64 | 910.5 | 133.3 | 6.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,709.0 | 250.0 | 6.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 292.0 | 6.85× faster |
| ones like | 3 elements | 687.9 | 100.2 | 6.87× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,166.5 | 458.0 | 6.91× faster |
| Output reuse: all | 512 × 3, float64 | 4,525.0 | 654.2 | 6.92× faster |
| Output reuse: logical and | 8 × 3, float64 | 922.9 | 133.4 | 6.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 792.0 | 6.94× faster |
| Arguments: unique options | 512 elements | 20,108.4 | 2,887.5 | 6.96× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,041.0 | 292.0 | 6.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.5 | 6.99× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,208.0 | 458.0 | 7.00× faster |
| round | 3 elements | 599.3 | 85.5 | 7.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,747.9 | 1,816.7 | 7.02× faster |
| squared length | 3 elements | 374.2 | 53.3 | 7.02× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 416.5 | 7.05× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 250.0 | 7.07× faster |
| 3D vector squared length | pre-existing rows | 381.4 | 53.9 | 7.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.0 | 500.0 | 7.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| Output reuse: logical or | 8 × 3, float64 | 920.8 | 129.2 | 7.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,646.0 | 792.0 | 7.13× faster |
| linspace: dtype=bool | 512 samples | 3,393.8 | 475.0 | 7.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,539.6 | 1,754.2 | 7.15× faster |
| 2D vector squared length | pre-existing rows | 380.5 | 53.2 | 7.15× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,291.0 | 458.0 | 7.19× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,470.8 | 343.8 | 7.19× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,568.8 | 1,745.8 | 7.20× faster |
| argmin | 1,024 elements | 1,275.2 | 177.1 | 7.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,709.0 | 375.0 | 7.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.5 | 417.0 | 7.29× faster |
| outer | 3 elements | 1,061.2 | 144.0 | 7.37× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,791.5 | 1,583.0 | 7.45× faster |
| cumsum | 3 elements | 830.6 | 111.5 | 7.45× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,466.7 | 329.2 | 7.49× faster |
| allclose | 1,024 elements | 10,484.8 | 1,397.5 | 7.50× faster |
| ptp | 3 elements | 1,281.3 | 170.0 | 7.54× faster |
| isposinf | 1,024 elements | 1,445.2 | 191.3 | 7.55× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,835.4 | 375.0 | 7.56× faster |
| vector norm: ord=1, axis=0 | 8 elements | 950.0 | 125.0 | 7.60× faster |
| Output reuse: isneginf | 8 × 3, float64 | 793.8 | 104.1 | 7.63× faster |
| linspace: dtype=int64 | 8 samples | 3,000.0 | 391.6 | 7.66× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,500.0 | 195.8 | 7.66× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| linspace: dtype=float64 | 8 samples | 2,591.7 | 337.5 | 7.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 500.0 | 7.75× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,854.1 | 2,689.6 | 7.75× faster |
| Arguments: interp period | 8 elements | 5,443.8 | 702.0 | 7.75× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,495.8 | 191.7 | 7.80× faster |
| nansum | 1,024 elements, finite/NaN | 4,057.5 | 519.8 | 7.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,625.0 | 208.0 | 7.81× faster |
| Array protocol: contains | 1,024 int64 elements | 1,165.1 | 149.1 | 7.81× faster |
| zeros like | 3 elements | 622.8 | 77.7 | 8.02× faster |
| outer | 1,024 elements | 8,424.8 | 1,050.0 | 8.02× faster |
| isneginf | 3 elements | 778.5 | 96.9 | 8.03× faster |
| squared distance | 3 elements | 614.2 | 76.3 | 8.05× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,020.5 | 375.0 | 8.05× faster |
| 3D vector squared distance | pre-existing rows | 629.4 | 77.8 | 8.09× faster |
| random.uniform | 3 elements | 1,095.8 | 134.4 | 8.15× faster |
| Arguments: index memoryview | 8 × 3, float64 | 956.3 | 116.7 | 8.19× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,129.2 | 137.5 | 8.21× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,608.3 | 195.8 | 8.21× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,608.3 | 195.8 | 8.21× faster |
| prod | 3 elements | 827.1 | 100.4 | 8.24× faster |
| cross | 1,024 × 3 | 14,845.4 | 1,796.4 | 8.26× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 292.0 | 8.27× faster |
| diagflat | 3 elements | 2,178.5 | 263.1 | 8.28× faster |
| linspace: endpoint=False | 512 samples | 2,625.0 | 316.6 | 8.29× faster |
| 2D vector squared distance | pre-existing rows | 624.4 | 74.8 | 8.35× faster |
| cumprod | 3 elements | 793.3 | 94.6 | 8.39× faster |
| Output reuse: any | 512 × 3, float64 | 4,183.3 | 495.8 | 8.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,166.0 | 375.0 | 8.44× faster |
| linspace: retstep=True | 512 samples | 2,856.2 | 337.5 | 8.46× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,375.0 | 633.3 | 8.49× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,187.5 | 375.0 | 8.50× faster |
| linspace: dtype=bool | 8 samples | 2,762.5 | 325.0 | 8.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,895.5 | 458.0 | 8.51× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,100.0 | 129.2 | 8.51× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,245.8 | 145.9 | 8.54× faster |
| indices | 2 × 2 | 1,472.1 | 172.3 | 8.54× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,812.5 | 1,375.0 | 8.59× faster |
| any | 3 elements | 1,077.1 | 122.9 | 8.76× faster |
| interp.periodic | 3 elements | 5,120.6 | 578.1 | 8.86× faster |
| linspace: retstep=True | 8 samples | 2,418.7 | 273.0 | 8.86× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,112.5 | 348.0 | 8.94× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 250.0 | 9.00× faster |
| linspace: endpoint=False | 8 samples | 2,222.9 | 245.9 | 9.04× faster |
| Output reuse: take | 512 × 3, float64 | 3,929.2 | 433.3 | 9.07× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.0 | 250.0 | 9.16× faster |
| 3D vector distance | pre-existing rows | 956.5 | 104.0 | 9.20× faster |
| distance | 3 elements | 937.6 | 101.8 | 9.21× faster |
| linspace | 1,024 elements | 2,903.5 | 312.3 | 9.30× faster |
| 2D vector distance | pre-existing rows | 948.3 | 100.9 | 9.40× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,187.5 | 125.0 | 9.50× faster |
| amax | 3 elements | 810.4 | 85.1 | 9.52× faster |
| sum | 3 elements | 851.1 | 89.2 | 9.54× faster |
| clip | 3 elements | 1,137.7 | 118.6 | 9.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 312.5 | 9.60× faster |
| amin | 3 elements | 812.1 | 84.2 | 9.64× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,175.0 | 225.0 | 9.67× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,179.1 | 225.0 | 9.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,208.0 | 625.0 | 9.93× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,229.5 | 625.0 | 9.97× faster |
| roll | 1,024 elements | 3,421.9 | 341.9 | 10.01× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,016.6 | 100.0 | 10.17× faster |
| isposinf | 3 elements | 995.4 | 96.9 | 10.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,250.0 | 604.5 | 10.34× faster |
| Output reuse: mean | 8 × 3, float64 | 2,070.9 | 200.0 | 10.35× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,775.0 | 170.8 | 10.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,541.5 | 625.0 | 10.47× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,614.5 | 154.2 | 10.47× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,208.0 | 584.0 | 10.63× faster |
| mean | 3 elements | 1,342.7 | 125.4 | 10.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,145.5 | 292.0 | 10.77× faster |
| linalg.norm | 3 elements | 666.0 | 60.8 | 10.95× faster |
| 3D vector length (norm) | pre-existing rows | 681.7 | 62.0 | 11.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,514.5 | 670.9 | 11.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,541.5 | 584.0 | 11.20× faster |
| 2D vector length (norm) | pre-existing rows | 684.1 | 61.0 | 11.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,562.5 | 584.0 | 11.24× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,583.0 | 583.5 | 11.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| nansum | 3 elements, finite/NaN | 2,075.0 | 179.6 | 11.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,416.5 | 209.0 | 11.56× faster |
| random.randint | 3 elements | 2,183.8 | 187.9 | 11.62× faster |
| interp | 1,024 elements | 4,865.6 | 416.7 | 11.68× faster |
| any | 1,024 elements | 1,485.4 | 122.9 | 12.09× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,847.9 | 1,218.8 | 12.18× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,493.7 | 120.9 | 12.35× faster |
| all | 3 elements | 1,044.0 | 83.6 | 12.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,792.0 | 458.0 | 12.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,270.5 | 416.0 | 12.67× faster |
| unique: return counts | 8 elements | 4,481.2 | 352.1 | 12.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,854.5 | 458.0 | 12.78× faster |
| Output reuse: var | 8 × 3, float64 | 4,985.4 | 389.6 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,875.0 | 458.0 | 12.83× faster |
| determinant | 3 × 3 | 1,412.9 | 110.0 | 12.84× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,516.7 | 195.9 | 12.85× faster |
| linalg.det | 3 × 3 | 1,405.1 | 108.5 | 12.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,958.0 | 458.0 | 13.01× faster |
| roll | 3 elements | 3,239.4 | 246.0 | 13.17× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,750.0 | 2,320.8 | 13.25× faster |
| Output reuse: std | 8 × 3, float64 | 5,308.3 | 391.7 | 13.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,209.0 | 458.0 | 13.56× faster |
| tile | 3 elements | 1,583.3 | 116.5 | 13.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,250.0 | 458.0 | 13.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,250.0 | 458.0 | 13.65× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,677.0 | 562.5 | 13.65× faster |
| argwhere | 3 elements | 1,234.0 | 90.2 | 13.68× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,289.5 | 2,254.2 | 13.88× faster |
| Arguments: unique equal nan | 8 elements | 4,308.3 | 308.3 | 13.97× faster |
| normalize | 3 elements | 1,072.3 | 76.7 | 13.98× faster |
| linspace | 3 elements | 2,265.6 | 160.7 | 14.10× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,891.7 | 133.3 | 14.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,416.5 | 375.0 | 14.44× faster |
| 3D vector normalization | pre-existing rows | 1,114.5 | 77.1 | 14.46× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,808.3 | 2,320.9 | 14.57× faster |
| 2D vector normalization | pre-existing rows | 1,109.7 | 75.5 | 14.70× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,022.9 | 2,298.0 | 14.81× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,209.0 | 417.0 | 14.89× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,979.5 | 333.0 | 14.95× faster |
| Arguments: unique options | 8 elements | 7,472.9 | 498.0 | 15.01× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,000.0 | 333.0 | 15.02× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,866.7 | 445.8 | 15.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,792.0 | 375.0 | 15.45× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,131.2 | 329.2 | 15.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,895.5 | 375.0 | 15.72× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,602.1 | 797.9 | 15.79× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,350.0 | 145.8 | 16.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,375.0 | 333.0 | 16.14× faster |
| Arguments: var correction | 8 × 3, float64 | 5,041.7 | 308.4 | 16.35× faster |
| nanmax | 3 elements, finite/NaN | 1,506.7 | 91.5 | 16.47× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,747.9 | 1,679.2 | 16.52× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,260.4 | 1,708.4 | 16.54× faster |
| nanmin | 3 elements, finite/NaN | 1,504.8 | 90.8 | 16.57× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,520.5 | 333.0 | 16.58× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,339.6 | 1,704.1 | 16.63× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,313.3 | 1,638.1 | 16.67× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,985.5 | 295.8 | 16.85× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,458.3 | 1,679.2 | 16.95× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,448.0 | 320.8 | 16.98× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,666.5 | 333.0 | 17.02× faster |
| random.seed | seed value | 1,483.3 | 86.5 | 17.15× faster |
| Arguments: std correction | 8 × 3, float64 | 5,314.5 | 295.8 | 17.97× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,004.1 | 1,441.7 | 18.04× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,341.7 | 295.8 | 18.06× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,554.2 | 1,441.7 | 18.42× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,516.7 | 1,412.5 | 18.77× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,858.4 | 1,416.7 | 18.96× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,406.3 | 702.1 | 19.09× faster |
| Array protocol: contains | 3 int64 elements | 968.2 | 50.4 | 19.21× faster |
| unique | 3 elements | 3,750.0 | 180.6 | 20.76× faster |
| unique | 1,024 elements | 13,292.1 | 512.3 | 25.95× faster |
| std | 3 elements | 4,582.9 | 172.3 | 26.60× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,679.1 | 583.4 | 26.88× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,228.1 | 1,298.3 | 28.67× faster |
| unique: axis=0, return index | 8 × 2 | 12,966.7 | 437.5 | 29.64× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,154.2 | 610.4 | 29.74× faster |
| unique: axis=0, return counts | 512 × 2 | 125,841.7 | 3,927.1 | 32.04× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,441.7 | 5,293.8 | 32.39× faster |
| unique: axis=0, return counts | 8 × 2 | 14,679.2 | 445.8 | 32.93× faster |
| isclose | 3 elements | 7,277.3 | 211.9 | 34.34× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 140,712.5 | 3,979.2 | 35.36× faster |
| unique: axis=0, return index | 512 × 2 | 133,235.4 | 3,387.5 | 39.33× faster |
| allclose | 3 elements | 8,141.5 | 120.8 | 67.40× faster |
| 3D vector cross product | pre-existing rows | 9,608.0 | 81.4 | 118.03× faster |
| cross | 3 elements | 9,405.4 | 79.3 | 118.61× faster |
| Array protocol: repr | 3 int64 elements | 10,003.3 | 81.8 | 122.29× faster |
| coplanar | 4 points | 11,586.0 | 48.3 | 239.88× faster |
| coplanar | 1,024 points | 686,639.8 | 1,081.7 | 634.78× faster |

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
