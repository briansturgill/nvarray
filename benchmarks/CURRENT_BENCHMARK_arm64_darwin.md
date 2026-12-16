# nvarray full benchmark (arm64, darwin)

**2026-12-16 03:31 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.14× faster** · Average nvarray vs NumPy: **4.75× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.2 | 316.7 | 1.04× slower |
| exp **NumPy wins** | 1,024 elements | 2,749.2 | 2,835.2 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 4,029.2 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.8 | 59.4 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.1 | 38.0 | 1.00× faster |
| asarray | 3 elements | 59.0 | 58.7 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,018.7 | 9,943.8 | 1.01× faster |
| asarray | 1,024 elements | 58.8 | 58.3 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,854.2 | 1.02× faster |
| ascontiguousarray | 1,024 elements | 60.8 | 59.2 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 214.7 | 208.0 | 1.03× faster |
| Array method: reshape | 1,024 elements | 143.9 | 137.4 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 205.4 | 192.2 | 1.07× faster |
| Array method: tolist | 3 elements | 110.6 | 101.4 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.0 | 6,750.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 11,975.8 | 10,786.2 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,646.0 | 6,875.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,589.4 | 46,505.2 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,456.9 | 58,524.4 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,484.0 | 51,174.2 | 1.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 791.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,255.4 | 1,080.9 | 1.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.5 | 6,459.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,712.5 | 38,247.1 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,625.0 | 1.17× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Array method: transpose | 3 elements | 150.2 | 126.7 | 1.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 18,625.0 | 1.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,292.0 | 18,792.0 | 1.19× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 410.5 | 345.9 | 1.19× faster |
| Array method: transpose | 1,024 elements | 152.3 | 126.9 | 1.20× faster |
| Arguments: array copy | 8 × 3, float64 | 110.4 | 91.7 | 1.20× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,668.7 | 8,743.8 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.5 | 375.0 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 375.0 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,325.0 | 5,137.5 | 1.23× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.4 | 87.5 | 1.24× faster |
| Array method: reshape | 3 elements | 143.6 | 115.8 | 1.24× faster |
| arcsinh | 1,024 elements | 7,262.7 | 5,854.4 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 165.2 | 132.7 | 1.24× faster |
| Array method: ravel | 3 elements | 97.5 | 77.5 | 1.26× faster |
| Array method: ravel | 1,024 elements | 97.5 | 77.5 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,789.6 | 5,362.5 | 1.27× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 133.3 | 103.1 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 587.5 | 1.30× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,604.5 | 7,395.5 | 1.30× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 329.2 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| squeeze | 1 × 3 | 195.2 | 145.4 | 1.34× faster |
| Output reuse: cos | 512 × 3, float64 | 3,770.8 | 2,789.6 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,287.5 | 11,295.8 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,312.4 | 11,304.2 | 1.35× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,454.1 | 11,368.7 | 1.36× faster |
| Output reuse: log | 8 × 3, float64 | 312.5 | 229.2 | 1.36× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 6,687.5 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 1,709.0 | 1.37× faster |
| zeros | 1,024 elements | 242.8 | 177.6 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 6,833.0 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,489.6 | 1,078.9 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,666.0 | 6,979.5 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,417.0 | 6,791.0 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,375.0 | 7,479.5 | 1.39× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 520.5 | 375.0 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 7,292.0 | 1.39× faster |
| Output reuse: log2 | 8 × 3, float64 | 312.5 | 225.0 | 1.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 1,708.0 | 1.39× faster |
| Output reuse: degrees | 8 × 3, float64 | 266.7 | 191.7 | 1.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 1,729.5 | 1.40× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 584.0 | 417.0 | 1.40× faster |
| float64 | scalar 3 | 84.6 | 60.4 | 1.40× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 416.0 | 1.40× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,218.8 | 866.7 | 1.41× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.9 | 2,677.0 | 1.41× faster |
| Output reuse: log10 | 8 × 3, float64 | 322.9 | 229.2 | 1.41× faster |
| float64 | scalar 1,024 | 85.0 | 60.2 | 1.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 804.1 | 564.5 | 1.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,437.5 | 1,709.0 | 1.43× faster |
| integer maximum | 1,024 elements, int64 | 507.5 | 354.8 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 183.3 | 1.43× faster |
| integer minimum | 1,024 elements, int64 | 508.3 | 354.9 | 1.43× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.5 | 812.5 | 1.44× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 177.0 | 1.44× faster |
| Output reuse: arctan | 8 × 3, float64 | 329.2 | 229.2 | 1.44× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 750.0 | 520.5 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 216.6 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,979.0 | 6,208.0 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,074.8 | 1,432.4 | 1.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,208.0 | 1.45× faster |
| divide | 1,024 elements | 486.6 | 333.7 | 1.46× faster |
| true divide | 1,024 elements | 486.7 | 333.7 | 1.46× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 6,166.5 | 1.46× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.4 | 3,225.0 | 1.46× faster |
| log | 1,024 elements | 3,185.4 | 2,180.8 | 1.46× faster |
| Output reuse: sin | 8 × 3, float64 | 310.4 | 212.5 | 1.46× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,979.5 | 6,145.5 | 1.46× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 212.5 | 1.47× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 220.9 | 1.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,354.5 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,599.0 | 1,080.0 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 820.9 | 554.1 | 1.48× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 227.0 | 1.49× faster |
| Output reuse: round | 512 × 3, float64 | 831.3 | 558.4 | 1.49× faster |
| frombuffer.writable | 3 elements | 139.4 | 93.5 | 1.49× faster |
| Output reuse: log1p | 8 × 3, float64 | 348.0 | 233.3 | 1.49× faster |
| frombuffer.writable | 1,024 elements | 139.6 | 93.3 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 417.0 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,615.0 | 1,074.9 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,354.5 | 8,208.0 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,729.2 | 2,475.0 | 1.51× faster |
| Output reuse: trunc | 512 × 3, float64 | 439.6 | 291.7 | 1.51× faster |
| atleast 1d | 3 elements | 160.4 | 106.3 | 1.51× faster |
| Output reuse: tan | 8 × 3, float64 | 320.9 | 212.5 | 1.51× faster |
| flip | 3 elements | 269.2 | 178.1 | 1.51× faster |
| atleast 1d | 1,024 elements | 160.0 | 105.8 | 1.51× faster |
| flip | 1,024 elements | 269.4 | 177.9 | 1.51× faster |
| sqrt | 1,024 elements | 602.9 | 397.9 | 1.52× faster |
| nvarray | 1,024 elements | 246.4 | 162.5 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,125.0 | 1.52× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.1 | 216.6 | 1.52× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,745.9 | 3,122.9 | 1.52× faster |
| logical xor | 1,024 elements | 978.3 | 642.7 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,750.0 | 8,375.0 | 1.52× faster |
| cos | 1,024 elements | 2,852.6 | 1,872.7 | 1.52× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,083.0 | 7,875.0 | 1.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.3 | 216.7 | 1.54× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,373.0 | 891.6 | 1.54× faster |
| sin | 1,024 elements | 2,771.3 | 1,798.0 | 1.54× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,917.0 | 7,708.0 | 1.55× faster |
| repeat | 1,024 elements | 1,280.2 | 821.7 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,084.0 | 1,333.0 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.5 | 1.56× faster |
| iterable | 1,024 elements | 92.9 | 59.4 | 1.56× faster |
| maximum | 1,024 elements | 500.3 | 319.3 | 1.57× faster |
| Output reuse: sign | 512 × 3, float64 | 1,033.3 | 658.4 | 1.57× faster |
| iterable | 3 elements | 92.9 | 59.0 | 1.57× faster |
| log2 | 1,024 elements | 3,274.2 | 2,078.5 | 1.58× faster |
| Output reuse: arcsin | 8 × 3, float64 | 341.7 | 216.7 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 6,167.0 | 1.58× faster |
| Output reuse: invert | 512 × 3, int64 | 425.0 | 268.7 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 1,708.5 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,709.0 | 1,708.0 | 1.59× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,833.0 | 6,187.5 | 1.59× faster |
| minimum | 1,024 elements | 500.3 | 313.8 | 1.59× faster |
| Array protocol: unpickle | 3 int64 elements | 1,895.3 | 1,188.1 | 1.60× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,250.0 | 1.60× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 275.0 | 1.61× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 275.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,709.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 1,709.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 1,937.5 | 1.61× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,197.9 | 3,220.9 | 1.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,083.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,167.0 | 1,958.0 | 1.62× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 334.0 | 1.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,334.0 | 6,375.0 | 1.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.5 | 8,375.0 | 1.62× faster |
| empty | 1,024 elements | 145.5 | 89.1 | 1.63× faster |
| Output reuse: tan | 512 × 3, float64 | 4,527.1 | 2,770.9 | 1.63× faster |
| log10 | 1,024 elements | 3,572.5 | 2,180.2 | 1.64× faster |
| isnan | 1,024 elements | 384.4 | 234.4 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 8,125.0 | 1.64× faster |
| var | 1,024 elements | 5,002.5 | 3,041.0 | 1.65× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 912.5 | 554.2 | 1.65× faster |
| pow | 3 elements | 273.7 | 165.9 | 1.65× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,702.1 | 2,850.0 | 1.65× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 262.5 | 1.65× faster |
| isinf | 1,024 elements | 385.4 | 233.3 | 1.65× faster |
| power | 3 elements | 273.8 | 165.5 | 1.65× faster |
| var | 3 elements | 4,365.0 | 2,633.1 | 1.66× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,120.8 | 1,279.1 | 1.66× faster |
| array | 3 elements | 224.3 | 134.7 | 1.67× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 162.5 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 1,021.0 | 1.67× faster |
| expm1 | 1,024 elements | 3,232.9 | 1,932.3 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.0 | 1,292.0 | 1.68× faster |
| sinh | 1,024 elements | 3,497.1 | 2,083.1 | 1.68× faster |
| Array method: flatten | 1,024 elements | 335.8 | 199.9 | 1.68× faster |
| square | 1,024 elements | 396.0 | 235.6 | 1.68× faster |
| Output reuse: floor | 512 × 3, float64 | 441.6 | 262.5 | 1.68× faster |
| square | 3 elements | 231.0 | 137.3 | 1.68× faster |
| Output reuse: ceil | 512 × 3, float64 | 437.5 | 258.3 | 1.69× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,562.0 | 6,208.0 | 1.70× faster |
| Output reuse: power | 8 × 3, float64 | 575.0 | 337.5 | 1.70× faster |
| empty | 3 elements | 120.2 | 70.5 | 1.70× faster |
| frombuffer | 1,024 elements | 157.1 | 92.1 | 1.71× faster |
| ndim | 3 elements | 120.2 | 70.4 | 1.71× faster |
| sqrt out | 512 elements | 445.8 | 260.4 | 1.71× faster |
| ndim | 1,024 elements | 120.2 | 70.2 | 1.71× faster |
| frombuffer | 3 elements | 157.3 | 91.7 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,583.0 | 2,666.0 | 1.72× faster |
| zeros | 3 elements | 127.7 | 74.2 | 1.72× faster |
| nvarray | 3 elements | 127.8 | 74.2 | 1.72× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 645.9 | 375.0 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,542.0 | 2,625.0 | 1.73× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 216.7 | 1.73× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 650.0 | 375.0 | 1.73× faster |
| trunc | 1,024 elements | 406.3 | 232.9 | 1.74× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 3,562.5 | 1.75× faster |
| trunc | 3 elements | 237.1 | 135.6 | 1.75× faster |
| arccos | 1,024 elements | 4,174.4 | 2,386.1 | 1.75× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 370.9 | 1.75× faster |
| Output reuse: divide | 512 × 3, float64 | 679.1 | 387.5 | 1.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 11,000.0 | 6,208.0 | 1.77× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.2 | 3,083.3 | 1.78× faster |
| round.decimals | 1,024 elements | 1,936.9 | 1,089.6 | 1.78× faster |
| sin out | 512 elements | 1,770.9 | 995.9 | 1.78× faster |
| around.decimals | 1,024 elements | 1,940.2 | 1,088.5 | 1.78× faster |
| Arguments: empty like shape | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,991.7 | 5,600.0 | 1.78× faster |
| Array method: copy | 1,024 elements | 346.6 | 193.7 | 1.79× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 141.7 | 1.79× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,841.6 | 3,243.7 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 416.0 | 1.80× faster |
| Array method: copy | 3 elements | 170.4 | 94.4 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 737.5 | 408.3 | 1.81× faster |
| Array method: flatten | 3 elements | 174.7 | 96.6 | 1.81× faster |
| arctan | 1,024 elements | 3,981.3 | 2,195.6 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,078.0 | 1,696.8 | 1.81× faster |
| logical not | 1,024 elements | 637.3 | 351.0 | 1.82× faster |
| isfinite | 1,024 elements | 371.7 | 204.6 | 1.82× faster |
| where(condition): 2d | 8 × 2 | 439.5 | 241.7 | 1.82× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 834.0 | 458.0 | 1.82× faster |
| where(condition): 1d | 8 elements | 258.4 | 141.7 | 1.82× faster |
| fmax | 1,024 elements | 494.6 | 269.8 | 1.83× faster |
| linalg.norm | 1,024 elements | 828.8 | 452.1 | 1.83× faster |
| add | 1,024 elements | 459.7 | 250.7 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| concatenate | 1,024 elements | 683.8 | 372.3 | 1.84× faster |
| fmin | 1,024 elements | 496.5 | 268.8 | 1.85× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 770.5 | 417.0 | 1.85× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 443.7 | 1.85× faster |
| Output reuse: fmin | 512 × 3, float64 | 818.7 | 441.7 | 1.85× faster |
| Output reuse: fmax | 512 × 3, float64 | 816.7 | 439.6 | 1.86× faster |
| multiply | 1,024 elements | 458.3 | 246.5 | 1.86× faster |
| arange | 1,024 elements | 426.9 | 229.4 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 937.5 | 1.87× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 187.5 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 439.6 | 1.87× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 320.9 | 1.87× faster |
| subtract | 1,024 elements | 458.7 | 245.2 | 1.87× faster |
| integer subtract | 1,024 elements, int64 | 451.4 | 240.7 | 1.88× faster |
| diagonal | 1 × 3 | 403.8 | 215.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,542.0 | 2,417.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,542.0 | 2,417.0 | 1.88× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 279.2 | 1.88× faster |
| remainder | 3 elements | 270.4 | 143.5 | 1.88× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,167.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 1,167.0 | 1.89× faster |
| rint | 1,024 elements | 388.3 | 204.8 | 1.90× faster |
| mod | 3 elements | 271.9 | 143.4 | 1.90× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 791.5 | 417.0 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 7,084.0 | 1.90× faster |
| Output reuse: isfinite | 512 × 3, float64 | 395.9 | 208.3 | 1.90× faster |
| operator.right shift | 1,024 elements | 504.9 | 265.5 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,708.0 | 1.90× faster |
| diagonal | 32 × 32 | 409.4 | 215.0 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 875.0 | 459.0 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 875.0 | 459.0 | 1.91× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.3 | 3,491.7 | 1.91× faster |
| right shift | 1,024 elements | 492.0 | 257.6 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 458.0 | 1.91× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.7 | 283.3 | 1.91× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,562.5 | 816.6 | 1.91× faster |
| tan | 1,024 elements | 3,567.5 | 1,862.7 | 1.92× faster |
| fmin.different | 1,024 elements | 473.7 | 246.5 | 1.92× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 312.5 | 162.5 | 1.92× faster |
| size | 3 elements | 145.0 | 75.4 | 1.92× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.9 | 166.6 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 1,708.0 | 1.93× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,375.0 | 6,916.0 | 1.93× faster |
| atleast 2d | 1,024 elements | 303.1 | 156.3 | 1.94× faster |
| sin out | 8 elements | 266.7 | 137.5 | 1.94× faster |
| log1p | 1,024 elements | 4,582.7 | 2,358.5 | 1.94× faster |
| operator.left shift | 1,024 elements | 476.0 | 244.7 | 1.95× faster |
| atleast 2d | 3 elements | 303.5 | 156.0 | 1.95× faster |
| empty like | 3 elements | 177.7 | 91.3 | 1.95× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.8 | 241.7 | 1.95× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 416.5 | 1.95× faster |
| left shift | 1,024 elements | 462.9 | 237.2 | 1.95× faster |
| integer operator.subtract | 1,024 elements, int64 | 461.9 | 236.4 | 1.95× faster |
| fromiter | 3 elements | 352.1 | 180.2 | 1.95× faster |
| bitwise or | 1,024 elements | 450.1 | 230.3 | 1.95× faster |
| size | 1,024 elements | 145.0 | 74.0 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,042.0 | 1.96× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 212.5 | 1.96× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 212.5 | 1.96× faster |
| bitwise xor | 1,024 elements | 453.6 | 231.3 | 1.96× faster |
| bitwise and | 1,024 elements | 453.0 | 230.9 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,125.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,125.0 | 1.96× faster |
| integer operator.matmul | 1,024 elements, int64 | 852.3 | 433.4 | 1.97× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 131.2 | 1.97× faster |
| fmax | 3 elements | 262.3 | 133.1 | 1.97× faster |
| fabs | 3 elements | 230.4 | 116.9 | 1.97× faster |
| bincount | 3 elements | 232.3 | 117.7 | 1.97× faster |
| copysign | 3 elements | 252.3 | 127.7 | 1.98× faster |
| normalize | 1,024 elements | 1,488.7 | 753.4 | 1.98× faster |
| fmin | 3 elements | 260.8 | 131.7 | 1.98× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.8 | 237.5 | 1.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,145.5 | 1,583.0 | 1.99× faster |
| integer multiply | 1,024 elements, int64 | 729.6 | 365.9 | 1.99× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.0 | 354.5 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 417.0 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 308.3 | 154.2 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 1,584.0 | 2.00× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 466.7 | 233.4 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 834.0 | 417.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.5 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,041.5 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 834.0 | 417.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 416.0 | 208.0 | 2.00× faster |
| in-place power | 3 elements | 250.0 | 125.0 | 2.00× faster |
| Arguments: fromiter count | 8 Python integers | 445.8 | 222.9 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 129.2 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.5 | 1,770.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,791.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 129.1 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 458.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 416.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 395.5 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,520.5 | 1,750.0 | 2.01× faster |
| Output reuse: subtract | 512 × 3, float64 | 595.9 | 295.9 | 2.01× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.9 | 283.4 | 2.01× faster |
| where(condition): 2d | 512 × 2 | 4,441.6 | 2,204.1 | 2.02× faster |
| Output reuse: concatenate | 8 × 3, float64 | 573.0 | 283.3 | 2.02× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 320.8 | 158.4 | 2.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,583.0 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,583.0 | 2.03× faster |
| operator.divmod | 1,024 elements | 2,246.2 | 1,106.6 | 2.03× faster |
| arcsinh | 3 elements | 251.7 | 124.0 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,291.0 | 1,125.0 | 2.04× faster |
| nanmin | 1,024 elements, finite/NaN | 1,607.5 | 788.3 | 2.04× faster |
| integer divmod | 1,024 elements, int64 | 2,232.1 | 1,094.4 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,000.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,000.0 | 2.04× faster |
| negative | 1,024 elements | 407.1 | 198.9 | 2.05× faster |
| add | 3 elements | 261.8 | 127.8 | 2.05× faster |
| Output reuse: multiply | 512 × 3, float64 | 597.9 | 291.6 | 2.05× faster |
| Output reuse: add | 512 × 3, float64 | 598.0 | 291.6 | 2.05× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 467.1 | 227.7 | 2.05× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.8 | 112.5 | 2.05× faster |
| copy | 1,024 elements | 448.7 | 218.7 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,619.6 | 788.8 | 2.05× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 467.7 | 227.7 | 2.05× faster |
| Output reuse: remainder | 8 × 3, float64 | 527.0 | 256.3 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,459.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 1,479.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,458.0 | 2.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,229.5 | 1,083.0 | 2.06× faster |
| integer positive | 1,024 elements, int64 | 402.5 | 195.2 | 2.06× faster |
| integer operator.multiply | 1,024 elements, int64 | 745.8 | 361.3 | 2.06× faster |
| operator.xor | 1,024 elements | 468.8 | 227.0 | 2.07× faster |
| degrees | 3 elements | 230.0 | 111.1 | 2.07× faster |
| arcsin | 3 elements | 239.8 | 115.8 | 2.07× faster |
| sqrt out | 8 elements | 241.7 | 116.7 | 2.07× faster |
| integer negative | 1,024 elements, int64 | 409.5 | 197.6 | 2.07× faster |
| integer less | 1,024 elements, int64 | 431.5 | 207.9 | 2.08× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 341.7 | 164.6 | 2.08× faster |
| integer absolute | 1,024 elements, int64 | 412.6 | 198.7 | 2.08× faster |
| integer greater | 1,024 elements, int64 | 431.9 | 207.9 | 2.08× faster |
| divmod | 1,024 elements | 5,232.1 | 2,517.5 | 2.08× faster |
| integer equal | 1,024 elements, int64 | 432.0 | 207.8 | 2.08× faster |
| signbit | 1,024 elements | 352.7 | 169.4 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,000.0 | 2.08× faster |
| pow | 1,024 elements | 7,676.5 | 3,683.1 | 2.08× faster |
| power | 1,024 elements | 7,675.9 | 3,682.6 | 2.08× faster |
| rad2deg | 3 elements | 231.6 | 111.1 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 979.5 | 2.08× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.0 | 1,458.5 | 2.09× faster |
| arange | 3 elements | 259.9 | 124.6 | 2.09× faster |
| integer less equal | 1,024 elements, int64 | 433.9 | 208.0 | 2.09× faster |
| integer greater equal | 1,024 elements, int64 | 435.1 | 207.9 | 2.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,667.0 | 1,750.0 | 2.10× faster |
| integer not equal | 1,024 elements, int64 | 437.0 | 208.4 | 2.10× faster |
| arctan2 | 1,024 elements | 6,827.2 | 3,255.8 | 2.10× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 125.0 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 416.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.0 | 2.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 416.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 792.0 | 2.10× faster |
| radians | 3 elements | 230.6 | 109.4 | 2.11× faster |
| deg2rad | 3 elements | 230.3 | 109.1 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 2,250.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| floor divide | 3 elements | 270.9 | 128.2 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,667.0 | 2,208.0 | 2.11× faster |
| Arguments: index range | 512 × 3, float64 | 16,833.4 | 7,950.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,354.5 | 2.12× faster |
| Array method: astype | 3 elements | 213.2 | 100.4 | 2.12× faster |
| subtract | 3 elements | 260.0 | 122.4 | 2.12× faster |
| reshape | 1,024 elements | 409.6 | 192.7 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 959.0 | 2.13× faster |
| multiply | 3 elements | 260.9 | 122.4 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,222.9 | 1,979.2 | 2.13× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 312.5 | 2.13× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.1 | 118.8 | 2.14× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 116.7 | 2.14× faster |
| bitwise not | 1,024 elements | 402.2 | 187.7 | 2.14× faster |
| ceil | 1,024 elements | 406.4 | 189.4 | 2.15× faster |
| bitwise invert | 1,024 elements | 403.7 | 187.9 | 2.15× faster |
| abs | 1,024 elements | 428.7 | 199.5 | 2.15× faster |
| rint | 3 elements | 226.7 | 105.4 | 2.15× faster |
| Array protocol: pickle | 3 int64 elements | 2,853.2 | 1,325.9 | 2.15× faster |
| logical xor | 3 elements | 261.1 | 121.2 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.1 | 350.0 | 2.15× faster |
| invert | 1,024 elements | 404.4 | 187.4 | 2.16× faster |
| integer operator.less | 1,024 elements, int64 | 448.1 | 207.4 | 2.16× faster |
| integer operator.add | 1,024 elements, int64 | 468.5 | 216.8 | 2.16× faster |
| integer add | 1,024 elements, int64 | 452.8 | 209.5 | 2.16× faster |
| floor | 1,024 elements | 406.7 | 187.9 | 2.16× faster |
| integer operator.negative | 1,024 elements, int64 | 418.0 | 193.1 | 2.16× faster |
| integer operator.less equal | 1,024 elements, int64 | 449.1 | 207.4 | 2.17× faster |
| log1p | 3 elements | 241.5 | 111.5 | 2.17× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 375.0 | 2.17× faster |
| integer abs | 1,024 elements, int64 | 415.4 | 191.7 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| integer operator.equal | 1,024 elements, int64 | 450.7 | 207.3 | 2.17× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 451.8 | 207.4 | 2.18× faster |
| logical or | 3 elements | 263.6 | 121.0 | 2.18× faster |
| integer operator.greater | 1,024 elements, int64 | 452.5 | 207.4 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,458.5 | 5,250.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| sign | 1,024 elements | 981.7 | 448.2 | 2.19× faster |
| Output reuse: floor | 8 × 3, float64 | 256.2 | 116.7 | 2.20× faster |
| absolute | 1,024 elements | 436.7 | 198.9 | 2.20× faster |
| fmin.different | 3 elements | 239.6 | 109.0 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,542.0 | 5,250.0 | 2.20× faster |
| log10 | 3 elements | 238.1 | 108.3 | 2.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,841.6 | 837.5 | 2.20× faster |
| arctan | 3 elements | 241.5 | 109.8 | 2.20× faster |
| log | 3 elements | 234.8 | 106.7 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| Array method: min | 1,024 elements | 465.7 | 211.3 | 2.20× faster |
| log2 | 3 elements | 238.5 | 108.1 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,770.5 | 4,416.0 | 2.21× faster |
| integer operator.not equal | 1,024 elements, int64 | 460.0 | 207.9 | 2.21× faster |
| Output reuse: ceil | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| integer operator.positive | 1,024 elements, int64 | 413.3 | 186.7 | 2.21× faster |
| expm1 | 3 elements | 239.0 | 107.9 | 2.22× faster |
| integer add | 3 elements, int64 | 256.5 | 115.8 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,833.0 | 4,437.5 | 2.22× faster |
| concatenate | 3 elements | 389.2 | 175.6 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,334.0 | 2.22× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 112.5 | 2.22× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 112.5 | 2.22× faster |
| unique | 1,024 elements | 13,597.9 | 6,117.5 | 2.22× faster |
| sinh | 3 elements | 240.4 | 108.1 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,292.0 | 2.23× faster |
| Array method: max | 1,024 elements | 467.4 | 210.0 | 2.23× faster |
| integer operator.absolute | 1,024 elements, int64 | 417.6 | 187.1 | 2.23× faster |
| exp | 3 elements | 236.9 | 105.6 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 204.2 | 91.0 | 2.24× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 334.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| random.rand | 1,024 elements | 3,783.5 | 1,683.5 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 562.5 | 250.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 562.5 | 250.0 | 2.25× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 286.5 | 127.3 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 750.0 | 333.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,541.5 | 4,229.5 | 2.26× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,066.6 | 8,891.7 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,479.5 | 5,083.0 | 2.26× faster |
| logical and | 1,024 elements | 1,057.7 | 467.3 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,792.0 | 5,209.0 | 2.26× faster |
| true divide | 3 elements | 253.1 | 111.8 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,792.0 | 5,208.5 | 2.26× faster |
| isnan | 3 elements | 233.5 | 103.1 | 2.26× faster |
| shape | 1,024 elements | 135.0 | 59.6 | 2.27× faster |
| 2D vector addition | pre-existing rows | 277.2 | 122.3 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,542.0 | 4,209.0 | 2.27× faster |
| 3D vector addition | pre-existing rows | 278.6 | 122.8 | 2.27× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,458.0 | 1,083.0 | 2.27× faster |
| Output reuse: vecdot | 8 × 3, float64 | 591.7 | 260.5 | 2.27× faster |
| 2D vector component-wise multiplication | pre-existing rows | 275.3 | 121.2 | 2.27× faster |
| 3D vector subtraction | pre-existing rows | 272.6 | 120.0 | 2.27× faster |
| empty like | 1,024 elements | 205.0 | 90.2 | 2.27× faster |
| divide | 3 elements | 254.3 | 111.8 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,042.0 | 458.0 | 2.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,042.0 | 458.0 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 750.0 | 2.28× faster |
| 2D vector subtraction | pre-existing rows | 272.0 | 119.4 | 2.28× faster |
| Output reuse: var | 512 × 3, float64 | 13,027.0 | 5,712.5 | 2.28× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,008.3 | 441.7 | 2.28× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 292.0 | 2.28× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 292.0 | 2.28× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 175.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.5 | 291.5 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.5 | 1,292.0 | 2.29× faster |
| arcsin | 1,024 elements | 4,509.8 | 1,969.2 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.5 | 1,125.0 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,500.0 | 5,000.0 | 2.30× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 334.0 | 2.31× faster |
| shape | 3 elements | 137.1 | 59.4 | 2.31× faster |
| signbit | 3 elements | 225.6 | 97.7 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 771.0 | 333.5 | 2.31× faster |
| Array method: all | 1,024 elements | 1,082.1 | 466.8 | 2.32× faster |
| integer operator.invert | 1,024 elements, int64 | 418.9 | 180.7 | 2.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,833.5 | 5,104.5 | 2.32× faster |
| integer divide | 1,024 elements, int64 | 1,581.3 | 681.5 | 2.32× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.9 | 116.7 | 2.32× faster |
| integer true divide | 1,024 elements, int64 | 1,582.2 | 681.3 | 2.32× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,758.3 | 2,908.3 | 2.32× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 125.0 | 2.33× faster |
| Arguments: reshape copy | 512 × 3, float64 | 941.7 | 404.1 | 2.33× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.1 | 119.3 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.5 | 125.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,334.0 | 1,000.0 | 2.33× faster |
| isfinite | 3 elements | 234.0 | 100.2 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 125.0 | 2.34× faster |
| copy | 3 elements | 280.0 | 119.2 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.5 | 1,791.5 | 2.35× faster |
| vstack | 1,024 elements | 1,461.0 | 621.3 | 2.35× faster |
| Arguments: var correction | 512 × 3, float64 | 13,093.8 | 5,564.5 | 2.35× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 292.0 | 2.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,875.0 | 5,042.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,750.0 | 2.36× faster |
| operator.divmod | 3 elements | 613.5 | 260.2 | 2.36× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,212.5 | 5,600.0 | 2.36× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,458.0 | 1,041.5 | 2.36× faster |
| Output reuse: std | 512 × 3, float64 | 13,525.0 | 5,729.2 | 2.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,520.5 | 4,875.0 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 333.5 | 2.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,598.4 | 673.9 | 2.37× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,058.3 | 5,504.2 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 333.0 | 2.38× faster |
| isinf | 3 elements | 234.6 | 98.7 | 2.38× faster |
| integer multiply | 3 elements, int64 | 260.8 | 109.7 | 2.38× faster |
| integer subtract | 3 elements, int64 | 257.8 | 108.4 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.5 | 1,750.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,667.0 | 1,958.0 | 2.38× faster |
| arctan2 | 3 elements | 269.0 | 112.8 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 375.0 | 2.39× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 896.0 | 375.0 | 2.39× faster |
| in-place floor divide | 3 elements | 500.0 | 209.0 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,562.5 | 4,833.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 1,167.0 | 2.39× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.5 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.5 | 2.40× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,792.0 | 4,916.5 | 2.40× faster |
| interp.periodic | 1,024 elements | 21,707.7 | 9,048.3 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 312.5 | 2.40× faster |
| in-place mod | 3 elements | 500.0 | 208.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.5 | 1,750.0 | 2.40× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 591.7 | 245.8 | 2.41× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,364.6 | 566.7 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,812.5 | 1,167.0 | 2.41× faster |
| left shift | 3 elements | 258.3 | 106.7 | 2.42× faster |
| arccos | 3 elements | 234.6 | 96.7 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.0 | 1,167.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,604.5 | 1,895.5 | 2.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,043.7 | 429.1 | 2.43× faster |
| right shift | 3 elements | 257.4 | 105.8 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| integer power | 3 elements, int64 | 256.5 | 105.4 | 2.43× faster |
| integer pow | 3 elements, int64 | 256.6 | 105.4 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 291.0 | 2.44× faster |
| integer divmod | 3 elements, int64 | 602.2 | 247.1 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 854.5 | 2.44× faster |
| reshape | 3 elements | 420.2 | 172.1 | 2.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,396.0 | 4,666.0 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 916.0 | 375.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 834.0 | 2.45× faster |
| minimum | 3 elements | 263.1 | 107.3 | 2.45× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,854.5 | 4,833.0 | 2.45× faster |
| Arguments: std correction | 512 × 3, float64 | 13,687.5 | 5,575.0 | 2.46× faster |
| maximum | 3 elements | 263.0 | 107.1 | 2.46× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,710.4 | 5,577.1 | 2.46× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,437.5 | 4,646.0 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 266.7 | 108.3 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 1,167.0 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 770.5 | 312.5 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,145.5 | 3,708.0 | 2.47× faster |
| Output reuse: round | 8 × 3, float64 | 616.7 | 250.0 | 2.47× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,285.5 | 520.9 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| transpose | 16 × 64 | 236.7 | 95.8 | 2.47× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,608.3 | 5,504.1 | 2.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,209.0 | 2.48× faster |
| count nonzero | 3 elements | 169.6 | 68.3 | 2.48× faster |
| tan | 3 elements | 237.7 | 95.7 | 2.48× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 162.5 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,125.0 | 3,667.0 | 2.49× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,270.9 | 912.5 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 334.0 | 2.49× faster |
| transpose | 1 × 3 | 239.2 | 95.8 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 834.0 | 334.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,541.0 | 1,417.0 | 2.50× faster |
| unravel index | 3 elements | 456.7 | 182.7 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| Output reuse: right shift | 512 × 3, int64 | 645.9 | 258.3 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 333.0 | 2.50× faster |
| cos | 3 elements | 237.6 | 94.9 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 333.0 | 2.50× faster |
| sin | 3 elements | 237.5 | 94.6 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,792.0 | 3,500.0 | 2.51× faster |
| integer operator.add | 3 elements, int64 | 274.5 | 109.2 | 2.51× faster |
| Output reuse: left shift | 512 × 3, int64 | 650.0 | 258.3 | 2.52× faster |
| Arguments: interp period | 512 elements | 9,539.6 | 3,787.5 | 2.52× faster |
| Output reuse: clip | 512 × 3, float64 | 2,237.5 | 887.5 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 2,375.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,791.0 | 3,479.5 | 2.53× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,445.8 | 570.8 | 2.53× faster |
| nonzero | 3 elements | 334.8 | 132.1 | 2.53× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 402.1 | 158.3 | 2.54× faster |
| integer floor divide | 3 elements, int64 | 256.3 | 100.9 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 270.5 | 2.54× faster |
| hypot | 3 elements | 258.9 | 101.8 | 2.54× faster |
| column stack | 1,024 elements | 1,840.8 | 723.1 | 2.55× faster |
| integer mod | 3 elements, int64 | 256.4 | 100.7 | 2.55× faster |
| logical and | 3 elements | 264.2 | 103.7 | 2.55× faster |
| sqrt | 3 elements | 228.3 | 89.6 | 2.55× faster |
| squared distance | 1,024 elements | 977.9 | 383.6 | 2.55× faster |
| integer remainder | 3 elements, int64 | 256.3 | 100.5 | 2.55× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 158.4 | 2.55× faster |
| integer positive | 3 elements, int64 | 232.3 | 91.0 | 2.55× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 158.3 | 2.55× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,918.7 | 2,708.3 | 2.55× faster |
| integer negative | 3 elements, int64 | 230.5 | 90.2 | 2.56× faster |
| unique: return counts | 512 elements | 7,625.0 | 2,975.0 | 2.56× faster |
| sign | 3 elements | 238.0 | 92.7 | 2.57× faster |
| positive | 3 elements | 235.7 | 91.8 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 750.0 | 292.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.5 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.0 | 2.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 250.0 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 420.9 | 2.58× faster |
| 2D vector component-wise division | pre-existing rows | 267.3 | 103.4 | 2.59× faster |
| invert | 3 elements | 231.9 | 89.6 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.0 | 209.0 | 2.59× faster |
| integer absolute | 3 elements, int64 | 231.7 | 89.5 | 2.59× faster |
| bitwise xor | 3 elements | 257.3 | 99.2 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.5 | 875.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,542.0 | 1,750.0 | 2.60× faster |
| bitwise and | 3 elements | 257.5 | 99.2 | 2.60× faster |
| bitwise not | 3 elements | 233.2 | 89.8 | 2.60× faster |
| integer abs | 3 elements, int64 | 232.3 | 89.4 | 2.60× faster |
| bitwise invert | 3 elements | 232.2 | 89.3 | 2.60× faster |
| integer operator.subtract | 3 elements, int64 | 271.2 | 104.1 | 2.61× faster |
| bitwise or | 3 elements | 257.0 | 98.6 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,562.5 | 1,750.0 | 2.61× faster |
| Output reuse: divide | 8 × 3, float64 | 391.7 | 150.0 | 2.61× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 334.0 | 2.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 709.0 | 270.5 | 2.62× faster |
| result type | 1,024 elements | 134.5 | 51.3 | 2.62× faster |
| result type | 3 elements | 134.5 | 51.2 | 2.63× faster |
| 3D vector component-wise division | pre-existing rows | 268.4 | 102.1 | 2.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,125.0 | 2.63× faster |
| count nonzero | 1,024 elements | 515.0 | 195.4 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 916.0 | 2.64× faster |
| integer operator.multiply | 3 elements, int64 | 277.2 | 105.0 | 2.64× faster |
| isscalar | 3 elements | 472.1 | 178.5 | 2.64× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.8 | 366.7 | 2.65× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.8 | 366.6 | 2.65× faster |
| Output reuse: add | 8 × 3, float64 | 398.0 | 150.0 | 2.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,208.0 | 2.66× faster |
| Output reuse: mean | 512 × 3, float64 | 5,262.5 | 1,981.2 | 2.66× faster |
| integer equal | 3 elements, int64 | 252.7 | 94.9 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| operator.right shift | 3 elements | 271.0 | 101.7 | 2.66× faster |
| unravel index | 1,024 elements | 1,847.9 | 693.3 | 2.67× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| isscalar | 1,024 elements | 472.5 | 177.1 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| integer less equal | 3 elements, int64 | 253.7 | 95.0 | 2.67× faster |
| searchsorted | 1,024 elements | 7,963.5 | 2,976.5 | 2.68× faster |
| diag | 32 elements | 897.7 | 334.8 | 2.68× faster |
| copysign | 1,024 elements | 702.9 | 261.7 | 2.69× faster |
| Arguments: reshape copy | 8 × 3, float64 | 700.0 | 260.5 | 2.69× faster |
| integer operator.power | 3 elements, int64 | 268.8 | 99.9 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,542.0 | 3,917.0 | 2.69× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.8 | 137.5 | 2.70× faster |
| logical not | 3 elements | 240.5 | 89.1 | 2.70× faster |
| operator.left shift | 3 elements | 273.1 | 100.9 | 2.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| integer less | 3 elements, int64 | 258.3 | 95.3 | 2.71× faster |
| integer not equal | 3 elements, int64 | 257.6 | 95.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 292.0 | 2.71× faster |
| round.decimals | 3 elements | 1,399.6 | 515.2 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 291.5 | 2.72× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| integer maximum | 3 elements, int64 | 257.1 | 94.6 | 2.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.0 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,895.5 | 1,062.5 | 2.73× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 91.7 | 2.73× faster |
| integer greater equal | 3 elements, int64 | 260.0 | 95.3 | 2.73× faster |
| integer greater | 3 elements, int64 | 258.6 | 94.7 | 2.73× faster |
| Array method: sum | 1,024 elements | 573.1 | 209.5 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,167.0 | 792.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| integer minimum | 3 elements, int64 | 256.3 | 93.5 | 2.74× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 145.9 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,167.0 | 3,708.0 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,167.0 | 3,708.0 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,645.5 | 3,875.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,167.0 | 2.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,083.5 | 3,291.5 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,687.5 | 4,958.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,854.0 | 4,292.0 | 2.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,646.0 | 958.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,604.5 | 4,917.0 | 2.77× faster |
| integer mod | 1,024 elements, int64 | 1,823.0 | 658.4 | 2.77× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,895.5 | 4,291.5 | 2.77× faster |
| Output reuse: maximum | 8 × 3, float64 | 404.2 | 145.8 | 2.77× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 270.5 | 2.77× faster |
| integer remainder | 1,024 elements, int64 | 1,831.0 | 659.6 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,712.5 | 616.6 | 2.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,725.0 | 620.8 | 2.78× faster |
| integer pow | 1,024 elements, int64 | 1,816.2 | 653.6 | 2.78× faster |
| integer power | 1,024 elements, int64 | 1,815.2 | 652.4 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 812.5 | 292.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 812.5 | 291.5 | 2.79× faster |
| greater equal | 3 elements | 265.7 | 95.2 | 2.79× faster |
| Output reuse: copysign | 8 × 3, float64 | 395.9 | 141.6 | 2.80× faster |
| less | 3 elements | 266.1 | 95.1 | 2.80× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.4 | 145.8 | 2.80× faster |
| 2D vector absolute value | pre-existing rows | 236.1 | 84.2 | 2.80× faster |
| not equal | 3 elements | 266.3 | 94.9 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,333.0 | 4,750.0 | 2.81× faster |
| integer operator.remainder | 3 elements, int64 | 267.6 | 95.3 | 2.81× faster |
| equal | 3 elements | 266.8 | 94.9 | 2.81× faster |
| operator.floordiv | 3 elements | 273.9 | 97.4 | 2.81× faster |
| absolute | 3 elements | 235.5 | 83.7 | 2.81× faster |
| greater | 3 elements | 266.2 | 94.6 | 2.81× faster |
| less equal | 3 elements | 267.0 | 94.8 | 2.82× faster |
| ix  | 1,024 elements | 1,295.1 | 459.8 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| vstack | 3 elements | 1,135.0 | 402.9 | 2.82× faster |
| negative | 3 elements | 236.7 | 84.0 | 2.82× faster |
| integer operator.power | 1,024 elements, int64 | 1,828.6 | 648.9 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.5 | 2.82× faster |
| abs | 3 elements | 235.2 | 83.4 | 2.82× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,845.9 | 653.6 | 2.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,125.0 | 2,864.5 | 2.84× faster |
| Arguments: tobytes order | 512 × 3, float64 | 887.5 | 312.5 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,375.0 | 4,709.0 | 2.84× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.3 | 96.1 | 2.84× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,125.0 | 3,208.0 | 2.84× faster |
| column stack | 3 elements | 1,061.5 | 372.7 | 2.85× faster |
| integer operator.positive | 3 elements, int64 | 243.0 | 85.3 | 2.85× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,520.9 | 533.3 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,312.5 | 2.86× faster |
| integer operator.negative | 3 elements, int64 | 242.3 | 84.7 | 2.86× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,709.0 | 3,042.0 | 2.86× faster |
| integer operator.bitwise and | 3 elements, int64 | 274.7 | 95.9 | 2.86× faster |
| 3D vector absolute value | pre-existing rows | 239.1 | 83.4 | 2.87× faster |
| integer operator.less equal | 3 elements, int64 | 271.8 | 94.6 | 2.87× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,000.0 | 348.0 | 2.87× faster |
| stack | 1,024 elements | 1,565.5 | 544.3 | 2.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,750.0 | 3,042.0 | 2.88× faster |
| bool | scalar 3 | 159.4 | 55.4 | 2.88× faster |
| Array method: astype | 1,024 elements | 649.8 | 225.8 | 2.88× faster |
| around.decimals | 3 elements | 1,438.1 | 499.6 | 2.88× faster |
| Arguments: bincount weights | 512 elements | 1,631.3 | 566.7 | 2.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,042.0 | 2.88× faster |
| floor divide | 1,024 elements | 5,166.0 | 1,793.4 | 2.88× faster |
| bool | scalar 1,024 | 159.2 | 55.2 | 2.88× faster |
| integer operator.less | 3 elements, int64 | 274.5 | 94.9 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 792.0 | 2.89× faster |
| operator.xor | 3 elements | 276.1 | 95.4 | 2.89× faster |
| take | 1,024 elements | 2,850.4 | 984.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 833.0 | 2.90× faster |
| integer operator.greater equal | 3 elements, int64 | 275.5 | 94.9 | 2.90× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,129.2 | 733.3 | 2.90× faster |
| matmul | 1,024 elements | 655.7 | 225.8 | 2.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 229.5 | 2.90× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.5 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.5 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| integer operator.not equal | 3 elements, int64 | 275.5 | 94.6 | 2.91× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,520.5 | 1,208.5 | 2.91× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 929.2 | 318.8 | 2.91× faster |
| integer operator.equal | 3 elements, int64 | 275.8 | 94.6 | 2.92× faster |
| 2D vector unary plus | pre-existing rows | 247.0 | 84.7 | 2.92× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,187.5 | 750.0 | 2.92× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,422.9 | 487.5 | 2.92× faster |
| 3D vector unary plus | pre-existing rows | 248.1 | 85.0 | 2.92× faster |
| integer operator.greater | 3 elements, int64 | 275.3 | 94.3 | 2.92× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,312.5 | 792.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 833.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 833.0 | 2.93× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 270.5 | 2.93× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 270.5 | 2.93× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 916.0 | 2.93× faster |
| integer operator.invert | 3 elements, int64 | 244.4 | 83.2 | 2.94× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 270.9 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 750.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,209.0 | 750.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,209.0 | 750.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,375.0 | 4,541.0 | 2.95× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,462.5 | 1,175.0 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| ix  | 3 elements | 1,291.6 | 437.1 | 2.95× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 241.5 | 81.7 | 2.96× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,958.0 | 1,000.0 | 2.96× faster |
| random.uniform | 1,024 elements | 5,099.4 | 1,720.4 | 2.96× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,854.5 | 2.97× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 222.9 | 2.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 770.5 | 2.97× faster |
| fliplr | 3 elements | 229.0 | 76.9 | 2.98× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,479.2 | 495.8 | 2.98× faster |
| integer operator.absolute | 3 elements, int64 | 244.3 | 81.8 | 2.99× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,458.0 | 4,500.0 | 2.99× faster |
| dot | 1,024 elements | 506.4 | 169.3 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 792.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,167.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,625.0 | 4,541.5 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 625.0 | 208.0 | 3.00× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,052.0 | 350.0 | 3.01× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.0 | 3.01× faster |
| array | 1,024 elements | 20,040.6 | 6,661.7 | 3.01× faster |
| floor | 3 elements | 235.6 | 78.3 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| ceil | 3 elements | 235.9 | 78.3 | 3.01× faster |
| fliplr | 1,024 elements | 231.7 | 76.9 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,042.0 | 4,312.5 | 3.02× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,958.5 | 3,291.0 | 3.03× faster |
| broadcast arrays | 1,024 elements | 744.2 | 245.6 | 3.03× faster |
| determinant | 32 × 32 | 4,849.8 | 1,598.8 | 3.03× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,896.0 | 625.0 | 3.03× faster |
| linalg.det | 32 × 32 | 4,859.4 | 1,599.1 | 3.04× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,166.5 | 3.04× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,083.0 | 4,292.0 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,729.0 | 4,500.0 | 3.05× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 245.8 | 3.05× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,818.7 | 595.9 | 3.05× faster |
| diff | 1,024 elements | 1,327.7 | 435.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,066.7 | 3,952.0 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 791.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,291.5 | 750.0 | 3.06× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,584.0 | 1,500.0 | 3.06× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,766.7 | 1,558.4 | 3.06× faster |
| diag | 3 elements | 651.7 | 212.9 | 3.06× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.5 | 3,250.0 | 3.06× faster |
| array equiv | 3 elements | 895.2 | 292.1 | 3.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,792.0 | 583.0 | 3.07× faster |
| broadcast arrays | 3 elements | 750.2 | 244.0 | 3.07× faster |
| Array method: max | 3 elements | 374.2 | 121.6 | 3.08× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,641.6 | 533.4 | 3.08× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 770.5 | 250.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 500.0 | 3.08× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,658.4 | 537.5 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,375.0 | 4,333.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| Array method: min | 3 elements | 374.9 | 121.4 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.5 | 3.09× faster |
| Arguments: index range | 8 × 3, float64 | 1,275.0 | 412.5 | 3.09× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 604.5 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,333.0 | 4,292.0 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,541.0 | 1,458.0 | 3.11× faster |
| random.rand | 3 elements | 348.3 | 111.3 | 3.13× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 952.1 | 304.2 | 3.13× faster |
| Array method: prod | 3 elements | 429.2 | 137.1 | 3.13× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.0 | 292.0 | 3.14× faster |
| Arguments: full like shape | 512 × 3, float64 | 968.8 | 308.4 | 3.14× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,750.0 | 3.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 583.0 | 3.14× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 834.0 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.0 | 3.15× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,020.5 | 958.0 | 3.15× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.5 | 937.5 | 3.16× faster |
| hypot | 1,024 elements | 2,276.3 | 719.5 | 3.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 500.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 500.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| Arguments: take clip | 8 × 3, float64 | 727.1 | 229.2 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.5 | 958.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 958.0 | 3.18× faster |
| inner | 1,024 elements | 600.6 | 189.0 | 3.18× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,185.4 | 687.5 | 3.18× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.0 | 917.0 | 3.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,917.0 | 917.0 | 3.18× faster |
| distance | 1,024 elements | 1,309.0 | 411.4 | 3.18× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,287.5 | 1,975.0 | 3.18× faster |
| flatnonzero | 3 elements | 587.7 | 184.6 | 3.18× faster |
| sort | 3 elements, non-monotonic | 515.6 | 161.9 | 3.18× faster |
| eye | 32 × 32 | 954.0 | 299.4 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 209.0 | 3.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 875.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| Arguments: ones like shape | 512 × 3, float64 | 970.9 | 304.2 | 3.19× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,395.5 | 750.0 | 3.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,237.5 | 700.0 | 3.20× faster |
| Output reuse: clip | 8 × 3, float64 | 1,212.5 | 379.2 | 3.20× faster |
| positive | 1,024 elements | 635.1 | 198.6 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.5 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 208.5 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| Arguments: unique equal nan | 512 elements | 7,564.6 | 2,362.5 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 989.5 | 308.4 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 583.0 | 3.22× faster |
| less equal | 1,024 elements | 669.1 | 207.7 | 3.22× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,295.9 | 1,023.0 | 3.22× faster |
| not equal | 1,024 elements | 670.2 | 208.0 | 3.22× faster |
| frombuffer.offset | 3 elements | 316.7 | 98.1 | 3.23× faster |
| greater | 1,024 elements | 670.5 | 207.6 | 3.23× faster |
| less | 1,024 elements | 670.8 | 207.6 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,083.0 | 3.23× faster |
| equal | 1,024 elements | 670.1 | 207.3 | 3.23× faster |
| greater equal | 1,024 elements | 671.3 | 207.6 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,166.0 | 2,834.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,833.0 | 3.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| moveaxis | 1 × 3 | 1,559.2 | 481.5 | 3.24× faster |
| moveaxis | 16 × 64 | 1,567.1 | 483.5 | 3.24× faster |
| frombuffer.offset | 1,024 elements | 317.3 | 97.7 | 3.25× faster |
| hstack | 1,024 elements | 1,150.8 | 354.1 | 3.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 500.0 | 3.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,667.0 | 1,125.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.0 | 3.27× faster |
| squared length | 1,024 elements | 522.8 | 160.1 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 854.5 | 3.27× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.3 | 125.0 | 3.27× faster |
| Output reuse: not equal | 8 × 3, float64 | 408.4 | 125.0 | 3.27× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 854.5 | 3.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,479.5 | 4,125.0 | 3.27× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,195.8 | 670.9 | 3.27× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 979.5 | 3.28× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,175.0 | 358.3 | 3.28× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.9 | 341.7 | 3.28× faster |
| 3D vector negation | pre-existing rows | 248.7 | 75.7 | 3.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,162.5 | 1,568.7 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,291.5 | 1,000.0 | 3.29× faster |
| Array protocol: repr | 1,024 int64 elements | 14,056.7 | 4,266.0 | 3.30× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,679.1 | 812.5 | 3.30× faster |
| 2D vector negation | pre-existing rows | 248.9 | 75.3 | 3.31× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 3,000.0 | 3.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,375.0 | 4,041.5 | 3.31× faster |
| Output reuse: hypot | 8 × 3, float64 | 441.7 | 133.4 | 3.31× faster |
| Output reuse: equal | 8 × 3, float64 | 410.4 | 122.9 | 3.34× faster |
| array equiv | 1,024 elements | 1,344.6 | 402.5 | 3.34× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,208.5 | 959.0 | 3.35× faster |
| cumprod | 1,024 elements | 4,483.5 | 1,340.0 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 834.0 | 3.35× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,625.0 | 1,083.0 | 3.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,770.5 | 1,125.0 | 3.35× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 122.9 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,042.0 | 3.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,042.0 | 3,875.0 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,104.5 | 625.0 | 3.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,229.0 | 958.0 | 3.37× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,720.9 | 1,395.8 | 3.38× faster |
| vecdot | 1,024 elements | 601.5 | 177.7 | 3.38× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 541.5 | 3.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 541.0 | 3.39× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,270.8 | 375.0 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 958.5 | 3.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,083.0 | 3,854.5 | 3.39× faster |
| Output reuse: less | 8 × 3, float64 | 410.4 | 120.9 | 3.39× faster |
| Arguments: take wrap | 8 × 3, float64 | 750.0 | 220.8 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,216.7 | 1,535.4 | 3.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,125.0 | 625.0 | 3.40× faster |
| eye | 2 × 2 | 657.9 | 193.5 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 208.0 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 709.0 | 208.0 | 3.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,833.0 | 3.41× faster |
| rollaxis | 16 × 64 | 389.4 | 114.2 | 3.41× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 120.9 | 3.41× faster |
| all | 1,024 elements | 1,478.9 | 433.1 | 3.41× faster |
| full | 1,024 elements | 627.5 | 183.5 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,854.0 | 542.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,854.5 | 542.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 2,554.2 | 3.43× faster |
| int64 | scalar 1,024 | 185.8 | 54.2 | 3.43× faster |
| int64 | scalar 3 | 186.5 | 54.4 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 583.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 583.0 | 3.43× faster |
| intp | scalar 3 | 186.7 | 54.4 | 3.43× faster |
| operator.matmul | 1,024 elements | 652.7 | 190.0 | 3.44× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,239.5 | 650.0 | 3.45× faster |
| intp | scalar 1,024 | 187.5 | 54.4 | 3.45× faster |
| Output reuse: stack | 8 × 3, float64 | 1,508.3 | 437.5 | 3.45× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.6 | 287.5 | 3.45× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,312.5 | 1,250.0 | 3.45× faster |
| Array method: any | 3 elements | 711.0 | 206.0 | 3.45× faster |
| rollaxis | 1 × 3 | 393.3 | 113.7 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 542.0 | 3.46× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| Array method: prod | 1,024 elements | 1,718.1 | 495.4 | 3.47× faster |
| array equal | 3 elements | 765.8 | 220.8 | 3.47× faster |
| trace | 32 × 32 | 691.2 | 199.2 | 3.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,187.5 | 917.0 | 3.48× faster |
| logical or | 1,024 elements | 1,058.1 | 303.5 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,124.5 | 1,750.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,791.0 | 1,083.0 | 3.50× faster |
| Arguments: index tuple | 512 × 3, float64 | 958.3 | 272.9 | 3.51× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,229.5 | 917.0 | 3.52× faster |
| Output reuse: argmin | 8 × 3, float64 | 616.7 | 175.0 | 3.52× faster |
| Output reuse: argmax | 8 × 3, float64 | 616.7 | 175.0 | 3.52× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.0 | 625.0 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,187.5 | 1,750.0 | 3.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 542.0 | 3.54× faster |
| diff | 3 elements | 1,116.0 | 315.4 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,625.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.0 | 541.0 | 3.54× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,187.5 | 333.4 | 3.56× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,270.5 | 917.0 | 3.57× faster |
| Array protocol: iter | 3 int64 elements | 430.5 | 120.4 | 3.58× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,125.0 | 1,708.0 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,125.0 | 1,708.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,084.0 | 1,417.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,833.0 | 1,625.0 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| meshgrid | two 32-element vectors | 6,271.5 | 1,745.8 | 3.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,145.5 | 875.0 | 3.59× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,146.0 | 875.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.5 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.0 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.0 | 3.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,104.5 | 1,417.0 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 541.5 | 3.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,166.5 | 875.0 | 3.62× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,750.0 | 1,308.3 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,583.0 | 3.63× faster |
| take | 3 elements | 581.7 | 160.0 | 3.64× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,964.6 | 6,587.5 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,395.5 | 1,208.0 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 709.0 | 3.64× faster |
| divmod | 3 elements | 615.2 | 168.8 | 3.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,220.8 | 1,979.2 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 833.5 | 3.65× faster |
| where | 1,024 elements | 1,049.7 | 287.6 | 3.65× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,960.4 | 6,562.5 | 3.65× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,216.6 | 1,975.0 | 3.65× faster |
| Arguments: astype dtype | 512 × 3, float64 | 883.4 | 241.7 | 3.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,375.0 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,813.0 | 1,584.0 | 3.67× faster |
| full like | 1,024 elements | 738.5 | 201.0 | 3.67× faster |
| Output reuse: amax | 512 × 3, float64 | 6,629.2 | 1,804.2 | 3.67× faster |
| Arguments: index tuple | 8 × 3, float64 | 966.6 | 262.5 | 3.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 520.5 | 3.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 2,375.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,375.0 | 1,458.0 | 3.69× faster |
| array equal | 1,024 elements | 1,223.8 | 331.3 | 3.69× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 816.6 | 220.8 | 3.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,537.5 | 414.6 | 3.71× faster |
| trace | 1 × 3 | 687.3 | 185.2 | 3.71× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,825.0 | 491.7 | 3.71× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,208.0 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,508.3 | 6,575.0 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,750.0 | 1,542.0 | 3.73× faster |
| Output reuse: not equal | 512 × 3, float64 | 964.6 | 258.3 | 3.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,229.0 | 3,000.0 | 3.74× faster |
| identity | 32 × 32 | 1,202.7 | 320.2 | 3.76× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,577.1 | 6,523.0 | 3.77× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 816.7 | 216.7 | 3.77× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,704.1 | 452.1 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,813.0 | 1,542.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,459.0 | 1,709.0 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,458.5 | 1,708.0 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,833.0 | 1,542.0 | 3.78× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,250.0 | 854.5 | 3.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,110.4 | 1,868.8 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,395.5 | 1,417.0 | 3.81× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 709.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 916.0 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 458.0 | 3.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,895.5 | 1,542.0 | 3.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,375.0 | 1,667.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,417.0 | 1,416.0 | 3.83× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,245.8 | 6,581.3 | 3.84× faster |
| stack | 3 elements | 1,231.3 | 320.6 | 3.84× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.6 | 134.5 | 3.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.0 | 875.0 | 3.86× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,468.8 | 1,416.6 | 3.86× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,383.3 | 6,570.9 | 3.86× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 120.8 | 3.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,458.0 | 1,667.0 | 3.87× faster |
| Output reuse: prod | 512 × 3, float64 | 3,858.3 | 995.8 | 3.87× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,475.0 | 1,412.5 | 3.88× faster |
| ones | 1,024 elements | 700.2 | 180.6 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,416.5 | 3.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,556.2 | 6,572.9 | 3.89× faster |
| expand dims | 1,024 elements | 916.0 | 235.4 | 3.89× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.8 | 120.9 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,625.0 | 417.0 | 3.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 524.5 | 134.4 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.6 | 129.2 | 3.91× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 416.0 | 3.91× faster |
| 2D vector addition | indexed row, tuple as left operand | 525.9 | 134.6 | 3.91× faster |
| isneginf | 1,024 elements | 1,141.7 | 292.1 | 3.91× faster |
| expand dims | 3 elements | 915.6 | 234.2 | 3.91× faster |
| Output reuse: greater | 512 × 3, float64 | 962.5 | 245.8 | 3.92× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,662.5 | 6,541.7 | 3.92× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,041.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,041.0 | 3.96× faster |
| Output reuse: greater equal | 512 × 3, float64 | 975.0 | 245.9 | 3.97× faster |
| ravel multi index | 3 elements | 590.2 | 148.8 | 3.97× faster |
| Arguments: fromiter count | 512 Python integers | 6,100.0 | 1,537.5 | 3.97× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,108.3 | 279.2 | 3.97× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,166.7 | 545.8 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,125.0 | 1,542.0 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,125.0 | 1,542.0 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,125.0 | 1,541.5 | 3.97× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,479.5 | 875.0 | 3.98× faster |
| Output reuse: equal | 512 × 3, float64 | 962.5 | 241.7 | 3.98× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 241.7 | 3.98× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 541.2 | 135.7 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,667.0 | 417.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 875.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 562.5 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,000.0 | 250.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 666.0 | 166.5 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,084.0 | 1,520.5 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 333.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.5 | 4.01× faster |
| broadcast shapes | 1,024 elements | 750.4 | 187.3 | 4.01× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,604.2 | 400.0 | 4.01× faster |
| Output reuse: less | 512 × 3, float64 | 975.0 | 241.7 | 4.03× faster |
| around | 1,024 elements | 795.0 | 196.9 | 4.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 455.2 | 112.7 | 4.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,541.0 | 875.0 | 4.05× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,542.0 | 875.0 | 4.05× faster |
| 3D vector addition | indexed row, tuple as left operand | 549.4 | 135.7 | 4.05× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 548.5 | 135.4 | 4.05× faster |
| Arguments: searchsorted right | 8 elements | 641.7 | 158.4 | 4.05× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.4 | 128.0 | 4.06× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 2,020.5 | 4.06× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,542.0 | 625.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 542.0 | 4.07× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 458.5 | 4.09× faster |
| broadcast shapes | 3 elements | 765.4 | 186.9 | 4.10× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,675.0 | 408.3 | 4.10× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.8 | 127.8 | 4.11× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,227.1 | 783.4 | 4.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,041.5 | 4.12× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.4 | 128.6 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 687.5 | 166.5 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,208.0 | 1,500.0 | 4.14× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.5 | 126.7 | 4.14× faster |
| integer true divide | 3 elements, int64 | 533.1 | 128.5 | 4.15× faster |
| integer divide | 3 elements, int64 | 533.7 | 128.6 | 4.15× faster |
| fromiter | 1,024 elements | 11,807.1 | 2,837.1 | 4.16× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,683.3 | 404.2 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| argmax | 1,024 elements | 1,271.5 | 304.4 | 4.18× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,377.1 | 808.4 | 4.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 667.0 | 4.19× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 512.7 | 122.4 | 4.19× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 785.4 | 187.5 | 4.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 208.5 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| round | 1,024 elements | 808.7 | 192.1 | 4.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,791.5 | 1,375.0 | 4.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,792.0 | 1,375.0 | 4.21× faster |
| Arguments: ones like shape | 8 × 3, float64 | 793.8 | 187.5 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,850.0 | 4,687.0 | 4.24× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 542.1 | 127.9 | 4.24× faster |
| cumsum | 1,024 elements | 4,436.3 | 1,046.5 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 333.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 333.0 | 4.25× faster |
| ptp | 1,024 elements | 1,470.2 | 345.6 | 4.25× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,233.4 | 758.3 | 4.26× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,020.5 | 708.0 | 4.27× faster |
| Arguments: full like shape | 8 × 3, float64 | 800.0 | 187.5 | 4.27× faster |
| 3D vector addition | indexed row, tuple as right operand | 547.6 | 128.2 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,583.0 | 604.5 | 4.27× faster |
| Array method: sum | 3 elements | 379.9 | 88.9 | 4.27× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 292.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 583.0 | 4.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,145.8 | 500.0 | 4.29× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,162.5 | 270.8 | 4.29× faster |
| in-place floor divide | 1,024 elements | 1,791.0 | 417.0 | 4.29× faster |
| identity | 2 × 2 | 891.3 | 207.5 | 4.30× faster |
| interp.unordered | 3 elements | 502.5 | 116.9 | 4.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,583.5 | 833.5 | 4.30× faster |
| Array method: mean | 1,024 elements | 1,357.1 | 315.2 | 4.31× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.0 | 124.7 | 4.31× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.9 | 127.3 | 4.31× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,168.8 | 270.8 | 4.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,395.5 | 1,250.0 | 4.32× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,542.0 | 2,208.0 | 4.32× faster |
| array split | 1,024 elements | 3,497.5 | 809.0 | 4.32× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,520.5 | 583.0 | 4.32× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,521.0 | 583.0 | 4.32× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 541.5 | 125.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 125.0 | 4.34× faster |
| bincount | 1,024 elements | 1,520.2 | 349.4 | 4.35× faster |
| Array protocol: iter | 1,024 int64 elements | 20,105.6 | 4,619.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,541.5 | 583.5 | 4.36× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,112.5 | 483.3 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,833.5 | 875.0 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.0 | 209.0 | 4.38× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 604.2 | 137.5 | 4.39× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 916.5 | 208.0 | 4.41× faster |
| interp | 3 elements | 496.0 | 112.5 | 4.41× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,062.5 | 466.7 | 4.42× faster |
| split | 1,024 elements | 3,829.4 | 864.4 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.0 | 583.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 291.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 291.0 | 4.44× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,462.5 | 329.1 | 4.44× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,233.3 | 950.0 | 4.46× faster |
| integer operator.true divide | 3 elements, int64 | 543.7 | 121.8 | 4.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 834.0 | 4.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,916.5 | 875.0 | 4.48× faster |
| meshgrid | two 3-element vectors | 5,734.0 | 1,279.0 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,312.0 | 292.0 | 4.49× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.0 | 917.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,458.5 | 1,209.0 | 4.51× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,542.0 | 562.5 | 4.52× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,771.0 | 834.0 | 4.52× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,645.5 | 583.0 | 4.54× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,979.1 | 1,095.8 | 4.54× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,979.0 | 875.0 | 4.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,562.5 | 562.5 | 4.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 1,042.0 | 4.56× faster |
| array split | 3 elements | 3,020.4 | 661.7 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.5 | 292.0 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 584.0 | 4.57× faster |
| 2D vector subtraction | existing row, tuple as left operand | 449.6 | 98.3 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.0 | 291.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 291.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,292.0 | 500.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 145.5 | 4.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.1 | 98.1 | 4.62× faster |
| prod | 1,024 elements | 2,121.2 | 459.2 | 4.62× faster |
| indices | 32 × 32 | 2,016.5 | 436.0 | 4.62× faster |
| broadcast to | 1,024 elements | 1,404.2 | 303.5 | 4.63× faster |
| split | 3 elements | 3,349.4 | 723.3 | 4.63× faster |
| broadcast to | 3 elements | 1,402.9 | 302.7 | 4.63× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,125.0 | 458.0 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 583.0 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.0 | 583.0 | 4.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,292.0 | 708.0 | 4.65× faster |
| zeros like | 1,024 elements | 795.6 | 171.0 | 4.65× faster |
| 2D vector addition | existing row, tuple as left operand | 453.9 | 97.4 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,333.0 | 500.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 312.5 | 4.67× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,570.8 | 550.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,808.3 | 1,452.1 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,541.5 | 542.0 | 4.69× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,350.0 | 287.5 | 4.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,937.5 | 625.0 | 4.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| ones like | 1,024 elements | 863.5 | 183.3 | 4.71× faster |
| full | 3 elements | 473.8 | 100.4 | 4.72× faster |
| zeros like: dtype=int | 512 elements | 816.7 | 173.0 | 4.72× faster |
| 2D vector subtraction | existing row, tuple as right operand | 446.2 | 94.5 | 4.72× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,145.8 | 454.2 | 4.72× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,254.1 | 477.0 | 4.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,562.5 | 542.0 | 4.73× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,479.5 | 312.5 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 791.0 | 167.0 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 334.0 | 4.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,542.0 | 958.0 | 4.74× faster |
| 2D vector addition | existing row, tuple as right operand | 451.0 | 95.1 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| zeros like: dtype=float | 512 elements | 812.5 | 170.9 | 4.75× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 438.9 | 92.3 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,583.5 | 542.0 | 4.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,375.0 | 917.0 | 4.77× faster |
| in-place left shift | 3 elements | 500.0 | 104.5 | 4.78× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,537.5 | 320.8 | 4.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.0 | 917.0 | 4.79× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 779.2 | 162.5 | 4.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,395.5 | 291.0 | 4.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 625.0 | 4.80× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,208.0 | 875.0 | 4.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,208.5 | 666.5 | 4.81× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,129.1 | 441.7 | 4.82× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.0 | 458.0 | 4.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 449.2 | 92.9 | 4.84× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,854.2 | 6,793.8 | 4.84× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 440.5 | 90.9 | 4.85× faster |
| where | 3 elements | 522.5 | 107.8 | 4.85× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 463.4 | 95.6 | 4.85× faster |
| matmul | 3 elements | 523.7 | 108.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 291.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,459.0 | 917.0 | 4.86× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,883.3 | 1,004.1 | 4.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,416.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.0 | 187.5 | 4.89× faster |
| full like | 3 elements | 584.2 | 119.4 | 4.89× faster |
| flatnonzero | 1,024 elements | 2,633.1 | 537.7 | 4.90× faster |
| nonzero | 1,024 elements | 2,380.6 | 485.6 | 4.90× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,881.2 | 587.5 | 4.90× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,093.7 | 6,745.8 | 4.91× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 3D vector subtraction | existing row, tuple as left operand | 474.3 | 96.3 | 4.93× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,883.3 | 585.4 | 4.93× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 270.5 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 625.0 | 4.93× faster |
| std | 1,024 elements | 5,271.5 | 1,066.7 | 4.94× faster |
| 3D vector addition | existing row, tuple as left operand | 477.1 | 96.5 | 4.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,834.0 | 2,187.5 | 4.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 479.5 | 4.95× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 464.2 | 93.7 | 4.95× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,687.5 | 542.0 | 4.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,896.0 | 584.0 | 4.96× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.4 | 96.0 | 4.97× faster |
| repeat | 3 elements | 564.8 | 113.3 | 4.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.5 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 3D vector addition | existing row, tuple as right operand | 474.2 | 94.9 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 291.5 | 5.00× faster |
| vecdot | 3 elements | 457.9 | 91.5 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 291.5 | 5.01× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,708.0 | 541.0 | 5.01× faster |
| remainder | 1,024 elements | 5,196.0 | 1,037.2 | 5.01× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| mod | 1,024 elements | 5,215.8 | 1,037.2 | 5.03× faster |
| sum | 1,024 elements | 1,058.7 | 210.5 | 5.03× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,146.0 | 625.0 | 5.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,937.0 | 583.0 | 5.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 541.0 | 5.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 395.5 | 5.06× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.5 | 93.1 | 5.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,166.5 | 625.0 | 5.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 541.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 474.8 | 93.3 | 5.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,458.0 | 875.0 | 5.09× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,754.1 | 5,835.4 | 5.10× faster |
| Output reuse: stack | 512 × 3, float64 | 6,118.7 | 1,200.0 | 5.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 792.0 | 5.10× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,979.5 | 583.0 | 5.11× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 875.0 | 5.14× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,850.0 | 554.1 | 5.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,729.5 | 917.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 270.5 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,291.0 | 250.0 | 5.16× faster |
| degrees | 1,024 elements | 1,273.9 | 246.6 | 5.17× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,637.5 | 316.6 | 5.17× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,916.0 | 1,917.0 | 5.17× faster |
| rad2deg | 1,024 elements | 1,274.6 | 246.1 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,541.0 | 875.0 | 5.19× faster |
| amax | 1,024 elements | 914.6 | 175.7 | 5.21× faster |
| Arguments: take clip | 512 × 3, float64 | 4,458.3 | 856.2 | 5.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 375.0 | 5.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 291.0 | 5.23× faster |
| integer operator.matmul | 3 elements, int64 | 499.0 | 95.5 | 5.23× faster |
| amin | 1,024 elements | 916.0 | 175.3 | 5.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,521.0 | 291.0 | 5.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,792.0 | 916.5 | 5.23× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,289.6 | 437.5 | 5.23× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 270.5 | 5.23× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 270.5 | 5.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,291.5 | 437.5 | 5.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,275.0 | 5,779.2 | 5.24× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,083.5 | 1,916.0 | 5.26× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,812.5 | 341.7 | 5.30× faster |
| clip | 1,024 elements | 1,895.0 | 357.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,437.5 | 459.0 | 5.31× faster |
| 2D vector cross product | pre-existing rows | 305.9 | 57.5 | 5.32× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 250.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 125.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 125.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 541.5 | 5.35× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 329.2 | 5.35× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,822.9 | 527.0 | 5.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,791.5 | 5.37× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,354.5 | 437.5 | 5.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 541.5 | 5.39× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,167.0 | 583.5 | 5.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,166.5 | 583.0 | 5.43× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,416.0 | 812.5 | 5.44× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.5 | 145.5 | 5.44× faster |
| Array method: any | 1,024 elements | 1,099.8 | 201.9 | 5.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 542.0 | 5.46× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,854.0 | 1,792.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,896.0 | 708.0 | 5.50× faster |
| random.randint | 1,024 elements | 8,423.8 | 1,529.8 | 5.51× faster |
| Array method: all | 3 elements | 658.9 | 119.5 | 5.51× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,520.8 | 275.0 | 5.53× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,443.7 | 441.7 | 5.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.5 | 625.0 | 5.53× faster |
| zeros like: dtype=int | 8 elements | 716.7 | 129.2 | 5.55× faster |
| zeros like: dtype=float | 8 elements | 716.7 | 129.2 | 5.55× faster |
| interp.unordered | 1,024 elements | 52,126.7 | 9,376.2 | 5.56× faster |
| zeros like: dtype=bool | 8 elements | 718.8 | 129.2 | 5.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,625.0 | 292.0 | 5.57× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.5 | 417.0 | 5.60× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 834.0 | 5.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,042.0 | 542.0 | 5.61× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,543.7 | 275.0 | 5.61× faster |
| zeros like: dtype=bool | 512 elements | 760.4 | 135.4 | 5.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,042.0 | 541.5 | 5.62× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,404.1 | 783.4 | 5.62× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 708.0 | 5.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,417.0 | 604.5 | 5.65× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| deg2rad | 1,024 elements | 1,275.1 | 224.7 | 5.67× faster |
| ravel multi index | 1,024 elements | 3,624.0 | 637.5 | 5.68× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 417.0 | 5.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 417.0 | 5.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 270.5 | 5.70× faster |
| Output reuse: sum | 8 × 3, float64 | 1,166.6 | 204.1 | 5.72× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 459.0 | 5.72× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 458.0 | 5.73× faster |
| argmax | 3 elements | 595.4 | 103.7 | 5.74× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,437.5 | 250.0 | 5.75× faster |
| fabs | 1,024 elements | 1,261.7 | 219.4 | 5.75× faster |
| argmin | 3 elements | 594.8 | 103.3 | 5.76× faster |
| linspace: dtype=float64 | 512 samples | 3,070.8 | 533.3 | 5.76× faster |
| Output reuse: amin | 512 × 3, float64 | 6,650.0 | 1,154.2 | 5.76× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,833.5 | 5.77× faster |
| tile | 1,024 elements | 1,860.0 | 321.9 | 5.78× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,225.0 | 210.4 | 5.82× faster |
| radians | 1,024 elements | 1,274.3 | 218.6 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| Array method: mean | 3 elements | 1,163.5 | 198.1 | 5.87× faster |
| searchsorted | 3 elements | 556.9 | 94.8 | 5.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,917.0 | 666.0 | 5.88× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.7 | 300.0 | 5.89× faster |
| argwhere | 1,024 elements | 3,776.9 | 640.1 | 5.90× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,125.0 | 529.2 | 5.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 584.0 | 5.92× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,350.0 | 395.9 | 5.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,479.5 | 417.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,791.7 | 1,300.0 | 5.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 417.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,133.3 | 187.5 | 6.04× faster |
| unique: return index | 512 elements | 13,693.7 | 2,264.6 | 6.05× faster |
| operator.matmul | 3 elements | 504.8 | 83.1 | 6.07× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.0 | 500.0 | 6.08× faster |
| inner | 3 elements | 461.7 | 75.8 | 6.09× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,104.5 | 1,000.0 | 6.10× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,104.5 | 1,000.0 | 6.10× faster |
| Output reuse: logical xor | 8 × 3, float64 | 916.7 | 150.0 | 6.11× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,166.7 | 354.2 | 6.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,041.5 | 333.0 | 6.13× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,235.4 | 362.5 | 6.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 229.5 | 6.17× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,106.3 | 179.1 | 6.18× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,895.5 | 792.0 | 6.18× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,564.6 | 414.6 | 6.19× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,292.0 | 208.5 | 6.20× faster |
| Output reuse: logical and | 8 × 3, float64 | 931.2 | 150.0 | 6.21× faster |
| around | 3 elements | 612.1 | 98.5 | 6.21× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 960.5 | 154.2 | 6.23× faster |
| Output reuse: amax | 8 × 3, float64 | 1,212.5 | 193.8 | 6.26× faster |
| hstack | 3 elements | 839.8 | 134.2 | 6.26× faster |
| argsort | 3 elements, non-monotonic | 725.2 | 115.8 | 6.26× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,648.0 | 262.5 | 6.28× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,167.0 | 500.0 | 6.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 417.0 | 6.40× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,679.2 | 1,356.3 | 6.40× faster |
| Output reuse: logical or | 8 × 3, float64 | 933.3 | 145.8 | 6.40× faster |
| mean | 1,024 elements | 1,552.5 | 240.8 | 6.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,958.0 | 458.0 | 6.46× faster |
| Output reuse: take | 8 × 3, float64 | 1,023.0 | 158.3 | 6.46× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 417.0 | 6.49× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,145.5 | 792.0 | 6.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 500.0 | 6.50× faster |
| linspace: dtype=int64 | 512 samples | 3,791.6 | 579.2 | 6.55× faster |
| Output reuse: any | 8 × 3, float64 | 1,145.9 | 175.0 | 6.55× faster |
| Output reuse: all | 8 × 3, float64 | 1,150.0 | 175.0 | 6.57× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,602.1 | 850.0 | 6.59× faster |
| 3D vector dot product | pre-existing rows | 362.1 | 54.9 | 6.60× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,125.0 | 625.0 | 6.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| Output reuse: amin | 8 × 3, float64 | 1,212.5 | 183.4 | 6.61× faster |
| dot | 3 elements | 364.0 | 54.9 | 6.63× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,041.5 | 458.0 | 6.64× faster |
| diagflat | 32 elements | 2,487.3 | 373.1 | 6.67× faster |
| ones | 3 elements | 541.0 | 80.7 | 6.70× faster |
| unique: return index | 8 elements | 2,654.2 | 395.9 | 6.70× faster |
| 2D vector dot product | pre-existing rows | 364.3 | 54.3 | 6.71× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 262.5 | 6.73× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| Output reuse: all | 512 × 3, float64 | 4,508.3 | 664.5 | 6.78× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.5 | 6.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 292.0 | 6.85× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,477.1 | 1,812.5 | 6.88× faster |
| Arguments: unique options | 512 elements | 20,356.2 | 2,937.5 | 6.93× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 791.0 | 6.95× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,239.6 | 1,750.0 | 6.99× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 417.0 | 7.00× faster |
| ones like | 3 elements | 695.6 | 99.4 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| round | 3 elements | 600.8 | 85.7 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 416.0 | 7.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 208.0 | 7.01× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,256.2 | 1,741.7 | 7.04× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 417.0 | 7.04× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,084.0 | 437.5 | 7.05× faster |
| 3D vector squared length | pre-existing rows | 381.2 | 53.9 | 7.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 459.0 | 7.08× faster |
| squared length | 3 elements | 381.8 | 53.9 | 7.08× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 458.0 | 7.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 208.0 | 7.11× faster |
| isclose | 1,024 elements | 9,532.9 | 1,338.8 | 7.12× faster |
| 2D vector squared length | pre-existing rows | 379.4 | 53.2 | 7.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,083.0 | 292.0 | 7.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 500.0 | 7.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,291.0 | 458.0 | 7.19× faster |
| Output reuse: isneginf | 8 × 3, float64 | 808.4 | 112.5 | 7.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,312.5 | 458.0 | 7.23× faster |
| argmin | 1,024 elements | 1,274.8 | 176.2 | 7.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,041.5 | 833.5 | 7.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 333.0 | 7.26× faster |
| linspace: dtype=bool | 512 samples | 3,483.3 | 475.0 | 7.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 375.0 | 7.33× faster |
| cumsum | 3 elements | 832.9 | 113.5 | 7.34× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,543.8 | 345.8 | 7.36× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,812.5 | 1,583.5 | 7.46× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,556.2 | 208.4 | 7.47× faster |
| outer | 3 elements | 1,057.5 | 141.5 | 7.47× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,462.5 | 329.2 | 7.48× faster |
| allclose | 1,024 elements | 10,562.9 | 1,397.5 | 7.56× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,837.5 | 375.0 | 7.57× faster |
| ptp | 3 elements | 1,286.5 | 169.8 | 7.58× faster |
| linspace: dtype=float64 | 8 samples | 2,620.8 | 345.9 | 7.58× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,167.0 | 416.0 | 7.61× faster |
| isposinf | 1,024 elements | 1,452.3 | 190.4 | 7.63× faster |
| vector norm: ord=1, axis=0 | 8 elements | 958.3 | 125.0 | 7.67× faster |
| linspace: dtype=int64 | 8 samples | 3,068.7 | 400.0 | 7.67× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,508.3 | 195.9 | 7.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,584.0 | 458.0 | 7.83× faster |
| Array protocol: contains | 1,024 int64 elements | 1,169.8 | 149.1 | 7.85× faster |
| nansum | 1,024 elements, finite/NaN | 4,088.7 | 521.0 | 7.85× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,135.4 | 2,683.3 | 7.88× faster |
| isneginf | 3 elements | 776.0 | 98.3 | 7.89× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,122.9 | 141.7 | 7.92× faster |
| random.uniform | 3 elements | 1,056.9 | 133.3 | 7.93× faster |
| Arguments: interp period | 8 elements | 5,606.3 | 706.2 | 7.94× faster |
| squared distance | 3 elements | 622.9 | 77.9 | 8.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,000.0 | 375.0 | 8.00× faster |
| 3D vector squared distance | pre-existing rows | 625.4 | 78.0 | 8.02× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,650.0 | 204.1 | 8.08× faster |
| outer | 1,024 elements | 8,507.7 | 1,050.8 | 8.10× faster |
| Arguments: index memoryview | 8 × 3, float64 | 985.5 | 120.8 | 8.16× faster |
| zeros like | 3 elements | 638.9 | 78.0 | 8.19× faster |
| 2D vector squared distance | pre-existing rows | 623.7 | 75.9 | 8.22× faster |
| Output reuse: any | 512 × 3, float64 | 4,179.1 | 508.4 | 8.22× faster |
| linspace: retstep=True | 512 samples | 2,856.2 | 345.9 | 8.26× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,652.0 | 200.0 | 8.26× faster |
| diagflat | 3 elements | 2,197.7 | 264.0 | 8.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| linspace: endpoint=False | 512 samples | 2,675.0 | 320.8 | 8.34× faster |
| cross | 1,024 × 3 | 14,991.7 | 1,796.5 | 8.34× faster |
| prod | 3 elements | 841.9 | 100.6 | 8.37× faster |
| indices | 2 × 2 | 1,457.5 | 173.5 | 8.40× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,237.5 | 145.9 | 8.48× faster |
| linspace: dtype=bool | 8 samples | 2,795.8 | 329.2 | 8.49× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,729.5 | 1,375.0 | 8.53× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,512.5 | 645.8 | 8.54× faster |
| cumprod | 3 elements | 807.5 | 94.5 | 8.54× faster |
| any | 3 elements | 1,075.4 | 125.2 | 8.59× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,112.5 | 129.2 | 8.61× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,145.9 | 362.5 | 8.68× faster |
| linspace: retstep=True | 8 samples | 2,443.8 | 279.2 | 8.75× faster |
| Output reuse: take | 512 × 3, float64 | 3,910.4 | 441.7 | 8.85× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,043.7 | 116.6 | 8.95× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 250.0 | 9.00× faster |
| linspace: endpoint=False | 8 samples | 2,275.0 | 250.0 | 9.10× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.0 | 250.0 | 9.16× faster |
| distance | 3 elements | 958.2 | 104.2 | 9.20× faster |
| 3D vector distance | pre-existing rows | 961.5 | 104.4 | 9.21× faster |
| interp.periodic | 3 elements | 5,213.5 | 564.0 | 9.24× faster |
| 2D vector distance | pre-existing rows | 961.6 | 102.4 | 9.39× faster |
| linspace | 1,024 elements | 2,963.3 | 313.1 | 9.46× faster |
| amax | 3 elements | 822.3 | 86.7 | 9.48× faster |
| sum | 3 elements | 850.3 | 89.6 | 9.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 250.0 | 9.50× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,189.5 | 125.0 | 9.52× faster |
| amin | 3 elements | 818.9 | 85.5 | 9.58× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,166.6 | 225.0 | 9.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,084.0 | 625.0 | 9.73× faster |
| clip | 3 elements | 1,154.3 | 118.5 | 9.74× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,193.7 | 225.0 | 9.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,104.5 | 625.0 | 9.77× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,666.0 | 167.0 | 9.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,083.5 | 604.5 | 10.06× faster |
| roll | 1,024 elements | 3,447.5 | 340.6 | 10.12× faster |
| Output reuse: mean | 8 × 3, float64 | 2,068.8 | 204.2 | 10.13× faster |
| isposinf | 3 elements | 992.5 | 97.1 | 10.22× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 292.0 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,438.0 | 625.0 | 10.30× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,020.5 | 583.0 | 10.33× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,816.7 | 175.0 | 10.38× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,675.0 | 158.3 | 10.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,437.5 | 604.5 | 10.65× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,300.0 | 685.4 | 10.65× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,458.5 | 604.0 | 10.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,417.0 | 584.0 | 10.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 208.0 | 11.02× faster |
| linalg.norm | 3 elements | 686.8 | 62.0 | 11.08× faster |
| mean | 3 elements | 1,362.1 | 122.3 | 11.14× faster |
| 2D vector length (norm) | pre-existing rows | 680.1 | 61.0 | 11.15× faster |
| 3D vector length (norm) | pre-existing rows | 695.3 | 62.0 | 11.21× faster |
| any | 1,024 elements | 1,454.6 | 126.7 | 11.48× faster |
| random.randint | 3 elements | 2,161.0 | 185.2 | 11.67× faster |
| nansum | 3 elements, finite/NaN | 2,108.5 | 179.8 | 11.73× faster |
| interp | 1,024 elements | 4,869.0 | 400.4 | 12.16× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,072.9 | 1,233.4 | 12.22× faster |
| all | 3 elements | 1,057.8 | 85.2 | 12.42× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,508.3 | 120.8 | 12.49× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,770.5 | 458.0 | 12.60× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,575.0 | 204.1 | 12.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,812.0 | 458.0 | 12.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,833.0 | 458.0 | 12.74× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 292.0 | 12.77× faster |
| Output reuse: var | 8 × 3, float64 | 5,110.4 | 391.6 | 13.05× faster |
| unique: return counts | 8 elements | 4,543.8 | 345.8 | 13.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,792.0 | 437.5 | 13.24× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,745.8 | 2,320.8 | 13.25× faster |
| linalg.det | 3 × 3 | 1,466.3 | 110.6 | 13.26× faster |
| roll | 3 elements | 3,237.9 | 244.2 | 13.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,083.5 | 458.0 | 13.28× faster |
| determinant | 3 × 3 | 1,479.6 | 110.6 | 13.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,167.0 | 458.0 | 13.47× faster |
| Output reuse: std | 8 × 3, float64 | 5,389.5 | 400.0 | 13.47× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,700.0 | 570.9 | 13.49× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,208.0 | 458.0 | 13.55× faster |
| argwhere | 3 elements | 1,270.5 | 93.5 | 13.59× faster |
| tile | 3 elements | 1,628.1 | 118.5 | 13.74× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,268.8 | 2,254.2 | 13.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,104.5 | 437.5 | 13.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 375.0 | 14.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,870.8 | 133.3 | 14.03× faster |
| normalize | 3 elements | 1,080.7 | 76.8 | 14.07× faster |
| linspace | 3 elements | 2,294.7 | 162.1 | 14.16× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,337.5 | 160.5 | 14.56× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,866.7 | 2,320.9 | 14.59× faster |
| 3D vector normalization | pre-existing rows | 1,121.7 | 76.5 | 14.66× faster |
| Arguments: unique equal nan | 8 elements | 4,479.1 | 304.2 | 14.72× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,077.1 | 2,295.9 | 14.84× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,822.9 | 458.4 | 14.88× faster |
| 2D vector normalization | pre-existing rows | 1,122.4 | 74.9 | 14.99× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,708.0 | 375.0 | 15.22× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,104.0 | 333.0 | 15.33× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,104.5 | 333.0 | 15.33× faster |
| Arguments: unique options | 8 elements | 7,689.5 | 497.9 | 15.44× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,810.4 | 816.7 | 15.69× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,247.9 | 333.4 | 15.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,333.0 | 333.0 | 16.02× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,602.1 | 1,708.4 | 16.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,416.5 | 334.0 | 16.22× faster |
| Arguments: var correction | 8 × 3, float64 | 5,170.8 | 316.7 | 16.33× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,269.2 | 1,667.7 | 16.35× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,635.4 | 1,683.4 | 16.42× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,187.6 | 1,708.4 | 16.50× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,500.0 | 333.0 | 16.52× faster |
| nanmax | 3 elements, finite/NaN | 1,519.8 | 91.3 | 16.65× faster |
| nanmin | 3 elements, finite/NaN | 1,517.9 | 90.6 | 16.75× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,454.1 | 1,683.3 | 16.90× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,120.8 | 302.1 | 16.95× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,729.5 | 333.5 | 17.18× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,531.2 | 320.8 | 17.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,791.5 | 334.0 | 17.34× faster |
| random.seed | seed value | 1,512.9 | 86.5 | 17.49× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,427.1 | 308.3 | 17.60× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,781.2 | 1,437.5 | 17.93× faster |
| Arguments: std correction | 8 × 3, float64 | 5,464.6 | 304.2 | 17.96× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,147.8 | 1,441.6 | 18.14× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,316.7 | 712.5 | 18.69× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,410.4 | 1,412.5 | 18.70× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,783.4 | 1,412.5 | 18.96× faster |
| Array protocol: contains | 3 int64 elements | 970.3 | 50.4 | 19.25× faster |
| unique | 3 elements | 3,834.0 | 183.2 | 20.93× faster |
| std | 3 elements | 4,571.0 | 173.1 | 26.41× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,977.1 | 570.9 | 27.99× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,194.8 | 1,304.8 | 28.51× faster |
| unique: axis=0, return index | 8 × 2 | 13,083.4 | 437.5 | 29.90× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,100.0 | 604.1 | 29.96× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,389.6 | 5,395.8 | 31.76× faster |
| unique: axis=0, return counts | 512 × 2 | 125,945.8 | 3,962.5 | 31.78× faster |
| unique: axis=0, return counts | 8 × 2 | 14,789.6 | 441.7 | 33.48× faster |
| isclose | 3 elements | 7,315.0 | 214.6 | 34.09× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 140,633.4 | 4,029.2 | 34.90× faster |
| unique: axis=0, return index | 512 × 2 | 133,689.6 | 3,437.5 | 38.89× faster |
| allclose | 3 elements | 8,170.0 | 120.4 | 67.86× faster |
| 3D vector cross product | pre-existing rows | 9,502.0 | 81.0 | 117.31× faster |
| cross | 3 elements | 9,560.3 | 81.3 | 117.59× faster |
| Array protocol: repr | 3 int64 elements | 9,928.8 | 81.8 | 121.38× faster |
| coplanar | 4 points | 11,540.0 | 48.3 | 238.92× faster |
| coplanar | 1,024 points | 692,177.3 | 1,061.9 | 651.83× faster |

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
